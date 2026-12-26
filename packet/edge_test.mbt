///|
fn assert_layer_spans_valid(pkt : @packet.DissectedPacket) -> Unit raise {
  let n = pkt.raw_data.length()
  assert_true(pkt.layers.length() >= 1)
  for layer in pkt.layers {
    assert_true(layer.offset >= 0)
    assert_true(layer.length >= 0)
    assert_true(layer.offset + layer.length <= n)
    assert_true(layer.name.length() > 0)
  }
}

///|
test "packet: dissects IPv6 + ICMPv6 Neighbor Solicitation with valid byte spans" {
  let w = @bin.ByteWriter::new(capacity=80)
  // Ethernet II (ethertype 0x86DD)
  w.write_bytes(@bin.from_hex("333300000001 001122334455 86dd"))
  // IPv6 header (40B), payload_len=8, next=58 (ICMPv6)
  let src6 = @bin.from_hex("fe800000000000000000000000000001")
  let dst6 = @bin.from_hex("ff020000000000000000000000000001")
  w.write_u32_be(0x60000000U)
  w.write_u16_be(8U)
  w.write_u8(58)
  w.write_u8(255)
  w.write_bytes(src6)
  w.write_bytes(dst6)
  let icmp0 = @bin.from_hex("87 00 0000 00000000")
  let cs = @bin.ipv6_pseudo_checksum(src6, dst6, 58U, icmp0, 0, 8)
  w.write_u8(135)
  w.write_u8(0)
  w.write_u16_be(cs)
  w.write_u32_be(0U)

  let raw = @pcap.make_raw_packet(1, 1000UL, 0U, w.to_bytes())
  let pkt = @packet.dissect_packet(raw)
  assert_eq(pkt.protocol, "ICMPv6")
  assert_eq(pkt.src, "fe80::1")
  assert_eq(pkt.dst, "ff02::1")
  assert_true(pkt.ipv6 is Some(_))
  assert_true(pkt.icmp is Some(_))
  assert_true(pkt.icmp.unwrap().checksum_valid)
  assert_layer_spans_valid(pkt)
}

///|
test "packet: dissects IPv6 + TCP + HTTP/1.1" {
  let w = @bin.ByteWriter::new(capacity=160)
  w.write_bytes(@bin.from_hex("aabbccddeeff 001122334455 86dd"))
  let src6 = @bin.from_hex("20010db8000000000000000000000001")
  let dst6 = @bin.from_hex("20010db8000000000000000000000002")
  let http_w = @bin.ByteWriter::new(capacity=48)
  http_w.write_ascii("GET /v6 HTTP/1.1\r\nHost: ipv6.example\r\n\r\n")
  let http_bytes = http_w.to_bytes()
  let tcp_w = @bin.ByteWriter::new(capacity=20 + http_bytes.length())
  tcp_w.write_u16_be(50000U)
  tcp_w.write_u16_be(80U)
  tcp_w.write_u32_be(1U)
  tcp_w.write_u32_be(1U)
  tcp_w.write_u16_be(0x5018U)
  tcp_w.write_u16_be(65535U)
  tcp_w.write_u16_be(0U)
  tcp_w.write_u16_be(0U)
  tcp_w.write_bytes(http_bytes)
  let tcp_bytes = tcp_w.to_bytes()

  w.write_u32_be(0x60000000U)
  w.write_u16_be(tcp_bytes.length().reinterpret_as_uint())
  w.write_u8(6) // TCP
  w.write_u8(64)
  w.write_bytes(src6)
  w.write_bytes(dst6)
  w.write_bytes(tcp_bytes)

  let pkt = @packet.dissect_packet(
    @pcap.make_raw_packet(1, 1000UL, 0U, w.to_bytes()),
  )
  assert_eq(pkt.protocol, "HTTP")
  assert_eq(pkt.src, "2001:db8::1")
  assert_eq(pkt.dst, "2001:db8::2")
  assert_eq(pkt.http.unwrap().uri, "/v6")
  assert_layer_spans_valid(pkt)
}

