///|
test "RFC 9112 HTTP/1.1 Transfer-Encoding chunked body reassembly" {
  let raw = b"HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nTransfer-Encoding: chunked\r\n\r\n6;ext=1\r\n{\"ok\":\r\n5\r\ntrue,\r\n15\r\n\"engine\":\"MoonShark\"}\r\n0\r\n\r\n"
  let msg = @http.parse_http(raw, 0, raw.length())
  assert_eq(msg.is_request, false)
  assert_eq(msg.status_code, 200)
  assert_eq(msg.is_chunked, true)
  assert_eq(msg.body_preview, "{\"ok\":true,\"engine\":\"MoonShark\"}")
}
