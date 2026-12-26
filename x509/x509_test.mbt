///|
test "x509: full ASN.1 DER X.509 v3 certificate decoding (CN, Issuer, SAN, Validity, SHA-256)" {
  let der = @x509.build_test_x509_cert(
    "api.moonbitlang.cn",
    "MoonBit Root CA",
    "260101000000Z",
    "280101000000Z",
    ["api.moonbitlang.cn", "*.moonbitlang.cn"],
  )
  let cert = @x509.parse_x509_der(der, 0, der.length())
  assert_eq(cert.version, 3)
  assert_eq(cert.serial_hex, "0123456789ab")
  assert_eq(cert.signature_algorithm, "sha256WithRSAEncryption")
  assert_eq(cert.subject_cn, Some("api.moonbitlang.cn"))
  assert_eq(cert.issuer_cn, Some("MoonBit Root CA"))
  assert_eq(cert.not_before, "2026-01-01T00:00:00Z")
  assert_eq(cert.not_after, "2028-01-01T00:00:00Z")
  assert_eq(cert.not_after_year, 2028)
  assert_eq(cert.san_dns_names, ["api.moonbitlang.cn", "*.moonbitlang.cn"])
  assert_eq(cert.is_self_signed, false)
  assert_eq(cert.sha256_fingerprint.length(), 64)
  assert_true(cert.summary().contains("api.moonbitlang.cn"))
}

///|
test "x509: self-signed and expired certificate detection" {
  let der = @x509.build_test_x509_cert(
    "rogue-gateway.local",
    "rogue-gateway.local",
    "200101000000Z",
    "240101000000Z",
    ["rogue-gateway.local"],
  )
  let cert = @x509.parse_x509_der(der, 0, der.length())
  assert_true(cert.is_self_signed)
  assert_eq(cert.not_after_year, 2024)
  assert_true(cert.summary().contains("SELF-SIGNED"))
}

///|
test "x509: DER TLV long-form length, OID decoding, and malformed DER rejection" {
  // Multi-byte length (> 127 bytes) roundtrip
  let big_body = Bytes::make(300, b'\x41')
  let tlv = @x509.encode_der_tlv(0x04, big_body)
  let parsed = @x509.read_der_tlv(tlv, 0, tlv.length())
  assert_eq(parsed.tag, 0x04)
  assert_eq(parsed.value_len, 300)

  // OID decode: 1.2.840.10045.4.3.2 (ecdsa-with-SHA256)
  let oid_ec = @bin.from_hex("2a 86 48 ce 3d 04 03 02")
  let decoded = @x509.decode_oid(oid_ec, 0, oid_ec.length())
  assert_eq(decoded, "1.2.840.10045.4.3.2")
  assert_eq(@x509.oid_name(decoded), "ecdsa-with-SHA256")

  // Malformed DER rejected cleanly
  let mut caught = false
  try {
    let _ = @x509.parse_x509_der(Bytes::make(40, b'\xFF'), 0, 40)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)

  // Indefinite length (0x80) rejected in strict DER mode & OID table coverage
  assert_eq(@x509.oid_name("2.5.4.6"), "C")
  assert_eq(@x509.oid_name("2.5.4.11"), "OU")
  assert_eq(@x509.oid_name("1.3.101.112"), "Ed25519")
  assert_eq(@x509.oid_name("1.2.3.4.5"), "1.2.3.4.5")
  let indef : Result[@x509.DerElement, @bin.ParseError] = Ok(
    @x509.read_der_tlv(b"\x30\x80\x00\x00", 0, 4),
  ) catch {
    e => Err(e)
  }
  assert_true(indef is Err(_))
}

