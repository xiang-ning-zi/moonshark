///|
test "end-to-end Ethernet -> IPv4 -> TCP -> TLS 1.3 ClientHello dissection" {
  let src_mac = @bin.from_hex("001122334455")
  let dst_mac = @bin.from_hex("aabbccddeeff")
  let src_ip = @bin.parse_ipv4("10.0.0.10").unwrap()
  let dst_ip = @bin.parse_ipv4("104.21.44.88").unwrap()
  let tls_bytes = @tls.build_tls_client_hello(
    "checkout.shop.io",
    ["h2"],
    [0x1301U, 0x1302U],
    [29U, 23U],
    include_grease=true,
  )
  let tcp_bytes = @l4.build_tcp_segment(
    src_ip, dst_ip, 51200U, 443U, 1001U, 2001U, 0x0018U, 65535U, tls_bytes,
  )
  let ip_bytes = @l3.build_ipv4_packet(src_ip, dst_ip, 6, tcp_bytes)
  let eth_bytes = @l2.build_ethernet_frame(dst_mac, src_mac, 0x0800U, ip_bytes)
  let raw = @pcap.make_raw_packet(1, 1735100000UL, 0U, eth_bytes)
  let pkt = @packet.dissect_packet(raw, base_ts_us=raw.timestamp_us())

  assert_eq(pkt.protocol, "TLS")
  assert_eq(pkt.src, "10.0.0.10")
  assert_eq(pkt.dst, "104.21.44.88")
  assert_eq(pkt.layers.length(), 5) // Frame, Ethernet II, IPv4, TCP, TLS
  assert_true(pkt.info.contains("checkout.shop.io"))
  assert_eq(pkt.tls.unwrap().sni, Some("checkout.shop.io"))
}

///|
test "end-to-end Ethernet -> IPv4 -> UDP -> DNS dissection" {
  let src_mac = @bin.from_hex("001122334455")
  let dst_mac = @bin.from_hex("aabbccddeeff")
  let src_ip = @bin.parse_ipv4("192.168.1.50").unwrap()
  let dst_ip = @bin.parse_ipv4("8.8.8.8").unwrap()
  let dns_q = @dns.build_dns_query(0x4242U, "mooncakes.io", 1U)
  let udp_b = @l4.build_udp_datagram(src_ip, dst_ip, 55000U, 53U, dns_q)
  let ip_b = @l3.build_ipv4_packet(src_ip, dst_ip, 17, udp_b)
  let eth_b = @l2.build_ethernet_frame(dst_mac, src_mac, 0x0800U, ip_b)
  let raw = @pcap.make_raw_packet(1, 1735100000UL, 500_000_000U, eth_b)
  let pkt = @packet.dissect_packet(raw)
  assert_eq(pkt.protocol, "DNS")
  assert_true(pkt.info.contains("mooncakes.io"))
  assert_eq(pkt.layers.length(), 5)
}
