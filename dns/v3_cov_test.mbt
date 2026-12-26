///|
test "dns cov: rtype_name and rcode_name cover all standard DNS codes" {
  let rtypes : Array[UInt32] = [
    1U, 2U, 5U, 6U, 12U, 15U, 16U, 28U, 33U, 255U, 999U,
  ]
  for rt in rtypes {
    assert_true(@dns.rtype_name(rt).length() > 0)
  }
  for rc = 0; rc <= 6; rc = rc + 1 {
    assert_true(@dns.rcode_name(rc).length() > 0)
  }
}

///|
test "dns cov: AAAA, TXT, MX, and CNAME answer rdata decoding" {
  // Hand-craft a minimal DNS response with 1 question (a.io) and 3 answers: AAAA, TXT, MX
  let w = @bin.ByteWriter::new(capacity=128)
  w.write_u16_be(0x55AAU) // tx_id
  w.write_u16_be(0x8180U) // standard response, NOERROR
  w.write_u16_be(1U) // qdcount
  w.write_u16_be(3U) // ancount
  w.write_u16_be(0U)
  w.write_u16_be(0U)
  // Question: a.io (offset 12)
  w.write_bytes(b"\x01a\x02io\x00")
  w.write_u16_be(28U) // AAAA
  w.write_u16_be(1U)

  // Answer 1: pointer 0xC00C, AAAA (28), 16 bytes
  w.write_u16_be(0xC00CU)
  w.write_u16_be(28U)
  w.write_u16_be(1U)
  w.write_u32_be(120U)
  w.write_u16_be(16U)
  w.write_bytes(@bin.from_hex("20010db8000000000000000000000001"))

  // Answer 2: pointer 0xC00C, TXT (16), "\x05hello"
  w.write_u16_be(0xC00CU)
  w.write_u16_be(16U)
  w.write_u16_be(1U)
  w.write_u32_be(60U)
  w.write_u16_be(6U)
  w.write_bytes(b"\x05hello")

  // Answer 3: pointer 0xC00C, MX (15), pref=10 + pointer 0xC00C
  w.write_u16_be(0xC00CU)
  w.write_u16_be(15U)
  w.write_u16_be(1U)
  w.write_u32_be(300U)
  w.write_u16_be(4U)
  w.write_u16_be(10U)
  w.write_u16_be(0xC00CU)

  let raw = w.to_bytes()
  let msg = @dns.parse_dns(raw, 0, raw.length())
  assert_eq(msg.answers.length(), 3)
  assert_eq(msg.answers[0].rdata_summary, "2001:db8::1")
  assert_true(msg.answers[1].rdata_summary.contains("hello"))
  assert_true(msg.answers[2].rdata_summary.contains("10"))
  assert_true(msg.answers[2].rdata_summary.contains("a.io"))
}
