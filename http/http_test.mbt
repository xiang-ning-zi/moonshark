///|
test "HTTP/1.1 GET request and 502 Bad Gateway response parsing" {
  let w_req = @bin.ByteWriter::new()
  w_req.write_ascii(
    "POST /v1/orders HTTP/1.1\r\nHost: api.example.com\r\nContent-Type: application/json\r\nContent-Length: 17\r\nUser-Agent: MoonShark/0.1\r\n\r\n{\"item\":\"coffee\"}",
  )
  let req_bytes = w_req.to_bytes()
  assert_true(@http.looks_like_http(req_bytes, 0, req_bytes.length()))
  let req = @http.parse_http(req_bytes, 0, req_bytes.length())
  assert_true(req.is_request)
  assert_eq(req.method_name, "POST")
  assert_eq(req.uri, "/v1/orders")
  assert_eq(req.host, Some("api.example.com"))
  assert_eq(req.content_length, Some(17))
  assert_eq(req.body_preview, "{\"item\":\"coffee\"}")

  let w_resp = @bin.ByteWriter::new()
  w_resp.write_ascii(
    "HTTP/1.1 502 Bad Gateway\r\nContent-Type: text/plain\r\nTransfer-Encoding: chunked\r\n\r\nupstream timeout",
  )
  let resp_bytes = w_resp.to_bytes()
  let resp = @http.parse_http(resp_bytes, 0, resp_bytes.length())
  assert_eq(resp.is_request, false)
  assert_eq(resp.status_code, 502)
  assert_eq(resp.reason, "Bad Gateway")
  assert_true(resp.is_chunked)
  assert_eq(resp.summary(), "HTTP/1.1 502 Bad Gateway")
}

///|
test "RFC 6455 masked WebSocket text frame unmasking" {
  // RFC 6455 Section 5.7 masked "Hello" example:
  // 81 85 37 fa 21 3d 7f 9f 4d 51 58
  let ws = @bin.from_hex("81 85 37fa213d 7f9f4d5158")
  let frame = @http.parse_websocket_frame(ws, 0, ws.length())
  assert_true(frame.fin)
  assert_eq(frame.opcode, 1)
  assert_eq(frame.opcode_name(), "Text")
  assert_true(frame.masked)
  assert_eq(frame.payload_len, 5)
  assert_eq(frame.payload_text, "Hello")
}

///|
test "RFC 9113 HTTP/2 connection preface, SETTINGS, and GOAWAY frames" {
  let settings = @http.build_http2_frame(4, 0, 0U, b"", with_preface=true)
  assert_true(@http.starts_with_http2_preface(settings, 0, settings.length()))
  assert_true(@http.looks_like_http2(settings, 0, settings.length()))
  let f1 = @http.parse_http2_frame(settings, 0, settings.length())
  assert_true(f1.has_preface)
  assert_eq(f1.frame_type_name, "SETTINGS")
  assert_eq(f1.stream_id, 0U)

  let gw_payload = @bin.from_hex("00000005 0000000b") // last_stream=5, error=11 (ENHANCE_YOUR_CALM)
  let goaway = @http.build_http2_frame(7, 0, 0U, gw_payload)
  assert_true(@http.looks_like_http2(goaway, 0, goaway.length()))
  let f2 = @http.parse_http2_frame(goaway, 0, goaway.length())
  assert_eq(f2.frame_type_name, "GOAWAY")
  assert_eq(f2.error_code, Some(11U))
  assert_eq(f2.error_name, Some("ENHANCE_YOUR_CALM"))
  assert_eq(f2.to_curl("10.0.0.1", 443U), None)
}

///|
test "Copy as cURL: HTTP/1.1 & HTTP/2 HPACK shell-safe escaping, ports, and responses" {
  // HTTP/1.1 POST with single quote in body & custom port 8443 over HTTPS
  let w = @bin.ByteWriter::new()
  w.write_ascii(
    "POST /v1/pay?user=o'neil HTTP/1.1\r\nHost: api.pay.io\r\nAuthorization: Bearer tok'123\r\nContent-Length: 14\r\n\r\n{\"name\":\"a'b\"}",
  )
  let b = w.to_bytes()
  let req = @http.parse_http(b, 0, b.length())
  let curl_https = req.to_curl("10.1.1.2", 8443U, is_https=true).unwrap()
  assert_true(
    curl_https.contains(
      "curl -X POST 'https://api.pay.io:8443/v1/pay?user=o'\\''neil'",
    ),
  )
  assert_true(curl_https.contains("-H 'Authorization: Bearer tok'\\''123'"))
  assert_true(curl_https.contains("--data-raw '{\"name\":\"a'\\''b\"}'"))

  // HTTP/1.1 GET without Host header falls back to dst_ip + default port 80 omitted
  let w2 = @bin.ByteWriter::new()
  w2.write_ascii("GET /health HTTP/1.1\r\nAccept: */*\r\n\r\n")
  let b2 = w2.to_bytes()
  let req2 = @http.parse_http(b2, 0, b2.length())
  let curl_http = req2.to_curl("10.2.3.4", 80U).unwrap()
  assert_true(curl_http.contains("curl -X GET 'http://10.2.3.4/health'"))
  assert_true(curl_http.contains("-H 'Accept: */*'"))
  // Non-default port without Host header appends :8080
  let curl_8080 = req2.to_curl("10.2.3.4", 8080U).unwrap()
  assert_true(curl_8080.contains("curl -X GET 'http://10.2.3.4:8080/health'"))

  // HTTP/1.1 response returns None for to_curl
  let w3 = @bin.ByteWriter::new()
  w3.write_ascii("HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok")
  let b3 = w3.to_bytes()
  let resp = @http.parse_http(b3, 0, b3.length())
  assert_eq(resp.to_curl("10.2.3.4", 80U), None)

  // HTTP/2 HPACK HEADERS -> Copy as cURL with --http2
  let hpack_blk = @http.encode_hpack_headers([
    (":method", "POST"),
    (":scheme", "https"),
    (":authority", "grpc.moonshark.io"),
    (":path", "/v2/orders"),
    ("content-type", "application/json"),
  ])
  let h2_bytes = @http.build_http2_frame(1, 0x04, 1U, hpack_blk)
  let h2 = @http.parse_http2_frame(h2_bytes, 0, h2_bytes.length())
  let c2 = h2.to_curl("10.9.0.1", 443U).unwrap()
  assert_true(
    c2.contains("curl --http2 -X POST 'https://grpc.moonshark.io/v2/orders'"),
  )
  assert_true(c2.contains("-H 'content-type: application/json'"))
}
