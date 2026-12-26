///|
fn make_tcp_frame(
  idx : Int32,
  ts_sec : UInt64,
  ts_nsec : UInt32,
  src_ip_s : String,
  dst_ip_s : String,
  sport : UInt32,
  dport : UInt32,
  seq : UInt32,
  ack : UInt32,
  flags : UInt32,
  win : UInt32,
  payload : Bytes,
) -> @packet.DissectedPacket raise @bin.ParseError {
  let smac = @bin.from_hex("001122334455")
  let dmac = @bin.from_hex("aabbccddeeff")
  let sip = @bin.parse_ipv4(src_ip_s).unwrap()
  let dip = @bin.parse_ipv4(dst_ip_s).unwrap()
  let tcp = @l4.build_tcp_segment(
    sip, dip, sport, dport, seq, ack, flags, win, payload,
  )
  let ip = @l3.build_ipv4_packet(sip, dip, 6, tcp)
  let eth = @l2.build_ethernet_frame(dmac, smac, 0x0800U, ip)
  let raw = @pcap.make_raw_packet(idx, ts_sec, ts_nsec, eth)
  @packet.dissect_packet(raw, base_ts_us=1735100000_000000UL)
}

///|
test "TCP flow reassembly detects RTT, retransmission, zero-window, and RST" {
  let w_body = @bin.ByteWriter::new()
  w_body.write_ascii("GET /health HTTP/1.1\r\nHost: svc.local\r\n\r\n")
  let req = w_body.to_bytes()

  let pkts = [
    // SYN at t=0ms
    make_tcp_frame(
      1, 1735100000UL, 0U, "10.0.0.1", "10.0.0.2", 50000U, 80U, 1000U, 0U, 0x0002U,
      65535U, b"",
    ),
    // SYN-ACK at t=240ms (slow handshake!)
    make_tcp_frame(
      2, 1735100000UL, 240_000_000U, "10.0.0.2", "10.0.0.1", 80U, 50000U, 5000U,
      1001U, 0x0012U, 65535U, b"",
    ),
    // ACK
    make_tcp_frame(
      3, 1735100000UL, 245_000_000U, "10.0.0.1", "10.0.0.2", 50000U, 80U, 1001U,
      5001U, 0x0010U, 65535U, b"",
    ),
    // HTTP Request
    make_tcp_frame(
      4, 1735100000UL, 250_000_000U, "10.0.0.1", "10.0.0.2", 50000U, 80U, 1001U,
      5001U, 0x0018U, 65535U, req,
    ),
    // Retransmission of exact same seq=1001
    make_tcp_frame(
      5, 1735100000UL, 450_000_000U, "10.0.0.1", "10.0.0.2", 50000U, 80U, 1001U,
      5001U, 0x0018U, 65535U, req,
    ),
    // Receiver advertises Zero Window
    make_tcp_frame(
      6, 1735100000UL, 460_000_000U, "10.0.0.2", "10.0.0.1", 80U, 50000U, 5001U,
      1042U, 0x0010U, 0U, b"",
    ),
    // Abrupt RST
    make_tcp_frame(
      7, 1735100000UL, 500_000_000U, "10.0.0.2", "10.0.0.1", 80U, 50000U, 5001U,
      1042U, 0x0004U, 0U, b"",
    ),
  ]

  let analysis = @flow.analyze_flows(pkts)
  assert_eq(analysis.flows.length(), 1)
  let f = analysis.flows[0]
  assert_eq(f.state, "RESET")
  assert_eq(f.retransmissions, 1)
  assert_eq(f.zero_windows, 1)
  assert_eq(f.rst_count, 1)
  assert_eq(f.http_host, Some("svc.local"))
  assert_true(f.client_stream_preview.contains("GET /health HTTP/1.1"))
  assert_eq(f.handshake_rtt_ms, Some(240.0))
  assert_true(pkts[4].is_retransmission)
  assert_true(pkts[5].is_zero_window)
  assert_true(analysis.diagnostics.length() >= 4)
}

