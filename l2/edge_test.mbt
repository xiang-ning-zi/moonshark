///|
test "l2: stacked QinQ 802.1ad + 802.1Q VLAN tags" {
  // dst MAC (6) + src MAC (6) + 802.1ad (88a8) TCI(pcp=5,dei=1,vid=100 -> 0xb064)
  // + 802.1Q (8100) TCI(pcp=2,dei=0,vid=200 -> 0x40c8) + ethertype IPv4 (0800) + payload
  let frame = @bin.from_hex(
    "aabbccddeeff 001122334455 88a8 b064 8100 40c8 0800 45000014",
  )
  let parsed = @l2.parse_link_frame(frame, @pcap.LinkType::Ethernet)
  assert_eq(parsed.vlans.length(), 2)
  assert_eq(parsed.vlans[0].tpid, 0x88A8U)
  assert_eq(parsed.vlans[0].pcp, 5)
  assert_true(parsed.vlans[0].dei)
  assert_eq(parsed.vlans[0].vid, 100)
  assert_eq(parsed.vlans[1].tpid, 0x8100U)
  assert_eq(parsed.vlans[1].pcp, 2)
  assert_eq(parsed.vlans[1].dei, false)
  assert_eq(parsed.vlans[1].vid, 200)
  assert_eq(parsed.ethertype, 0x0800U)
  assert_eq(parsed.header_len, 22)
  assert_eq(parsed.payload_offset, 22)
  assert_eq(parsed.payload_len, 4)
}

///|
test "l2: Null Loopback (BSD AF_INET / AF_INET6) framing" {
  let lo_v4 = @bin.from_hex("02000000 45000014")
  let f4 = @l2.parse_link_frame(lo_v4, @pcap.LinkType::NullLoopback)
  assert_eq(f4.ethertype, 0x0800U)
  assert_eq(f4.header_len, 4)
  assert_eq(f4.payload_offset, 4)

  let lo_v6 = @bin.from_hex("18000000 60000000")
  let f6 = @l2.parse_link_frame(lo_v6, @pcap.LinkType::NullLoopback)
  assert_eq(f6.ethertype, 0x86DDU)
}

///|
test "l2: Linux SLL v1 and SLL v2 framing" {
  // SLL v1: 16 bytes header, protocol at bytes 14..16 = 0x0800
  let sll1 = @bin.from_hex("0000 0001 0006 001122334455 0000 0800 4500")
  let f1 = @l2.parse_link_frame(sll1, @pcap.LinkType::LinuxSll)
  assert_eq(f1.ethertype, 0x0800U)
  assert_eq(f1.header_len, 16)
  assert_eq(f1.src_mac, "00:11:22:33:44:55")

  // SLL v2: 20 bytes header, protocol at bytes 0..2 = 0x86DD
  let sll2 = @bin.from_hex(
    "86dd 0000 00000002 0001 00 06 aabbccddeeff 0000 6000",
  )
  let f2 = @l2.parse_link_frame(sll2, @pcap.LinkType::LinuxSll2)
  assert_eq(f2.ethertype, 0x86DDU)
  assert_eq(f2.header_len, 20)
  assert_eq(f2.src_mac, "aa:bb:cc:dd:ee:ff")
}

///|
test "l2: RawIp IPv4 and IPv6 framing" {
  let r4 = @l2.parse_link_frame(
    @bin.from_hex("45000014"),
    @pcap.LinkType::RawIp,
  )
  assert_eq(r4.ethertype, 0x0800U)
  assert_eq(r4.header_len, 0)
  let r6 = @l2.parse_link_frame(
    @bin.from_hex("60000000"),
    @pcap.LinkType::RawIp,
  )
  assert_eq(r6.ethertype, 0x86DDU)
}

///|
test "l2: ARP reply decoding and ethertype names" {
  let arp_reply = @bin.from_hex(
    "0001 0800 06 04 0002 aabbccddeeff 0a000a50 001122334455 0a000a01",
  )
  let arp = @l2.parse_arp(arp_reply, 0, arp_reply.length())
  assert_eq(arp.opcode, 2U)
  assert_eq(arp.opcode_name(), "Reply")
  assert_eq(arp.sender_ip, "10.0.10.80")
  assert_eq(arp.target_ip, "10.0.10.1")
  assert_eq(@l2.ethertype_name(0x0800U), "IPv4")
  assert_eq(@l2.ethertype_name(0x0806U), "ARP")
  assert_eq(@l2.ethertype_name(0x86DDU), "IPv6")
  assert_eq(@l2.ethertype_name(0x8100U), "802.1Q")
  assert_true(@l2.ethertype_name(0x9999U).contains("0x"))
}

///|
test "l2: truncated Ethernet and ARP frames raise UnexpectedEof" {
  let mut eth_err = false
  try {
    let _ = @l2.parse_link_frame(b"\x01\x02\x03\x04", @pcap.LinkType::Ethernet)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => eth_err = true
    _ => ()
  }
  assert_true(eth_err)

  let mut arp_err = false
  try {
    let _ = @l2.parse_arp(b"\x00\x01\x08\x00", 0, 4)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => arp_err = true
    _ => ()
  }
  assert_true(arp_err)
}
