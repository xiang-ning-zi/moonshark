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
