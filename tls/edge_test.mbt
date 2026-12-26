///|
test "tls: JA4 fingerprint is invariant under cipher reordering and GREASE injection" {
  let ch1 = @tls.build_tls_client_hello(
    "secure.moonbitlang.cn",
    ["h2", "http/1.1"],
    [0x1301U, 0x1302U, 0x1303U, 0xC02FU],
    [29U, 23U],
    include_grease=false,
  )
  let ch2 = @tls.build_tls_client_hello(
    "secure.moonbitlang.cn",
    ["h2", "http/1.1"],
    [0xC02FU, 0x1303U, 0x1302U, 0x1301U],
    [29U, 23U],
    include_grease=true,
  )
  let r1 = @tls.parse_tls_record(ch1, 0, ch1.length())
  let r2 = @tls.parse_tls_record(ch2, 0, ch2.length())
  // JA4 sorts ciphers & ignores GREASE, so both fingerprints MUST match identically!
  assert_eq(r1.ja4_fingerprint, r2.ja4_fingerprint)
  assert_true(r1.ja4_fingerprint.unwrap().has_prefix("t13d04"))
  // JA3 preserves wire order, so JA3 hashes differ when cipher order changes
  assert_true(r1.ja3_hash != r2.ja3_hash)
}

///|
test "tls: ChangeCipherSpec, ApplicationData, and Warning/Fatal Alerts" {
  // ChangeCipherSpec (content_type = 20)
  let ccs = @bin.from_hex("14 0303 0001 01")
  let p_ccs = @tls.parse_tls_record(ccs, 0, ccs.length())
  assert_true(p_ccs.summary().contains("ChangeCipherSpec"))

  // Application Data (content_type = 23)
  let app = @bin.from_hex("17 0303 0004 aabbccdd")
  let p_app = @tls.parse_tls_record(app, 0, app.length())
  assert_true(p_app.summary().contains("Application Data"))

  // Warning close_notify (level=1, desc=0)
  let warn = @tls.build_tls_alert(1, 0)
  let pw = @tls.parse_tls_record(warn, 0, warn.length())
  assert_eq(pw.alert_level, Some("Warning"))
  assert_eq(pw.alert_description, Some("close_notify"))
  assert_true(pw.summary().contains("close_notify"))

  // Fatal handshake_failure (level=2, desc=40) & unknown_ca (48)
  let hf = @tls.parse_tls_record(@tls.build_tls_alert(2, 40), 0, 7)
  assert_eq(hf.alert_level, Some("Fatal"))
  assert_eq(hf.alert_description, Some("handshake_failure"))
  assert_eq(@tls.tls_alert_description_name(42), "bad_certificate")
  assert_eq(@tls.tls_alert_description_name(45), "certificate_expired")
  assert_eq(@tls.tls_alert_description_name(48), "unknown_ca")
  assert_eq(@tls.tls_alert_description_name(70), "protocol_version")
  assert_eq(@tls.tls_alert_description_name(112), "unrecognized_name")
}

///|
test "tls: version names, cipher names, GREASE predicate, and non-TLS rejection" {
  assert_eq(@tls.tls_version_name(0x0300U), "SSL 3.0")
  assert_eq(@tls.tls_version_name(0x0301U), "TLS 1.0")
  assert_eq(@tls.tls_version_name(0x0302U), "TLS 1.1")
  assert_eq(@tls.tls_version_name(0x0303U), "TLS 1.2")
  assert_eq(@tls.tls_version_name(0x0304U), "TLS 1.3")
  assert_true(@tls.is_grease(0x0A0AU))
  assert_true(@tls.is_grease(0xFAFAU))
  assert_eq(@tls.is_grease(0x1301U), false)
  assert_eq(@tls.cipher_suite_name(0x1301U), "TLS_AES_128_GCM_SHA256")
  assert_eq(@tls.cipher_suite_name(0x1302U), "TLS_AES_256_GCM_SHA384")
  assert_eq(@tls.cipher_suite_name(0x1303U), "TLS_CHACHA20_POLY1305_SHA256")

  assert_eq(@tls.looks_like_tls(b"GET / HTTP/1.1", 0, 14), false)
  let mut caught = false
  try {
    let _ = @tls.parse_tls_record(b"GET / HTTP/1.1", 0, 14)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "tls: QUIC v2 and 0-RTT / Handshake / Retry long header variants" {
  // QUIC v2 (0x6b3343cf), Handshake (ptype_bits = 2 -> first byte 0xe0)
  let q2 = @bin.from_hex("e0 6b3343cf 04 aabbccdd 02 1122 00")
  assert_true(@tls.looks_like_quic_long(q2, 0, q2.length()))
  let pq2 = @tls.parse_quic_long_header(q2, 0, q2.length())
  assert_eq(pq2.version_name, "QUIC v2")
  assert_eq(pq2.packet_type, "Handshake")
  assert_eq(pq2.dcid_hex, "aabbccdd")
  assert_eq(pq2.scid_hex, "1122")

  // QUIC v1 0-RTT (ptype_bits = 1 -> first byte 0xd0)
  let q_0rtt = @bin.from_hex("d0 00000001 02 ffee 00")
  let p0 = @tls.parse_quic_long_header(q_0rtt, 0, q_0rtt.length())
  assert_eq(p0.packet_type, "0-RTT")

  // QUIC v1 Retry (ptype_bits = 3 -> first byte 0xf0)
  let q_retry = @bin.from_hex("f0 00000001 02 abcd 02 1234")
  let pr = @tls.parse_quic_long_header(q_retry, 0, q_retry.length())
  assert_eq(pr.packet_type, "Retry")

  // Invalid QUIC version rejected
  let bad = @bin.from_hex("c0 12345678 04 aabbccdd 00")
  assert_eq(@tls.looks_like_quic_long(bad, 0, bad.length()), false)
  let mut caught = false
  try {
    let _ = @tls.parse_quic_long_header(bad, 0, bad.length())
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}
