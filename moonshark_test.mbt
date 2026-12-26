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

///|
test "end-to-end Scenario #13: X.509 cert audit + RFC 7541 HPACK HTTP/2 + Chunked HTTP + IPv4 fragment reassembly" {
  let report = @moonshark.analyze_sample("tls_x509_hpack_ipfrag")
  assert_eq(report.format, "PCAPNG")
  assert_eq(report.total_packets, 11)
  assert_eq(report.reassembled_datagrams.length(), 1)
  assert_eq(report.reassembled_datagrams[0].complete, true)
  assert_eq(report.reassembled_datagrams[0].total_bytes, 24)

  // Filter X.509 expired & self-signed certificate
  let x509_res = @moonshark.analyze_sample(
    "tls_x509_hpack_ipfrag",
    filter_query="x509 && tls.cert.expired == true && tls.cert.self_signed == true && tls.cert.san contains \"api.moonshark.io\"",
  )
  assert_eq(x509_res.matched_packets, 1)

  // Filter HPACK HTTP/2 POST request & 503 response
  let h2_req = @moonshark.analyze_sample(
    "tls_x509_hpack_ipfrag",
    filter_query="http2.method == \"POST\" && http2.path contains \"billing\"",
  )
  assert_eq(h2_req.matched_packets, 1)
  let h2_503 = @moonshark.analyze_sample(
    "tls_x509_hpack_ipfrag",
    filter_query="http2.status == 503",
  )
  assert_eq(h2_503.matched_packets, 1)

  // Filter HTTP/1.1 chunked response & verify clean reassembled body
  let chunked = @moonshark.analyze_sample(
    "tls_x509_hpack_ipfrag",
    filter_query="http.chunked == true",
  )
  assert_eq(chunked.matched_packets, 1)
  assert_eq(
    chunked.packets[0].http.unwrap().body_preview,
    "{\"status\":\"ok\", \"mode\":\"reassembled\"}",
  )

  // Filter IPv4 fragments
  let frags = @moonshark.analyze_sample(
    "tls_x509_hpack_ipfrag",
    filter_query="ip.frag == true",
  )
  assert_eq(frags.matched_packets, 2)

  // Verify PKI / X.509 and IP Fragmentation diagnostics fired
  let mut has_pki = false
  let mut has_ipfrag = false
  let mut has_h2_5xx = false
  for d in report.diagnostics {
    if d.category == "PKI / X.509" {
      has_pki = true
    } else if d.category == "IP Fragmentation" {
      has_ipfrag = true
    } else if d.category == "Application Error" {
      has_h2_5xx = true
    }
  }
  assert_true(has_pki)
  assert_true(has_ipfrag)
  assert_true(has_h2_5xx)
  let json_txt = @moonshark.report_to_json(report)
  let _ = @json.parse(json_txt)
}

///|
test "end-to-end Scenario #14: RFC 9001 AES-128-GCM QUIC v1 decryption + BPF filter + coalesced TLS + VXLAN" {
  let report = @moonshark.analyze_sample("quic_v1_http3_decrypted")
  assert_eq(report.format, "PCAPNG")
  assert_eq(report.total_packets, 9)

  // Both encrypted QUIC v1 Initial frames (#3 h3.moonbitlang.cn & #4 RFC 9001 §A.2 example.com) decrypted!
  let dec_q = @moonshark.analyze_sample(
    "quic_v1_http3_decrypted",
    filter_query="quic.decrypted == true",
  )
  assert_eq(dec_q.matched_packets, 2)
  assert_eq(dec_q.packets[0].tls.unwrap().sni, Some("h3.moonbitlang.cn"))
  assert_eq(dec_q.packets[1].tls.unwrap().sni, Some("example.com"))

  // Classic tcpdump BPF syntax works seamlessly on the same capture!
  let bpf_q = @moonshark.analyze_sample(
    "quic_v1_http3_decrypted",
    filter_query="udp dst port 443 or udp dst port 4789",
  )
  assert_eq(bpf_q.matched_packets, 3)

  // Coalesced weak RC4 ServerHello + X.509 cert triggers Detector #23
  let weak_q = @moonshark.analyze_sample(
    "quic_v1_http3_decrypted",
    filter_query="tls.weak == true && tls.records == 2 && x509",
  )
  assert_eq(weak_q.matched_packets, 1)

  let _ = @json.parse(@moonshark.report_to_json(report))
}

