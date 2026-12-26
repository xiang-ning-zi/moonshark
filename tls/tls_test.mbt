///|
test "TLS 1.3 ClientHello SNI, ALPN, and GREASE-filtered JA3 fingerprint" {
  let ciphers = [0x1301U, 0x1302U, 0xC02FU]
  let groups = [29U, 23U, 24U] // x25519, secp256r1, secp384r1
  let ch_plain = @tls.build_tls_client_hello(
    "api.moonshark.dev",
    ["h2", "http/1.1"],
    ciphers,
    groups,
    include_grease=false,
  )
  let ch_grease = @tls.build_tls_client_hello(
    "api.moonshark.dev",
    ["h2", "http/1.1"],
    ciphers,
    groups,
    include_grease=true,
  )
  let r1 = @tls.parse_tls_record(ch_plain, 0, ch_plain.length())
  let r2 = @tls.parse_tls_record(ch_grease, 0, ch_grease.length())

  assert_eq(r1.effective_version, "TLS 1.3")
  assert_eq(r1.sni, Some("api.moonshark.dev"))
  assert_eq(r1.alpn, ["h2", "http/1.1"])
  assert_eq(r1.ja3_string, Some("771,4865-4866-49199,0-10-11-16-43,29-23-24,0"))
  // GREASE values must be stripped so JA3 string & hash match identically!
  assert_eq(r1.ja3_string, r2.ja3_string)
  assert_eq(r1.ja3_hash, r2.ja3_hash)
  assert_eq(
    r1.ja3_hash,
    Some(@bin.md5_ascii_hex("771,4865-4866-49199,0-10-11-16-43,29-23-24,0")),
  )
}

///|
test "RFC 9000 QUIC v1 Initial long header parsing" {
  // Long header Initial (0xC0), Version 1 (0x00000001), DCID len 4 (aabbccdd), SCID len 2 (1122), token len 0
  let quic = @bin.from_hex("c3 00000001 04 aabbccdd 02 1122 00 4010")
  assert_true(@tls.looks_like_quic_long(quic, 0, quic.length()))
  let q = @tls.parse_quic_long_header(quic, 0, quic.length())
  assert_eq(q.version_name, "QUIC v1")
  assert_eq(q.packet_type, "Initial")
  assert_eq(q.dcid_hex, "aabbccdd")
  assert_eq(q.scid_hex, "1122")
  assert_eq(q.token_len, 0)
}

///|
test "TLS JA4 fingerprint and Fatal Alert decoding" {
  let ch = @tls.build_tls_client_hello(
    "api.moonshark.dev",
    ["h2", "http/1.1"],
    [0x1301U, 0x1302U, 0xC02FU],
    [29U, 23U],
    include_grease=true,
  )
  let r = @tls.parse_tls_record(ch, 0, ch.length())
  let ja4 = r.ja4_fingerprint.unwrap()
  assert_true(ja4.has_prefix("t13d0305h2_"))
  assert_eq(ja4.length(), 36)

  let alert_b = @tls.build_tls_alert(2, 45) // Fatal: certificate_expired
  let al = @tls.parse_tls_record(alert_b, 0, alert_b.length())
  assert_eq(al.alert_level, Some("Fatal"))
  assert_eq(al.alert_description, Some("certificate_expired"))
  assert_true(al.summary().contains("certificate_expired"))
}

///|
test "TLS Certificate handshake message dissects X.509 v3 certificate chain" {
  let leaf = @x509.build_test_x509_cert(
    "pay.moonshark.io",
    "MoonShark Root CA",
    "250101000000Z",
    "271231235959Z",
    ["pay.moonshark.io", "*.moonshark.io"],
  )
  let root = @x509.build_test_x509_cert(
    "MoonShark Root CA",
    "MoonShark Root CA",
    "200101000000Z",
    "351231235959Z",
    [],
  )
  let rec_bytes = @tls.build_tls_certificate([leaf, root])
  let rec = @tls.parse_tls_record(rec_bytes, 0, rec_bytes.length())
  assert_eq(rec.handshake_type, Some(11))
  assert_eq(rec.certs.length(), 2)
  assert_eq(rec.certs[0].subject_cn, Some("pay.moonshark.io"))
  assert_eq(rec.certs[0].issuer_cn, Some("MoonShark Root CA"))
  assert_eq(rec.certs[0].san_dns_names, ["pay.moonshark.io", "*.moonshark.io"])
  assert_eq(rec.certs[0].is_self_signed, false)
  assert_eq(rec.certs[1].is_self_signed, true)
  assert_true(rec.summary().contains("pay.moonshark.io"))
  assert_true(rec.summary().contains("+1 chain"))
}

