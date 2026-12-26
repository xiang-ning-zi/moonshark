///|
test "web_api: list_samples_json returns 16 valid JSON sample records" {
  let txt = @web_api.list_samples_json()
  let parsed = @json.parse(txt)
  match parsed {
    @json.Json::Array(arr) => assert_eq(arr.length(), 16)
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

  // Verify local hex A/B Diff & TLS 1.3 SSLKEYLOGFILE live decryption via web_api!
  let h_a = @web_api.get_sample_hex("tls_ja3_handshake")
  let h_b = @web_api.get_sample_hex("incident_http_502")
  let hex_diff = @web_api.diff_hex_json(h_a, h_b, "a.pcap", "b.pcapng")
  assert_true(hex_diff.contains("\"verdict\":\"REGRESSION\""))

  let kl = @web_api.get_demo_keylog()
  let dec_resp = @web_api.analyze_sample_with_keylog_json(
    "https_tls13_keylog_demo", "http", kl,
  )
  assert_true(dec_resp.contains("\"ok\":true"))
  assert_true(dec_resp.contains("[DECRYPTED] POST /v1/checkout/pay"))
  assert_true(dec_resp.contains("curl -X POST"))

  let err_txt = @web_api.diff_samples_json("missing_a", "incident_http_502")
  let parsed_err = @json.parse(err_txt)
  match parsed_err {
    @json.Json::Object(o) => assert_true(o.get("ok") is Some(@json.Json::False))
    _ => abort("expected error JSON object")
  }

  // Verify analyze_hex_with_keylog_json & error JSON branches
  let https_hex = @web_api.get_sample_hex("https_tls13_keylog_demo")
  let hex_dec = @web_api.analyze_hex_with_keylog_json(https_hex, "http", kl)
  assert_true(hex_dec.contains("\"ok\":true"))
  assert_true(hex_dec.contains("[DECRYPTED] HTTP/1.1 502 Bad Gateway"))
  assert_true(
    @web_api.analyze_hex_with_keylog_json("bad_zz", "", kl).contains(
      "\"ok\":false",
    ),
  )
  assert_true(
    @web_api.analyze_sample_with_keylog_json("missing", "", kl).contains(
      "\"ok\":false",
    ),
  )
  assert_true(
    @web_api.diff_hex_json("bad_zz", h_b, "a", "b").contains("\"ok\":false"),
  )

  // Verify ALL 4 *_with_keylog export endpoints preserve decrypted HTTPS frames & diagnostics!
  let md_kl = @web_api.export_markdown_with_keylog(
    "https_tls13_keylog_demo", "", "", kl,
  )
  assert_true(md_kl.contains("\"ok\":true"))
  assert_true(md_kl.contains("DECRYPTED"))
  let csv_kl = @web_api.export_csv_with_keylog(
    "https_tls13_keylog_demo", "", "http || http2", kl,
  )
  assert_true(csv_kl.contains("DECRYPTED"))
  let mm_kl = @web_api.export_mermaid_with_keylog(
    "https_tls13_keylog_demo", "", "http || http2", kl,
  )
  assert_true(mm_kl.contains("DECRYPTED"))
  let sl_kl = @web_api.export_filtered_pcapng_with_keylog_hex(
    "https_tls13_keylog_demo", "", "http || http2", kl,
  )
  assert_true(sl_kl.contains("\"matched\":4"))

  // Verify export_filtered_pcapng_with_dsb_hex embeds TLSK DSB and auto-decrypts on re-import without keylog!
  let dsb_exp = @web_api.export_filtered_pcapng_with_dsb_hex(
    "https_tls13_keylog_demo", "", "", kl,
  )
  let parsed_dsb = @json.parse(dsb_exp)
  match parsed_dsb {
    @json.Json::Object(o) => {
      assert_true(o.get("ok") is Some(@json.Json::True))
      assert_true(o.get("has_dsb") is Some(@json.Json::True))
      match o.get("hex") {
        Some(@json.Json::String(dsb_hex)) => {
          // Re-analyze with NO keylog: must auto-decrypt via embedded DSB!
          let re_rep = @web_api.analyze_hex_json(dsb_hex, "http || http2")
          assert_true(re_rep.contains("\"has_embedded_dsb\":true"))
          assert_true(re_rep.contains("[DECRYPTED] POST /v1/checkout/pay"))
        }
        _ => abort("expected dsb hex")
      }
    }
    _ => abort("expected JSON object")
  }

  // Verify Scenario #16 auto-decrypts via analyze_sample_json (zero keylog) + preserves DSB on export
  let s16_rep = @web_api.analyze_sample_json("quic_http3_dsb_gzip_demo", "")
  assert_true(s16_rep.contains("\"has_embedded_dsb\":true"))
  assert_true(s16_rep.contains("curl --http3 -X POST"))
  assert_true(s16_rep.contains("148B -> 170B"))
  let s16_dsb_err = @web_api.export_filtered_pcapng_with_dsb_hex(
    "missing_sample", "", "", "",
  )
  assert_true(s16_dsb_err.contains("\"ok\":false"))
}
