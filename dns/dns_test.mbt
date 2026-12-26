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