///|
test "Flow-level stateful cross-packet RFC 7541 HPACK Dynamic Table resolution" {
  // Packet 1 carries RFC 7541 §C.4.1 (inserts ":authority: www.example.com" at dynamic index 62)
  let h1 = @bin.from_hex("8286 8441 8cf1 e3c2 e5f2 3a6b a0ab 90f4 ff")
  let f1 = @http.build_http2_frame(1, 0x05, 1U, h1)
  // Packet 2 carries RFC 7541 §C.4.2 (references dynamic index 62 via 0xbe + adds cache-control: no-cache)
  let h2 = @bin.from_hex("8286 84be 5886 a8eb 1064 9cbf")
  let f2 = @http.build_http2_frame(1, 0x05, 3U, h2)

  let p1 = make_tcp_frame(
    1, 1735100000UL, 0U, "10.0.5.1", "10.0.5.2", 52000U, 8080U, 1000U, 2000U, 0x0018U,
    65535U, f1,
  )
  let p2 = make_tcp_frame(
    2,
    1735100000UL,
    5_000_000U,
    "10.0.5.1",
    "10.0.5.2",
    52000U,
    8080U,
    1000U + f1.length().reinterpret_as_uint(),
    2000U,
    0x0018U,
    65535U,
    f2,
  )
  // Before flow analysis, packet 2 cannot resolve dynamic index 62 statelessly
  assert_eq(p2.http2.unwrap().headers.length(), 0)

  // After stateful flow analysis, per-direction HpackDecoder resolves ALL 5 headers on packet 2!
  let _ = @flow.analyze_flows([p1, p2])
  assert_eq(p2.http2.unwrap().headers, [
    (":method", "GET"),
    (":scheme", "http"),
    (":path", "/"),
    (":authority", "www.example.com"),
    ("cache-control", "no-cache"),
  ])
  assert_true(p2.info.contains("GET /"))
}

///|
test "Flow detector #23 catches deprecated TLS weak cipher & computes multi-flow RTT percentiles" {
  // Build TLS 1.2 ServerHello negotiating broken RC4 (0x0005)
  let sh = @bin.ByteWriter::new(capacity=64)
  sh.write_u8(22)
  sh.write_u16_be(0x0303U)
  sh.write_u16_be(42U)
  sh.write_u8(2) // ServerHello
  sh.write_u24_be(38U)
  sh.write_u16_be(0x0303U)
  sh.write_zeros(32)
  sh.write_u8(0)
  sh.write_u16_be(0x0005U) // RC4_128_SHA
  sh.write_u8(0)
  let weak_sh = sh.to_bytes()

  // Flow 1 (RTT=10ms) + Flow 2 (RTT=50ms) + Weak ServerHello
  let pkts = [
    make_tcp_frame(
      1, 1735100000UL, 0U, "10.1.0.1", "10.1.0.2", 50001U, 443U, 100U, 0U, 0x0002U,
      65535U, b"",
    ),
    make_tcp_frame(
      2, 1735100000UL, 10_000_000U, "10.1.0.2", "10.1.0.1", 443U, 50001U, 200U, 101U,
      0x0012U, 65535U, b"",
    ),
    make_tcp_frame(
      3, 1735100000UL, 20_000_000U, "10.1.0.1", "10.1.0.3", 50002U, 443U, 300U, 0U,
      0x0002U, 65535U, b"",
    ),
    make_tcp_frame(
      4, 1735100000UL, 70_000_000U, "10.1.0.3", "10.1.0.1", 443U, 50002U, 400U, 301U,
      0x0012U, 65535U, b"",
    ),
    make_tcp_frame(
      5, 1735100000UL, 75_000_000U, "10.1.0.3", "10.1.0.1", 443U, 50002U, 401U, 301U,
      0x0018U, 65535U, weak_sh,
    ),
  ]
  let res = @flow.analyze_flows(pkts)
  let mut has_weak = false
  for d in res.diagnostics {
    if d.title.contains("Deprecated TLS") {
      has_weak = true
    }
  }
  assert_true(has_weak)
  assert_eq(res.stats.rtt_min_ms, Some(10.0))
  assert_eq(res.stats.rtt_max_ms, Some(50.0))
  assert_true(res.stats.top_talkers.length() >= 3)
  assert_eq(res.stats.top_ports[0].port, 443U)
}

