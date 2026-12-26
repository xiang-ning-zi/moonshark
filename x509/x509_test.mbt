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
