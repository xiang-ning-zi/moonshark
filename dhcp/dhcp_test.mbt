///|
test "RFC 2131 DHCP DORA build and option decoding" {
  let mac = @bin.from_hex("001122334455")
  let req_ip = @bin.parse_ipv4("10.20.0.55").unwrap()
  let srv_ip = @bin.parse_ipv4("10.20.0.1").unwrap()
  let disc = @dhcp.build_dhcp_packet(
    1,
    0x12345678U,
    mac,
    1,
    hostname=Some("workstation-01"),
  )
  assert_true(@dhcp.looks_like_dhcp(disc, 0, disc.length()))
  let pd = @dhcp.parse_dhcp(disc, 0, disc.length())
  assert_eq(pd.message_type, Some(1))
  assert_eq(pd.message_type_name, "DISCOVER")
  assert_eq(pd.hostname, Some("workstation-01"))
  assert_eq(pd.chaddr, "00:11:22:33:44:55")

  let ack = @dhcp.build_dhcp_packet(
    2,
    0x12345678U,
    mac,
    5,
    yiaddr=req_ip,
    server_id=Some(srv_ip),
    lease_time_sec=Some(86400U),
  )
  let pa = @dhcp.parse_dhcp(ack, 0, ack.length())
  assert_eq(pa.message_type_name, "ACK")
  assert_eq(pa.yiaddr, "10.20.0.55")
  assert_eq(pa.server_id, Some("10.20.0.1"))
  assert_eq(pa.lease_time_sec, Some(86400U))

  let nak = @dhcp.build_dhcp_packet(
    2,
    0x99990001U,
    mac,
    6,
    server_id=Some(srv_ip),
  )
  let pn = @dhcp.parse_dhcp(nak, 0, nak.length())
  assert_eq(pn.message_type_name, "NAK")
}
