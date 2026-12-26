///|
test "web_api: list_samples_json returns 14 valid JSON sample records" {
  let txt = @web_api.list_samples_json()
  let parsed = @json.parse(txt)
  match parsed {
    @json.Json::Array(arr) => assert_eq(arr.length(), 14)
    _ => abort("expected JSON array")
  }
}

///|
test "web_api: analyze_sample_json supports CIDR, set membership, and returns filter_ast" {
  let resp = @web_api.analyze_sample_json(
    "incident_http_502", "ip.addr == 10.12.0.0/16 && tcp.port in {80, 443}",
  )
  let parsed = @json.parse(resp)
  match parsed {
    @json.Json::Object(root) => {
      assert_true(root.get("ok") is Some(@json.Json::True))
      assert_true(root.contains("report"))
    }
    _ => abort("expected object")
  }
  assert_true(resp.contains("\"filter_ast\""))
}

///|
test "web_api: get_sample_hex + analyze_hex_json roundtrip works for PCAP and PCAPNG" {
  let hex1 = @web_api.get_sample_hex("tls_ja3_handshake")
  assert_true(hex1.length() > 100)
  let r1 = @web_api.analyze_hex_json(hex1, "tls")
  let j1 = @json.parse(r1)
  match j1 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok object")
  }

  let hex2 = @web_api.get_sample_hex("dhcp_http2_enterprise")
  assert_true(hex2.length() > 100)
  let r2 = @web_api.analyze_hex_json(hex2, "dhcp || http2")
  let j2 = @json.parse(r2)
  match j2 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::True))
    _ => abort("expected ok object")
  }
}

///|
test "web_api: error paths return structured ok=false JSON" {
  let bad_sample = @web_api.analyze_sample_json("does_not_exist", "")
  let j1 = @json.parse(bad_sample)
  match j1 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }

  let bad_filter = @web_api.analyze_sample_json("incident_http_502", "tcp @@@")
  let j2 = @json.parse(bad_filter)
  match j2 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }

  let bad_hex = @web_api.analyze_hex_json("not_hex_zz", "")
  let j3 = @json.parse(bad_hex)
  match j3 {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected false")
  }

  assert_eq(@web_api.get_sample_hex("missing"), "")
}

///|
test "web_api: diff_samples_json returns valid REGRESSION diff & handles unknown ids" {
  let ok_txt = @web_api.diff_samples_json(
    "tls_ja3_handshake", "incident_http_502",
  )
  let parsed = @json.parse(ok_txt)
  match parsed {
    @json.Json::Object(o) => {
      assert_true(o.get("ok") is Some(@json.Json::True))
      assert_true(o.contains("diff"))
    }
    _ => abort("expected JSON object")
  }
  assert_true(ok_txt.contains("\"verdict\":\"REGRESSION\""))

  let err_txt = @web_api.diff_samples_json("missing_a", "incident_http_502")
  let parsed_err = @json.parse(err_txt)
  match parsed_err {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected error JSON object")
  }
}
