///|
test "IPv4 build, parse, and RFC 1071 checksum verification" {
  let src = @bin.parse_ipv4("10.0.1.15").unwrap()
  let dst = @bin.parse_ipv4("10.0.2.80").unwrap()
  let payload = @bin.from_hex("0102030405060708")
  let pkt_bytes = @l3.build_ipv4_packet(
    src,
    dst,
    6,
    payload,
    ttl=55,
    identification=0x4242U,
  )
  let ip = @l3.parse_ipv4(pkt_bytes, 0, pkt_bytes.length())
  assert_eq(ip.version, 4)
  assert_eq(ip.ihl, 5)
  assert_eq(ip.ttl, 55)
  assert_eq(ip.protocol, 6)
  assert_true(ip.dont_fragment)
  assert_true(ip.checksum_valid)
  assert_eq(ip.src_ip, "10.0.1.15")
  assert_eq(ip.dst_ip, "10.0.2.80")
  assert_eq(ip.payload_offset, 20)
  assert_eq(ip.payload_len, 8)
}

///|
test "IPv4 detects corrupted header checksum" {
  let bad = @bin.from_hex(
    "4500 001c 1234 4000 4006 ffff 0a000101 0a000102 0000000000000000",
  )
  let ip = @l3.parse_ipv4(bad, 0, bad.length())
  assert_eq(ip.checksum_valid, false)
}

///|
test "IPv6 with Hop-by-Hop extension header and ICMPv6 Echo" {
  // 40B IPv6 + 8B Hop-by-Hop (next=58 ICMPv6) + 8B ICMPv6 Echo Request
  let raw = @bin.from_hex(
    "60000000 0010 00 40 20010db8000000000000000000000001 20010db8000000000000000000000002 3a 00 000000000000 80 00 0000 1234 0001",
  )
  let ip6 = @l3.parse_ipv6(raw, 0, raw.length())
  assert_eq(ip6.version, 6)
  assert_eq(ip6.src_ip, "2001:db8::1")
  assert_eq(ip6.dst_ip, "2001:db8::2")
  assert_eq(ip6.extension_headers, [0])
  assert_eq(ip6.next_header, 58)
  assert_eq(ip6.header_len, 48)
  let icmp6 = @l3.parse_icmp(
    raw,
    ip6.payload_offset,
    ip6.payload_len,
    is_v6=true,
  )
  assert_eq(icmp6.icmp_type, 128)
  assert_eq(icmp6.identifier, Some(0x1234U))
  assert_eq(icmp6.sequence, Some(1U))
  assert_eq(icmp6.summary(), "ICMPv6 Echo Request")
}

///|
test "ICMPv4 Echo Request checksum and summary" {
  let w = @bin.ByteWriter::new()
  w.write_u8(8) // Echo Request
  w.write_u8(0)
  w.write_u16_be(0U)
  w.write_u16_be(0x002AU)
  w.write_u16_be(0x0007U)
  w.write_ascii("moonshark")
  let zero = w.to_bytes()
  let csum = @bin.internet_checksum(zero, 0, zero.length())
  let w2 = @bin.ByteWriter::new()
  w2.write_u8(8)
  w2.write_u8(0)
  w2.write_u16_be(csum)
  w2.write_u16_be(0x002AU)
  w2.write_u16_be(0x0007U)
  w2.write_ascii("moonshark")
  let pkt = w2.to_bytes()
  let parsed = @l3.parse_icmp(pkt, 0, pkt.length())
  assert_true(parsed.checksum_valid)
  assert_eq(parsed.summary(), "Echo (ping) request id=42 seq=7")
}
