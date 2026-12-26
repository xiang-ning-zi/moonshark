///|
test "l2 cov: RARP opcodes, LLDP/802.1ad ethertypes, short SLL MACs, and unsupported LinkType" {
  let rarp_req = @l2.parse_arp(
    @bin.from_hex(
      "0001 0800 06 04 0003 001122334455 0a000001 aabbccddeeff 0a000002",
    ),
    0,
    28,
  )
  assert_eq(rarp_req.opcode_name(), "RARP Request")
  let rarp_rep = @l2.parse_arp(
    @bin.from_hex(
      "0001 0800 06 04 0004 001122334455 0a000001 aabbccddeeff 0a000002",
    ),
    0,
    28,
  )
  assert_eq(rarp_rep.opcode_name(), "RARP Reply")
  let unk_op = @l2.parse_arp(
    @bin.from_hex(
      "0001 0800 06 04 0009 001122334455 0a000001 aabbccddeeff 0a000002",
    ),
    0,
    28,
  )
  assert_true(unk_op.opcode_name().contains("9"))

  assert_eq(@l2.ethertype_name(0x88A8U), "802.1ad")
  assert_eq(@l2.ethertype_name(0x88CCU), "LLDP")

  // SLL v1 with addr_len = 0 -> zero MAC fallback
  let sll1_zero = @bin.from_hex("0000 0001 0000 000000000000 0000 0800 4500")
  assert_eq(
    @l2.parse_link_frame(sll1_zero, @pcap.LinkType::LinuxSll).src_mac,
    "00:00:00:00:00:00",
  )

  // SLL v2 with addr_len = 0 -> zero MAC fallback
  let sll2_zero = @bin.from_hex(
    "0800 0000 00000001 0001 00 00 000000000000 0000 4500",
  )
  assert_eq(
    @l2.parse_link_frame(sll2_zero, @pcap.LinkType::LinuxSll2).src_mac,
    "00:00:00:00:00:00",
  )

  // NullLoopback unknown AF falls back to 0x0800
  let lo_unk = @bin.from_hex("99000000 4500")
  assert_eq(
    @l2.parse_link_frame(lo_unk, @pcap.LinkType::NullLoopback).ethertype,
    0x0800U,
  )

  // Unsupported link type raises UnsupportedFormat
  let mut caught = false
  try {
    let _ = @l2.parse_link_frame(
      @bin.from_hex("00000000"),
      @pcap.LinkType::Ieee80211,
    )
  } catch {
    @bin.ParseError::UnsupportedFormat(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}
