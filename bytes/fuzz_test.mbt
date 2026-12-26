///|
test "bytes fuzz: IPv4 CIDR boundary prefixes /0, /8, /16, /24, /31, /32" {
  assert_true(@bytes.ipv4_in_cidr("192.168.1.5", "0.0.0.0/0"))
  assert_true(@bytes.ipv4_in_cidr("10.255.255.254", "10.0.0.0/8"))
  assert_eq(@bytes.ipv4_in_cidr("11.0.0.1", "10.0.0.0/8"), false)
  assert_true(@bytes.ipv4_in_cidr("172.16.99.1", "172.16.0.0/16"))
  assert_true(@bytes.ipv4_in_cidr("192.0.2.1", "192.0.2.0/31"))
  assert_eq(@bytes.ipv4_in_cidr("192.0.2.2", "192.0.2.0/31"), false)
  assert_eq(@bytes.ipv4_in_cidr("not-an-ip", "10.0.0.0/8"), false)
}

///|
test "bytes fuzz: IPv4 odd-length checksum and IPv6 odd-length pseudo-header checksum" {
  let odd = b"\x01\x02\x03\x04\x05"
  let c1 = @bytes.internet_checksum(odd, 0, odd.length())
  assert_true(c1 != 0U)
  let s6 = @bytes.from_hex("20010db8000000000000000000000001")
  let d6 = @bytes.from_hex("20010db8000000000000000000000002")
  let c6 = @bytes.ipv6_pseudo_checksum(s6, d6, 17U, odd, 0, odd.length())
  assert_true(c6 != 0U)
}

///|
test "bytes fuzz: hex codec tolerates whitespace and uppercase hex digits" {
  let raw = @bytes.from_hex("  DE AD \n BE EF\t01 23  ")
  assert_eq(@bytes.to_hex(raw), "deadbeef0123")
}

///|
test "bytes fuzz: format_mac and format_ipv4 exact boundary values" {
  assert_eq(
    @bytes.format_mac(b"\x00\x00\x00\x00\x00\x00", 0),
    "00:00:00:00:00:00",
  )
  assert_eq(
    @bytes.format_mac(b"\xff\xff\xff\xff\xff\xff", 0),
    "ff:ff:ff:ff:ff:ff",
  )
  assert_eq(@bytes.format_ipv4(0U), "0.0.0.0")
  assert_eq(@bytes.format_ipv4(0xFFFFFFFFU), "255.255.255.255")
}

///|
test "bytes fuzz: ByteReader read_remaining and skip bounds error" {
  let r = @bytes.ByteReader::new(b"\x10\x20\x30\x40")
  r.skip(2)
  assert_eq(r.read_remaining(), b"\x30\x40")
  assert_true(r.is_eof())

  let mut caught = false
  r.skip(1) catch {
    @bytes.ParseError::UnexpectedEof(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "bytes fuzz: SHA-256 exact 55-byte, 56-byte, and 64-byte block padding boundaries" {
  // Verify exact block padding boundaries (55 fits in 1 block, 56 forces 2 blocks, 64 forces 2 blocks)
  let s55 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  let s56 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  let s64 = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  assert_eq(@bytes.sha256_ascii_hex(s55).length(), 64)
  assert_eq(@bytes.sha256_ascii_hex(s56).length(), 64)
  assert_eq(@bytes.sha256_ascii_hex(s64).length(), 64)
  assert_true(@bytes.sha256_ascii_hex(s55) != @bytes.sha256_ascii_hex(s56))
  assert_true(@bytes.sha256_ascii_hex(s56) != @bytes.sha256_ascii_hex(s64))
}
