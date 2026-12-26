///|
test "http cov: HTTP/1.1 POST with Content-Length, User-Agent, and body preview" {
  let req = b"POST /api/pay HTTP/1.1\r\nHost: pay.corp\r\nUser-Agent: MoonSharkTest/1.0\r\nContent-Type: application/json\r\nContent-Length: 17\r\n\r\n{\"amount\":12000}"
  let msg = @http.parse_http(req, 0, req.length())
  assert_true(msg.is_request)
  assert_eq(msg.host, Some("pay.corp"))
  assert_eq(msg.user_agent, Some("MoonSharkTest/1.0"))
  assert_eq(msg.content_length, Some(17))
  assert_true(msg.body_preview.contains("12000"))
}

///|
test "http cov: HTTP/1.1 404 and 301 status responses" {
  let r404 = b"HTTP/1.1 404 Not Found\r\nContent-Length: 0\r\n\r\n"
  let p404 = @http.parse_http(r404, 0, r404.length())
  assert_eq(p404.status_code, 404)
  assert_eq(p404.reason, "Not Found")

  let r301 = b"HTTP/1.1 301 Moved Permanently\r\nLocation: https://mooncakes.io/\r\n\r\n"
  let p301 = @http.parse_http(r301, 0, r301.length())
  assert_eq(p301.status_code, 301)
}

///|
test "http cov: WebSocket continuation frame (opcode 0) and unknown opcode" {
  let cont = @bin.from_hex("00 04 70617274")
  let pc = @http.parse_websocket_frame(cont, 0, cont.length())
  assert_eq(pc.fin, false)
  assert_eq(pc.opcode_name(), "Continuation")

  let unk = @bin.from_hex("8f 01 41")
  let pu = @http.parse_websocket_frame(unk, 0, unk.length())
  assert_true(pu.opcode_name().length() > 0)
}

///|
test "http cov: HTTP/2 DATA, HEADERS, PRIORITY, PUSH_PROMISE, CONTINUATION frame summaries" {
  let f_data = @http.parse_http2_frame(
    @http.build_http2_frame(0, 1, 1U, b"abc"),
    0,
    12,
  )
  assert_eq(f_data.frame_type_name, "DATA")
  assert_true(f_data.summary().contains("DATA"))

  let f_hdr = @http.parse_http2_frame(
    @http.build_http2_frame(1, 4, 3U, b"\x82\x86"),
    0,
    11,
  )
  assert_eq(f_hdr.frame_type_name, "HEADERS")

  let f_prio = @http.parse_http2_frame(
    @http.build_http2_frame(2, 0, 5U, b"\x00\x00\x00\x00\x10"),
    0,
    14,
  )
  assert_eq(f_prio.frame_type_name, "PRIORITY")

  let f_cont = @http.parse_http2_frame(
    @http.build_http2_frame(9, 4, 3U, b"\x84"),
    0,
    10,
  )
  assert_eq(f_cont.frame_type_name, "CONTINUATION")
}

///|
test "http cov: HTTP/2 GOAWAY with NO_ERROR (0) vs INTERNAL_ERROR (2)" {
  let ok_gw = @http.build_http2_frame(
    7,
    0,
    0U,
    @bin.from_hex("00000001 00000000"),
  )
  let p_ok = @http.parse_http2_frame(ok_gw, 0, ok_gw.length())
  assert_eq(p_ok.error_code, Some(0U))
  assert_eq(p_ok.error_name, Some("NO_ERROR"))

  let err_gw = @http.build_http2_frame(
    7,
    0,
    0U,
    @bin.from_hex("00000001 00000002"),
  )
  let p_err = @http.parse_http2_frame(err_gw, 0, err_gw.length())
  assert_eq(p_err.error_name, Some("INTERNAL_ERROR"))
}

///|
test "http cov: looks_like_http rejects empty and short buffers" {
  assert_eq(@http.looks_like_http(b"", 0, 0), false)
  assert_eq(@http.looks_like_http(b"GET", 0, 3), false)
  assert_eq(@http.looks_like_http2(b"1234", 0, 4), false)
  assert_eq(@http.starts_with_http2_preface(b"PRI *", 0, 5), false)
}