///|
test "packet: dissects 802.1Q VLAN tagged Ethernet + IPv4 + UDP + DNS" {
  let q = @dns.build_dns_query(0x9999U, "vlan.test.local", 1U)
  let s = @bin.parse_ipv4("10.20.0.5").unwrap()
  let d = @bin.parse_ipv4("10.20.0.1").unwrap()
  let udp = @l4.build_udp_datagram(s, d, 53000U, 53U, q)
  let ip = @l3.build_ipv4_packet(s, d, 17, udp)
  let eth = @bin.ByteWriter::new(capacity=18 + ip.length())
  eth.write_bytes(@bin.from_hex("aabbccddeeff 001122334455 8100 0064 0800"))
  eth.write_bytes(ip)

  let pkt = @packet.dissect_packet(
    @pcap.make_raw_packet(1, 1000UL, 0U, eth.to_bytes()),
  )
  assert_eq(pkt.protocol, "DNS")
  assert_eq(pkt.link.unwrap().vlans.length(), 1)
  assert_eq(pkt.link.unwrap().vlans[0].vid, 100)
  assert_eq(pkt.dns.unwrap().questions[0].name, "vlan.test.local")
  assert_layer_spans_valid(pkt)
}

///|
test "packet: dissects ARP request frame cleanly" {
  let arp = @bin.from_hex(
    "ffffffffffff 001122334455 0806 0001 0800 06 04 0001 001122334455 0a000001 000000000000 0a000002",
  )
  let pkt = @packet.dissect_packet(@pcap.make_raw_packet(1, 1000UL, 0U, arp))
  assert_eq(pkt.protocol, "ARP")
  assert_true(pkt.arp is Some(_))
  assert_eq(pkt.src, "10.0.0.1")
  assert_eq(pkt.dst, "10.0.0.2")
  assert_layer_spans_valid(pkt)
}

///|
test "packet: dissects DHCP, HTTP/2, TLS Alert, and QUIC with valid layer spans" {
  let s = @bin.parse_ipv4("10.1.0.5").unwrap()
  let d = @bin.parse_ipv4("10.1.0.1").unwrap()
  let dst_mac = @bin.from_hex("aabbccddeeff")
  let src_mac = @bin.from_hex("001122334455")

  // DHCP
  let dhcp_raw = @dhcp.build_dhcp_packet(
    1,
    0x11223344U,
    src_mac,
    1,
    hostname=Some("laptop-01"),
  )
  let dhcp_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      17,
      @l4.build_udp_datagram(s, d, 68U, 67U, dhcp_raw),
    ),
  )
  let p_dhcp = @packet.dissect_packet(
    @pcap.make_raw_packet(1, 1UL, 0U, dhcp_eth),
  )
  assert_eq(p_dhcp.protocol, "DHCP")
  assert_layer_spans_valid(p_dhcp)

  // HTTP/2
  let h2_raw = @http.build_http2_frame(4, 0, 0U, b"", with_preface=true)
  let h2_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      6,
      @l4.build_tcp_segment(
        s, d, 50000U, 8080U, 1U, 1U, 0x0018U, 65535U, h2_raw,
      ),
    ),
  )
  let p_h2 = @packet.dissect_packet(@pcap.make_raw_packet(2, 1UL, 0U, h2_eth))
  assert_eq(p_h2.protocol, "HTTP2")
  assert_layer_spans_valid(p_h2)

  // TLS Alert
  let alert_raw = @tls.build_tls_alert(2, 42)
  let alert_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      6,
      @l4.build_tcp_segment(
        s, d, 443U, 50001U, 1U, 1U, 0x0018U, 65535U, alert_raw,
      ),
    ),
  )
  let p_alert = @packet.dissect_packet(
    @pcap.make_raw_packet(3, 1UL, 0U, alert_eth),
  )
  assert_eq(p_alert.protocol, "TLS")
  assert_eq(p_alert.tls.unwrap().alert_description, Some("bad_certificate"))
  assert_layer_spans_valid(p_alert)

  // QUIC
  let quic_raw = @bin.from_hex("c3 00000001 04 11223344 02 5566 00")
  let quic_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      17,
      @l4.build_udp_datagram(s, d, 54000U, 443U, quic_raw),
    ),
  )
  let p_quic = @packet.dissect_packet(
    @pcap.make_raw_packet(4, 1UL, 0U, quic_eth),
  )
  assert_eq(p_quic.protocol, "QUIC")
  assert_layer_spans_valid(p_quic)
}