///|
test "Flow reassembles multi-segment MTU-split TLS Certificate chain across TCP segments" {
  let cert = @x509.build_test_x509_cert(
    "split-mtu.moonshark.io",
    "split-mtu.moonshark.io",
    "220101000000Z",
    "240101000000Z",
    ["split-mtu.moonshark.io"],
  )
  let full_rec = @tls.build_tls_certificate([cert])
  let split_at = full_rec.length() / 2
  let seg1_w = @bin.ByteWriter::new(capacity=split_at)
  for i = 0; i < split_at; i = i + 1 {
    seg1_w.write_byte(full_rec[i])
  }
  let seg2_w = @bin.ByteWriter::new(capacity=full_rec.length() - split_at)
  for i = split_at; i < full_rec.length(); i = i + 1 {
    seg2_w.write_byte(full_rec[i])
  }
  let p1 = make_tcp_frame(
    1,
    1735100000UL,
    0U,
    "10.2.0.2",
    "10.2.0.1",
    443U,
    51234U,
    1000U,
    2000U,
    0x0018U,
    65535U,
    seg1_w.to_bytes(),
  )
  let p2 = make_tcp_frame(
    2,
    1735100000UL,
    1_000_000U,
    "10.2.0.2",
    "10.2.0.1",
    443U,
    51234U,
    1000U + split_at.reinterpret_as_uint(),
    2000U,
    0x0018U,
    65535U,
    seg2_w.to_bytes(),
  )
  // Single segment #1 cannot decode truncated X.509 cert before TCP reassembly
  assert_eq(p1.tls.unwrap().certs.length(), 0)

  // After flow reassembly across TCP segments #1 + #2, full X.509 cert & PKI audit succeed!
  let res = @flow.analyze_flows([p1, p2])
  assert_eq(p1.tls.unwrap().certs.length(), 1)
  assert_eq(p1.tls.unwrap().certs[0].subject_cn, Some("split-mtu.moonshark.io"))
  assert_true(p1.info.contains("[TCP Reassembled]"))
  let mut has_pki = false
  for d in res.diagnostics {
    if d.category == "PKI / X.509" {
      has_pki = true
    }
  }
  assert_true(has_pki)
}

