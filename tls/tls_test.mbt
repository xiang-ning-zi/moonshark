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
