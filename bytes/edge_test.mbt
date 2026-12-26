///|
test "bytes: empty and single-byte readers and boundary checks" {
  let r = @bytes.ByteReader::new(b"")
  assert_true(r.is_eof())
  assert_eq(r.remaining(), 0)
  let mut err1 = false
  try {
    let _ = r.read_u8()
  } catch {
    @bytes.ParseError::UnexpectedEof(..) => err1 = true
    _ => ()
  }
  assert_true(err1)

  let r2 = @bytes.ByteReader::new(b"\x42")
  assert_eq(r2.peek_u8(), b'\x42')
  assert_eq(r2.read_u8_int(), 0x42)
  assert_true(r2.is_eof())
}

///|
test "bytes: from_range out of bounds raises UnexpectedEof" {
  let mut caught = false
  try {
    let _ = @bytes.ByteReader::from_range(b"\x01\x02\x03", 2, 5)
  } catch {
    @bytes.ParseError::UnexpectedEof(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "bytes: sub_reader and seek_abs boundaries" {
  let raw = @bytes.from_hex("102030405060")
  let r = @bytes.ByteReader::new(raw)
  r.skip(1)
  let sub = r.sub_reader(3)
  assert_eq(sub.offset(), 1)
  assert_eq(sub.relative_offset(), 0)
  assert_eq(sub.read_u8_int(), 0x20)
  assert_eq(sub.relative_offset(), 1)
  sub.seek_abs(1)
  assert_eq(sub.read_u16_be(), 0x2030U)
  let mut bad_seek = false
  sub.seek_abs(10) catch {
    @bytes.ParseError::InvalidHeader(..) => bad_seek = true
    _ => ()
  }
  assert_true(bad_seek)
}

///|
test "bytes: from_hex rejects odd nibbles and bad characters" {
  let mut odd = false
  try {
    let _ = @bytes.from_hex("abc")
  } catch {
    @bytes.ParseError::InvalidHeader(..) => odd = true
    _ => ()
  }
  assert_true(odd)

  let mut bad = false
  try {
    let _ = @bytes.from_hex("zz")
  } catch {
    @bytes.ParseError::InvalidHeader(..) => bad = true
    _ => ()
  }
  assert_true(bad)
}

///|
test "bytes: IPv4 edge cases and CIDR invalid strings" {
  assert_eq(@bytes.parse_ipv4("0.0.0.0"), Some(0U))
  assert_eq(@bytes.parse_ipv4("255.255.255.255"), Some(0xFFFFFFFFU))
  assert_eq(@bytes.parse_ipv4("1.2.3"), None)
  assert_eq(@bytes.parse_ipv4("1.2.3.4.5"), None)
  assert_eq(@bytes.parse_ipv4("1.2.a.4"), None)
  assert_eq(@bytes.parse_ipv4(""), None)
  assert_eq(@bytes.parse_ipv4_cidr("10.0.0.1/33"), None)
  assert_eq(@bytes.parse_ipv4_cidr("10.0.0.1/"), None)
  assert_eq(@bytes.parse_ipv4_cidr("10.0.0.1"), None)
  assert_true(@bytes.ipv4_in_cidr("10.0.0.1", "10.0.0.1/32"))
  assert_eq(@bytes.ipv4_in_cidr("10.0.0.2", "10.0.0.1/32"), false)
}

///|
test "bytes: IPv6 all-zeros, link-local, and no-compression addresses" {
  let zeros = @bytes.from_hex("00000000000000000000000000000000")
  assert_eq(@bytes.format_ipv6(zeros, 0), "::")
  let ll = @bytes.from_hex("fe80000000000000020c29fffe68223c")
  assert_eq(@bytes.format_ipv6(ll, 0), "fe80::20c:29ff:fe68:223c")
  let full = @bytes.from_hex("20010db8000100020003000400050006")
  assert_eq(@bytes.format_ipv6(full, 0), "2001:db8:1:2:3:4:5:6")
}

///|
test "bytes: IPv6 pseudo-header checksum and ASCII lossy decoding" {
  let s = @bytes.from_hex("20010db8000000000000000000000001")
  let d = @bytes.from_hex("20010db8000000000000000000000002")
  let seg = @bytes.from_hex("8000000012340001")
  let cs = @bytes.ipv6_pseudo_checksum(s, d, 58U, seg, 0, seg.length())
  assert_true(cs != 0U)
  let raw = @bytes.from_hex("41 00 ff 42 0a")
  assert_eq(@bytes.bytes_to_ascii_lossy(raw, 0, raw.length()), "A..B\n")
  assert_eq(@bytes.bytes_to_raw_ascii(raw, 0, raw.length()).length(), 5)
}

///|
test "bytes: SHA-256 multi-block (>64B) NIST vector" {
  let msg = "abcdefghbcdefghicdefghijdefghijkefghijklfghijklmghijklmnhijklmnoijklmnopjklmnopqklmnopqrlmnopqrsmnopqrstnopqrstu"
  assert_eq(
    @bytes.sha256_ascii_hex(msg),
    "cf5b16a778af8380036ce59e7b0492370b249b11e8f07a51afac45037afee9d1",
  )
}