///|
test "Flow RFC 8446 SSLKEYLOGFILE decrypts TLS 1.3 HTTPS into plaintext HTTP + Copy as cURL + diagnostics" {
  let crand = "1112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f30"
  let csec = "a1a2a3a4a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebfc0"
  let ssec = "b1b2b3b4b5b6b7b8b9babbbcbdbebfc0c1c2c3c4c5c6c7c8c9cacbcccdcecfd0"
  let kl = @tls.parse_sslkeylog(
    "CLIENT_TRAFFIC_SECRET_0 \{crand} \{csec}\nSERVER_TRAFFIC_SECRET_0 \{crand} \{ssec}\n",
  )

  let ch = @tls.build_tls_client_hello(
    "secure.moonshark.io",
    ["http/1.1"],
    [0x1301U],
    [29U],
    client_random=Some(@bin.from_hex(crand)),
  )
  let enc_req = @tls.encrypt_tls13_record(
    @bin.from_hex(csec),
    0UL,
    23,
    b"POST /v1/orders HTTP/1.1\r\nHost: secure.moonshark.io\r\nAuthorization: Bearer sk_test_999\r\nContent-Type: application/json\r\n\r\n{\"id\":42}",
  )
  let enc_resp = @tls.encrypt_tls13_record(
    @bin.from_hex(ssec),
    0UL,
    23,
    b"HTTP/1.1 502 Bad Gateway\r\nContent-Type: application/json\r\n\r\n{\"err\":\"upstream\"}",
  )

  let p1 = make_tcp_frame(
    1, 1735100000UL, 0U, "10.3.0.1", "10.3.0.2", 54000U, 443U, 100U, 200U, 0x0018U,
    65535U, ch,
  )
  let p2 = make_tcp_frame(
    2,
    1735100000UL,
    5_000_000U,
    "10.3.0.1",
    "10.3.0.2",
    54000U,
    443U,
    100U + ch.length().reinterpret_as_uint(),
    200U,
    0x0018U,
    65535U,
    enc_req,
  )
  let p3 = make_tcp_frame(
    3,
    1735100000UL,
    9_000_000U,
    "10.3.0.2",
    "10.3.0.1",
    443U,
    54000U,
    200U,
    100U +
    ch.length().reinterpret_as_uint() +
    enc_req.length().reinterpret_as_uint(),
    0x0018U,
    65535U,
    enc_resp,
  )

  let res = @flow.analyze_flows([p1, p2, p3], keylog=Some(kl))
  assert_eq(p2.protocol, "HTTPS")
  assert_true(p2.info.contains("[DECRYPTED] POST /v1/orders"))
  assert_eq(p3.protocol, "HTTPS")
  assert_eq(p3.http.unwrap().status_code, 502)
  // Verify Copy as cURL works on decrypted HTTPS request!
  let curl_cmd = p2.http
    .unwrap()
    .to_curl("10.3.0.2", 443U, is_https=true)
    .unwrap()
  assert_true(
    curl_cmd.contains("curl -X POST 'https://secure.moonshark.io/v1/orders'"),
  )
  assert_true(curl_cmd.contains("--data-raw"))
  // Verify decrypted Follow TCP Stream contains plaintext HTTP
  assert_true(res.flows[0].client_stream_preview.contains("POST /v1/orders"))
  assert_true(res.flows[0].server_stream_preview.contains("502 Bad Gateway"))
  // Verify automated diagnostics caught the decrypted 502 & Bearer leak!
  let mut has_502 = false
  let mut has_leak = false
  for d in res.diagnostics {
    if d.category == "Application Error" {
      has_502 = true
    } else if d.category == "Data Leak" {
      has_leak = true
    }
  }
  assert_true(has_502)
  assert_true(has_leak)
}

///|
test "Flow RFC 793 out-of-order & overlapping TCP reassembly deduplicates retransmitted bytes" {
  // Out-of-order + overlapping partial retransmission:
  // seg1: seq=1000 "HELLO_WORLD" (11B, ends 1011)
  // seg3 (arrives early): seq=1011 "_2026!" (6B, ends 1017)
  // seg2 (overlapping partial retransmit): seq=1006 "WORLD_2026" (10B, ends 1016)
  // True deduplicated RFC 793 stream MUST be exact "HELLO_WORLD_2026!" with ZERO duplicated "WORLD"!
  let p1 = make_tcp_frame(
    1, 1735200000UL, 0U, "10.8.0.1", "10.8.0.2", 50000U, 9000U, 1000U, 1U, 0x0018U,
    65535U, b"HELLO_WORLD",
  )
  let p2 = make_tcp_frame(
    2, 1735200000UL, 1_000_000U, "10.8.0.1", "10.8.0.2", 50000U, 9000U, 1011U, 1U,
    0x0018U, 65535U, b"_2026!",
  )
  let p3 = make_tcp_frame(
    3, 1735200000UL, 2_000_000U, "10.8.0.1", "10.8.0.2", 50000U, 9000U, 1006U, 1U,
    0x0018U, 65535U, b"WORLD_2026",
  )
  let res = @flow.analyze_flows([p1, p2, p3])
  assert_eq(res.flows.length(), 1)
  assert_eq(res.flows[0].client_stream_preview, "HELLO_WORLD_2026!")
}

