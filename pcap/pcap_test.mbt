///|
test "classic PCAP LE microsecond roundtrip" {
  let frame1 = @bin.from_hex("ffffffffffff 001122334455 0806 00010800")
  let frame2 = @bin.from_hex("001122334455 aabbccddeeff 0800 45000014")
  let input = [
    @pcap.make_raw_packet(1, 1735100000UL, 123_456_000U, frame1),
    @pcap.make_raw_packet(2, 1735100001UL, 500_000_000U, frame2),
  ]
  let encoded = @pcap.write_pcap(input, little_endian=true)
  assert_true(@pcap.is_classic_pcap(encoded))
  let parsed = @pcap.parse_pcap(encoded)
  assert_true(parsed.header.little_endian)
  assert_eq(parsed.header.nanosecond_precision, false)
  assert_eq(parsed.header.version_major, 2U)
  assert_eq(parsed.header.version_minor, 4U)
  assert_eq(parsed.header.link_type, @pcap.LinkType::Ethernet)
  assert_eq(parsed.packets.length(), 2)
  assert_eq(parsed.packets[0].ts_sec, 1735100000UL)
  assert_eq(parsed.packets[0].ts_nsec, 123_456_000U)
  assert_eq(parsed.packets[0].data, frame1)
  assert_eq(parsed.packets[0].file_offset, 40)
  assert_eq(parsed.packets[1].data, frame2)
}

///|
test "classic PCAP BE nanosecond precision roundtrip" {
  let frame = @bin.from_hex("450000140001000040067cce7f0000017f000001")
  let input = [
    @pcap.make_raw_packet(
      1,
      1735100100UL,
      987_654_321U,
      frame,
      link_type=@pcap.LinkType::RawIp,
    ),
  ]
  let encoded = @pcap.write_pcap(
    input,
    link_type=@pcap.LinkType::RawIp,
    little_endian=false,
    nanosecond_precision=true,
  )
  let parsed = @pcap.parse_pcap(encoded)
  assert_eq(parsed.header.little_endian, false)
  assert_true(parsed.header.nanosecond_precision)
  assert_eq(parsed.header.link_type, @pcap.LinkType::RawIp)
  assert_eq(parsed.packets[0].ts_nsec, 987_654_321U)
  assert_eq(parsed.packets[0].timestamp_us(), 1735100100_987654UL)
}

///|
test "classic PCAP rejects invalid magic" {
  let bad = @bin.from_hex(
    "deadbeef 00020004 00000000 00000000 0000ffff 00000001",
  )
  assert_eq(@pcap.is_classic_pcap(bad), false)
  let mut failed = false
  try {
    let _ = @pcap.parse_pcap(bad)
  } catch {
    @bin.ParseError::InvalidHeader(..) => failed = true
    _ => failed = false
  }
  assert_true(failed)
}
