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

///|
test "PCAPNG DSB (0x0000000A, TLSK) round-trip across padding alignments & unified parse" {
  let frame = @bin.from_hex("aabbccddeeff 112233445566 0800 45000014")
  let pkts = [@pcap.make_raw_packet(1, 1735123456UL, 123_456U, frame)]

  // Test all 4 lengths mod 4 (0, 1, 2, 3) to verify 32-bit padding & exact trailing block length
  let keylogs = [
    "CLIENT_HANDSHAKE_TRAFFIC_SECRET 00112233 44556677\nSERVER_HANDSHAKE_TRAFFIC_SECRET 00112233 8899aabb\n",
    "CLIENT_TRAFFIC_SECRET_0 aabbccdd 11223344", "CLIENT_TRAFFIC_SECRET_0 aabbccdd 112233445",
    "CLIENT_TRAFFIC_SECRET_0 aabbccdd 1122334455",
  ]
  for kl in keylogs {
    let encoded = @pcapng.write_pcapng_with_dsb(
      pkts,
      kl,
      if_name="en0",
      user_appl="MoonShark-DSB",
    )
    assert_true(@pcapng.is_pcapng(encoded))
    let parsed = @pcapng.parse_pcapng(encoded)
    assert_eq(parsed.embedded_keylog, kl)
    assert_eq(parsed.packets.length(), 1)
    assert_eq(parsed.packets[0].data, frame)

    let unified = @pcapng.parse_any_capture(encoded)
    assert_eq(unified.format, @pcapng.CaptureFormat::PcapNg)
    assert_eq(unified.embedded_keylog, kl)

    assert_eq(@pcapng.extract_dsb_keylog(encoded), kl)
  }

  // Optional dsb_keylog~ parameter on write_pcapng produces identical output
  let kl0 = keylogs[0]
  let a = @pcapng.write_pcapng(pkts, dsb_keylog=kl0)
  let b = @pcapng.write_pcapng_with_dsb(pkts, kl0)
  assert_eq(a, b)

  // Verify on-wire block type 0x0000000A (LE: 0a 00 00 00) and TLSK 0x544c534b (LE: 4b 53 4c 54)
  let hex = @bin.to_hex(a)
  assert_true(hex.contains("0a000000"))
  assert_true(hex.contains("4b534c54"))

  // Classic PCAP and PCAPNG without DSB both have empty embedded_keylog
  let no_dsb = @pcapng.write_pcapng(pkts)
  assert_eq(@pcapng.parse_pcapng(no_dsb).embedded_keylog, "")
  assert_eq(@pcapng.extract_dsb_keylog(no_dsb), "")
  let classic = @pcap.write_pcap(pkts)
  assert_eq(@pcapng.parse_any_capture(classic).embedded_keylog, "")
  assert_eq(@pcapng.extract_dsb_keylog(classic), "")
}