///|
test "Flow RFC 8446 TLS_CHACHA20_POLY1305_SHA256 coalesced NewSessionTicket + HTTP/2 h2 HPACK + Encrypted Fatal Alert" {
  let crand = "999897969594939291908f8e8d8c8b8a898887868584838281807f7e7d7c7b7a"
  let csec = @bin.from_hex(
    "101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
  )
  let ssec = @bin.from_hex(
    "303132333435363738393a3b3c3d3e3f404142434445464748494a4b4c4d4e4f",
  )
  let kl = @tls.parse_sslkeylog(
    "CLIENT_TRAFFIC_SECRET_0 \{crand} \{@bin.to_hex(csec)}\nSERVER_TRAFFIC_SECRET_0 \{crand} \{@bin.to_hex(ssec)}\n",
  )
  let ch = @tls.build_tls_client_hello(
    "h2-chacha.moonshark.io",
    ["h2"],
    [0x1303U],
    [29U],
    client_random=Some(@bin.from_hex(crand)),
  )
  let h2_req_hdrs = @http.encode_hpack_headers([
    (":method", "POST"),
    (":scheme", "https"),
    (":authority", "h2-chacha.moonshark.io"),
    (":path", "/v3/rpc/pay"),
    ("x-api-key", "sk_chacha_leaked"),
  ])
  let h2_req = @bin.ByteWriter::new()
  h2_req.write_bytes(@http.build_http2_frame(4, 0, 0U, b"", with_preface=true))
  h2_req.write_bytes(@http.build_http2_frame(1, 0x05, 1U, h2_req_hdrs))
  let enc_c = @tls.encrypt_tls13_record(
    csec,
    0UL,
    23,
    h2_req.to_bytes(),
    cipher_suite=0x1303U,
  )
  // Server coalesces NewSessionTicket (0x16) + HTTP/2 503 HEADERS (0x17) + Fatal Alert (0x15)
  let h2_resp = @http.build_http2_frame(
    1,
    0x05,
    1U,
    @http.encode_hpack_headers([(":status", "503")]),
  )
  let enc_s = @bin.ByteWriter::new()
  enc_s.write_bytes(
    @tls.encrypt_tls13_record(
      ssec,
      0UL,
      22,
      b"\x04\x00\x00\x01\x00",
      cipher_suite=0x1303U,
    ),
  )
  enc_s.write_bytes(
    @tls.encrypt_tls13_record(ssec, 1UL, 23, h2_resp, cipher_suite=0x1303U),
  )
  enc_s.write_bytes(
    @tls.encrypt_tls13_record(ssec, 2UL, 21, b"\x02\x50", cipher_suite=0x1303U),
  )
  let p1 = make_tcp_frame(
    1, 1735300000UL, 0U, "10.9.0.1", "10.9.0.2", 55000U, 443U, 100U, 200U, 0x0018U,
    65535U, ch,
  )
  let p2 = make_tcp_frame(
    2,
    1735300000UL,
    5_000_000U,
    "10.9.0.1",
    "10.9.0.2",
    55000U,
    443U,
    100U + ch.length().reinterpret_as_uint(),
    200U,
    0x0018U,
    65535U,
    enc_c,
  )
  let p3 = make_tcp_frame(
    3,
    1735300000UL,
    10_000_000U,
    "10.9.0.2",
    "10.9.0.1",
    443U,
    55000U,
    200U,
    100U +
    ch.length().reinterpret_as_uint() +
    enc_c.length().reinterpret_as_uint(),
    0x0018U,
    65535U,
    enc_s.to_bytes(),
  )
  let res = @flow.analyze_flows([p1, p2, p3], keylog=Some(kl))
  assert_eq(p2.protocol, "HTTPS")
  assert_true(p2.info.contains("[DECRYPTED h2]"))
  let c2 = p2.http2.unwrap().to_curl("10.9.0.2", 443U).unwrap()
  assert_true(
    c2.contains(
      "curl --http2 -X POST 'https://h2-chacha.moonshark.io/v3/rpc/pay'",
    ),
  )
  assert_eq(p3.protocol, "HTTPS")
  let mut has_fatal = false
  let mut has_5xx = false
  let mut has_leak = false
  for d in res.diagnostics {
    if d.category == "TLS Security" {
      has_fatal = true
    } else if d.category == "Application Error" {
      has_5xx = true
    } else if d.category == "Data Leak" {
      has_leak = true
    }
  }
  assert_true(has_fatal)
  assert_true(has_5xx)
  assert_true(has_leak)
}

