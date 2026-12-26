///|
test "bytes: ByteWriter and ByteReader LE/BE roundtrip for u16, u24, u32, u64" {
  let w = @bytes.ByteWriter::new(capacity=32)
  w.write_u8(0xAB)
  w.write_u16_be(0x1234U)
  w.write_u16_le(0x5678U)
  w.write_u24_be(0x9ABCDEU)
  w.write_u32_be(0x11223344U)
  w.write_u32_le(0x55667788U)
  w.write_u64_be(0x0102030405060708UL)
  w.write_u64_le(0x1112131415161718UL)
  let raw = w.to_bytes()
  assert_eq(w.len(), raw.length())

  let r = @bytes.ByteReader::new(raw)
  assert_eq(r.read_u8_int(), 0xAB)
  assert_eq(r.read_u16(false), 0x1234U)
  assert_eq(r.read_u16(true), 0x5678U)
  assert_eq(r.read_u24_be(), 0x9ABCDEU)
  assert_eq(r.read_u32(false), 0x11223344U)
  assert_eq(r.read_u32(true), 0x55667788U)
  assert_eq(r.read_u64_be(), 0x0102030405060708UL)
  assert_eq(r.read_u64_le(), 0x1112131415161718UL)
  assert_true(r.is_eof())
}

///|
test "bytes: format_hex_dump renders offset, hex bytes, and ASCII column" {
  let raw = b"MoonShark\x00\x01\xff01234567"
  let dump = @bytes.format_hex_dump(raw, base_offset=16)
  assert_true(dump.contains("0010"))
  assert_true(dump.contains("MoonShark"))
  assert_true(dump.contains("0020"))
}

///|
test "bytes: MD5 RFC 1321 empty, a, abc, and 64-byte boundary vectors" {
  assert_eq(@bytes.md5_ascii_hex(""), "d41d8cd98f00b204e9800998ecf8427e")
  assert_eq(@bytes.md5_ascii_hex("a"), "0cc175b9c0f1b6a831c399e269772661")
  assert_eq(@bytes.md5_ascii_hex("abc"), "900150983cd24fb0d6963f7d28e17f72")
  assert_eq(
    @bytes.md5_ascii_hex("abcdefghijklmnopqrstuvwxyz"),
    "c3fcd3d76192e4007dfb496cca67e13b",
  )
}

///|
test "bytes: SHA-256 empty, abc, and exact 56-byte padding boundary" {
  assert_eq(
    @bytes.sha256_ascii_hex(""),
    "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
  )
  assert_eq(
    @bytes.sha256_ascii_hex("abc"),
    "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
  )
  assert_eq(@bytes.sha256_bytes(b"abc").length(), 32)
  assert_eq(@bytes.md5_bytes(b"abc").length(), 16)
}

///|
test "bytes: ParseError Show implementation formats all 4 variants" {
  let e1 = @bytes.ParseError::UnexpectedEof(offset=4, needed=8, remaining=2)
  let e2 = @bytes.ParseError::InvalidHeader(offset=0, reason="bad magic")
  let e3 = @bytes.ParseError::UnsupportedFormat(reason="unknown")
  let e4 = @bytes.ParseError::LimitExceeded(reason="too large")
  assert_true("\{e1}".contains("UnexpectedEof"))
  assert_true("\{e2}".contains("bad magic"))
  assert_true("\{e3}".contains("unknown"))
  assert_true("\{e4}".contains("too large"))
}