///|
test "x509: deterministic 60-iteration ASN.1 DER / X.509 security fuzzer never panics" {
  let seed_cert = @x509.build_test_x509_cert(
    "fuzz.moonshark.io",
    "Fuzz CA",
    "250101000000Z",
    "270101000000Z",
    ["fuzz.moonshark.io"],
  )
  let mut state : UInt32 = 0x5EED1234U
  let next_u32 = fn() -> UInt32 {
    state = state * 1664525U + 1013904223U
    state
  }
  // 30 pure-random DER buffers + 30 bit-flipped / truncated real certs
  for i = 0; i < 60; i = i + 1 {
    let buf = if i < 30 {
      let n = (next_u32() % 180U).reinterpret_as_int()
      let w = @bin.ByteWriter::new(capacity=n)
      for _k = 0; _k < n; _k = _k + 1 {
        w.write_u8((next_u32() & 0xFFU).reinterpret_as_int())
      }
      w.to_bytes()
    } else {
      let cut = (next_u32() % seed_cert.length().reinterpret_as_uint()).reinterpret_as_int()
      let w = @bin.ByteWriter::new(capacity=cut)
      let flip_pos = if cut > 0 {
        (next_u32() % cut.reinterpret_as_uint()).reinterpret_as_int()
      } else {
        -1
      }
      for k = 0; k < cut; k = k + 1 {
        let b = seed_cert[k].to_int()
        w.write_u8(if k == flip_pos { b ^ 0x5A } else { b })
      }
      w.to_bytes()
    }
    let _ : Result[@x509.X509Certificate, @bin.ParseError] = Ok(
      @x509.parse_x509_der(buf, 0, buf.length()),
    ) catch {
      e => Err(e)
    }
  }
}

///|
test "x509: GeneralizedTime (0x18), ECDSA P-256/P-384 SPKI & BasicConstraints CA extraction" {
  // Build minimal valid X.509 v3 cert with GeneralizedTime (2050) + ECDSA P-256 SPKI + BasicConstraints(CA=true)
  let mk_ec_cert = fn(curve_oid_hex : String, is_ca : Bool) -> Bytes {
    let v3 = @x509.encode_der_tlv(0xA0, @x509.encode_der_tlv(0x02, b"\x02"))
    let serial = @x509.encode_der_tlv(0x02, b"\x01\x02")
    let sig_oid = @x509.encode_der_tlv(
      0x06,
      @bin.from_hex("2a8648ce3d040302") catch {
        _ => b""
      },
    )
    let sig_alg = @x509.encode_der_tlv(0x30, sig_oid)
    let cn_oid = @x509.encode_der_tlv(0x06, b"\x55\x04\x03")
    let cn_val = @x509.encode_der_tlv(0x0C, b"ec-ca.moonshark.io")
    let name = @x509.encode_der_tlv(
      0x30,
      @x509.encode_der_tlv(
        0x31,
        @x509.encode_der_tlv(
          0x30,
          {
            let w = @bin.ByteWriter::new()
            w.write_bytes(cn_oid)
            w.write_bytes(cn_val)
            w.to_bytes()
          },
        ),
      ),
    )
    // GeneralizedTime (0x18) validity: 2025 -> 2050
    let validity = @x509.encode_der_tlv(
      0x30,
      {
        let w = @bin.ByteWriter::new()
        w.write_bytes(@x509.encode_der_tlv(0x18, b"20250101000000Z"))
        w.write_bytes(@x509.encode_der_tlv(0x18, b"20501231235959Z"))
        w.to_bytes()
      },
    )
    // SPKI: SEQUENCE { SEQUENCE { ecPublicKey OID, namedCurve OID }, BIT STRING }
    let ec_alg = @x509.encode_der_tlv(
      0x30,
      {
        let w = @bin.ByteWriter::new()
        w.write_bytes(
          @x509.encode_der_tlv(
            0x06,
            @bin.from_hex("2a8648ce3d0201") catch {
              _ => b""
            },
          ),
        )
        w.write_bytes(
          @x509.encode_der_tlv(
            0x06,
            @bin.from_hex(curve_oid_hex) catch {
              _ => b""
            },
          ),
        )
        w.to_bytes()
      },
    )
    let spki = @x509.encode_der_tlv(
      0x30,
      {
        let w = @bin.ByteWriter::new()
        w.write_bytes(ec_alg)
        w.write_bytes(@x509.encode_der_tlv(0x03, b"\x00\x04\x01\x02"))
        w.to_bytes()
      },
    )
    // Extensions [3] -> BasicConstraints (2.5.29.19)
    let bc_inner = if is_ca {
      @x509.encode_der_tlv(0x30, @x509.encode_der_tlv(0x01, b"\xFF"))
    } else {
      @x509.encode_der_tlv(0x30, b"")
    }
    let bc_ext = @x509.encode_der_tlv(
      0x30,
      {
        let w = @bin.ByteWriter::new()
        w.write_bytes(@x509.encode_der_tlv(0x06, b"\x55\x1d\x13"))
        w.write_bytes(@x509.encode_der_tlv(0x04, bc_inner))
        w.to_bytes()
      },
    )
    let exts = @x509.encode_der_tlv(0xA3, @x509.encode_der_tlv(0x30, bc_ext))
    let tbs = @x509.encode_der_tlv(
      0x30,
      {
        let w = @bin.ByteWriter::new()
        w.write_bytes(v3)
        w.write_bytes(serial)
        w.write_bytes(sig_alg)
        w.write_bytes(name)
        w.write_bytes(validity)
        w.write_bytes(name)
        w.write_bytes(spki)
        w.write_bytes(exts)
        w.to_bytes()
      },
    )
    @x509.encode_der_tlv(
      0x30,
      {
        let w = @bin.ByteWriter::new()
        w.write_bytes(tbs)
        w.write_bytes(sig_alg)
        w.write_bytes(@x509.encode_der_tlv(0x03, b"\x00\xAA"))
        w.to_bytes()
      },
    )
  }
  let p256_raw = mk_ec_cert("2a8648ce3d030107", true)
  let p256 = @x509.parse_x509_der(p256_raw, 0, p256_raw.length())
  assert_eq(p256.public_key_algorithm, "ECDSA-P256")
  assert_eq(p256.public_key_bits, 256)
  assert_eq(p256.is_ca, true)
  assert_eq(p256.not_after_year, 2050)
  assert_true(p256.summary().contains("CA"))

  let p384_raw = mk_ec_cert("2b81040022", false)
  let p384 = @x509.parse_x509_der(p384_raw, 0, p384_raw.length())
  assert_eq(p384.public_key_algorithm, "ECDSA-P384")
  assert_eq(p384.public_key_bits, 384)
  assert_eq(p384.is_ca, false)
}

