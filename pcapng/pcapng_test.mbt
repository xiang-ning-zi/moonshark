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

///|
test "PCAPNG supports all if_tsresol modes (0, 3, 5, 10, binary 2^-10) & Simple Packet Block (SPB)" {
  let payload = @bin.from_hex("aabbccddeeff 112233445566 0800 4500") // 16 bytes
  let build_ng_with_tsresol = fn(
    ts_resol_byte : Int32,
    ts_raw : UInt64,
    use_spb : Bool,
  ) -> Bytes {
    let w = @bin.ByteWriter::new()
    // SHB (28 bytes)
    w.write_u32_le(0x0A0D0D0AU)
    w.write_u32_le(28U)
    w.write_u32_le(0x1A2B3C4DU)
    w.write_u16_le(1U)
    w.write_u16_le(0U)
    w.write_u64_le(0xFFFFFFFFFFFFFFFFUL)
    w.write_u32_le(28U)
    // IDB with opt if_tsresol (code=9, len=1, val=ts_resol_byte, pad=3) + opt_endofopt (0,0) -> 20 + 12 = 32B
    w.write_u32_le(0x00000001U)
    w.write_u32_le(32U)
    w.write_u16_le(1U) // Ethernet
    w.write_u16_le(0U)
    w.write_u32_le(65535U)
    w.write_u16_le(9U)
    w.write_u16_le(1U)
    w.write_u8(ts_resol_byte)
    w.write_zeros(3)
    w.write_u16_le(0U)
    w.write_u16_le(0U)
    w.write_u32_le(32U)
    if use_spb {
      // SPB (type 3): 16 + 16 = 32B
      w.write_u32_le(0x00000003U)
      w.write_u32_le(32U)
      w.write_u32_le(16U)
      w.write_bytes(payload)
      w.write_u32_le(32U)
    } else {
      // EPB (type 6): 32 + 16 = 48B
      w.write_u32_le(0x00000006U)
      w.write_u32_le(48U)
      w.write_u32_le(0U)
      w.write_u32_le((ts_raw >> 32).to_uint())
      w.write_u32_le((ts_raw & 0xFFFFFFFFUL).to_uint())
      w.write_u32_le(16U)
      w.write_u32_le(16U)
      w.write_bytes(payload)
      w.write_u32_le(48U)
    }
    w.to_bytes()
  }
  // exp=0 (seconds)
  let c0 = @pcapng.parse_pcapng(build_ng_with_tsresol(0, 1700000000UL, false))
  assert_eq(c0.packets[0].ts_sec, 1700000000UL)
  assert_eq(c0.packets[0].ts_nsec, 0U)
  // exp=3 (milliseconds)
  let c3 = @pcapng.parse_pcapng(build_ng_with_tsresol(3, 1700000123UL, false))
  assert_eq(c3.packets[0].ts_sec, 1700000UL)
  assert_eq(c3.packets[0].ts_nsec, 123_000_000U)
  // exp=5 (10^-5s) & exp=10 (10^-10s)
  let c5 = @pcapng.parse_pcapng(build_ng_with_tsresol(5, 100005UL, false))
  assert_eq(c5.packets[0].ts_sec, 1UL)
  assert_eq(c5.packets[0].ts_nsec, 50_000U)
  let c10 = @pcapng.parse_pcapng(
    build_ng_with_tsresol(10, 10_000_000_050UL, false),
  )
  assert_eq(c10.packets[0].ts_sec, 1UL)
  assert_eq(c10.packets[0].ts_nsec, 5U)
  // binary 2^-10 (0x8A): 1024 + 512 = 1.5s
  let cb = @pcapng.parse_pcapng(build_ng_with_tsresol(0x8A, 1536UL, false))
  assert_eq(cb.packets[0].ts_sec, 1UL)
  assert_eq(cb.packets[0].ts_nsec, 500_000_000U)
  // Simple Packet Block (SPB)
  let cspb = @pcapng.parse_pcapng(build_ng_with_tsresol(6, 0UL, true))
  assert_eq(cspb.packets.length(), 1)
  assert_eq(cspb.packets[0].data.length(), 16)
}
