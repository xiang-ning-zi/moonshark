///|
test "byte reader and writer roundtrip BE and LE" {
  let w = @bytes.ByteWriter::new()
  w.write_u8(0xAB)
  w.write_u16_be(0x1234U)
  w.write_u16_le(0x5678U)
  w.write_u24_be(0xABCDEFU)
  w.write_u32_be(0xDEADBEEFU)
  w.write_u32_le(0x01020304U)
  w.write_u64_be(0x0123456789ABCDEFUL)
  w.write_u64_le(0xFEDCBA9876543210UL)
  let raw = w.to_bytes()
  assert_eq(raw.length(), 32)
  let r = @bytes.ByteReader::new(raw)
  assert_eq(r.read_u8_int(), 0xAB)
  assert_eq(r.read_u16_be(), 0x1234U)
  assert_eq(r.read_u16_le(), 0x5678U)
  assert_eq(r.read_u24_be(), 0xABCDEFU)
  assert_eq(r.read_u32_be(), 0xDEADBEEFU)
  assert_eq(r.read_u32_le(), 0x01020304U)
  assert_eq(r.read_u64_be(), 0x0123456789ABCDEFUL)
  assert_eq(r.read_u64_le(), 0xFEDCBA9876543210UL)
  assert_true(r.is_eof())
}

///|
test "byte reader rejects truncated input" {
  let raw = @bytes.from_hex("0102")
  let r = @bytes.ByteReader::new(raw)
  let mut caught = false
  try {
    let _ = r.read_u32_be()
  } catch {
    @bytes.ParseError::UnexpectedEof(offset=0, needed=4, remaining=2) =>
      caught = true
    _ => caught = false
  }
  assert_true(caught)
}

///|
test "hex encoding, MAC, IPv4, and RFC 5952 IPv6 formatting" {
  let mac = @bytes.from_hex("de:ad:be:ef:00:01")
  assert_eq(@bytes.format_mac(mac, 0), "de:ad:be:ef:00:01")
  assert_eq(@bytes.parse_ipv4("192.168.1.42"), Some(0xC0A8012AU))
  assert_eq(@bytes.format_ipv4(0xC0A8012AU), "192.168.1.42")
  assert_eq(@bytes.parse_ipv4("999.1.1.1"), None)
  let v6_loopback = @bytes.from_hex("00000000000000000000000000000001")
  assert_eq(@bytes.format_ipv6(v6_loopback, 0), "::1")
  let v6_doc = @bytes.from_hex("20010db8000000000000ff0000428329")
  assert_eq(@bytes.format_ipv6(v6_doc, 0), "2001:db8::ff00:42:8329")
}

///|
test "RFC 1071 IPv4 header checksum" {
  // Standard RFC 1071 / Wikipedia IPv4 header example
  let hdr = @bytes.from_hex("4500 0073 0000 4000 4011 b861 c0a8 0001 c0a8 00c7")
  assert_eq(@bytes.internet_checksum(hdr, 0, hdr.length()), 0U)
  let hdr_zero = @bytes.from_hex(
    "4500 0073 0000 4000 4011 0000 c0a8 0001 c0a8 00c7",
  )
  assert_eq(@bytes.internet_checksum(hdr_zero, 0, hdr_zero.length()), 0xB861U)
}

///|
test "RFC 1321 MD5 official test suite vectors" {
  assert_eq(@bytes.md5_ascii_hex(""), "d41d8cd98f00b204e9800998ecf8427e")
  assert_eq(@bytes.md5_ascii_hex("a"), "0cc175b9c0f1b6a831c399e269772661")
  assert_eq(@bytes.md5_ascii_hex("abc"), "900150983cd24fb0d6963f7d28e17f72")
  assert_eq(
    @bytes.md5_ascii_hex("message digest"),
    "f96b697d7cb7938d525a2f31aaf161d0",
  )
  assert_eq(
    @bytes.md5_ascii_hex("abcdefghijklmnopqrstuvwxyz"),
    "c3fcd3d76192e4007dfb496cca67e13b",
  )
  assert_eq(
    @bytes.md5_ascii_hex(
      "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789",
    ),
    "d174ab98d277d9f5a5611c2c9f419d9f",
  )
  assert_eq(
    @bytes.md5_ascii_hex(
      "12345678901234567890123456789012345678901234567890123456789012345678901234567890",
    ),
    "57edf4a22be3c955ac49da2e2107b67a",
  )
}

///|
test "hex dump formatting" {
  let w = @bytes.ByteWriter::new()
  w.write_ascii("GET / HTTP/1.1\r\n")
  let dump = @bytes.format_hex_dump(w.to_bytes())
  assert_true(dump.contains("0000  47 45 54 20"))
  assert_true(dump.contains("|GET / HTTP/1.1..|"))
}

///|
test "FIPS 180-4 SHA-256 official test vectors" {
  assert_eq(
    @bytes.sha256_ascii_hex(""),
    "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
  )
  assert_eq(
    @bytes.sha256_ascii_hex("abc"),
    "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
  )
  assert_eq(
    @bytes.sha256_ascii_hex(
      "abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq",
    ),
    "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1",
  )
}

///|
test "IPv4 CIDR subnet matching" {
  assert_true(@bytes.ipv4_in_cidr("10.12.4.88", "10.12.0.0/16"))
  assert_true(@bytes.ipv4_in_cidr("192.168.1.254", "192.168.1.0/24"))
  assert_eq(@bytes.ipv4_in_cidr("10.13.4.88", "10.12.0.0/16"), false)
  assert_true(@bytes.ipv4_in_cidr("1.2.3.4", "0.0.0.0/0"))
}
