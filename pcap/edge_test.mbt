///|
test "pcap: roundtrip all 4 magic variants (LE/BE x us/ns)" {
  let payload = b"\x01\x02\x03\x04\x05\x06"
  let p1 = @pcap.make_raw_packet(1, 1735000000UL, 123456000U, payload)

  // LE + microsecond
  let le_us = @pcap.write_pcap(
    [p1],
    little_endian=true,
    nanosecond_precision=false,
  )
  assert_true(@pcap.is_classic_pcap(le_us))
  let c1 = @pcap.parse_pcap(le_us)
  assert_true(c1.header.little_endian)
  assert_eq(c1.header.nanosecond_precision, false)
  assert_eq(c1.packets.length(), 1)
  assert_eq(c1.packets[0].ts_nsec, 123456000U)

  // BE + microsecond
  let be_us = @pcap.write_pcap(
    [p1],
    little_endian=false,
    nanosecond_precision=false,
  )
  assert_true(@pcap.is_classic_pcap(be_us))
  let c2 = @pcap.parse_pcap(be_us)
  assert_eq(c2.header.little_endian, false)
  assert_eq(c2.header.nanosecond_precision, false)
  assert_eq(c2.packets[0].data, payload)

  // LE + nanosecond
  let p_ns = @pcap.make_raw_packet(1, 1735000000UL, 123456789U, payload)
  let le_ns = @pcap.write_pcap(
    [p_ns],
    little_endian=true,
    nanosecond_precision=true,
  )
  let c3 = @pcap.parse_pcap(le_ns)
  assert_true(c3.header.little_endian)
  assert_true(c3.header.nanosecond_precision)
  assert_eq(c3.packets[0].ts_nsec, 123456789U)

  // BE + nanosecond
  let be_ns = @pcap.write_pcap(
    [p_ns],
    little_endian=false,
    nanosecond_precision=true,
  )
  let c4 = @pcap.parse_pcap(be_ns)
  assert_eq(c4.header.little_endian, false)
  assert_true(c4.header.nanosecond_precision)
  assert_eq(c4.packets[0].ts_nsec, 123456789U)
}

///|
test "pcap: empty capture produces zero packets" {
  let raw = @pcap.write_pcap([])
  let cap = @pcap.parse_pcap(raw)
  assert_eq(cap.packets.length(), 0)
  assert_eq(cap.header.link_type, @pcap.LinkType::Ethernet)
}

///|
test "pcap: invalid magic and short header raise errors" {
  assert_eq(@pcap.is_classic_pcap(b"\x01\x02"), false)
  assert_eq(@pcap.is_classic_pcap(b"\x0a\x0d\x0d\x0a\x00\x00"), false)

  let mut unsupported = false
  try {
    let _ = @pcap.parse_pcap(
      b"\xde\xad\xbe\xef\x00\x02\x00\x04\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\xff\xff\x00\x00\x00\x01",
    )
  } catch {
    @bin.ParseError::InvalidHeader(..) => unsupported = true
    _ => ()
  }
  assert_true(unsupported)

  let mut eof = false
  try {
    let _ = @pcap.parse_pcap(b"\xd4\xc3\xb2\xa1\x02\x00")
  } catch {
    @bin.ParseError::UnexpectedEof(..) => eof = true
    _ => ()
  }
  assert_true(eof)
}

///|
test "pcap: truncated packet payload and oversized caplen raise errors" {
  // Build valid 24-byte LE header + 16-byte record claiming 100 bytes, only 4 bytes present
  let w = @bin.ByteWriter::new(capacity=48)
  w.write_u32_be(0xD4C3B2A1U)
  w.write_u16_le(2U)
  w.write_u16_le(4U)
  w.write_u32_le(0U)
  w.write_u32_le(0U)
  w.write_u32_le(65535U)
  w.write_u32_le(1U)
  w.write_u32_le(100U)
  w.write_u32_le(0U)
  w.write_u32_le(100U)
  w.write_u32_le(100U)
  w.write_u32_le(0x11223344U)
  let mut caught_eof = false
  try {
    let _ = @pcap.parse_pcap(w.to_bytes())
  } catch {
    @bin.ParseError::UnexpectedEof(..) => caught_eof = true
    _ => ()
  }
  assert_true(caught_eof)

  // Claim 128 MiB caplen (> 64 MiB limit) -> LimitExceeded
  let w2 = @bin.ByteWriter::new(capacity=48)
  w2.write_u32_be(0xD4C3B2A1U)
  w2.write_u16_le(2U)
  w2.write_u16_le(4U)
  w2.write_u32_le(0U)
  w2.write_u32_le(0U)
  w2.write_u32_le(65535U)
  w2.write_u32_le(1U)
  w2.write_u32_le(100U)
  w2.write_u32_le(0U)
  w2.write_u32_le(134217728U)
  w2.write_u32_le(134217728U)
  let mut caught_lim = false
  try {
    let _ = @pcap.parse_pcap(w2.to_bytes())
  } catch {
    @bin.ParseError::LimitExceeded(..) => caught_lim = true
    _ => ()
  }
  assert_true(caught_lim)
}

///|
test "pcap: LinkType conversion and human-readable names" {
  let types = [
    @pcap.LinkType::NullLoopback,
    @pcap.LinkType::Ethernet,
    @pcap.LinkType::RawIp,
    @pcap.LinkType::LinuxSll,
    @pcap.LinkType::LinuxSll2,
    @pcap.LinkType::Ieee80211,
    @pcap.LinkType::Unknown(999U),
  ]
  for t in types {
    assert_eq(@pcap.LinkType::from_u32(t.to_u32()), t)
    assert_true(t.name().length() > 0)
  }
  assert_eq(@pcap.LinkType::Ethernet.to_u32(), 1U)
  assert_eq(@pcap.LinkType::LinuxSll.to_u32(), 113U)
  assert_eq(@pcap.LinkType::LinuxSll2.to_u32(), 276U)
}
