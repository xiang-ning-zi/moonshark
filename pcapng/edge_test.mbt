///|
test "pcapng: rejects non-pcapng and mismatched trailing block length" {
  assert_eq(@pcapng.is_pcapng(b"\x01\x02\x03\x04"), false)
  let mut bad1 = false
  try {
    let _ = @pcapng.parse_pcapng(
      b"\x01\x02\x03\x04\x05\x06\x07\x08\x09\x0a\x0b\x0c",
    )
  } catch {
    @bin.ParseError::InvalidHeader(..) => bad1 = true
    _ => ()
  }
  assert_true(bad1)

  // Corrupt trailing length in a valid PCAPNG file
  let good = @pcapng.write_pcapng([
    @pcap.make_raw_packet(1, 1735100000UL, 0U, b"\x00\x01\x02\x03"),
  ])
  let w = @bin.ByteWriter::new(capacity=good.length())
  for i = 0; i < good.length() - 1; i = i + 1 {
    w.write_byte(good[i])
  }
  w.write_u8(0xFF) // corrupt last byte of trailing block length
  let corrupted = w.to_bytes()
  let mut bad2 = false
  try {
    let _ = @pcapng.parse_pcapng(corrupted)
  } catch {
    @bin.ParseError::InvalidHeader(..) => bad2 = true
    _ => ()
  }
  assert_true(bad2)
}

///|
test "pcapng: big-endian SHB + IDB + EPB with microsecond ts_resol" {
  let w = @bin.ByteWriter::new(capacity=128)
  // Big-endian SHB (28 bytes)
  w.write_u32_be(0x0A0D0D0AU)
  w.write_u32_be(28U)
  w.write_u32_be(0x1A2B3C4DU) // BE byte-order magic
  w.write_u16_be(1U)
  w.write_u16_be(0U)
  w.write_u64_be(0xFFFFFFFFFFFFFFFFUL)
  w.write_u32_be(28U)
  // Big-endian IDB (20 bytes, Ethernet, default ts_resol=6)
  w.write_u32_be(0x00000001U)
  w.write_u32_be(20U)
  w.write_u16_be(1U)
  w.write_u16_be(0U)
  w.write_u32_be(65535U)
  w.write_u32_be(20U)
  // Big-endian EPB (36 bytes: 12 framing + 20 epb hdr + 4 payload)
  w.write_u32_be(0x00000006U)
  w.write_u32_be(36U)
  w.write_u32_be(0U) // iface 0
  let ts_us = 1735100000_250000UL
  w.write_u32_be(((ts_us >> 32) & 0xFFFFFFFFUL).to_uint())
  w.write_u32_be((ts_us & 0xFFFFFFFFUL).to_uint())
  w.write_u32_be(4U)
  w.write_u32_be(4U)
  w.write_bytes(b"\xde\xad\xbe\xef")
  w.write_u32_be(36U)

  let parsed = @pcapng.parse_pcapng(w.to_bytes())
  assert_eq(parsed.sections[0].little_endian, false)
  assert_eq(parsed.packets.length(), 1)
  assert_eq(parsed.packets[0].ts_sec, 1735100000UL)
  assert_eq(parsed.packets[0].ts_nsec, 250_000_000U)
  assert_eq(parsed.packets[0].data, b"\xde\xad\xbe\xef")
}

///|
test "pcapng: unified parse_any_capture rejects unknown format" {
  let mut caught = false
  try {
    let _ = @pcapng.parse_any_capture(b"not a capture file at all")
  } catch {
    @bin.ParseError::UnsupportedFormat(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}
