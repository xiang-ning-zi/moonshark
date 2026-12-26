///|
test "web_api list_samples_json and analyze_sample_json work end-to-end" {
  let list = @web_api.list_samples_json()
  assert_true(list.contains("incident_http_502"))
  assert_true(list.contains("tls_ja3_handshake"))
  let res = @web_api.analyze_sample_json(
    "incident_http_502", "http.status >= 500",
  )
  assert_true(res.has_prefix("{\"ok\":true"))
  assert_true(res.contains("\"matched_packets\":1"))
  let bad = @web_api.analyze_sample_json("incident_http_502", "(tcp.port == 80")
  assert_true(bad.has_prefix("{\"ok\":false"))
  assert_true(bad.contains("error"))
}

///|
test "web_api analyze_hex_json parses exported sample bytes cleanly" {
  let hex = @web_api.get_sample_hex("tls_ja3_handshake")
  assert_true(hex.length() > 200)
  let res = @web_api.analyze_hex_json(hex, "tls")
  assert_true(res.has_prefix("{\"ok\":true"))
  assert_true(res.contains("api.moonbitlang.cn"))
}
