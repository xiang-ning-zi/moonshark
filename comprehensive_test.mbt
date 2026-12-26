///|
test "comprehensive: all 15 built-in captures produce mathematically valid JSON via @json.parse" {
  let samples = @moonshark.list_builtin_samples()
  assert_eq(samples.length(), 15)
  for s in samples {
    let report = @moonshark.analyze_sample(s.id)
    assert_true(report.total_packets > 0)
    assert_eq(report.matched_packets, report.total_packets)
    let json_text = @moonshark.report_to_json(report)
    // Verify strict RFC 8259 JSON validity with core @json.parse
    let parsed = @json.parse(json_text)
    match parsed {
      @json.Json::Object(obj) => {
        assert_true(obj.contains("format"))
        assert_true(obj.contains("packets"))
        assert_true(obj.contains("flows"))
        assert_true(obj.contains("diagnostics"))
        assert_true(obj.contains("protocol_counts"))
        assert_true(obj.contains("filter_ast"))
      }
      _ => abort("expected JSON object")
    }
  }
}

///|
test "comprehensive: tls_fatal_cert_expired extracts JA4 and raises TLS Security Critical" {
  let report = @moonshark.analyze_sample(
    "tls_fatal_cert_expired",
    filter_query="tls.ja4 startswith \"t13d\" || tls.alert == \"certificate_expired\"",
  )
  assert_eq(report.format, "PCAPNG")
  assert_eq(report.matched_packets, 2)
  assert_true(report.filter_ast.contains("||"))
  let mut found_tls_crit = false
  for d in report.diagnostics {
    if d.category == "TLS Security" && d.severity == @flow.Severity::Critical {
      found_tls_crit = true
    }
  }
  assert_true(found_tls_crit)
}

///|
test "comprehensive: dhcp_http2_enterprise detects DHCP NAK and HTTP/2 GOAWAY" {
  let report = @moonshark.analyze_sample("dhcp_http2_enterprise")
  assert_eq(report.format, "PCAPNG")
  let mut found_dhcp = false
  let mut found_h2 = false
  for d in report.diagnostics {
    if d.category == "DHCP Provisioning" {
      found_dhcp = true
    }
    if d.category == "HTTP/2 Error" {
      found_h2 = true
    }
  }
  assert_true(found_dhcp)
  assert_true(found_h2)

  // Test CIDR + Set filter together
  let filtered = @moonshark.analyze_sample(
    "dhcp_http2_enterprise",
    filter_query="dhcp || http2.type in {\"SETTINGS\", \"GOAWAY\"}",
  )
  assert_true(filtered.matched_packets >= 6)
}

///|
test "comprehensive: format_cli_report renders summary, diagnostics, flows, and packet table" {
  let report = @moonshark.analyze_sample("incident_http_502")
  let txt = @moonshark.format_cli_report(report)
  assert_true(txt.contains("MoonShark Capture Analysis"))
  assert_true(txt.contains("Automated Diagnostics"))
  assert_true(txt.contains("TCP Flows"))
  assert_true(txt.contains("checkout.shop.internal"))
}

///|
test "comprehensive: unknown sample ID raises informative error" {
  let mut failed = false
  try {
    let _ = @moonshark.analyze_sample("nonexistent_capture_xyz")
  } catch {
    _ => failed = true
  }
  assert_true(failed)
}

///|
test "comprehensive: PCAP and PCAPNG cross-format analysis yields identical packet counts" {
  let orig_pcapng = @samples.sample_incident_http_502()
  let parsed = @pcapng.parse_any_capture(orig_pcapng)
  let as_pcap = @pcap.write_pcap(parsed.packets)
  let r1 = @moonshark.analyze_capture(orig_pcapng)
  let r2 = @moonshark.analyze_capture(as_pcap)
  assert_eq(r1.format, "PCAPNG")
  assert_eq(r2.format, "PCAP")
  assert_eq(r1.total_packets, r2.total_packets)
  assert_eq(r1.flows.length(), r2.flows.length())
  assert_eq(r1.diagnostics.length(), r2.diagnostics.length())
}
