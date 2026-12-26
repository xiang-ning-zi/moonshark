///|
test "TCP SYN with MSS, WindowScale, SACK Permitted, and Timestamp options" {
  let src_ip = @bin.parse_ipv4("192.168.10.5").unwrap()
  let dst_ip = @bin.parse_ipv4("93.184.216.34").unwrap()
  // MSS=1460 (02 04 05 b4), SACK Permitted (04 02), Timestamp (08 0a ...), NOP (01), WScale=7 (03 03 07)
  let opts = @bin.from_hex(
    "02 04 05b4 04 02 08 0a 00010203 00000000 01 03 03 07",
  )
  let seg = @l4.build_tcp_segment(
    src_ip,
    dst_ip,
    54321U,
    443U,
    100000U,
    0U,
    0x0002U, // SYN
    64240U,
    b"",
    options=opts,
  )
  let tcp = @l4.parse_tcp(
    seg,
    0,
    seg.length(),
    v4_src=Some(src_ip),
    v4_dst=Some(dst_ip),
  )
  assert_eq(tcp.src_port, 54321U)
  assert_eq(tcp.dst_port, 443U)
  assert_eq(tcp.seq, 100000U)
  assert_true(tcp.flags.syn)
  assert_eq(tcp.flags.ack, false)
  assert_eq(tcp.flags.label(), "[SYN]")
  assert_eq(tcp.checksum_valid, Some(true))
  assert_eq(tcp.options.length(), 4)
  assert_eq(tcp.options[0], @l4.TcpOption::Mss(1460U))
  assert_eq(tcp.options[1], @l4.TcpOption::SackPermitted)
  assert_eq(
    tcp.options[2],
    @l4.TcpOption::Timestamp(tsval=0x00010203U, tsecr=0U),
  )
  assert_eq(tcp.options[3], @l4.TcpOption::WindowScale(7))
}

///|
test "UDP datagram build, parse, and pseudo-header checksum validation" {
  let src_ip = @bin.parse_ipv4("10.1.1.2").unwrap()
  let dst_ip = @bin.parse_ipv4("8.8.8.8").unwrap()
  let payload = @bin.from_hex("deadbeef11223344")
  let dgram = @l4.build_udp_datagram(src_ip, dst_ip, 51234U, 53U, payload)
  let udp = @l4.parse_udp(
    dgram,
    0,
    dgram.length(),
    v4_src=Some(src_ip),
    v4_dst=Some(dst_ip),
  )
  assert_eq(udp.src_port, 51234U)
  assert_eq(udp.dst_port, 53U)
  assert_eq(udp.length, 16)
  assert_eq(udp.payload_offset, 8)
  assert_eq(udp.payload_len, 8)
  assert_eq(udp.checksum_valid, Some(true))
}
