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
