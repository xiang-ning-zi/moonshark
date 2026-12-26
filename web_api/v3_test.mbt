///|
test "web_api v3: export_filtered_pcapng_hex from sample and raw hex roundtrips into analyze_hex_json" {
  let res1 = @web_api.export_filtered_pcapng_hex(
    "db_redis_postgres_outage", "", "redis.is_error || pg.is_error",
  )
  let j1 = @json.parse(res1)
  match j1 {
    @json.Json::Object(o) => {
      assert_true(o.get("ok") is Some(@json.Json::True))
      match o.get("hex") {
        Some(@json.Json::String(sliced_hex)) => {
          let back = @web_api.analyze_hex_json(sliced_hex, "")
          assert_true(back.contains("\"total_packets\":2"))
        }
        _ => abort("expected hex string")
      }
    }
    _ => abort("expected object")
  }

  // Also test slicing from uploaded hex capture
  let raw_hex = @web_api.get_sample_hex("ssh_vlan_ipv6_corp")
  let res2 = @web_api.export_filtered_pcapng_hex("", raw_hex, "ssh")
  let j2 = @json.parse(res2)
  match j2 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok object")
  }
  assert_true(res2.contains("\"matched\":2"))
}

///|
test "web_api v3: export_markdown_report works from sample and raw hex" {
  let r1 = @web_api.export_markdown_report(
    "incident_http_502", "", "http.status >= 500",
  )
  let j1 = @json.parse(r1)
  match j1 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok object")
  }
  assert_true(r1.contains("MoonShark Packet Capture Incident Report"))

  let raw_hex = @web_api.get_sample_hex("db_redis_postgres_outage")
  let r2 = @web_api.export_markdown_report("", raw_hex, "")
  let j2 = @json.parse(r2)
  match j2 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok object")
  }
  assert_true(r2.contains("40P01"))
}

///|
test "web_api v3: export error paths return structured ok=false JSON" {
  let e1 = @web_api.export_filtered_pcapng_hex("missing_sample", "", "")
  match @json.parse(e1) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }
  let e2 = @web_api.export_filtered_pcapng_hex(
    "incident_http_502", "", "tcp @@@",
  )
  match @json.parse(e2) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }
  let e3 = @web_api.export_markdown_report("missing_sample", "", "")
  match @json.parse(e3) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }
}
