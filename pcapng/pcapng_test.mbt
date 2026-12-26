///|
test "PCAPNG roundtrip with nanosecond timestamps and packet comments" {
  let f1 = @bin.from_hex("aabbccddeeff 112233445566 0800 45000014")
  let f2 = @bin.from_hex("112233445566 aabbccddeeff 0806 00010800")
  let input = [
    @pcap.make_raw_packet(
      1,
      1735123456UL,
      123_456_789U,
      f1,
      comment=Some("retransmission suspected"),
    ),
    @pcap.make_raw_packet(2, 1735123457UL, 500U, f2),
  ]
  let encoded = @pcapng.write_pcapng(
    input,
    if_name="en0",
    user_appl="MoonShark-Test",
  )
  assert_true(@pcapng.is_pcapng(encoded))
  let parsed = @pcapng.parse_pcapng(encoded)
  assert_eq(parsed.sections.length(), 1)
  assert_eq(parsed.sections[0].user_appl, Some("MoonShark-Test"))
  assert_eq(parsed.interfaces.length(), 1)
  assert_eq(parsed.interfaces[0].name, Some("en0"))
  assert_eq(parsed.interfaces[0].ts_resol, 9)
  assert_eq(parsed.packets.length(), 2)
  assert_eq(parsed.packets[0].ts_sec, 1735123456UL)
  assert_eq(parsed.packets[0].ts_nsec, 123_456_789U)
  assert_eq(parsed.packets[0].comment, Some("retransmission suspected"))
  assert_eq(parsed.packets[0].data, f1)
  assert_eq(parsed.packets[1].data, f2)
}

///|
test "unified parse_any_capture detects both PCAP and PCAPNG" {
  let frame = @bin.from_hex("ffffffffffff 001122334455 0800 45000014")
  let pkts = [@pcap.make_raw_packet(1, 1735100000UL, 0U, frame)]
  let classic_bytes = @pcap.write_pcap(pkts)
  let ng_bytes = @pcapng.write_pcapng(pkts)
  let c1 = @pcapng.parse_any_capture(classic_bytes)
  let c2 = @pcapng.parse_any_capture(ng_bytes)
  assert_eq(c1.format, @pcapng.CaptureFormat::ClassicPcap)
  assert_eq(c2.format, @pcapng.CaptureFormat::PcapNg)
  assert_eq(c1.packets[0].data, c2.packets[0].data)
}
