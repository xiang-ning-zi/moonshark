///|
test "RFC 9001 Appendix A.5 official IETF ChaCha20-Poly1305 1-RTT Short Header vector byte-for-byte" {
  // Exact official RFC 9001 Appendix A.5 test vector:
  // secret = 9ac312a7f877468ebe69422748ad00a15443f18203a07d6060f688f30f21632b
  // pn = 654360564 (0x2700bff4, 3-byte encoded), DCID = empty, payload = PING (0x01)
  let secret = @bin.from_hex(
    "9ac312a7f877468ebe69422748ad00a15443f18203a07d6060f688f30f21632b",
  )
  let keys = @tls.derive_quic_keys(secret, cipher_suite=0x1303U)
  assert_eq(
    @bin.to_hex(keys.key),
    "c6d98ff3441c3fe1b2182094f69caa2ed4b716b65488960a7a984979fb23e1c8",
  )
  assert_eq(@bin.to_hex(keys.iv), "e0459b3474bdd0e44a41c144")
  assert_eq(
    @bin.to_hex(keys.hp),
    "25a282b9e82f06f21f488917a4fc8f1b73573685608597d0efcb076b0ab7a7a4",
  )

  // Encrypt PING (0x01) with pn=654360564 (3-byte PN) & empty DCID -> must match RFC 9001 A.5 byte-for-byte!
  let expected_wire = @bin.from_hex(
    "4cfe4189655e5cd55c41f69080575d7999c25a5bfb",
  )
  let wire = @tls.encrypt_quic_1rtt_for_test(
    b"",
    654360564UL,
    secret,
    b"\x01",
    cipher_suite=0x1303U,
    pn_len=3,
  )
  assert_eq(wire, expected_wire)

  // Decrypt the official IETF RFC 9001 Appendix A.5 packet with auto-detected ChaCha20-Poly1305!
  let dec = @tls.decrypt_quic_1rtt(
    expected_wire,
    0,
    expected_wire.length(),
    0,
    secret,
    largest_pn=Some(654360563UL),
  ).unwrap()
  assert_eq(dec.packet_type, "1-RTT")
  assert_eq(dec.packet_number, 654360564UL)
  assert_eq(dec.cipher_name, "TLS_CHACHA20_POLY1305_SHA256")
  assert_eq(dec.key_phase, false)
  assert_eq(dec.spin_bit, false)
  assert_eq(dec.plaintext, b"\x01")
  assert_eq(dec.frames, [@tls.QuicFrame::Ping])
}

///|
test "QUIC 1-RTT Short Header round-trip across ALL 3 cipher suites (AES-128-GCM, AES-256-GCM-SHA384, ChaCha20-Poly1305)" {
  let dcid = @bin.from_hex("8394c8f03e515708")
  let sec32 = @bin.from_hex(
    "00112233445566778899aabbccddeeff0123456789abcdef0123456789abcdef",
  )
  let sec48 = @bin.from_hex(
    "0102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f30",
  )
  let stream_frame = @tls.build_quic_stream_frame(
    0UL, 0UL, true, b"GET /h3 HTTP/3",
  )

  // 1) AES-128-GCM (0x1301) + QUIC v1 + spin_bit=true + key_phase=true
  let p128 = @tls.encrypt_quic_1rtt_for_test(
    dcid,
    17UL,
    sec32,
    stream_frame,
    cipher_suite=0x1301U,
    key_phase=true,
    spin_bit=true,
    pn_len=2,
  )
  assert_true(@tls.looks_like_quic_short(p128, 0, p128.length(), dcid_len=8))
  let d128 = @tls.decrypt_quic_1rtt(p128, 0, p128.length(), 8, sec32).unwrap()
  assert_eq(d128.cipher_name, "TLS_AES_128_GCM_SHA256")
  assert_eq(d128.packet_number, 17UL)
  assert_eq(d128.key_phase, true)
  assert_eq(d128.spin_bit, true)
  assert_eq(d128.dcid_hex, "8394c8f03e515708")
  assert_eq(d128.stream_frames(), [(0UL, 0UL, true, b"GET /h3 HTTP/3")])
  assert_true(d128.summary().contains("STREAM(id=0, off=0, len=14, FIN)"))

  // 2) AES-256-GCM-SHA384 (0x1302, 48-byte secret) + QUIC v2 labels (RFC 9369)
  let p256 = @tls.encrypt_quic_1rtt_for_test(
    dcid,
    999UL,
    sec48,
    stream_frame,
    cipher_suite=0x1302U,
    is_v2=true,
    pn_len=4,
  )
  let d256 = @tls.decrypt_quic_1rtt(
    p256,
    0,
    p256.length(),
    8,
    sec48,
    is_v2=true,
  ).unwrap()
  assert_eq(d256.cipher_name, "TLS_AES_256_GCM_SHA384")
  assert_eq(d256.version, 0x6b3343cfU)
  assert_eq(d256.packet_number, 999UL)
  assert_eq(d256.stream_frames(), [(0UL, 0UL, true, b"GET /h3 HTTP/3")])
  // v1 keys must NOT decrypt a v2 packet!
  assert_eq(@tls.decrypt_quic_1rtt(p256, 0, p256.length(), 8, sec48), None)

  // 3) ChaCha20-Poly1305 (0x1303, 32-byte secret auto-detected fallback)
  let pcc = @tls.encrypt_quic_1rtt_for_test(
    dcid,
    42UL,
    sec32,
    stream_frame,
    cipher_suite=0x1303U,
    pn_len=1,
  )
  let dcc = @tls.decrypt_quic_1rtt(pcc, 0, pcc.length(), 8, sec32).unwrap()
  assert_eq(dcc.cipher_name, "TLS_CHACHA20_POLY1305_SHA256")
  assert_eq(dcc.packet_number, 42UL)
  assert_eq(dcc.stream_frames(), [(0UL, 0UL, true, b"GET /h3 HTTP/3")])

  // 4) Tampered tag / ciphertext MUST be rejected on all 3 suites
  for pkt in [p128, p256, pcc] {
    let tampered = Bytes::makei(pkt.length(), fn(i) {
      if i == pkt.length() - 1 {
        (pkt[i].to_int() ^ 0x01).to_byte()
      } else {
        pkt[i]
      }
    })
    assert_eq(
      @tls.decrypt_quic_1rtt(tampered, 0, tampered.length(), 8, sec32),
      None,
    )
    assert_eq(
      @tls.decrypt_quic_1rtt(
        tampered,
        0,
        tampered.length(),
        8,
        sec48,
        is_v2=true,
      ),
      None,
    )
  }
}

