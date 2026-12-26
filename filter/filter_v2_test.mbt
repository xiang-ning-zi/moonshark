///|
fn dissect_sample(raw : Bytes) -> Array[@packet.DissectedPacket] {
  let cap = @pcapng.parse_any_capture(raw) catch { _ => abort("bad sample") }
  let base = if cap.packets.length() > 0 {
    cap.packets[0].timestamp_us()
  } else {
    0UL
  }
  let out : Array[@packet.DissectedPacket] = []
  for p in cap.packets {
    out.push(@packet.dissect_packet(p, base_ts_us=base))
  }
  out
}

///|
test "filter v2: IPv4 CIDR subnet matching (== and !=) across ip.src, ip.dst, ip.addr" {
  let pkts = dissect_sample(@samples.sample_incident_http_502())
  // All 10 packets belong to 10.12.0.0/16
  let all_16 = @filter.filter_packets(pkts, "ip.addr == 10.12.0.0/16")
  assert_eq(all_16.length(), 10)
  // Only backend 10.12.4.88 is in 10.12.4.0/24
  let backend_src = @filter.filter_packets(pkts, "ip.src == 10.12.4.0/24")
  assert_true(backend_src.length() >= 3)
  let not_backend = @filter.filter_packets(pkts, "ip.src != 10.12.4.0/24")
  assert_eq(backend_src.length() + not_backend.length(), 10)
  // /32 exact host match
  let dns_srv = @filter.filter_packets(pkts, "ip.dst == 10.12.0.2/32")
  assert_eq(dns_srv.length(), 1)
  // /0 matches every IPv4 packet
  let all_0 = @filter.filter_packets(pkts, "ip.src == 0.0.0.0/0")
  assert_eq(all_0.length(), 10)
}

///|
test "filter v2: set membership operator (in {...}) on ports, methods, and protocols" {
  let pkts = dissect_sample(@samples.sample_incident_http_502())
  let ports = @filter.filter_packets(pkts, "tcp.port in {80, 443, 8080}")
  assert_eq(ports.length(), 8)
  let non_matching = @filter.filter_packets(pkts, "tcp.port in {22, 3306}")
  assert_eq(non_matching.length(), 0)
  let protos = @filter.filter_packets(
    pkts, "frame.protocol in {\"dns\", \"http\"}",
  )
  assert_eq(protos.length(), 5)
}

///|
test "filter v2: canonical AST printer and operator precedence" {
  let ast1 = @filter.parse_filter("dns || tcp && !http")
  // && binds tighter than ||, and ! binds tighter than &&
  assert_eq(ast1.to_canonical(), "(dns || (tcp && (!http)))")

  let ast2 = @filter.parse_filter(
    "tcp.port in {80, 443} and ip.src == 10.0.0.0/8",
  )
  assert_eq(
    ast2.to_canonical(),
    "(tcp.port in {80, 443} && ip.src == \"10.0.0.0/8\")",
  )
}

///|
test "filter v2: keyword operator aliases (eq/ne/gt/ge/lt/le/startswith/not)" {
  let pkts = dissect_sample(@samples.sample_incident_http_502())
  let f1 = @filter.filter_packets(
    pkts, "frame.number ge 3 and frame.number le 5",
  )
  assert_eq(f1.length(), 3)
  let f2 = @filter.filter_packets(
    pkts, "frame.number gt 8 or frame.number lt 2",
  )
  assert_eq(f2.length(), 3)
  let f3 = @filter.filter_packets(pkts, "http.uri startswith \"/v1/\"")
  assert_eq(f3.length(), 2)
  let f4 = @filter.filter_packets(pkts, "not dns and ip.checksum_valid eq true")
  assert_eq(f4.length(), 8)
  let f5 = @filter.filter_packets(pkts, "tcp.checksum_valid eq true")
  assert_eq(f5.length(), 8)
}

///|
test "filter v2: TLS JA4, TLS Alert, DHCP, and HTTP/2 fields" {
  let tls_pkts = dissect_sample(@samples.sample_tls_fatal_cert_expired())
  let ja4 = @filter.filter_packets(tls_pkts, "tls.ja4 startswith \"t13d\"")
  assert_eq(ja4.length(), 1)
  let alert = @filter.filter_packets(
    tls_pkts, "tls.alert == \"certificate_expired\" && tls.alert.level == \"Fatal\"",
  )
  assert_eq(alert.length(), 1)

  let ent_pkts = dissect_sample(@samples.sample_dhcp_http2_enterprise())
  let dhcp_nak = @filter.filter_packets(
    ent_pkts, "dhcp && dhcp.type == \"NAK\"",
  )
  assert_eq(dhcp_nak.length(), 1)
  let dhcp_host = @filter.filter_packets(
    ent_pkts, "dhcp.hostname contains \"dev-laptop\"",
  )
  assert_true(dhcp_host.length() >= 1)
  let h2_goaway = @filter.filter_packets(
    ent_pkts, "http2 && http2.type == \"GOAWAY\" && http2.error == \"ENHANCE_YOUR_CALM\"",
  )
  assert_eq(h2_goaway.length(), 1)
}

