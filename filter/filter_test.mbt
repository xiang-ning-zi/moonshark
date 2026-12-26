///|
test "display filter DSL evaluates complex boolean, port, IP, and TLS SNI queries" {
  let smac = @bin.from_hex("001122334455")
  let dmac = @bin.from_hex("aabbccddeeff")
  let sip = @bin.parse_ipv4("10.0.1.5").unwrap()
  let dip = @bin.parse_ipv4("104.21.44.88").unwrap()
  let ch = @tls.build_tls_client_hello(
    "api.payments.example.com",
    ["h2"],
    [0x1301U],
    [29U],
  )
  let tcp = @l4.build_tcp_segment(
    sip, dip, 51000U, 443U, 1U, 1U, 0x0018U, 64000U, ch,
  )
  let ip = @l3.build_ipv4_packet(sip, dip, 6, tcp)
  let eth = @l2.build_ethernet_frame(dmac, smac, 0x0800U, ip)
  let pkt = @packet.dissect_packet(
    @pcap.make_raw_packet(1, 1735100000UL, 0U, eth),
  )

  assert_true(
    @filter.eval_filter(
      @filter.parse_filter(
        "tcp.port == 443 && tls.sni contains \"payments\" && !tcp.retrans",
      ),
      pkt,
    ),
  )
  assert_true(
    @filter.eval_filter(
      @filter.parse_filter("ip.addr == 104.21.44.88 and (tls or http)"),
      pkt,
    ),
  )
  assert_eq(
    @filter.eval_filter(
      @filter.parse_filter("tcp.port == 80 || http.status >= 500"),
      pkt,
    ),
    false,
  )
}

///|
test "display filter DSL reports column on syntax error" {
  let mut caught = false
  try {
    let _ = @filter.parse_filter("(tcp.port == 443")
  } catch {
    @filter.FilterError::ParseError(..) => caught = true
    _ => caught = false
  }
  assert_true(caught)
}

///|
test "display filter DSL covers v0.5 X.509, HPACK HTTP/2, IPv4 fragment, and HTTP chunked fields" {
  let raw = @samples.sample_tls_x509_hpack_ipfrag()
  let unified = @pcapng.parse_any_capture(raw)
  let pkts : Array[@packet.DissectedPacket] = []
  for r in unified.packets {
    pkts.push(@packet.dissect_packet(r))
  }

  let q1 = @filter.filter_packets(
    pkts, "x509 && tls.cert.cn == \"pay.moonshark.io\" && tls.cert.issuer == \"pay.moonshark.io\" && tls.cert.count == 1 && tls.cert.self_signed == true && tls.cert.expired == true && tls.cert.sha256 != \"\" && tls.cert.san contains \"api.moonshark.io\"",
  )
  assert_eq(q1.length(), 1)

  let q2 = @filter.filter_packets(
    pkts, "http2.method == \"POST\" && http2.authority == \"pay.moonshark.io\" && http2.path startswith \"/v2/\" && http2.header contains \"grpc\"",
  )
  assert_eq(q2.length(), 1)

  let q3 = @filter.filter_packets(pkts, "http2.status == 503")
  assert_eq(q3.length(), 1)

  let q4 = @filter.filter_packets(pkts, "http.chunked == true")
  assert_eq(q4.length(), 1)

  let q5 = @filter.filter_packets(
    pkts, "ip.frag == true && (ip.mf == true || ip.frag_offset == 16)",
  )
  assert_eq(q5.length(), 2)

  // v0.6 TLS/X.509 security & coalesced record fields
  let q6 = @filter.filter_packets(
    pkts, "tls.cert.is_ca == false && tls.cert.key_bits == 0 && tls.cert.key_alg == \"unknown\" && tls.weak == false && tls.records == 1",
  )
  assert_eq(q6.length(), 1)
}