///|
test "QUIC Handshake Long Header (v1 & v2) decryption + SSLKEYLOGFILE lookup" {
  let dcid = @bin.from_hex("1122334455667788")
  let scid = @bin.from_hex("aabbccdd")
  let crand = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  let chs_hex = "1111111111111111111111111111111111111111111111111111111111111111"
  let shs_hex = "222222222222222222222222222222222222222222222222222222222222222233333333333333333333333333333333"
  let c1rtt_hex = "4444444444444444444444444444444444444444444444444444444444444444"
  let s1rtt_hex = "5555555555555555555555555555555555555555555555555555555555555555"
  let kl = @tls.parse_sslkeylog(
    "CLIENT_HANDSHAKE_TRAFFIC_SECRET \{crand} \{chs_hex}\n" +
    "SERVER_HANDSHAKE_TRAFFIC_SECRET \{crand} \{shs_hex}\n" +
    "CLIENT_TRAFFIC_SECRET_0 \{crand} \{c1rtt_hex}\n" +
    "SERVER_TRAFFIC_SECRET_0 \{crand} \{s1rtt_hex}\n",
  )

  // Client Handshake (v1, ChaCha20-Poly1305) carrying CRYPTO Finished message
  let crypto_bytes = @tls.build_quic_crypto_frame(
    0UL, b"\x14\x00\x00\x04\xde\xad\xbe\xef",
  )
  let hs_c = @tls.encrypt_quic_handshake_for_test(
    dcid,
    scid,
    5UL,
    @bin.from_hex(chs_hex),
    crypto_bytes,
    cipher_suite=0x1303U,
    version=0x00000001U,
  )
  let (dir_c, dec_c) = @tls.decrypt_quic_handshake_with_keylog(
    hs_c,
    0,
    hs_c.length(),
    kl,
    client_random_hex=crand,
  ).unwrap()
  assert_eq(dir_c, "client hs")
  assert_eq(dec_c.packet_type, "Handshake")
  assert_eq(dec_c.packet_number, 5UL)
  assert_eq(dec_c.cipher_name, "TLS_CHACHA20_POLY1305_SHA256")
  assert_eq(dec_c.crypto_data(), b"\x14\x00\x00\x04\xde\xad\xbe\xef")

  // Server Handshake (QUIC v2, AES-256-GCM-SHA384)
  let hs_s = @tls.encrypt_quic_handshake_for_test(
    dcid,
    scid,
    2UL,
    @bin.from_hex(shs_hex),
    crypto_bytes,
    cipher_suite=0x1302U,
    version=0x6b3343cfU,
  )
  let (dir_s, dec_s) = @tls.decrypt_quic_handshake_with_keylog(
    hs_s,
    0,
    hs_s.length(),
    kl,
  ).unwrap()
  assert_eq(dir_s, "server hs")
  assert_eq(dec_s.version, 0x6b3343cfU)
  assert_eq(dec_s.cipher_name, "TLS_AES_256_GCM_SHA384")
  assert_eq(dec_s.packet_bytes, hs_s.length())

  // 1-RTT keylog lookup (server direction)
  let sf = @tls.build_quic_stream_frame(4UL, 10UL, false, b"h3-response")
  let p_1rtt = @tls.encrypt_quic_1rtt_for_test(
    dcid,
    100UL,
    @bin.from_hex(s1rtt_hex),
    sf,
    cipher_suite=0x1301U,
  )
  let (dir_1, dec_1) = @tls.decrypt_quic_1rtt_with_keylog(
    p_1rtt,
    0,
    p_1rtt.length(),
    8,
    kl,
    client_random_hex=crand,
  ).unwrap()
  assert_eq(dir_1, "server 1rtt")
  assert_eq(dec_1.packet_number, 100UL)
  assert_eq(dec_1.stream_frames(), [(4UL, 10UL, false, b"h3-response")])
}

