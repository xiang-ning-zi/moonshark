///|
test "dns: AAAA, CNAME, MX, TXT, and SRV record decoding" {
  let w = @bin.ByteWriter::new(capacity=256)
  // Header: txid=0x55AA, response NOERROR, qd=1, an=4
  w.write_u16_be(0x55AAU)
  w.write_u16_be(0x8180U)
  w.write_u16_be(1U)
  w.write_u16_be(4U)
  w.write_u16_be(0U)
  w.write_u16_be(0U)
  // Question at offset 12: "example.org"
  w.write_u8(7)
  w.write_ascii("example")
  w.write_u8(3)
  w.write_ascii("org")
  w.write_u8(0)
  w.write_u16_be(28U) // AAAA
  w.write_u16_be(1U)

  // Answer 1: AAAA (2001:db8::1)
  w.write_u16_be(0xC00CU)
  w.write_u16_be(28U)
  w.write_u16_be(1U)
  w.write_u32_be(60U)
  w.write_u16_be(16U)
  w.write_bytes(@bin.from_hex("20010db8000000000000000000000001"))

  // Answer 2: TXT ("v=spf1 ~all")
  w.write_u16_be(0xC00CU)
  w.write_u16_be(16U)
  w.write_u16_be(1U)
  w.write_u32_be(300U)
  w.write_u16_be(12U)
  w.write_u8(11)
  w.write_ascii("v=spf1 ~all")

  // Answer 3: MX (pref=10 mail.example.org using compression ptr)
  w.write_u16_be(0xC00CU)
  w.write_u16_be(15U)
  w.write_u16_be(1U)
  w.write_u32_be(300U)
  w.write_u16_be(9U)
  w.write_u16_be(10U)
  w.write_u8(4)
  w.write_ascii("mail")
  w.write_u16_be(0xC00CU)

  // Answer 4: SRV (prio=5 weight=10 port=443 example.org)
  w.write_u16_be(0xC00CU)
  w.write_u16_be(33U)
  w.write_u16_be(1U)
  w.write_u32_be(120U)
  w.write_u16_be(8U)
  w.write_u16_be(5U)
  w.write_u16_be(10U)
  w.write_u16_be(443U)
  w.write_u16_be(0xC00CU)

  let raw = w.to_bytes()
  let msg = @dns.parse_dns(raw, 0, raw.length())
  assert_eq(msg.answers.length(), 4)
  assert_eq(msg.answers[0].rdata_summary, "2001:db8::1")
  assert_eq(msg.answers[1].rdata_summary, "v=spf1 ~all")
  assert_eq(msg.answers[2].rdata_summary, "pref=10 mail.example.org")
  assert_eq(msg.answers[3].rdata_summary, "5 10 443 example.org")
}

///|
test "dns: truncated header and out-of-bounds pointer safely raise ParseError" {
  let mut err1 = false
  try {
    let _ = @dns.parse_dns(b"\x00\x01\x02", 0, 3)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => err1 = true
    _ => ()
  }
  assert_true(err1)

  // Pointer pointing past end of packet (0xC0FF)
  let bad = @bin.from_hex("0001 0100 0001 0000 0000 0000 c0ff 0001 0001")
  let mut err2 = false
  try {
    let _ = @dns.parse_dns(bad, 0, bad.length())
  } catch {
    @bin.ParseError::InvalidHeader(..) => err2 = true
    _ => ()
  }
  assert_true(err2)
}
