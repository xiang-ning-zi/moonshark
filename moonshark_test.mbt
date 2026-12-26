///|
test "end-to-end HTTP 502 incident scenario triggers all expected diagnostics" {
  let report = @moonshark.analyze_sample("incident_http_502")
  assert_eq(report.format, "PCAPNG")
  assert_eq(report.total_packets, 10)
  assert_eq(report.flows.length(), 1)
  let flow = report.flows[0]
  assert_eq(flow.state, "RESET")
  assert_eq(flow.retransmissions, 1)
  assert_eq(flow.zero_windows, 1)
  assert_eq(flow.rst_count, 1)
  assert_eq(flow.handshake_rtt_ms, Some(235.0))
  assert_eq(flow.http_host, Some("checkout.shop.internal"))
  assert_true(report.diagnostics.length() >= 5)

  // Filter for only retransmissions or 5xx responses
  let filtered = @moonshark.analyze_sample(
    "incident_http_502",
    filter_query="tcp.retrans || http.status >= 500",
  )
  assert_eq(filtered.matched_packets, 2)
}

///|
test "end-to-end TLS 1.3 handshake extracts SNI, ALPN, and JA3 hash" {
  let report = @moonshark.analyze_sample(
    "tls_ja3_handshake",
    filter_query="tls.sni contains \"moonbitlang\"",
  )
  assert_eq(report.format, "PCAP")
  assert_eq(report.matched_packets, 1)
  let ch = report.packets[0]
  assert_eq(ch.protocol, "TLS")
  assert_eq(ch.tls.unwrap().sni, Some("api.moonbitlang.cn"))
  assert_true(ch.tls.unwrap().ja3_hash is Some(_))
  assert_eq(report.flows[0].sni, Some("api.moonbitlang.cn"))
}

///|
test "end-to-end SYN flood scenario triggers Critical security alert" {
  let report = @moonshark.analyze_sample("syn_flood_security")
  let mut found_syn_flood = false
  for d in report.diagnostics {
    if d.category == "Security" && d.title.contains("SYN Flood") {
      found_syn_flood = true
    }
  }
  assert_true(found_syn_flood)
}

///|
test "end-to-end DNS NXDOMAIN storm + QUIC v1 detection" {
  let report = @moonshark.analyze_sample("dns_nxdomain_storm")
  let mut found_dns_storm = false
  for d in report.diagnostics {
    if d.category == "DNS Health" {
      found_dns_storm = true
    }
  }
  assert_true(found_dns_storm)
  let quic_only = @moonshark.analyze_sample(
    "dns_nxdomain_storm",
    filter_query="quic",
  )
  assert_eq(quic_only.matched_packets, 1)
  assert_eq(quic_only.packets[0].protocol, "QUIC")
}

///|
test "end-to-end WebSocket unmasking, out-of-order detection, and JSON report export" {
  let report = @moonshark.analyze_sample("websocket_realtime")
  assert_eq(report.flows.length(), 1)
  assert_eq(report.flows[0].out_of_order, 1)
  let ws_only = @moonshark.analyze_sample(
    "websocket_realtime",
    filter_query="ws",
  )
  assert_eq(ws_only.matched_packets, 3)
  assert_eq(ws_only.packets[0].ws.unwrap().payload_text, "Hello")
  let json_str = @moonshark.report_to_json(report)
  assert_true(json_str.has_prefix("{\"format\":\"PCAP\""))
  assert_true(json_str.contains("\"out_of_order\":1"))
  assert_true(json_str.contains("\"Hello\""))
}
