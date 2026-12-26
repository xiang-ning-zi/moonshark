///|
test "web_api v4: export_csv_report works from sample, raw hex, and rejects bad inputs" {
  let r1 = @web_api.export_csv_report("grpc_protobuf_microservices", "", "grpc")
  match @json.parse(r1) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok")
  }
  assert_true(r1.contains("No,TimeMs,Source"))

  let hex = @web_api.get_sample_hex("mysql_mqtt_iot_breach")
  let r2 = @web_api.export_csv_report("", hex, "mysql")
  match @json.parse(r2) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok")
  }

  let bad = @web_api.export_csv_report("nonexistent", "", "")
  match @json.parse(bad) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }
}

///|
test "web_api v4: export_mermaid_sequence works from sample, raw hex, and rejects bad inputs" {
  let r1 = @web_api.export_mermaid_sequence("security_pentest_exfil", "", "")
  match @json.parse(r1) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok")
  }
  assert_true(r1.contains("sequenceDiagram"))

  let hex = @web_api.get_sample_hex("grpc_protobuf_microservices")
  let r2 = @web_api.export_mermaid_sequence("", hex, "")
  match @json.parse(r2) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok")
  }

  let bad = @web_api.export_mermaid_sequence("missing", "", "")
  match @json.parse(bad) {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }
}

///|
test "web_api v4: run_synthetic_bench_json parses single 500-packet capture cleanly" {
  let res = @web_api.run_synthetic_bench_json(500)
  match @json.parse(res) {
    @json.Json::Object(o) => {
      assert_true(o.get("ok") is Some(@json.Json::True))
      assert_true(o.contains("packets"))
      assert_true(o.contains("file_bytes"))
      assert_true(o.contains("health_grade"))
    }
    _ => abort("expected ok")
  }
  assert_true(res.contains("\"packets\":500"))
}

///|
test "web_api v4: analyze_sample_json exposes health_score and health_grade" {
  let ok_cap = @web_api.analyze_sample_json("grpc_protobuf_microservices", "")
  assert_true(ok_cap.contains("\"health_score\":100"))
  assert_true(ok_cap.contains("\"health_grade\":\"A+\""))

  let bad_cap = @web_api.analyze_sample_json("security_pentest_exfil", "")
  assert_true(bad_cap.contains("\"health_score\":"))
  assert_true(bad_cap.contains("\"health_grade\":"))
}
