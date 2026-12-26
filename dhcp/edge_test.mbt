///|
test "dhcp: full TLV options decoding (subnet mask, router, multi-DNS, pad, lease)" {
  let w = @bin.ByteWriter::new(capacity=320)
  w.write_u8(2) // BOOTREPLY
  w.write_u8(1)
  w.write_u8(6)
  w.write_u8(0)
  w.write_u32_be(0xAABBCCDDU)
  w.write_zeros(4)
  w.write_u32_be(0U) // ciaddr
  w.write_u32_be(0x0A01020AU) // yiaddr = 10.1.2.10
  w.write_u32_be(0x0A010201U) // siaddr = 10.1.2.1
  w.write_u32_be(0U)
  w.write_bytes(@bin.from_hex("aabbccddeeff"))
  w.write_zeros(10 + 64 + 128)
  w.write_u32_be(0x63825363U) // magic cookie

  // Pad byte (0)
  w.write_u8(0)
  // Opt 53: ACK (5)
  w.write_bytes(@bin.from_hex("35 01 05"))
  // Opt 1: Subnet Mask 255.255.255.0
  w.write_bytes(@bin.from_hex("01 04 ffffff00"))
  // Opt 3: Router 10.1.2.1
  w.write_bytes(@bin.from_hex("03 04 0a010201"))
  // Opt 6: DNS servers 1.1.1.1 and 8.8.8.8
  w.write_bytes(@bin.from_hex("06 08 01010101 08080808"))
  // Opt 51: Lease Time 3600s
  w.write_bytes(@bin.from_hex("33 04 00000e10"))
  // Opt 54: Server ID 10.1.2.1
  w.write_bytes(@bin.from_hex("36 04 0a010201"))
  // Opt 12: Hostname "edge-node"
  w.write_u8(12)
  w.write_u8(9)
  w.write_ascii("edge-node")
  // End
  w.write_u8(255)

  let raw = w.to_bytes()
  assert_true(@dhcp.looks_like_dhcp(raw, 0, raw.length()))
  let pkt = @dhcp.parse_dhcp(raw, 0, raw.length())
  assert_eq(pkt.message_type, Some(5))
  assert_eq(pkt.message_type_name, "ACK")
  assert_eq(pkt.yiaddr, "10.1.2.10")
  assert_eq(pkt.siaddr, "10.1.2.1")
  assert_eq(pkt.subnet_mask, Some("255.255.255.0"))
  assert_eq(pkt.router, Some("10.1.2.1"))
  assert_eq(pkt.dns_servers, ["1.1.1.1", "8.8.8.8"])
  assert_eq(pkt.lease_time_sec, Some(3600U))
  assert_eq(pkt.server_id, Some("10.1.2.1"))
  assert_eq(pkt.hostname, Some("edge-node"))
  assert_true(pkt.summary().contains("ACK"))
  assert_true(pkt.summary().contains("10.1.2.10"))
  assert_true(pkt.summary().contains("edge-node"))
}

///|
test "dhcp: all RFC 2131 message type names and BOOTREQUEST fallback" {
  assert_eq(@dhcp.dhcp_message_type_name(1), "DISCOVER")
  assert_eq(@dhcp.dhcp_message_type_name(2), "OFFER")
  assert_eq(@dhcp.dhcp_message_type_name(3), "REQUEST")
  assert_eq(@dhcp.dhcp_message_type_name(4), "DECLINE")
  assert_eq(@dhcp.dhcp_message_type_name(5), "ACK")
  assert_eq(@dhcp.dhcp_message_type_name(6), "NAK")
  assert_eq(@dhcp.dhcp_message_type_name(7), "RELEASE")
  assert_eq(@dhcp.dhcp_message_type_name(8), "INFORM")
  assert_eq(@dhcp.dhcp_message_type_name(99), "TYPE(99)")

  // Packet with magic cookie but NO option 53 -> falls back to BOOTREQUEST
  let w = @bin.ByteWriter::new(capacity=245)
  w.write_u8(1)
  w.write_zeros(235)
  w.write_u32_be(0x63825363U)
  w.write_u8(255)
  let raw = w.to_bytes()
  let pkt = @dhcp.parse_dhcp(raw, 0, raw.length())
  assert_eq(pkt.message_type, None)
  assert_eq(pkt.message_type_name, "BOOTREQUEST")
}

///|
test "dhcp: rejects short buffer and invalid magic cookie" {
  assert_eq(@dhcp.looks_like_dhcp(b"\x01\x01\x06\x00", 0, 4), false)
  let w = @bin.ByteWriter::new(capacity=244)
  w.write_zeros(236)
  w.write_u32_be(0xDEADBEEFU)
  let raw = w.to_bytes()
  assert_eq(@dhcp.looks_like_dhcp(raw, 0, raw.length()), false)
  let mut caught = false
  try {
    let _ = @dhcp.parse_dhcp(raw, 0, raw.length())
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}
