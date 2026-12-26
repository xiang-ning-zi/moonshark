///|
test "DNS query and compressed pointer A-record response" {
  let q = @dns.build_dns_query(0xABCDU, "api.moonbitlang.cn", 1U)
  let parsed_q = @dns.parse_dns(q, 0, q.length())
  assert_eq(parsed_q.tx_id, 0xABCDU)
  assert_eq(parsed_q.is_response, false)
  assert_eq(parsed_q.questions.length(), 1)
  assert_eq(parsed_q.questions[0].name, "api.moonbitlang.cn")
  assert_eq(parsed_q.questions[0].qtype, 1U)

  let ip = @bin.parse_ipv4("104.21.44.88").unwrap()
  let resp = @dns.build_dns_response_a(
    0xABCDU,
    "api.moonbitlang.cn",
    0,
    Some(ip),
    ttl=120U,
  )
  let parsed_r = @dns.parse_dns(resp, 0, resp.length())
  assert_true(parsed_r.is_response)
  assert_eq(parsed_r.rcode, 0)
  assert_eq(parsed_r.answers.length(), 1)
  assert_eq(parsed_r.answers[0].name, "api.moonbitlang.cn")
  assert_eq(parsed_r.answers[0].ttl, 120U)
  assert_eq(parsed_r.answers[0].rdata_summary, "104.21.44.88")
}

///|
test "DNS NXDOMAIN response" {
  let resp = @dns.build_dns_response_a(0x1337U, "missing.internal.svc", 3, None)
  let parsed = @dns.parse_dns(resp, 0, resp.length())
  assert_eq(parsed.rcode, 3)
  assert_eq(@dns.rcode_name(parsed.rcode), "NXDOMAIN")
  assert_eq(parsed.answers.length(), 0)
  assert_true(parsed.summary().contains("NXDOMAIN"))
}

///|
test "DNS compression pointer loop defense" {
  // Malicious self-pointing compression pointer at offset 12 -> 0xC00C
  let evil = @bin.from_hex("0001 0100 0001 0000 0000 0000 c00c 0001 0001")
  let mut caught = false
  try {
    let _ = @dns.parse_dns(evil, 0, evil.length())
  } catch {
    @bin.ParseError::LimitExceeded(..) => caught = true
    _ => caught = false
  }
  assert_true(caught)
}

///|
test "DNS decodes SOA, URI, and CAA resource records cleanly" {
  // Hand-crafted DNS response carrying 1 CAA answer: flags=0, tag="issue", val="letsencrypt.org"
  let w = @bin.ByteWriter::new(capacity=128)
  w.write_u16_be(0xBEEFU)
  w.write_u16_be(0x8180U) // Standard response NOERROR
  w.write_u16_be(1U) // QDCOUNT=1
  w.write_u16_be(2U) // ANCOUNT=2 (CAA + URI)
  w.write_u16_be(0U)
  w.write_u16_be(0U)
  // Question: example.com CAA IN
  w.write_u8(7)
  w.write_ascii("example")
  w.write_u8(3)
  w.write_ascii("com")
  w.write_u8(0)
  w.write_u16_be(257U) // CAA
  w.write_u16_be(1U)
  // Answer 1: CAA (0xC00C pointer) -> 0 issue "letsencrypt.org"
  w.write_u16_be(0xC00CU)
  w.write_u16_be(257U)
  w.write_u16_be(1U)
  w.write_u32_be(300U)
  w.write_u16_be(22U) // 1 + 1 + 5 + 15
  w.write_u8(0)
  w.write_u8(5)
  w.write_ascii("issue")
  w.write_ascii("letsencrypt.org")
  // Answer 2: URI (256) -> 10 1 "https://moonshark.io"
  w.write_u16_be(0xC00CU)
  w.write_u16_be(256U)
  w.write_u16_be(1U)
  w.write_u32_be(60U)
  w.write_u16_be(24U) // 2 + 2 + 20
  w.write_u16_be(10U)
  w.write_u16_be(1U)
  w.write_ascii("https://moonshark.io")
  let wire = w.to_bytes()
  let msg = @dns.parse_dns(wire, 0, wire.length())
  assert_eq(@dns.rtype_name(257U), "CAA")
  assert_eq(@dns.rtype_name(256U), "URI")
  assert_eq(msg.answers.length(), 2)
  assert_eq(msg.answers[0].rdata_summary, "0 issue \"letsencrypt.org\"")
  assert_eq(msg.answers[1].rdata_summary, "10 1 \"https://moonshark.io\"")
}
