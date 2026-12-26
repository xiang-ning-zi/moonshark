///|
test "RFC 9001 Appendix A.2 official IETF QUIC v1 Client Initial decryption byte-for-byte" {
  // Official RFC 9001 §A.2 exact unprotected CRYPTO frame (241 bytes) + PADDING to 1162 bytes
  let crypto_frame = @bin.from_hex(
    "060040f1010000ed0303ebf8fa56f12939b9584a3896472ec40bb863cfd3e868" +
    "04fe3a47f06a2b69484c00000413011302010000c000000010000e00000b6578" +
    "616d706c652e636f6dff01000100000a00080006001d00170018001000070005" +
    "04616c706e000500050100000000003300260024001d00209370b2c9caa47fba" +
    "baf4559fedba753de171fa71f50f1ce15d43e994ec74d748002b000302030400" +
    "0d0010000e0403050306030203080408050806002d00020101001c0002400100" +
    "3900320408ffffffffffffffff05048000ffff07048000ffff08011001048000" +
    "75300901100f088394c8f03e51570806048000ffff",
  )
  assert_eq(crypto_frame.length(), 245)
  // Extract raw TLS 1.3 handshake message after 4-byte CRYPTO frame header (06 00 40 f1)
  let hs_w = @bin.ByteWriter::new(capacity=241)
  for i = 4; i < crypto_frame.length(); i = i + 1 {
    hs_w.write_byte(crypto_frame[i])
  }
  let dcid = @bin.from_hex("8394c8f03e515708")
  let protected_pkt = @tls.build_encrypted_quic_initial(
    dcid,
    b"",
    2UL,
    hs_w.to_bytes(),
    min_udp_bytes=1200,
  )
  assert_eq(protected_pkt.length(), 1200)
  // Verify exact RFC 9001 Appendix A.2 Header Protection + AES-128-GCM Sample bytes match byte-for-byte!
  let prefix_w = @bin.ByteWriter::new(capacity=38)
  for i = 0; i < 38; i = i + 1 {
    prefix_w.write_byte(protected_pkt[i])
  }
  assert_eq(
    @bin.to_hex(prefix_w.to_bytes()),
    "c000000001088394c8f03e5157080000449e7b9aec34d1b1c98dd7689fb8ec11d242b123dc9b",
  )

  // Now decrypt the 1200-byte encrypted RFC 9001 packet from scratch!
  let parsed = @tls.parse_quic_long_header(
    protected_pkt,
    0,
    protected_pkt.length(),
  )
  assert_eq(parsed.version_name, "QUIC v1")
  assert_eq(parsed.packet_type, "Initial")
  let dec = parsed.decrypted.unwrap()
  assert_eq(dec.direction, "client in")
  assert_eq(dec.packet_number, 2UL)
  assert_eq(dec.crypto_len, 241)
  let inner = dec.inner_tls.unwrap()
  assert_eq(inner.effective_version, "TLS 1.3")
  assert_eq(inner.sni, Some("example.com"))
  assert_eq(inner.alpn, ["alpn"])
  assert_true(inner.ja3_hash is Some(_))
  assert_true(inner.ja4_fingerprint is Some(_))
}

///|
test "RFC 9001 QUIC v1 HTTP/3 Initial round-trip extracts hidden SNI/ALPN/JA4 & rejects tampered ciphertext" {
  let ch = @tls.build_tls_client_hello(
    "h3.moonbitlang.cn",
    ["h3"],
    [0x1301U, 0x1302U, 0x1303U],
    [29U, 23U],
    include_grease=true,
  )
  let dcid = @bin.from_hex("1122334455667788")
  let scid = @bin.from_hex("aabbccdd")
  let wire = @tls.build_encrypted_quic_initial(dcid, scid, 42UL, ch)

  let q = @tls.parse_quic_long_header(wire, 0, wire.length())
  let dec = q.decrypted.unwrap()
  assert_eq(dec.packet_number, 42UL)
  let inner = dec.inner_tls.unwrap()
  assert_eq(inner.sni, Some("h3.moonbitlang.cn"))
  assert_eq(inner.alpn, ["h3"])
  assert_true(inner.ja4_fingerprint.unwrap().has_prefix("t13d0305h3_"))
  assert_true(
    q.summary().contains("[DECRYPTED pn=42] SNI=h3.moonbitlang.cn ALPN=h3"),
  )

  // Flip 1 bit in the encrypted payload -> AES-128-GCM tag MUST reject decryption!
  let bad_w = @bin.ByteWriter::new(capacity=wire.length())
  for i = 0; i < wire.length(); i = i + 1 {
    let b = wire[i].to_int()
    bad_w.write_u8(if i == wire.length() - 1 { b ^ 0x01 } else { b })
  }
  let tampered = bad_w.to_bytes()
  assert_eq(@tls.decrypt_quic_initial(tampered, 0, tampered.length()), None)
}

///|
test "RFC 9369 QUIC v2 & Server Initial ('server in') AES-128-GCM decryption" {
  let ch = @tls.build_tls_client_hello("v2.moonshark.io", ["h3"], [0x1301U], [
    29U,
  ])
  let dcid = @bin.from_hex("deadbeef01020304")
  let scid = @bin.from_hex("cafebabe")
  // QUIC v2 (0x6b3343cf) Client Initial
  let v2_pkt = @tls.build_encrypted_quic_initial(
    dcid,
    scid,
    7UL,
    ch,
    version=0x6b3343cfU,
    dir_label="client in",
  )
  let q2 = @tls.parse_quic_long_header(v2_pkt, 0, v2_pkt.length())
  assert_eq(q2.version_name, "QUIC v2")
  let dec2 = q2.decrypted.unwrap()
  assert_eq(dec2.direction, "client in")
  assert_eq(dec2.packet_number, 7UL)
  assert_eq(dec2.inner_tls.unwrap().sni, Some("v2.moonshark.io"))

  // QUIC v1 Server Initial ('server in' fallback direction)
  let srv_pkt = @tls.build_encrypted_quic_initial(
    dcid,
    scid,
    1UL,
    ch,
    version=0x00000001U,
    dir_label="server in",
  )
  let dec_srv = @tls.decrypt_quic_initial(srv_pkt, 0, srv_pkt.length()).unwrap()
  assert_eq(dec_srv.direction, "server in")
  assert_eq(dec_srv.packet_number, 1UL)
  assert_true(dec_srv.crypto_len > 0)
}