///|
test "x509: real production IGC_A.der (French Gov Root CA) & ed25519.der forensics" {
  // Real upstream rusticata_x509_IGC_A.der (1030 bytes): SHA-1 RSA Root CA with KeyUsage (03 02 01 46)
  let igca_der = @bin.from_hex(
    "30820402308202eaa00302010202053911451094300d06092a864886f70d0101" +
    "050500308185310b3009060355040613024652310f300d060355040813064672" +
    "616e6365310e300c0603550407130550617269733110300e060355040a130750" +
    "4d2f5347444e310e300c060355040b13054443535349310e300c060355040313" +
    "054947432f413123302106092a864886f70d010901161469676361407367646e" +
    "2e706d2e676f75762e6672301e170d3032313231333134323932335a170d3230" +
    "313031373134323932325a308185310b3009060355040613024652310f300d06" +
    "0355040813064672616e6365310e300c0603550407130550617269733110300e" +
    "060355040a1307504d2f5347444e310e300c060355040b13054443535349310e" +
    "300c060355040313054947432f413123302106092a864886f70d010901161469" +
    "676361407367646e2e706d2e676f75762e667230820122300d06092a864886f7" +
    "0d01010105000382010f003082010a0282010100b21fd1d062c5333bc0048688" +
    "b3dcf888f7fddf43df7a8d9a495cf64eaacc1cb9a1eb2789f246e93b4a71d51d" +
    "8e2dcfe6adab6350c7540b6e12c99036c6d82fda91aa68c572fe170ab2177e79" +
    "b5328870ca70c0964a8ee455cd1d2794bfce722aec5cf97320febdf72e8967b8" +
    "bb477312f7d135693af20ab9aeff464246a2bfa1851af9bfe4ff4985f7a37086" +
    "321c5d9f60f7a9ada5ffcfd134f97d5b17c6dcd60e286bc2ddf1f533689d4efc" +
    "877c3612d6a380e8430d556194ea643747ea77cad0b25805c35d7eb1a8469031" +
    "56ce702a96b230b877e679c0bd293bfd94774cbd20cd4125e02ec71bbbeea404" +
    "41d25dad126a8a9b47fbc9dd4640e19d3c33d0b50203010001a3773075300f06" +
    "03551d130101ff040530030101ff300b0603551d0f0404030201463015060355" +
    "1d20040e300c300a06082a817a0179010101301d0603551d0e04160414a3052f" +
    "186050c2890add2b214fff8e4ea8303136301f0603551d23041830168014a305" +
    "2f186050c2890add2b214fff8e4ea8303136300d06092a864886f70d01010505" +
    "00038201010005dc26d8fa77154468fc2f663a74e05de429ff060713844aabcf" +
    "6da01f5194f849cb743614bc15dddb892fdd8fa05d7cf512eb9f9e38a447ccb3" +
    "96d9be9c25ab037e330f95810dfd16e088be37f06c5dd0319b322b5d17659398" +
    "60bc6e8fb1a83c1ed91cf3a92642f9641dc2e792f6f41e5aaa19525dafe8a2f7" +
    "60a0f68df089f56ee00a050195c98b200aba5afc9a2c3cbdc3b7c95d7825053f" +
    "56149b0cdafb3a48fe97695eca1086f74e9604084decb0be5ddc3b8e4fc1fd9a" +
    "36349a4c547e1703489508111c076f85087e5d4dc49ddbfbaeceb2d1b3b8836c" +
    "1db2b379f1d870997ef01302ce5edd51d3df3681a11b782f71b3f1594c461828" +
    "ab85d260565a",
  )
  let igca = @x509.parse_x509_der(igca_der, 0, igca_der.length())
  assert_eq(igca.version, 3)
  assert_eq(igca.subject_cn, Some("IGC/A"))
  assert_eq(igca.is_ca, true)
  assert_eq(igca.is_self_signed, true)
  assert_eq(igca.public_key_algorithm, "RSA")
  assert_eq(igca.public_key_bits, 2048)
  assert_eq(igca.signature_algorithm, "sha1WithRSAEncryption")
  assert_eq(igca.signature_alg, "sha1WithRSAEncryption")
  assert_eq(igca.weak_signature, true)
  assert_eq(igca.key_usage, ["nonRepudiation", "keyCertSign", "cRLSign"])
  assert_eq(igca.ext_key_usage, [])
  assert_true(igca.summary().contains("[WEAK-SIG]"))

  // Real upstream rusticata_x509_ed25519.der (268 bytes): RFC 8410 Ed25519 v1 cert
  let ed_der = @bin.from_hex(
    "308201083081bb021477e5f4c03488a1226cf5cd45f3cdf04991f81543300506" +
    "032b65703027310b30090603550406130244453118301606035504030c0f7777" +
    "772e6578616d706c652e636f6d301e170d3231303732373132333731345a170d" +
    "3233303632373132333731345a3027310b300906035504061302444531183016" +
    "06035504030c0f7777772e6578616d706c652e636f6d302a300506032b657003" +
    "21003ea405d2ef19f5e0abf33e4df54ee51d0544793d98e2672537f4ffcaf860" +
    "984c300506032b657003410020db7ae6fac288e959f46acab2d72c480d55bc0f" +
    "27573252683fe801aa9e83d223c3b48c1793706bde0dc4aa3671c88383b1e41a" +
    "6e528bd6bc02a626ea8dd502",
  )
  let ed = @x509.parse_x509_der(ed_der, 0, ed_der.length())
  assert_eq(ed.version, 1)
  assert_eq(ed.subject_cn, Some("www.example.com"))
  assert_eq(ed.public_key_algorithm, "Ed25519")
  assert_eq(ed.public_key_bits, 256)
  assert_eq(ed.signature_algorithm, "Ed25519")
  assert_eq(ed.signature_alg, "Ed25519")
  assert_eq(ed.weak_signature, false)
  assert_eq(ed.key_usage, [])
  assert_eq(ed.ext_key_usage, [])
}