///|
test "packet: malformed and truncated frames never panic and always produce safe output" {
  let adversarial = [
    b"", b"\xff", b"\xaa\xbb\xcc\xdd\xee\xff\x00\x11\x22\x33\x44\x55\x08\x00", b"\xaa\xbb\xcc\xdd\xee\xff\x00\x11\x22\x33\x44\x55\x08\x00\x45\x00",
    b"\xaa\xbb\xcc\xdd\xee\xff\x00\x11\x22\x33\x44\x55\x86\xdd\x60\x00", b"\xaa\xbb\xcc\xdd\xee\xff\x00\x11\x22\x33\x44\x55\x08\x06\x00\x01",
    b"\xaa\xbb\xcc\xdd\xee\xff\x00\x11\x22\x33\x44\x55\x99\x99\xde\xad\xbe\xef",
  ]
  for i = 0; i < adversarial.length(); i = i + 1 {
    let raw = @pcap.make_raw_packet(i + 1, 1000UL, 0U, adversarial[i])
    let pkt = @packet.dissect_packet(raw)
    assert_eq(pkt.index, i + 1)
    assert_true(pkt.protocol.length() > 0)
    assert_layer_spans_valid(pkt)
  }
}

///|
test "packet: NullLoopback and RawIp link types dissect IPv4 TCP cleanly" {
  let s = @bin.parse_ipv4("127.0.0.1").unwrap()
  let d = @bin.parse_ipv4("127.0.0.1").unwrap()
  let seg = @l4.build_tcp_segment(
    s, d, 50000U, 8080U, 10U, 0U, 0x0002U, 65535U, b"",
  )
  let ip = @l3.build_ipv4_packet(s, d, 6, seg)

  // RawIp
  let p_raw = @packet.dissect_packet(
    @pcap.make_raw_packet(1, 1UL, 0U, ip, link_type=@pcap.LinkType::RawIp),
  )
  assert_eq(p_raw.protocol, "TCP")
  assert_eq(p_raw.src, "127.0.0.1")
  assert_layer_spans_valid(p_raw)

  // NullLoopback
  let lo = @bin.ByteWriter::new(capacity=4 + ip.length())
  lo.write_u32_le(2U) // AF_INET
  lo.write_bytes(ip)
  let p_lo = @packet.dissect_packet(
    @pcap.make_raw_packet(
      2,
      1UL,
      0U,
      lo.to_bytes(),
      link_type=@pcap.LinkType::NullLoopback,
    ),
  )
  assert_eq(p_lo.protocol, "TCP")
  assert_eq(p_lo.dst, "127.0.0.1")
  assert_layer_spans_valid(p_lo)
}

///|
test "packet: relative_ms computes exact millisecond delta from base_ts_us" {
  let arp = @bin.from_hex(
    "ffffffffffff 001122334455 0806 0001 0800 06 04 0001 001122334455 0a000001 000000000000 0a000002",
  )
  let raw = @pcap.make_raw_packet(2, 1001UL, 250_000_000U, arp)
  let base = 1000UL * 1_000_000UL
  let pkt = @packet.dissect_packet(raw, base_ts_us=base)
  assert_eq(pkt.relative_ms, 1250.0)
}
