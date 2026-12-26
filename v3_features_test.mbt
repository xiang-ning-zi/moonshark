///|
test "v3: db_redis_postgres_outage triggers Redis OOM, PostgreSQL 40P01, RST, and populates stream_turns" {
  let report = @moonshark.analyze_sample("db_redis_postgres_outage")
  assert_eq(report.format, "PCAPNG")
  assert_eq(report.total_packets, 15)
  assert_eq(report.flows.length(), 2)

  let mut has_redis_crit = false
  let mut has_pg_crit = false
  let mut has_rst = false
  for d in report.diagnostics {
    if d.category == "Redis Health" && d.severity == @flow.Severity::Critical {
      has_redis_crit = true
    }
    if d.category == "Database Health" && d.severity == @flow.Severity::Critical {
      has_pg_crit = true
    }
    if d.category == "Connection Health" {
      has_rst = true
    }
  }
  assert_true(has_redis_crit)
  assert_true(has_pg_crit)
  assert_true(has_rst)

  // Verify Follow-TCP stream_turns are populated chronologically for both flows
  assert_eq(report.flows[0].stream_turns.length(), 4)
  assert_true(report.flows[0].stream_turns[0].is_client)
  assert_eq(report.flows[0].stream_turns[1].is_client, false)
  assert_true(report.flows[0].stream_turns[3].text.contains("OOM"))

  assert_eq(report.flows[1].stream_turns.length(), 4)
  assert_true(report.flows[1].stream_turns[0].text.contains("SELECT balance"))
  assert_true(report.flows[1].stream_turns[3].text.contains("deadlock"))
}

///|
test "v3: ssh_vlan_ipv6_corp dissects VLAN 100, IPv6/ICMPv6, IPv6 HTTP, and flags legacy SSH-1.99" {
  let report = @moonshark.analyze_sample("ssh_vlan_ipv6_corp")
  assert_eq(report.format, "PCAPNG")
  assert_eq(report.total_packets, 7)

  let mut has_ssh_warn = false
  for d in report.diagnostics {
    if d.category == "SSH Security" && d.severity == @flow.Severity::Warning {
      has_ssh_warn = true
    }
  }
  assert_true(has_ssh_warn)

  // Frame 1 carries VLAN 100
  assert_eq(report.packets[0].link.unwrap().vlans[0].vid, 100)
  // Frame 6 is ICMPv6 Neighbor Solicitation
  assert_eq(report.packets[5].protocol, "ICMPv6")
  // Frame 7 is IPv6 HTTP GET /healthz
  assert_eq(report.packets[6].protocol, "HTTP")
  assert_eq(report.packets[6].http.unwrap().uri, "/healthz")
}

///|
test "v3: export_filtered_pcapng slices HTTP 502 outage cleanly and roundtrips back into analyze_capture" {
  let raw = @samples.sample_incident_http_502()
  let (sliced, count) = @moonshark.export_filtered_pcapng(
    raw, "tcp.retrans || http.status >= 500",
  )
  assert_eq(count, 2)
  assert_true(@pcapng.is_pcapng(sliced))

  let reanalyzed = @moonshark.analyze_capture(sliced)
  assert_eq(reanalyzed.format, "PCAPNG")
  assert_eq(reanalyzed.total_packets, 2)
  assert_eq(reanalyzed.packets[0].protocol, "HTTP")
  assert_eq(reanalyzed.packets[1].http.unwrap().status_code, 502)
}

///|
test "v3: export_filtered_pcapng slices Redis OOM + PostgreSQL 40P01 errors accurately" {
  let raw = @samples.sample_db_redis_postgres_outage()
  let (sliced, count) = @moonshark.export_filtered_pcapng(
    raw, "redis.is_error || pg.sqlstate == \"40P01\"",
  )
  assert_eq(count, 2)
  let r = @moonshark.analyze_capture(sliced)
  assert_eq(r.total_packets, 2)
  assert_eq(r.packets[0].protocol, "Redis")
  assert_eq(r.packets[1].protocol, "PostgreSQL")
}

///|
test "v3: export_filtered_pcapng handles empty filter (all) and zero-match filter" {
  let raw = @samples.sample_tls_ja3_handshake()
  let (all_bytes, all_cnt) = @moonshark.export_filtered_pcapng(raw, "   ")
  assert_eq(all_cnt, 9)
  assert_eq(@moonshark.analyze_capture(all_bytes).total_packets, 9)

  let (none_bytes, none_cnt) = @moonshark.export_filtered_pcapng(
    raw, "tcp.port == 9999",
  )
  assert_eq(none_cnt, 0)
  assert_eq(@moonshark.analyze_capture(none_bytes).total_packets, 0)
}

///|
test "v3: format_markdown_report outputs structured tables for outage and healthy captures" {
  let outage = @moonshark.analyze_sample(
    "db_redis_postgres_outage",
    filter_query="redis || pg",
  )
  let md = @moonshark.format_markdown_report(outage)
  assert_true(md.contains("# MoonShark Packet Capture Incident Report"))
  assert_true(md.contains("## Automated Diagnostics"))
  assert_true(md.contains("## Stateful TCP Flows"))
  assert_true(md.contains("## Packet Summary"))
  assert_true(md.contains("Compiled Filter AST"))
  assert_true(md.contains("Redis Health"))
  assert_true(md.contains("Database Health"))

  let healthy = @moonshark.analyze_sample("tls_ja3_handshake")
  let md_ok = @moonshark.format_markdown_report(healthy)
  assert_true(md_ok.contains("No network or protocol anomalies detected."))
}

///|
test "v3: report_to_json serializes stream_turns cleanly as strict RFC 8259 JSON" {
  let report = @moonshark.analyze_sample("db_redis_postgres_outage")
  let js = @moonshark.report_to_json(report)
  assert_true(js.contains("\"stream_turns\""))
  let parsed = @json.parse(js)
  match parsed {
    @json.Json::Object(o) => assert_true(o.contains("flows"))
    _ => abort("expected JSON object")
  }
}