///|
test "Flow decrypted TLS 1.3 raw non-HTTP app payload & post-handshake-only control record" {
  let crand = "5555555555555555555555555555555555555555555555555555555555555555"
  let csec = @bin.from_hex(
    "202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
  )
  let ssec = @bin.from_hex(
    "404142434445464748494a4b4c4d4e4f505152535455565758595a5b5c5d5e5f",
  )
  let kl = @tls.parse_sslkeylog(
    "CLIENT_TRAFFIC_SECRET_0 \{crand} \{@bin.to_hex(csec)}\nSERVER_TRAFFIC_SECRET_0 \{crand} \{@bin.to_hex(ssec)}\n",
  )
  let ch = @tls.build_tls_client_hello(
    "raw.moonshark.io",
    [],
    [0x1301U],
    [29U],
    client_random=Some(@bin.from_hex(crand)),
  )
  let enc_raw = @tls.encrypt_tls13_record(
    csec, 0UL, 23, b"CUSTOM_BINARY_PROTO_HELLO",
  )
  let enc_ticket = @tls.encrypt_tls13_record(
    ssec, 0UL, 22, b"\x04\x00\x00\x01\x00",
  )
  let p1 = make_tcp_frame(
    1, 1735400000UL, 0U, "10.9.1.1", "10.9.1.2", 56000U, 443U, 100U, 200U, 0x0018U,
    65535U, ch,
  )
  let p2 = make_tcp_frame(
    2,
    1735400000UL,
    3_000_000U,
    "10.9.1.1",
    "10.9.1.2",
    56000U,
    443U,
    100U + ch.length().reinterpret_as_uint(),
    200U,
    0x0018U,
    65535U,
    enc_raw,
  )
  let p3 = make_tcp_frame(
    3,
    1735400000UL,
    6_000_000U,
    "10.9.1.2",
    "10.9.1.1",
    443U,
    56000U,
    200U,
    100U +
    ch.length().reinterpret_as_uint() +
    enc_raw.length().reinterpret_as_uint(),
    0x0018U,
    65535U,
    enc_ticket,
  )
  let _ = @flow.analyze_flows([p1, p2, p3], keylog=Some(kl))
  assert_true(p2.info.contains("CUSTOM_BINARY_PROTO_HELLO"))
  assert_true(p3.info.contains("Post-Handshake Control"))
}

///|
test "Flow cleartext HTTP/1.1 gzip decompression & Detector #24 weak SHA-1 X.509 cert" {
  // 1. Cleartext HTTP/1.1 gzip response -> Follow TCP Stream & decrypted_hex show decoded JSON
  let gz_body = @bin.from_hex(
    "1f8b080000000000000a1dcc410a83301005d0bbfc75526a715173993038a31dd0244c46a12dbd7bc1d5dbbd2fba931f1d092cab110b2360de8eee6248685639528b42dde380009a5d4fc9a5b274a447c042ba09e7fe2263245cc6fb88808d5ccafcce6d9af2de91c6e1717b06ac1f6df914d3458591dc0e0930d985955c6b41bace7a8a652dea4a2e8cdf1fcc3c3dcfaa000000",
  )
  let hw = @bin.ByteWriter::new()
  hw.write_ascii(
    "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Encoding: gzip\r\nContent-Length: 148\r\n\r\n",
  )
  hw.write_bytes(gz_body)
  let p_http = make_tcp_frame(
    1,
    1735500000UL,
    0U,
    "10.10.0.2",
    "10.10.0.1",
    80U,
    51000U,
    2000U,
    1000U,
    0x0018U,
    65535U,
    hw.to_bytes(),
  )

  // 2. Cleartext TLS Certificate with weak SHA-1 signature + KeyUsage + EKU -> Detector #24
  let sha1_cert = @x509.build_test_x509_cert(
    "legacy.corp.internal",
    "Legacy Root CA",
    "250101000000Z",
    "280101000000Z",
    ["legacy.corp.internal"],
    sig_oid=b"\x2a\x86\x48\x86\xf7\x0d\x01\x01\x05",
    key_usage_byte=0xA0,
    eku_oids=[b"\x2b\x06\x01\x05\x05\x07\x03\x01"],
  )
  let cert_rec = @tls.build_tls_certificate([sha1_cert])
  let p_cert = make_tcp_frame(
    2, 1735500000UL, 5_000_000U, "10.10.0.3", "10.10.0.1", 443U, 51001U, 3000U, 1000U,
    0x0018U, 65535U, cert_rec,
  )

  let res = @flow.analyze_flows([p_http, p_cert])
  assert_true(
    res.flows[0].client_stream_preview.contains("\"gzip_verified\":true"),
  )
  assert_true(p_http.decrypted_hex is Some(_))
  let mut has_weak_sig = false
  for d in res.diagnostics {
    if d.title.contains("Weak X.509 Certificate Signature") {
      has_weak_sig = true
    }
  }
  assert_true(has_weak_sig)
}