///|
test "PCAPNG DSB: multiple TLSK blocks, non-TLSK skipping, big-endian & hostile truncated DSB rejection" {
  // 1. Big-endian PCAPNG with two TLSK DSB blocks + one WireGuard DSB block (0x57474b4c)
  let w = @bin.ByteWriter::new(capacity=256)
  // BE SHB (28B)
  w.write_u32_be(0x0A0D0D0AU)
  w.write_u32_be(28U)
  w.write_u32_be(0x1A2B3C4DU)
  w.write_u16_be(1U)
  w.write_u16_be(0U)
  w.write_u64_be(0xFFFFFFFFFFFFFFFFUL)
  w.write_u32_be(28U)
  // BE DSB #1: TLSK "LINE1" (5 bytes + 3 pad = 8, total_len = 12 + 8 + 8 = 28)
  w.write_u32_be(0x0000000AU)
  w.write_u32_be(28U)
  w.write_u32_be(0x544c534bU)
  w.write_u32_be(5U)
  w.write_ascii("LINE1")
  w.write_zeros(3)
  w.write_u32_be(28U)
  // BE DSB #2: WireGuard secrets type (0x57474b4c), 4 bytes -> skipped cleanly
  w.write_u32_be(0x0000000AU)
  w.write_u32_be(24U)
  w.write_u32_be(0x57474b4cU)
  w.write_u32_be(4U)
  w.write_ascii("WG01")
  w.write_u32_be(24U)
  // BE DSB #3: TLSK "LINE2\n" (6 bytes + 2 pad = 8, total_len = 28)
  w.write_u32_be(0x0000000AU)
  w.write_u32_be(28U)
  w.write_u32_be(0x544c534bU)
  w.write_u32_be(6U)
  w.write_ascii("LINE2\n")
  w.write_zeros(2)
  w.write_u32_be(28U)

  let parsed = @pcapng.parse_pcapng(w.to_bytes())
  assert_eq(parsed.sections[0].little_endian, false)
  assert_eq(parsed.embedded_keylog, "LINE1\nLINE2\n")

  // 2. Hostile DSB #1: body < 8 bytes (truncated DSB header, total_len = 16 -> body = 4B)
  let h1 = @bin.ByteWriter::new(capacity=64)
  h1.write_u32_le(0x0A0D0D0AU)
  h1.write_u32_le(28U)
  h1.write_u32_le(0x1A2B3C4DU)
  h1.write_u16_le(1U)
  h1.write_u16_le(0U)
  h1.write_u64_le(0xFFFFFFFFFFFFFFFFUL)
  h1.write_u32_le(28U)
  h1.write_u32_le(0x0000000AU)
  h1.write_u32_le(16U)
  h1.write_u32_le(0x544c534bU)
  h1.write_u32_le(16U)
  let b1 = h1.to_bytes()
  let r1 : Result[@pcapng.PcapngCapture, @bin.ParseError] = Ok(
    @pcapng.parse_pcapng(b1),
  ) catch {
    e => Err(e)
  }
  assert_true(r1 is Err(@bin.ParseError::InvalidHeader(..)))
  assert_eq(@pcapng.extract_dsb_keylog(b1), "")

  // 3. Hostile DSB #2: secrets_len = 0xFFFFFFFF (integer overflow / OOB read attempt)
  let h2 = @bin.ByteWriter::new(capacity=64)
  h2.write_u32_le(0x0A0D0D0AU)
  h2.write_u32_le(28U)
  h2.write_u32_le(0x1A2B3C4DU)
  h2.write_u16_le(1U)
  h2.write_u16_le(0U)
  h2.write_u64_le(0xFFFFFFFFFFFFFFFFUL)
  h2.write_u32_le(28U)
  h2.write_u32_le(0x0000000AU)
  h2.write_u32_le(24U)
  h2.write_u32_le(0x544c534bU)
  h2.write_u32_le(0xFFFFFFFFU)
  h2.write_u32_le(0U)
  h2.write_u32_le(24U)
  let b2 = h2.to_bytes()
  let r2 : Result[@pcapng.PcapngCapture, @bin.ParseError] = Ok(
    @pcapng.parse_pcapng(b2),
  ) catch {
    e => Err(e)
  }
  assert_true(r2 is Err(@bin.ParseError::InvalidHeader(..)))
  assert_eq(@pcapng.extract_dsb_keylog(b2), "")

  // 4. Hostile DSB #3: secrets_len = 100 in a 24-byte block (body only has 4 bytes after header)
  let h3 = @bin.ByteWriter::new(capacity=64)
  h3.write_u32_le(0x0A0D0D0AU)
  h3.write_u32_le(28U)
  h3.write_u32_le(0x1A2B3C4DU)
  h3.write_u16_le(1U)
  h3.write_u16_le(0U)
  h3.write_u64_le(0xFFFFFFFFFFFFFFFFUL)
  h3.write_u32_le(28U)
  h3.write_u32_le(0x0000000AU)
  h3.write_u32_le(24U)
  h3.write_u32_le(0x544c534bU)
  h3.write_u32_le(100U)
  h3.write_u32_le(0U)
  h3.write_u32_le(24U)
  let b3 = h3.to_bytes()
  let r3 : Result[@pcapng.PcapngCapture, @bin.ParseError] = Ok(
    @pcapng.parse_pcapng(b3),
  ) catch {
    e => Err(e)
  }
  assert_true(r3 is Err(@bin.ParseError::InvalidHeader(..)))
}
