///|
test "Ethernet II with 802.1Q VLAN tag dissection" {
  let frame = @bin.from_hex("001122334455 aabbccddeeff 8100 2064 0800 45000014")
  let eth = @l2.parse_link_frame(frame, @pcap.LinkType::Ethernet)
  assert_eq(eth.dst_mac, "00:11:22:33:44:55")
  assert_eq(eth.src_mac, "aa:bb:cc:dd:ee:ff")
  assert_eq(eth.vlans.length(), 1)
  assert_eq(eth.vlans[0].vid, 100)
  assert_eq(eth.vlans[0].pcp, 1)
  assert_eq(eth.ethertype, 0x0800U)
  assert_eq(eth.header_len, 18)
  assert_eq(eth.payload_offset, 18)
  assert_eq(eth.payload_len, 4)
}

///|
test "ARP request dissection" {
  let arp_frame = @bin.from_hex(
    "ffffffffffff 000c2968223c 0806 0001 0800 06 04 0001 000c2968223c c0a8010a 000000000000 c0a80101",
  )
  let eth = @l2.parse_link_frame(arp_frame, @pcap.LinkType::Ethernet)
  assert_eq(eth.ethertype, 0x0806U)
  let arp = @l2.parse_arp(arp_frame, eth.payload_offset, eth.payload_len)
  assert_eq(arp.opcode, 1U)
  assert_eq(arp.opcode_name(), "Request")
  assert_eq(arp.sender_mac, "00:0c:29:68:22:3c")
  assert_eq(arp.sender_ip, "192.168.1.10")
  assert_eq(arp.target_ip, "192.168.1.1")
}

///|
test "Linux SLL v1 and RawIP link dissection" {
  let sll = @bin.from_hex("0000 0001 0006 112233445566 0000 0800 4500")
  let parsed = @l2.parse_link_frame(sll, @pcap.LinkType::LinuxSll)
  assert_eq(parsed.src_mac, "11:22:33:44:55:66")
  assert_eq(parsed.ethertype, 0x0800U)
  assert_eq(parsed.payload_offset, 16)
  let raw_v6 = @bin.from_hex("60000000 0008 3a 40")
  let p6 = @l2.parse_link_frame(raw_v6, @pcap.LinkType::RawIp)
  assert_eq(p6.ethertype, 0x86DDU)
  assert_eq(p6.payload_offset, 0)
}