///|
test "Flow QUIC 1-RTT HTTP/3 503 error & unidirectional control stream SETTINGS + GOAWAY" {
  let smac = @bin.from_hex("001122334455")
  let dmac = @bin.from_hex("aabbccddeeff")
  let sip = @bin.parse_ipv4("10.11.0.2").unwrap()
  let dip = @bin.parse_ipv4("10.11.0.1").unwrap()
  let crand = "7777777777777777777777777777777777777777777777777777777777777777"
  let ssec = @bin.from_hex(
    "606162636465666768696a6b6c6d6e6f707172737475767778797a7b7c7d7e7f",
  )
  let kl = @tls.parse_sslkeylog(
    "SERVER_TRAFFIC_SECRET_0 \{crand} \{@bin.to_hex(ssec)}\n",
  )
  let cid = @bin.from_hex("1122334455667788")

  // Unidirectional control stream (stream_id = 3: 0x00 stream type + SETTINGS + GOAWAY)
  let ctrl_w = @bin.ByteWriter::new()
  ctrl_w.write_u8(0x00) // Control stream type
  ctrl_w.write_bytes(@http.build_http3_settings([(0x06UL, 16384UL)]))
  ctrl_w.write_bytes(@http.build_http3_goaway(4UL))
  let ctrl_pkt = @tls.encrypt_quic_1rtt_for_test(
    cid,
    1UL,
    ssec,
    @tls.build_quic_stream_frame(3UL, 0UL, false, ctrl_w.to_bytes()),
  )
  // HTTP/3 503 response on stream 0
  let resp503 = @http.build_http3_response(
    "503",
    headers=[("content-type", "text/plain")],
    body=b"overloaded",
  )
  let resp_pkt = @tls.encrypt_quic_1rtt_for_test(
    cid,
    2UL,
    ssec,
    @tls.build_quic_stream_frame(0UL, 0UL, true, resp503),
  )

  let make_udp_pkt = fn(idx : Int32, payload : Bytes) {
    let udp = @l4.build_udp_datagram(sip, dip, 443U, 54000U, payload)
    let ip = @l3.build_ipv4_packet(sip, dip, 17, udp)
    let eth = @l2.build_ethernet_frame(dmac, smac, 0x0800U, ip)
    @packet.dissect_packet(@pcap.make_raw_packet(idx, 1735500000UL, 0U, eth))
  }
  let p1 = make_udp_pkt(1, ctrl_pkt)
  let p2 = make_udp_pkt(2, resp_pkt)
  let res = @flow.analyze_flows([p1, p2], keylog=Some(kl))
  assert_eq(p1.protocol, "HTTP3")
  assert_eq(p1.http3.unwrap().goaway_id, Some(4UL))
  assert_eq(p2.protocol, "HTTP3")
  assert_eq(p2.http3.unwrap().status, "503")
  let mut has_5xx = false
  for d in res.diagnostics {
    if d.category == "Application Error" {
      has_5xx = true
    }
  }
  assert_true(has_5xx)
}
