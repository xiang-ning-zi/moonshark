///|
test "l4: all 9 TCP flags decoding and label formatting" {
  let all = @l4.TcpFlags::from_u16(0x01FFU)
  assert_true(all.ns)
  assert_true(all.cwr)
  assert_true(all.ece)
  assert_true(all.urg)
  assert_true(all.ack)
  assert_true(all.psh)
  assert_true(all.rst)
  assert_true(all.syn)
  assert_true(all.fin)
  let lbl = all.label()
  assert_true(lbl.contains("SYN"))
  assert_true(lbl.contains("ACK"))
  assert_true(lbl.contains("FIN"))
  assert_true(lbl.contains("RST"))
  assert_true(lbl.contains("ECE"))
  assert_true(lbl.contains("CWR"))

  let none = @l4.TcpFlags::from_u16(0U)
  assert_eq(none.label(), "[]")
}

///|
test "l4: TCP options parsing (MSS, WS, SACK-Permitted, SACK, Timestamp, Unknown)" {
  // RFC 793 max TCP options = 40 bytes (header_len <= 60B). Here: 4+3+2+10+10+4+1+2 = 36 bytes.
  let opts = @bin.ByteWriter::new(capacity=36)
  // MSS = 1460
  opts.write_bytes(@bin.from_hex("02 04 05b4"))
  // Window Scale = 8
  opts.write_bytes(@bin.from_hex("03 03 08"))
  // SACK Permitted
  opts.write_bytes(@bin.from_hex("04 02"))
  // SACK with 1 block (len = 2 + 8 = 10 = 0x0a)
  opts.write_bytes(@bin.from_hex("05 0a 00001000 00001200"))
  // Timestamp
  opts.write_bytes(@bin.from_hex("08 0a 00000001 00000002"))
  // Unknown option kind=30 len=4
  opts.write_bytes(@bin.from_hex("1e 04 abcd"))
  // EOL + padding to 4-byte boundary (33 + 1 + 2 = 36)
  opts.write_u8(0)
  opts.write_zeros(2)
  let opt_bytes = opts.to_bytes()

  let src = 0x0A000001U
  let dst = 0x0A000002U
  let seg = @l4.build_tcp_segment(
    src,
    dst,
    12345U,
    443U,
    100U,
    200U,
    0x0012U,
    65535U,
    b"hi",
    options=opt_bytes,
  )
  let parsed = @l4.parse_tcp(
    seg,
    0,
    seg.length(),
    v4_src=Some(src),
    v4_dst=Some(dst),
  )
  assert_eq(parsed.checksum_valid, Some(true))
  assert_eq(parsed.options.length(), 6)
  assert_eq(parsed.options[0], @l4.TcpOption::Mss(1460U))
  assert_eq(parsed.options[1], @l4.TcpOption::WindowScale(8))
  assert_eq(parsed.options[2], @l4.TcpOption::SackPermitted)
  assert_eq(parsed.options[3], @l4.TcpOption::Sack([(0x1000U, 0x1200U)]))
  assert_eq(parsed.options[4], @l4.TcpOption::Timestamp(tsval=1U, tsecr=2U))
  assert_eq(parsed.options[5], @l4.TcpOption::Unknown(kind=30, len=4))
}

///|
test "l4: TCP multi-block SACK option parsing" {
  let sack_opts = @bin.from_hex(
    "01 01 05 12 00001000 00001200 00001400 00001600",
  )
  let seg = @l4.build_tcp_segment(
    0x0A000001U,
    0x0A000002U,
    443U,
    55000U,
    1U,
    1U,
    0x0010U,
    65535U,
    b"",
    options=sack_opts,
  )
  let parsed = @l4.parse_tcp(seg, 0, seg.length())
  assert_eq(parsed.options, [
    @l4.TcpOption::Sack([(0x1000U, 0x1200U), (0x1400U, 0x1600U)]),
  ])
}

///|
test "l4: TCP corrupted checksum, bad data_offset, and truncated header" {
  let src = 0x0A000001U
  let dst = 0x0A000002U
  // Manually corrupt checksum byte
  let bad_cs = @bin.from_hex("1234 0050 00000001 00000000 5002 ffff dead 0000")
  let p = @l4.parse_tcp(
    bad_cs,
    0,
    bad_cs.length(),
    v4_src=Some(src),
    v4_dst=Some(dst),
  )
  assert_eq(p.checksum_valid, Some(false))

  // data_offset = 3 (< 5)
  let bad_doff = @bin.from_hex(
    "1234 0050 00000001 00000000 3002 ffff 0000 0000",
  )
  let mut caught = false
  try {
    let _ = @l4.parse_tcp(bad_doff, 0, bad_doff.length())
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)

  // Truncated (< 20 bytes)
  let mut eof = false
  try {
    let _ = @l4.parse_tcp(b"\x00\x50\x01\xbb", 0, 4)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => eof = true
    _ => ()
  }
  assert_true(eof)
}

///|
test "l4: UDP IPv4 optional zero checksum, bad checksum, and truncation" {
  let src = 0x0A000001U
  let dst = 0x0A000002U
  // Zero checksum in IPv4 UDP is optional -> checksum_valid == None
  let zero_cs = @bin.from_hex("c350 0035 000c 0000 61626364")
  let u0 = @l4.parse_udp(
    zero_cs,
    0,
    zero_cs.length(),
    v4_src=Some(src),
    v4_dst=Some(dst),
  )
  assert_eq(u0.checksum_valid, None)
  assert_eq(u0.payload_len, 4)

  // Corrupted non-zero checksum -> Some(false)
  let bad_cs = @bin.from_hex("c350 0035 000c 1234 61626364")
  let u1 = @l4.parse_udp(
    bad_cs,
    0,
    bad_cs.length(),
    v4_src=Some(src),
    v4_dst=Some(dst),
  )
  assert_eq(u1.checksum_valid, Some(false))

  // Truncated UDP (< 8 bytes)
  let mut eof = false
  try {
    let _ = @l4.parse_udp(b"\x00\x35\x00\x35", 0, 4)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => eof = true
    _ => ()
  }
  assert_true(eof)
}
