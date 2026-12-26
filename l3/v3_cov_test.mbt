///|
test "l3 cov: ICMPv4 unreachable variants and ICMPv6 Echo/NA/DestUnreach/TimeExceeded" {
  // ICMPv4 (3,0), (3,1), (3,4), and unknown
  assert_true(
    @l3.parse_icmp(@bin.from_hex("03 00 0000 00000000"), 0, 8)
    .summary()
    .contains("Network unreachable"),
  )
  assert_true(
    @l3.parse_icmp(@bin.from_hex("03 01 0000 00000000"), 0, 8)
    .summary()
    .contains("Host unreachable"),
  )
  assert_true(
    @l3.parse_icmp(@bin.from_hex("03 04 0000 00000000"), 0, 8)
    .summary()
    .contains("Fragmentation needed"),
  )
  assert_true(
    @l3.parse_icmp(@bin.from_hex("2a 01 0000 00000000"), 0, 8)
    .summary()
    .contains("type=42"),
  )

  // ICMPv6 Echo Request (128), Echo Reply (129), NA (136), Dest Unreach (1), Time Exceeded (3), unknown (99)
  assert_eq(
    @l3.parse_icmp(@bin.from_hex("80 00 0000 0001 0002"), 0, 8, is_v6=true).summary(),
    "ICMPv6 Echo Request",
  )
  assert_eq(
    @l3.parse_icmp(@bin.from_hex("81 00 0000 0001 0002"), 0, 8, is_v6=true).summary(),
    "ICMPv6 Echo Reply",
  )
  assert_eq(
    @l3.parse_icmp(@bin.from_hex("88 00 0000 00000000"), 0, 8, is_v6=true).summary(),
    "ICMPv6 Neighbor Advertisement",
  )
  assert_true(
    @l3.parse_icmp(@bin.from_hex("01 03 0000 00000000"), 0, 8, is_v6=true)
    .summary()
    .contains("Destination Unreachable"),
  )
  assert_eq(
    @l3.parse_icmp(@bin.from_hex("03 00 0000 00000000"), 0, 8, is_v6=true).summary(),
    "ICMPv6 Time Exceeded",
  )
  assert_true(
    @l3.parse_icmp(@bin.from_hex("63 00 0000 00000000"), 0, 8, is_v6=true)
    .summary()
    .contains("type=99"),
  )
}

///|
test "l3 cov: ip_protocol_name covers IGMP, GRE, ESP, OSPF, SCTP, and unknown" {
  assert_eq(@l3.ip_protocol_name(2), "IGMP")
  assert_eq(@l3.ip_protocol_name(47), "GRE")
  assert_eq(@l3.ip_protocol_name(50), "ESP")
  assert_eq(@l3.ip_protocol_name(89), "OSPF")
  assert_eq(@l3.ip_protocol_name(132), "SCTP")
  assert_eq(@l3.ip_protocol_name(250), "Proto(250)")
}