///|
test "TLS coalesced multi-record segment (ServerHello + Certificate) & weak cipher audit" {
  // Build ServerHello with weak RC4 cipher (0x0005) coalesced back-to-back with Certificate record
  let sh_body = @bin.ByteWriter::new(capacity=48)
  sh_body.write_u16_be(0x0303U) // TLS 1.2
  sh_body.write_zeros(32) // random
  sh_body.write_u8(0) // session_id
  sh_body.write_u16_be(0x0005U) // TLS_RSA_WITH_RC4_128_SHA (weak!)
  sh_body.write_u8(0) // compression
  let sh_b = sh_body.to_bytes()
  let sh_rec = @bin.ByteWriter::new(capacity=9 + sh_b.length())
  sh_rec.write_u8(22)
  sh_rec.write_u16_be(0x0303U)
  sh_rec.write_u16_be((4 + sh_b.length()).reinterpret_as_uint())
  sh_rec.write_u8(2) // ServerHello
  sh_rec.write_u24_be(sh_b.length().reinterpret_as_uint())
  sh_rec.write_bytes(sh_b)

  let leaf = @x509.build_test_x509_cert(
    "legacy.corp.local",
    "Corp Root CA",
    "250101000000Z",
    "270101000000Z",
    ["legacy.corp.local"],
  )
  let cert_rec = @tls.build_tls_certificate([leaf])

  // Concatenate both TLS records into one coalesced TCP segment!
  let combined = @bin.ByteWriter::new(
    capacity=sh_rec.to_bytes().length() + cert_rec.length(),
  )
  combined.write_bytes(sh_rec.to_bytes())
  combined.write_bytes(cert_rec)
  let wire = combined.to_bytes()

  let parsed = @tls.parse_tls_record(wire, 0, wire.length())
  assert_eq(parsed.record_count, 2)
  assert_eq(parsed.handshake_type, Some(2))
  assert_eq(parsed.selected_cipher, Some(0x0005U))
  assert_eq(parsed.is_weak_tls, true)
  assert_eq(parsed.certs.length(), 1)
  assert_eq(parsed.certs[0].subject_cn, Some("legacy.corp.local"))
  assert_true(parsed.summary().contains("Certificate(legacy.corp.local)"))
}

///|
test "TLS cipher suite names, alert descriptions, version names & weak cipher audit tables" {
  assert_eq(@tls.tls_version_name(0x0300U), "SSL 3.0")
  assert_eq(@tls.tls_version_name(0x0301U), "TLS 1.0")
  assert_eq(@tls.tls_version_name(0x0302U), "TLS 1.1")
  assert_eq(@tls.tls_version_name(0x0303U), "TLS 1.2")
  assert_eq(@tls.tls_version_name(0x0304U), "TLS 1.3")
  assert_true(@tls.tls_version_name(0x9999U).contains("0x"))

  for
    cs in [
      0x1301U, 0x1302U, 0x1303U, 0xC02FU, 0xC030U, 0xCCA8U, 0x002FU, 0x0035U, 0x0004U,
      0x0005U, 0x000AU, 0x9999U,
    ] {
    assert_true(@tls.cipher_suite_name(cs).length() > 0)
  }
  assert_true(@tls.is_weak_cipher(0x0004U))
  assert_true(@tls.is_weak_cipher(0x0005U))
  assert_true(@tls.is_weak_cipher(0x000AU))
  assert_eq(@tls.is_weak_cipher(0x1303U), false)

  for
    code in [
      0, 10, 20, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 70, 71, 80, 90, 112,
      250,
    ] {
    assert_true(@tls.tls_alert_description_name(code).length() > 0)
  }
  // QUIC long header packet types (0-RTT, Handshake, Retry)
  for
    hdr_hex in [
      "d3 00000001 04 aabbccdd 02 1122 00 4010", "e3 00000001 04 aabbccdd 02 1122 00 4010",
      "f3 00000001 04 aabbccdd 02 1122 00 4010",
    ] {
    let q = @tls.parse_quic_long_header(@bin.from_hex(hdr_hex), 0, 15)
    assert_true(q.summary().contains("QUIC"))
  }
}
