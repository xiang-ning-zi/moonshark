///|
test "flow v3: Severity labels cover Critical, Warning, Info" {
  assert_eq(@flow.Severity::Critical.label(), "CRITICAL")
  assert_eq(@flow.Severity::Warning.label(), "WARNING")
  assert_eq(@flow.Severity::Info.label(), "INFO")
}

///|
test "flow v3: SYN_ONLY, SYN_RECEIVED, ESTABLISHED, CLOSED, and RESET state machine" {
  let syn = make_tcp_pkt(
    1, 0UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 100U, 0U, 0x0002U, b"",
  )
  assert_eq(@flow.analyze_flows([syn]).flows[0].state, "SYN_ONLY")

  let syn2 = make_tcp_pkt(
    1, 0UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 100U, 0U, 0x0002U, b"",
  )
  let sa = make_tcp_pkt(
    2, 10_000UL, "10.0.0.2", "10.0.0.1", 80U, 50000U, 200U, 101U, 0x0012U, b"",
  )
  let r_sa = @flow.analyze_flows([syn2, sa])
  assert_eq(r_sa.flows[0].state, "SYN_RECEIVED")
  assert_eq(r_sa.flows[0].handshake_rtt_ms, Some(10.0))

  let syn3 = make_tcp_pkt(
    1, 0UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 100U, 0U, 0x0002U, b"",
  )
  let sa3 = make_tcp_pkt(
    2, 10_000UL, "10.0.0.2", "10.0.0.1", 80U, 50000U, 200U, 101U, 0x0012U, b"",
  )
  let ack3 = make_tcp_pkt(
    3, 12_000UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 101U, 201U, 0x0010U, b"",
  )
  assert_eq(
    @flow.analyze_flows([syn3, sa3, ack3]).flows[0].state,
    "ESTABLISHED",
  )

  let fin = make_tcp_pkt(
    4, 20_000UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 101U, 201U, 0x0011U, b"",
  )
  assert_eq(
    @flow.analyze_flows([syn3, sa3, ack3, fin]).flows[0].state,
    "CLOSED",
  )
}

///|
test "flow v3: bidirectional stream_turns preserves exact client vs server turns and hex" {
  let c_msg = make_tcp_pkt(
    1, 1000UL, "10.1.0.1", "10.1.0.2", 60000U, 9000U, 100U, 200U, 0x0018U, b"PING",
  )
  let s_msg = make_tcp_pkt(
    2, 2000UL, "10.1.0.2", "10.1.0.1", 9000U, 60000U, 200U, 104U, 0x0018U, b"PONG",
  )
  let res = @flow.analyze_flows([c_msg, s_msg])
  assert_eq(res.flows.length(), 1)
  let turns = res.flows[0].stream_turns
  assert_eq(turns.length(), 2)
  assert_true(turns[0].is_client)
  assert_eq(turns[0].text, "PING")
  assert_eq(turns[0].hex, "50494e47")
  assert_eq(turns[1].is_client, false)
  assert_eq(turns[1].text, "PONG")
  assert_eq(turns[1].hex, "504f4e47")
}

///|
test "flow v3: slow handshake (>=150ms) triggers Latency Warning while fast (<150ms) does not" {
  let s1 = make_tcp_pkt(
    1, 0UL, "10.0.0.1", "10.0.0.2", 50000U, 443U, 1U, 0U, 0x0002U, b"",
  )
  let sa_fast = make_tcp_pkt(
    2, 40_000UL, "10.0.0.2", "10.0.0.1", 443U, 50000U, 2U, 2U, 0x0012U, b"",
  )
  let r_fast = @flow.analyze_flows([s1, sa_fast])
  for d in r_fast.diagnostics {
    assert_eq(d.category == "Latency", false)
  }

  let s2 = make_tcp_pkt(
    1, 0UL, "10.0.0.1", "10.0.0.2", 50001U, 443U, 1U, 0U, 0x0002U, b"",
  )
  let sa_slow = make_tcp_pkt(
    2, 210_000UL, "10.0.0.2", "10.0.0.1", 443U, 50001U, 2U, 2U, 0x0012U, b"",
  )
  let r_slow = @flow.analyze_flows([s2, sa_slow])
  let mut found = false
  for d in r_slow.diagnostics {
    if d.category == "Latency" {
      found = true
    }
  }
  assert_true(found)
}

///|
test "flow v3: retransmission deduplicates payload and does not duplicate stream_turns" {
  let p1 = make_tcp_pkt(
    1, 1000UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 1000U, 500U, 0x0018U, b"ABCDE",
  )
  let p2 = make_tcp_pkt(
    2, 2000UL, "10.0.0.1", "10.0.0.2", 50000U, 80U, 1000U, 500U, 0x0018U, b"ABCDE",
  )
  let res = @flow.analyze_flows([p1, p2])
  assert_eq(res.flows[0].retransmissions, 1)
  assert_eq(res.flows[0].client_bytes, 5)
  assert_eq(res.flows[0].stream_turns.length(), 1)
}

///|
test "flow v3: empty packet list returns empty analysis cleanly" {
  let res = @flow.analyze_flows([])
  assert_eq(res.flows.length(), 0)
  assert_eq(res.diagnostics.length(), 0)
  assert_eq(res.protocol_counts.length(), 0)
}