///|
test "end-to-end Scenario #16: Self-Decrypting PCAPNG DSB + QUIC 1-RTT HTTP/3 QPACK + Gzip HTTPS + Detector #24 SHA-1 X.509" {
  // Zero external keylog passed — PCAPNG embedded DSB (0x0000000A TLSK) auto-decrypts EVERYTHING!
  let report = @moonshark.analyze_sample("quic_http3_dsb_gzip_demo")
  assert_eq(report.format, "PCAPNG")
  assert_eq(report.has_embedded_dsb, true)
  assert_eq(report.total_packets, 14)

  // Verify HTTP/3 QPACK POST & Gzip 200 decrypted from QUIC 1-RTT Short Header packets
  let h3_pkts = @moonshark.analyze_sample(
    "quic_http3_dsb_gzip_demo",
    filter_query="http3",
  )
  assert_eq(h3_pkts.matched_packets, 2)
  assert_eq(h3_pkts.packets[0].protocol, "HTTP3")
  assert_eq(h3_pkts.packets[0].http3.unwrap().method_name, "POST")
  assert_eq(h3_pkts.packets[0].http3.unwrap().path, "/v3/edge/telemetry")
  assert_eq(h3_pkts.packets[1].http3.unwrap().status, "200")
  assert_true(h3_pkts.packets[1].info.contains("[gzip 138B -> 127B]"))

  // Verify filter fields: http3.method, http3.status, quic.stream_id, quic.encrypted_1rtt
  let h3_post = @moonshark.analyze_sample(
    "quic_http3_dsb_gzip_demo",
    filter_query="http3.method == \"POST\" && quic.stream_id == 0 && quic.encrypted_1rtt == true",
  )
  assert_eq(h3_post.matched_packets, 1)
  let h3_200 = @moonshark.analyze_sample(
    "quic_http3_dsb_gzip_demo",
    filter_query="http3.status == 200",
  )
  assert_eq(h3_200.matched_packets, 1)

  // Verify TLS 1.3 Gzip 503 HTTPS response auto-decrypted & auto-gunzipped (148B -> 170B)
  let gz_pkts = @moonshark.analyze_sample(
    "quic_http3_dsb_gzip_demo",
    filter_query="http.gzip_decoded == true",
  )
  assert_true(gz_pkts.matched_packets >= 1)
  let mut found_https_gz = false
  for p in gz_pkts.packets {
    if p.protocol == "HTTPS" {
      found_https_gz = true
      assert_eq(p.http.unwrap().status_code, 503)
      assert_true(
        p.http.unwrap().body_preview.contains("\"gzip_verified\":true"),
      )
      assert_true(p.decrypted_hex is Some(_))
    }
  }
  assert_true(found_https_gz)

  // Verify Follow TCP Stream contains readable gunzipped JSON
  assert_true(
    report.flows[0].server_stream_preview.contains(
      "\"failed_shard\":\"shard-04\"",
    ),
  )

  // Verify Detector #24 (Weak SHA-1 X.509 signature) & tls.cert.weak_sig filter
  let weak_sig_pkts = @moonshark.analyze_sample(
    "quic_http3_dsb_gzip_demo",
    filter_query="tls.cert.weak_sig == true",
  )
  assert_eq(weak_sig_pkts.matched_packets, 1)
  let mut has_weak_sig_diag = false
  let mut has_quic_close_diag = false
  let mut has_5xx_diag = false
  for d in report.diagnostics {
    if d.title.contains("Weak X.509 Certificate Signature") {
      has_weak_sig_diag = true
    } else if d.category == "QUIC Transport" {
      has_quic_close_diag = true
    } else if d.category == "Application Error" {
      has_5xx_diag = true
    }
  }
  assert_true(has_weak_sig_diag)
  assert_true(has_quic_close_diag)
  assert_true(has_5xx_diag)

  // Verify JSON export exposes has_embedded_dsb=true & curl --http3, and true hex 0x10c on QUIC close
  let json_txt = @moonshark.report_to_json(report)
  assert_true(json_txt.contains("\"has_embedded_dsb\":true"))
  assert_true(json_txt.contains("curl --http3 -X POST"))
  assert_true(json_txt.contains("code=0x10c"))
  assert_true(!json_txt.contains("code=0x268"))
  let _ = @json.parse(json_txt)

  // Verify Markdown report table is clean (no raw unpiped DSB line breaking the metric table)
  let md_txt = @moonshark.format_markdown_report(report)
  assert_true(md_txt.contains("| **Embedded PCAPNG DSB** |"))
  assert_true(!md_txt.contains("Embedded PCAPNG DSB (0x0000000A TLSK):"))

  // Verify export_filtered_pcapng(embed_secrets=true) produces self-decrypting PCAPNG
  let raw_https = @samples.sample_https_tls13_keylog_demo()
  let kl = @samples.demo_tls13_keylog()
  let (dsb_pcapng, cnt) = @moonshark.export_filtered_pcapng(
    raw_https,
    "",
    keylog=kl,
    embed_secrets=true,
  )
  assert_eq(cnt, 14)
  // Re-open with EMPTY keylog — must auto-decrypt via embedded DSB!
  let auto_rep = @moonshark.analyze_capture(dsb_pcapng)
  assert_eq(auto_rep.has_embedded_dsb, true)
  let mut dec_https_cnt = 0
  for p in auto_rep.packets {
    if p.protocol == "HTTPS" {
      dec_https_cnt += 1
    }
  }
  assert_eq(dec_https_cnt, 4)
}