///|
test "x509: weak SHA-1/MD5 signature detection, KeyUsage, and ExtendedKeyUsage extensions" {
  // 1. Synthetic SHA-1 cert (1.2.840.113549.1.1.5) with KeyUsage (digitalSignature | keyEncipherment = 0xA0)
  //    and EKU (serverAuth, clientAuth, codeSigning, emailProtection)
  let sha1_der = @x509.build_test_x509_cert(
    "legacy-sha1.corp.local",
    "Legacy SHA1 CA",
    "250101000000Z",
    "280101000000Z",
    ["legacy-sha1.corp.local"],
    sig_oid=b"\x2a\x86\x48\x86\xf7\x0d\x01\x01\x05",
    key_usage_byte=0xA0,
    eku_oids=[
      b"\x2b\x06\x01\x05\x05\x07\x03\x01", b"\x2b\x06\x01\x05\x05\x07\x03\x02", b"\x2b\x06\x01\x05\x05\x07\x03\x03",
      b"\x2b\x06\x01\x05\x05\x07\x03\x04",
    ],
  )
  let sha1_cert = @x509.parse_x509_der(sha1_der, 0, sha1_der.length())
  assert_eq(sha1_cert.signature_alg, "sha1WithRSAEncryption")
  assert_eq(sha1_cert.signature_algorithm, "sha1WithRSAEncryption")
  assert_eq(sha1_cert.weak_signature, true)
  assert_eq(sha1_cert.key_usage, ["digitalSignature", "keyEncipherment"])
  assert_eq(sha1_cert.ext_key_usage, [
    "serverAuth", "clientAuth", "codeSigning", "emailProtection",
  ])
  assert_true(sha1_cert.summary().contains("[WEAK-SIG]"))

  // 2. Synthetic MD5 cert (1.2.840.113549.1.1.4)
  let md5_der = @x509.build_test_x509_cert(
    "ancient-md5.local",
    "Ancient CA",
    "250101000000Z",
    "280101000000Z",
    [],
    sig_oid=b"\x2a\x86\x48\x86\xf7\x0d\x01\x01\x04",
    key_usage_byte=0x06,
  )
  let md5_cert = @x509.parse_x509_der(md5_der, 0, md5_der.length())
  assert_eq(md5_cert.signature_alg, "md5WithRSAEncryption")
  assert_eq(md5_cert.weak_signature, true)
  assert_eq(md5_cert.key_usage, ["keyCertSign", "cRLSign"])

  // 3. Strong SHA-512 RSA cert (1.2.840.113549.1.1.13)
  let sha512_der = @x509.build_test_x509_cert(
    "strong-sha512.moonshark.io",
    "MoonShark Root CA",
    "260101000000Z",
    "300101000000Z",
    ["strong-sha512.moonshark.io"],
    sig_oid=b"\x2a\x86\x48\x86\xf7\x0d\x01\x01\x0d",
    eku_oids=[b"\x2b\x06\x01\x05\x05\x07\x03\x01"],
  )
  let sha512_cert = @x509.parse_x509_der(sha512_der, 0, sha512_der.length())
  assert_eq(sha512_cert.signature_alg, "sha512WithRSAEncryption")
  assert_eq(sha512_cert.weak_signature, false)
  assert_eq(sha512_cert.ext_key_usage, ["serverAuth"])

  // 4. Direct helper checks for ECDSA & weak OID classification
  assert_eq(
    @x509.signature_oid_name("1.2.840.10045.4.3.3"),
    "ecdsa-with-SHA384",
  )
  assert_eq(@x509.is_weak_signature_oid("1.2.840.113549.1.1.5"), true)
  assert_eq(@x509.is_weak_signature_oid("1.2.840.113549.1.1.4"), true)
  assert_eq(@x509.is_weak_signature_oid("1.2.840.113549.1.1.11"), false)
}
