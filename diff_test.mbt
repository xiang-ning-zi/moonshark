///|
test "A/B Capture Diff Engine detects REGRESSION, IMPROVED, and UNCHANGED verdicts + valid JSON" {
  let healthy = @moonshark.analyze_sample("tls_ja3_handshake")
  let incident = @moonshark.analyze_sample("incident_http_502")

  // Healthy -> Incident must flag REGRESSION with negative health score delta & new anomalies
  let reg = @moonshark.diff_reports(
    healthy,
    incident,
    label_a="healthy.pcap",
    label_b="outage.pcapng",
  )
  assert_eq(reg.verdict, "REGRESSION")
  assert_true(reg.health_score_delta < 0)
  assert_true(reg.new_anomalies.length() >= 4)
  assert_eq(reg.resolved_anomalies.length(), 0)
  let reg_json = @moonshark.diff_to_json(reg)
  let parsed = @json.parse(reg_json)
  match parsed {
    @json.Json::Object(o) => assert_true(o.contains("verdict"))
    _ => abort("expected JSON object")
  }
  let cli_txt = @moonshark.format_diff_report(reg)
  assert_true(cli_txt.contains("[REGRESSION]"))
  assert_true(cli_txt.contains("New Anomalies in B"))

  // Incident -> Healthy must flag IMPROVED with resolved anomalies
  let imp = @moonshark.diff_reports(incident, healthy)
  assert_eq(imp.verdict, "IMPROVED")
  assert_true(imp.health_score_delta > 0)
  assert_true(imp.resolved_anomalies.length() >= 4)
  assert_true(@moonshark.format_diff_report(imp).contains("Resolved Anomalies"))

  // Same capture diff -> UNCHANGED
  let raw_a = @samples.sample_tls_ja3_handshake()
  let same = @moonshark.diff_captures(raw_a, raw_a)
  assert_eq(same.verdict, "UNCHANGED")
  assert_eq(same.health_score_delta, 0)
  assert_eq(same.new_anomalies.length(), 0)
  assert_eq(same.resolved_anomalies.length(), 0)
}

///|
test "format_stats_report and for_each_packet streaming early-stop iterator" {
  let inc = @moonshark.analyze_sample("incident_http_502")
  let stats_txt = @moonshark.format_stats_report(inc)
  assert_true(stats_txt.contains("Top Talkers"))
  assert_true(stats_txt.contains("Top Service Ports"))
  assert_true(stats_txt.contains("p50=235ms"))

  // Streaming early-stop stops after inspecting exact 3 frames out of 10
  let raw = @samples.sample_incident_http_502()
  let seen : Array[Int32] = []
  let visited = @moonshark.for_each_packet(raw, fn(p) {
    seen.push(p.index)
    seen.length() < 3
  })
  assert_eq(visited, 3)
  assert_eq(seen, [1, 2, 3])

  // Verify NDJSON export produces valid JSON per line
  let ndjson = @moonshark.format_ndjson_report(inc)
  let lines : Array[String] = []
  let cur = StringBuilder()
  for c in ndjson {
    if c == '\n' {
      lines.push(cur.to_string())
      cur.reset()
    } else {
      cur.write_char(c)
    }
  }
  if cur.to_string().length() > 0 {
    lines.push(cur.to_string())
  }
  assert_eq(lines.length(), 10)
  for ln in lines {
    let parsed = @json.parse(ln)
    assert_true(parsed is @json.Json::Object(_))
  }
}