///|
test "filter v2: whitespace-only query returns all packets" {
  let pkts = dissect_sample(@samples.sample_syn_flood_security())
  let res = @filter.filter_packets(pkts, "   \t\n ")
  assert_eq(res.length(), pkts.length())
}

///|
test "filter v2: lex and parse error diagnostics cover all malformed syntax" {
  let lex_cases = ["http.host == \"unterminated", "tcp @ udp"]
  for q in lex_cases {
    let mut caught = false
    try {
      let _ = @filter.parse_filter(q)
    } catch {
      @filter.FilterError::LexError(..) => caught = true
      _ => ()
    }
    assert_true(caught)
  }

  let parse_cases = [
    "(tcp && http", "tcp.port in 80", "tcp.port in {80, 443", "tcp.port ==", "tcp http",
    "== 80",
  ]
  for q in parse_cases {
    let mut caught = false
    try {
      let _ = @filter.parse_filter(q)
    } catch {
      @filter.FilterError::ParseError(..) => caught = true
      _ => ()
    }
    assert_true(caught)
  }
}

///|
test "filter v2: comprehensive field extractors, multi-value inequality, and FilterError Show" {
  let http_pkts = dissect_sample(@samples.sample_incident_http_502())
  assert_true(
    @filter.filter_packets(http_pkts, "ip.ttl > 0 && ip.proto == 6").length() >
    0,
  )
  assert_true(
    @filter.filter_packets(http_pkts, "tcp.srcport > 0 && tcp.dstport == 80").length() >
    0,
  )
  assert_true(
    @filter.filter_packets(http_pkts, "tcp.len > 0 && tcp.window > 0").length() >
    0,
  )
  assert_true(
    @filter.filter_packets(http_pkts, "tcp.port != 443 && ip.addr != 1.1.1.1").length() >
    0,
  )
  assert_true(
    @filter.filter_packets(
      http_pkts, "tcp.flags.syn == 1 || tcp.flags.ack == true || tcp.flags.psh == 1",
    ).length() >
    0,
  )
  assert_true(
    @filter.filter_packets(
      http_pkts, "tcp.flags.fin == false && tcp.flags.rst != 1",
    ).length() >
    0,
  )
  assert_true(
    @filter.filter_packets(
      http_pkts, "udp && udp.srcport > 0 && udp.dstport == 53 && udp.port == 53",
    ).length() >
    0,
  )
  assert_true(
    @filter.filter_packets(
      http_pkts, "dns.is_response == true && dns.qry.name contains \"checkout\"",
    ).length() ==
    1,
  )
  assert_true(
    @filter.filter_packets(
      http_pkts, "http.method == \"POST\" && http.host contains \"checkout\"",
    ).length() >
    0,
  )
  assert_true(
    @filter.filter_packets(
      http_pkts, "frame.len > 40 && frame.info contains \"502\"",
    ).length() ==
    1,
  )

  let syn_pkts = dissect_sample(@samples.sample_syn_flood_security())
  assert_eq(@filter.filter_packets(syn_pkts, "arp").length(), 2)
  assert_eq(@filter.filter_packets(syn_pkts, "icmp").length(), 2)

  let tls_pkts = dissect_sample(@samples.sample_tls_ja3_handshake())
  assert_eq(
    @filter.filter_packets(tls_pkts, "tls.ja3 && tls.version == \"TLS 1.3\"").length(),
    1,
  )
  assert_eq(@filter.filter_packets(tls_pkts, "tcp.flags.fin").length(), 1)

  let ent_pkts = dissect_sample(@samples.sample_dhcp_http2_enterprise())
  assert_true(
    @filter.filter_packets(ent_pkts, "http2.stream == 0").length() >= 2,
  )

  let e1 = @filter.FilterError::LexError(pos=1, message="bad")
  let e2 = @filter.FilterError::ParseError(pos=2, message="oops")
  assert_true("\{e1}".contains("lex error"))
  assert_true("\{e2}".contains("parse error"))
}