///|
test "RFC 9000 Frame Parser decodes ALL required frame types & packet number wrap-around" {
  let w = @bin.ByteWriter::new(capacity=128)
  // 1) PADDING (3 bytes)
  w.write_zeros(3)
  // 2) PING (0x01)
  w.write_u8(0x01)
  // 3) ACK_ECN (0x03): largest=10, delay=2, range_cnt=1, first=1, gap=0, len=2, ect0=5, ect1=0, ce=1
  w.write_u8(0x03)
  w.write_u8(10)
  w.write_u8(2)
  w.write_u8(1)
  w.write_u8(1)
  w.write_u8(0)
  w.write_u8(2)
  w.write_u8(5)
  w.write_u8(0)
  w.write_u8(1)
  // 4) CRYPTO (0x06): off=0, len=4, "TLS!"
  w.write_bytes(@tls.build_quic_crypto_frame(0UL, b"TLS!"))
  // 5) NEW_TOKEN (0x07): len=3, 0xaa 0xbb 0xcc
  w.write_u8(0x07)
  w.write_u8(3)
  w.write_bytes(b"\xaa\xbb\xcc")
  // 6) STREAM (0x0f: OFF+LEN+FIN): stream_id=4, offset=8, fin=true, data="hello"
  w.write_bytes(@tls.build_quic_stream_frame(4UL, 8UL, true, b"hello"))
  // 7) MAX_DATA (0x10): limit = 16384 (varint 4-byte 0x80004000)
  w.write_u8(0x10)
  w.write_u32_be(0x80004000U)
  // 8) HANDSHAKE_DONE (0x1e)
  w.write_u8(0x1e)
  // 9) CONNECTION_CLOSE transport (0x1c): err=0x0a, frame_type=0x06, reason="bad"
  w.write_u8(0x1c)
  w.write_u8(0x0a)
  w.write_u8(0x06)
  w.write_u8(3)
  w.write_ascii("bad")
  // 10) CONNECTION_CLOSE app (0x1d): err=0x0100 (varint 0x4100), reason="h3_no_error"
  w.write_u8(0x1d)
  w.write_u16_be(0x4100U)
  w.write_u8(11)
  w.write_ascii("h3_no_error")

  let frames = @tls.parse_quic_frames(w.to_bytes())
  assert_eq(frames.length(), 10)
  assert_eq(frames[0], @tls.QuicFrame::Padding(3))
  assert_eq(frames[1], @tls.QuicFrame::Ping)
  assert_eq(
    frames[2],
    @tls.QuicFrame::Ack(
      largest_acked=10UL,
      ack_delay=2UL,
      first_ack_range=1UL,
      range_count=1UL,
      has_ecn=true,
    ),
  )
  assert_eq(frames[3], @tls.QuicFrame::Crypto(offset=0UL, data=b"TLS!"))
  assert_eq(frames[4], @tls.QuicFrame::NewToken(b"\xaa\xbb\xcc"))
  assert_eq(
    frames[5],
    @tls.QuicFrame::Stream(stream_id=4UL, offset=8UL, fin=true, data=b"hello"),
  )
  assert_eq(frames[6], @tls.QuicFrame::MaxData(16384UL))
  assert_eq(frames[7], @tls.QuicFrame::HandshakeDone)
  assert_eq(
    frames[8],
    @tls.QuicFrame::ConnectionClose(
      is_app=false,
      error_code=10UL,
      frame_type=Some(6UL),
      reason="bad",
    ),
  )
  assert_eq(
    frames[9],
    @tls.QuicFrame::ConnectionClose(
      is_app=true,
      error_code=256UL,
      frame_type=None,
      reason="h3_no_error",
    ),
  )

  // STREAM frame without LEN bit consumes remaining bytes to end of packet
  let tail_stream = @tls.build_quic_stream_frame(
    0UL,
    0UL,
    false,
    b"tail-data",
    include_length=false,
  )
  assert_eq(@tls.parse_quic_frames(tail_stream), [
    @tls.QuicFrame::Stream(
      stream_id=0UL,
      offset=0UL,
      fin=false,
      data=b"tail-data",
    ),
  ])

  // RFC 9000 Appendix A.3 packet number wrap-around
  assert_eq(@tls.decode_quic_packet_number(254UL, 1UL, 8), 257UL)
  assert_eq(@tls.decode_quic_packet_number(257UL, 254UL, 8), 254UL)
}

