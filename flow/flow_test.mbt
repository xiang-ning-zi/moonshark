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
