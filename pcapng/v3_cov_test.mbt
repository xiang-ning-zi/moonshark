///|
test "pcapng cov: Simple Packet Block (SPB) and custom/unknown block skipping" {
  let w = @bin.ByteWriter::new(capacity=160)
  // SHB (type 0x0a0d0d0a, len 28, LE magic 0x1a2b3c4d)
  w.write_u32_le(0x0A0D0D0AU)
  w.write_u32_le(28U)
  w.write_u32_le(0x1A2B3C4DU)
  w.write_u16_le(1U)
  w.write_u16_le(0U)
  w.write_u64_le(0xFFFFFFFFFFFFFFFFUL)
  w.write_u32_le(28U)

  // IDB (type 1, len 20, Ethernet=1, snaplen=65535)
  w.write_u32_le(1U)
  w.write_u32_le(20U)
  w.write_u16_le(1U)
  w.write_u16_le(0U)
  w.write_u32_le(65535U)
  w.write_u32_le(20U)

  // Unknown Interface Statistics Block (type 5, len 16) -> skipped cleanly
  w.write_u32_le(5U)
  w.write_u32_le(16U)
  w.write_u32_le(0U)
  w.write_u32_le(16U)

  // SPB (type 3, len 20: hdr(8) + orig_len(4) + 4B payload + trailer(4) = 20)
  w.write_u32_le(3U)
  w.write_u32_le(20U)
  w.write_u32_le(4U)
  w.write_bytes(b"\xde\xad\xbe\xef")
  w.write_u32_le(20U)

  let raw = w.to_bytes()
  let cap = @pcapng.parse_pcapng(raw)
  assert_eq(cap.sections.length(), 1)
  assert_eq(cap.interfaces.length(), 1)
  assert_eq(cap.packets.length(), 1)
  assert_eq(cap.packets[0].data, b"\xde\xad\xbe\xef")
}