///|
test "QUIC full decryptor & RFC 9000 frame parser adversarial/edge-case & summary coverage" {
  // Invalid short headers, bad dcid_len, bad secret len, non-handshake long headers -> None cleanly
  assert_eq(@tls.looks_like_quic_short(b"\xc0\x00\x00\x00\x01", 0, 5), false)
  assert_eq(@tls.looks_like_quic_short(b"\x00\x00\x00\x00\x01", 0, 5), false)
  assert_eq(
    @tls.decrypt_quic_1rtt(Bytes::make(32, b'\x40'), 0, 32, 8, b"\x01\x02"),
    None,
  )
  assert_eq(
    @tls.decrypt_quic_handshake(
      Bytes::make(32, b'\xc0'),
      0,
      32,
      Bytes::make(32, b'\xaa'),
    ),
    None,
  )
  assert_eq(
    @tls.decrypt_quic_handshake_with_keylog(
      Bytes::make(32, b'\xe0'),
      0,
      32,
      @tls.TlsKeyLog::empty(),
    ),
    None,
  )
  assert_eq(
    @tls.decrypt_quic_1rtt_with_keylog(
      Bytes::make(32, b'\x40'),
      0,
      32,
      8,
      @tls.TlsKeyLog::empty(),
    ),
    None,
  )

  // Summary formatting for every QuicFrame variant
  assert_eq(@tls.QuicFrame::Padding(4).summary(), "PADDING(4B)")
  assert_eq(@tls.QuicFrame::Ping.summary(), "PING")
  assert_true(
    @tls.QuicFrame::Ack(
      largest_acked=9UL,
      ack_delay=1UL,
      first_ack_range=0UL,
      range_count=0UL,
      has_ecn=false,
    )
    .summary()
    .contains("ACK(largest=9)"),
  )
  assert_true(
    @tls.QuicFrame::Crypto(offset=0UL, data=b"abc")
    .summary()
    .contains("CRYPTO(off=0, len=3)"),
  )
  assert_eq(@tls.QuicFrame::NewToken(b"tok").summary(), "NEW_TOKEN(3B)")
  assert_eq(@tls.QuicFrame::MaxData(1024UL).summary(), "MAX_DATA(1024)")
  assert_eq(@tls.QuicFrame::HandshakeDone.summary(), "HANDSHAKE_DONE")
  assert_true(
    @tls.QuicFrame::ConnectionClose(
      is_app=true,
      error_code=256UL,
      frame_type=None,
      reason="bye",
    )
    .summary()
    .contains("CONNECTION_CLOSE(APP"),
  )

  // Common neighbor transport frames (RESET_STREAM, STOP_SENDING, PATH_CHALLENGE, NEW_CONNECTION_ID) + deterministic fuzzer
  let w = @bin.ByteWriter::new(capacity=64)
  w.write_u8(0x04) // RESET_STREAM: id=4, err=1, final=10
  w.write_u8(4)
  w.write_u8(1)
  w.write_u8(10)
  w.write_u8(0x05) // STOP_SENDING: id=4, err=2
  w.write_u8(4)
  w.write_u8(2)
  w.write_u8(0x1a) // PATH_CHALLENGE (8B)
  w.write_bytes(b"12345678")
  w.write_u8(0x1e) // HANDSHAKE_DONE after skipped control frames
  let parsed = @tls.parse_quic_frames(w.to_bytes())
  assert_eq(parsed.length(), 4)
  assert_eq(parsed[2].summary(), "FRAME(0x1a, 8B)")
  assert_eq(parsed[3], @tls.QuicFrame::HandshakeDone)

  // Deterministic 40-iteration fuzzer over parse_quic_frames never panics
  let mut st : UInt32 = 0x12345678U
  for _i = 0; _i < 40; _i = _i + 1 {
    st = st * 1664525U + 1013904223U
    let n = (st % 48U).reinterpret_as_int()
    let fw = @bin.ByteWriter::new(capacity=n)
    for _k = 0; _k < n; _k = _k + 1 {
      st = st * 1664525U + 1013904223U
      fw.write_u8((st & 0xFFU).reinterpret_as_int())
    }
    let _ = @tls.parse_quic_frames(fw.to_bytes())
  }
}
