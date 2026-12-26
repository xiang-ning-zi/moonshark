///|
test "l3: IPv4 DSCP/ECN, fragmentation flags, and corrupted checksum detection" {
  // Version=4, IHL=5, TOS=0xb8 (DSCP=46 EF, ECN=0), TotalLen=24, ID=0x1234,
  // Flags+Frag=0x2008 (MF=true, DF=false, offset=8 -> 64 bytes), TTL=55, Proto=17, Checksum=0xDEAD (bad)
  let raw = @bin.from_hex(
    "45 b8 0018 1234 2008 37 11 dead c0a80101 08080808 01020304",
  )
  let ip = @l3.parse_ipv4(raw, 0, raw.length())
  assert_eq(ip.version, 4)
  assert_eq(ip.dscp, 46)
  assert_eq(ip.ecn, 0)
  assert_eq(ip.dont_fragment, false)
  assert_true(ip.more_fragments)
  assert_eq(ip.fragment_offset, 64)
  assert_eq(ip.ttl, 55)
  assert_eq(ip.protocol, 17)
  assert_eq(ip.checksum_valid, false)
  assert_eq(ip.src_ip, "192.168.1.1")
  assert_eq(ip.dst_ip, "8.8.8.8")
  assert_eq(ip.payload_len, 4)
}

///|
test "l3: IPv4 invalid version, IHL < 5, and truncated packet raise errors" {
  // Wrong version (6 instead of 4)
  let bad_ver = @bin.from_hex("6500001400000000400600000a0000010a000002")
  let mut err1 = false
  try {
    let _ = @l3.parse_ipv4(bad_ver, 0, bad_ver.length())
  } catch {
    @bin.ParseError::InvalidHeader(..) => err1 = true
    _ => ()
  }
  assert_true(err1)

  // IHL = 3 (< 5)
  let bad_ihl = @bin.from_hex("4300001400000000400600000a0000010a000002")
  let mut err2 = false
  try {
    let _ = @l3.parse_ipv4(bad_ihl, 0, bad_ihl.length())
  } catch {
    @bin.ParseError::InvalidHeader(..) => err2 = true
    _ => ()
  }
  assert_true(err2)

  // Truncated (< 20 bytes)
  let mut err3 = false
  try {
    let _ = @l3.parse_ipv4(b"\x45\x00\x00\x14", 0, 4)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => err3 = true
    _ => ()
  }
  assert_true(err3)
}

///|
test "l3: IPv6 extension header chain (Hop-by-Hop + Routing + Fragment -> TCP)" {
  let w = @bin.ByteWriter::new(capacity=80)
  // IPv6 40-byte base header: ver=6, tc=0x10, flow=0x12345, payload_len=28, next_header=0 (Hop-by-Hop), hop=64
  w.write_u32_be(0x61012345U)
  w.write_u16_be(28U)
  w.write_u8(0) // Hop-by-Hop
  w.write_u8(64)
  w.write_bytes(@bin.from_hex("20010db8000000000000000000000001"))
  w.write_bytes(@bin.from_hex("20010db8000000000000000000000002"))
  // Ext 1: Hop-by-Hop (8 bytes) -> next=43 (Routing)
  w.write_u8(43)
  w.write_u8(0)
  w.write_zeros(6)
  // Ext 2: Routing (8 bytes) -> next=44 (Fragment)
  w.write_u8(44)
  w.write_u8(0)
  w.write_zeros(6)
  // Ext 3: Fragment (8 bytes) -> next=6 (TCP)
  w.write_u8(6)
  w.write_zeros(7)
  // 4-byte payload stub
  w.write_u32_be(0xCAFEBABEU)
  let raw = w.to_bytes()

  let v6 = @l3.parse_ipv6(raw, 0, raw.length())
  assert_eq(v6.version, 6)
  assert_eq(v6.extension_headers, [0, 43, 44])
  assert_eq(v6.next_header, 6)
  assert_eq(v6.header_len, 64)
  assert_eq(v6.payload_offset, 64)
  assert_eq(v6.payload_len, 4)
  assert_eq(v6.src_ip, "2001:db8::1")
  assert_eq(v6.dst_ip, "2001:db8::2")
}

///|
test "l3: IPv6 bad version and truncated header raise errors" {
  let mut e1 = false
  try {
    let _ = @l3.parse_ipv6(b"\x45\x00\x00\x28", 0, 4)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => e1 = true
    _ => ()
  }
  assert_true(e1)

  let w = @bin.ByteWriter::new(capacity=40)
  w.write_u32_be(0x40000000U) // version=4, not 6
  w.write_zeros(36)
  let mut e2 = false
  try {
    let _ = @l3.parse_ipv6(w.to_bytes(), 0, 40)
  } catch {
    @bin.ParseError::InvalidHeader(..) => e2 = true
    _ => ()
  }
  assert_true(e2)
}

///|
test "l3: ICMP Dest Unreachable, Time Exceeded, and ICMPv6 Neighbor Discovery" {
  // ICMPv4 Type 3 Code 3 (Port Unreachable) with valid checksum
  let raw_du0 = @bin.from_hex("03 03 0000 00000000")
  let cs = @bin.internet_checksum(raw_du0, 0, raw_du0.length())
  let w = @bin.ByteWriter::new(capacity=8)
  w.write_u8(3)
  w.write_u8(3)
  w.write_u16_be(cs)
  w.write_u32_be(0U)
  let du = @l3.parse_icmp(w.to_bytes(), 0, 8)
  assert_true(du.checksum_valid)
  assert_true(du.summary().contains("Destination unreachable"))

  // ICMPv4 Time Exceeded (type 11)
  let te = @l3.parse_icmp(@bin.from_hex("0b 00 f4ff 00000000"), 0, 8)
  assert_true(te.summary().contains("Time-to-live exceeded"))

  // ICMPv6 Neighbor Solicitation (type 135) with valid IPv6 pseudo-header checksum
  let src6 = @bin.from_hex("fe800000000000000000000000000001")
  let dst6 = @bin.from_hex("ff020000000000000000000000000001")
  let ns0 = @bin.from_hex("87 00 0000 00000000")
  let cs6 = @bin.ipv6_pseudo_checksum(src6, dst6, 58U, ns0, 0, ns0.length())
  let w6 = @bin.ByteWriter::new(capacity=8)
  w6.write_u8(135)
  w6.write_u8(0)
  w6.write_u16_be(cs6)
  w6.write_u32_be(0U)
  let ns = @l3.parse_icmp(
    w6.to_bytes(),
    0,
    8,
    is_v6=true,
    v6_src=Some(src6),
    v6_dst=Some(dst6),
  )
  assert_true(ns.is_v6)
  assert_true(ns.checksum_valid)
  assert_true(ns.summary().contains("Neighbor Solicitation"))
}

///|
test "l3: ip_protocol_name covers standard protocol numbers" {
  assert_eq(@l3.ip_protocol_name(1), "ICMP")
  assert_eq(@l3.ip_protocol_name(6), "TCP")
  assert_eq(@l3.ip_protocol_name(17), "UDP")
  assert_eq(@l3.ip_protocol_name(58), "ICMPv6")
  assert_true(@l3.ip_protocol_name(132).length() > 0)
}
