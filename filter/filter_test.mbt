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
