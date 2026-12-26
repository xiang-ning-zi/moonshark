///|
test "flow v4: HTTP X-API-Key header and password= URI trigger Critical Data Leak diagnostic" {
  let p1 = make_tcp_pkt(
    1, 1000UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 100U, 200U, 0x0018U, b"GET /login?password=hunter2 HTTP/1.1\r\nHost: legacy.local\r\n\r\n",
  )
  let p2 = make_tcp_pkt(
    2, 2000UL, "10.0.0.1", "10.0.0.2", 50001U, 80U, 100U, 200U, 0x0018U, b"GET /v1/data HTTP/1.1\r\nHost: api.local\r\nX-API-Key: secret_999\r\n\r\n",
  )
  let res = @flow.analyze_flows([p1, p2])
  let mut found_leak = false
  for d in res.diagnostics {
    if d.category == "Data Leak" && d.packet_indices.length() == 2 {
      found_leak = true
    }
  }
  assert_true(found_leak)
  assert_eq(res.health_score, 80)
  assert_eq(res.health_grade, "B")
}

///|
test "flow v4: port scan threshold (<5 ports ok vs >=5 distinct ports triggers Threat Intel)" {
  let pkts : Array[@packet.DissectedPacket] = []
  let ports : Array[UInt32] = [22U, 80U, 443U, 3306U]
  for i = 0; i < ports.length(); i = i + 1 {
    pkts.push(
      make_tcp_pkt(
        i + 1,
        (i * 1000).to_uint64(),
        "203.0.113.99",
        "10.0.0.50",
        (50000 + i).reinterpret_as_uint(),
        ports[i],
        1000U,
        0U,
        0x0002U,
        b"",
      ),
    )
  }
  let r4 = @flow.analyze_flows(pkts)
  for d in r4.diagnostics {
    assert_eq(d.title.contains("Port Scan"), false)
  }

  pkts.push(
    make_tcp_pkt(
      5, 5000UL, "203.0.113.99", "10.0.0.50", 50005U, 6379U, 1000U, 0U, 0x0002U,
      b"",
    ),
  )
  let r5 = @flow.analyze_flows(pkts)
  let mut detected = false
  for d in r5.diagnostics {
    if d.title.contains("Port Scan") {
      detected = true
    }
  }
  assert_true(detected)
}

///|
test "flow v4: healthy capture achieves A+ (100/100) health score" {
  let res = @flow.analyze_flows([])
  assert_eq(res.health_score, 100)
  assert_eq(res.health_grade, "A+")
}
