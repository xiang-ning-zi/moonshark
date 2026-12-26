///|
test "v1.0: mysql_mqtt_iot_breach triggers MySQL ERR, MQTT refusal, Cleartext Password Leak, and low grade" {
  let r = @moonshark.analyze_sample("mysql_mqtt_iot_breach")
  assert_eq(r.total_packets, 12)
  assert_eq(r.flows.length(), 2)
  let mut has_mysql = false
  let mut has_mqtt = false
  let mut has_leak = false
  for d in r.diagnostics {
    if d.category == "Database Health" {
      has_mysql = true
    }
    if d.category == "IoT Security" {
      has_mqtt = true
    }
    if d.category == "Data Leak" {
      has_leak = true
    }
  }
  assert_true(has_mysql)
  assert_true(has_mqtt)
  assert_true(has_leak)
  assert_true(r.health_score <= 50)
}

///|
test "v1.0: security_pentest_exfil fires Port Scan + DNS Exfiltration + Cleartext Secret Leak simultaneously" {
  let r = @moonshark.analyze_sample("security_pentest_exfil")
  assert_eq(r.total_packets, 9)
  let mut has_scan = false
  let mut has_dns_exfil = false
  let mut has_leak = false
  for d in r.diagnostics {
    if d.title.contains("Port Scan") {
      has_scan = true
    }
    if d.title.contains("DNS Exfiltration") {
      has_dns_exfil = true
    }
    if d.category == "Data Leak" {
      has_leak = true
      assert_eq(d.packet_indices.length(), 2) // HTTP Bearer + Redis AUTH
    }
  }
  assert_true(has_scan)
  assert_true(has_dns_exfil)
  assert_true(has_leak)
  assert_true(r.health_score <= 40)
}

///|
test "v1.0: grpc_protobuf_microservices achieves A+ (100/100) health and decodes schemaless Protobuf" {
  let r = @moonshark.analyze_sample("grpc_protobuf_microservices")
  assert_eq(r.total_packets, 7)
  assert_eq(r.diagnostics.length(), 0)
  assert_eq(r.health_score, 100)
  assert_eq(r.health_grade, "A+")
  assert_eq(r.packets[4].protocol, "gRPC")
  assert_true(r.packets[4].info.contains("checkout-svc"))
  assert_true(r.packets[5].info.contains("APPROVED"))
}

///|
test "v1.0: single-file 1,000-packet synthetic PCAPNG stress benchmark & filtered slicing" {
  let raw = @samples.generate_synthetic_capture(1000)
  assert_true(@pcapng.is_pcapng(raw))
  let report = @moonshark.analyze_capture(raw)
  assert_eq(report.total_packets, 1000)
  assert_eq(report.matched_packets, 1000)
  assert_true(report.protocol_counts.length() == 5)

  // Slice only gRPC frames -> exactly 200 packets out of 1,000!
  let (grpc_only, cnt) = @moonshark.export_filtered_pcapng(raw, "grpc")
  assert_eq(cnt, 200)
  let re = @moonshark.analyze_capture(grpc_only)
  assert_eq(re.total_packets, 200)
  assert_eq(re.packets[0].protocol, "gRPC")
}

///|
test "v1.0: format_csv_report produces RFC 4180 CSV with exact row count" {
  let r = @moonshark.analyze_sample("incident_http_502")
  let csv = @moonshark.format_csv_report(r)
  assert_true(
    csv.has_prefix(
      "No,TimeMs,Source,Destination,Protocol,Length,FlowId,Retransmission,OutOfOrder,ZeroWindow,Info\n",
    ),
  )
  let mut lines = 0
  for c in csv {
    if c == '\n' {
      lines += 1
    }
  }
  assert_eq(lines, 11) // 1 header + 10 packets
  assert_true(csv.contains("\"HTTP\""))
}

///|
test "v1.0: format_mermaid_sequence renders participants, normal arrows, anomaly arrows, and 50-frame cap" {
  let r = @moonshark.analyze_sample("incident_http_502")
  let mm = @moonshark.format_mermaid_sequence(r)
  assert_true(mm.has_prefix("sequenceDiagram\n"))
  assert_true(mm.contains("participant H0"))
  assert_true(mm.contains("->>"))
  assert_true(mm.contains("--x")) // retransmission / zero-window arrow

  // Verify 50-frame cap on large capture
  let big = @moonshark.analyze_capture(@samples.generate_synthetic_capture(120))
  let mm_big = @moonshark.format_mermaid_sequence(big)
  assert_true(mm_big.contains("#50 "))
  assert_eq(mm_big.contains("#51 "), false)
}

///|
test "v1.0: deterministic 100-iteration binary fuzzing never panics across PCAP/PCAPNG and L2-L7 dissector" {
  // Deterministic xorshift32 PRNG
  let mut seed : UInt32 = 0xDEADBEEFU
  let next_byte = fn() -> Byte {
    seed = seed ^ (seed << 13)
    seed = seed ^ (seed >> 17)
    seed = seed ^ (seed << 5)
    (seed & 0xFFU).to_byte()
  }

  // 1) 50 completely random byte buffers fed into parse_any_capture AND dissect_packet
  for i = 0; i < 50; i = i + 1 {
    let blen = (i * 7 + 3) % 180
    let w = @bin.ByteWriter::new(capacity=blen)
    for _k = 0; _k < blen; _k = _k + 1 {
      w.write_byte(next_byte())
    }
    let buf = w.to_bytes()
    // parse_any_capture must cleanly return Ok or raise ParseError (never abort/panic)
    let _ : Result[@pcapng.UnifiedCapture, @bin.ParseError] = Ok(
      @pcapng.parse_any_capture(buf),
    ) catch {
      e => Err(e)
    }
    // dissect_packet must NEVER fail and must preserve layer offset bounds
    let dp = @packet.dissect_packet(@pcap.make_raw_packet(i + 1, 1UL, 0U, buf))
    for l in dp.layers {
      assert_true(l.offset >= 0)
      assert_true(l.length >= 0)
      assert_true(l.offset + l.length <= buf.length())
    }
  }

  // 2) 50 bit-mutated & truncated variants of real multi-protocol frames
  let base_cap = @pcapng.parse_any_capture(
    @samples.sample_mysql_mqtt_iot_breach(),
  )
  for i = 0; i < 50; i = i + 1 {
    let orig = base_cap.packets[i % base_cap.packets.length()].data
    let cut = if orig.length() > 1 {
      (i * 11 + 5) % orig.length()
    } else {
      orig.length()
    }
    let w = @bin.ByteWriter::new(capacity=cut)
    for k = 0; k < cut; k = k + 1 {
      let b = orig[k]
      if k == cut / 2 {
        w.write_byte((b.to_int() ^ 0xFF).to_byte())
      } else {
        w.write_byte(b)
      }
    }
    let mutated = w.to_bytes()
    let dp = @packet.dissect_packet(
      @pcap.make_raw_packet(i + 1, 1UL, 0U, mutated),
    )
    for l in dp.layers {
      assert_true(l.offset >= 0 && l.offset + l.length <= mutated.length())
    }
  }
}

///|
test "v1.0: frame.anomaly filter works accurately after stateful flow analysis" {
  let r = @moonshark.analyze_sample(
    "incident_http_502",
    filter_query="frame.anomaly == true",
  )
  assert_eq(r.matched_packets, 2) // 1 retransmission + 1 zero-window
}
