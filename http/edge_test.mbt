///|
fn ascii_http(s : String) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=s.length())
  w.write_ascii(s)
  w.to_bytes()
}

///|
test "http: HTTP/1.1 PUT/DELETE/PATCH/HEAD/OPTIONS and chunked response" {
  let methods = ["PUT", "DELETE", "PATCH", "HEAD", "OPTIONS"]
  for m in methods {
    let raw = ascii_http(
      "\{m} /api/v2/item HTTP/1.1\r\nHost: svc.local\r\n\r\n",
    )
    assert_true(@http.looks_like_http(raw, 0, raw.length()))
    let msg = @http.parse_http(raw, 0, raw.length())
    assert_true(msg.is_request)
    assert_eq(msg.method_name, m)
    assert_eq(msg.host, Some("svc.local"))
    assert_true(msg.summary().contains(m))
  }

  let chunked = ascii_http(
    "HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\nContent-Type: text/plain\r\n\r\n5\r\nhello\r\n0\r\n\r\n",
  )
  let resp = @http.parse_http(chunked, 0, chunked.length())
  assert_eq(resp.is_request, false)
  assert_eq(resp.status_code, 200)
  assert_true(resp.is_chunked)
  assert_eq(resp.content_type, Some("text/plain"))
  assert_true(resp.summary().contains("200 OK"))
}

///|
test "http: non-HTTP payload rejected cleanly" {
  let raw = b"\x16\x03\x01\x00\x20\x01\x00\x00\x1c"
  assert_eq(@http.looks_like_http(raw, 0, raw.length()), false)
  let mut caught = false
  try {
    let _ = @http.parse_http(raw, 0, raw.length())
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "http: WebSocket opcodes (Binary, Close, Ping, Pong) and 16-bit extended length" {
  // Ping (opcode 9)
  let ping = @bin.from_hex("89 04 70696e67")
  let p = @http.parse_websocket_frame(ping, 0, ping.length())
  assert_eq(p.opcode_name(), "Ping")
  assert_eq(p.payload_text, "ping")

  // Pong (opcode 10)
  let pong = @bin.from_hex("8a 04 706f6e67")
  let q = @http.parse_websocket_frame(pong, 0, pong.length())
  assert_eq(q.opcode_name(), "Pong")

  // Close (opcode 8)
  let cls = @bin.from_hex("88 02 03e8")
  let c = @http.parse_websocket_frame(cls, 0, cls.length())
  assert_eq(c.opcode_name(), "Close")

  // Binary (opcode 2) with 16-bit extended length = 130 bytes (len7 == 126)
  let w = @bin.ByteWriter::new(capacity=140)
  w.write_u8(0x82)
  w.write_u8(126)
  w.write_u16_be(130U)
  for _i = 0; _i < 130; _i = _i + 1 {
    w.write_u8(0x41)
  }
  let big = w.to_bytes()
  let parsed = @http.parse_websocket_frame(big, 0, big.length())
  assert_eq(parsed.opcode_name(), "Binary")
  assert_eq(parsed.payload_len, 130)

  // Truncated frame (< 2 bytes)
  let mut eof = false
  try {
    let _ = @http.parse_websocket_frame(b"\x81", 0, 1)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => eof = true
    _ => ()
  }
  assert_true(eof)
}

///|
test "http: HTTP/2 preface-only, RST_STREAM, PING, WINDOW_UPDATE, and error names" {
  // Preface only (24 bytes)
  let pref = ascii_http("PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n")
  assert_true(@http.starts_with_http2_preface(pref, 0, pref.length()))
  assert_true(@http.looks_like_http2(pref, 0, pref.length()))
  let pf = @http.parse_http2_frame(pref, 0, pref.length())
  assert_true(pf.has_preface)
  assert_eq(pf.frame_type_name, "PREFACE")

  // RST_STREAM with CANCEL (error code 8)
  let rst = @http.build_http2_frame(3, 0, 7U, @bin.from_hex("00000008"))
  assert_true(@http.looks_like_http2(rst, 0, rst.length()))
  let rf = @http.parse_http2_frame(rst, 0, rst.length())
  assert_eq(rf.frame_type_name, "RST_STREAM")
  assert_eq(rf.stream_id, 7U)
  assert_eq(rf.error_code, Some(8U))
  assert_eq(rf.error_name, Some("CANCEL"))
  assert_true(rf.summary().contains("CANCEL"))

  // PING (8-byte opaque payload)
  let ping = @http.build_http2_frame(
    6,
    0,
    0U,
    @bin.from_hex("0102030405060708"),
  )
  assert_true(@http.looks_like_http2(ping, 0, ping.length()))
  let ping_f = @http.parse_http2_frame(ping, 0, ping.length())
  assert_eq(ping_f.frame_type_name, "PING")
  assert_eq(ping_f.payload_len, 8)

  // WINDOW_UPDATE (4-byte increment)
  let wu = @http.build_http2_frame(8, 0, 3U, @bin.from_hex("00010000"))
  assert_true(@http.looks_like_http2(wu, 0, wu.length()))
  let wuf = @http.parse_http2_frame(wu, 0, wu.length())
  assert_eq(wuf.frame_type_name, "WINDOW_UPDATE")

  // All frame type & error code name helpers
  for t = 0; t <= 10; t = t + 1 {
    assert_true(@http.http2_frame_type_name(t).length() > 0)
  }
  for ec = 0U; ec <= 12U; ec = ec + 1U {
    assert_true(@http.http2_error_name(ec).length() > 0)
  }
}

///|
test "http: HTTP/2 strict validation rejects garbage and short buffers" {
  // Reserved bit set on stream_id (0x80)
  let bad_r = @bin.from_hex("000004 03 00 80000001 00000001")
  assert_eq(@http.looks_like_http2(bad_r, 0, bad_r.length()), false)

  // Invalid frame type 99
  let bad_t = @bin.from_hex("000000 63 00 00000000")
  assert_eq(@http.looks_like_http2(bad_t, 0, bad_t.length()), false)

  // Truncated frame raises UnexpectedEof
  let mut eof = false
  try {
    let _ = @http.parse_http2_frame(b"\x00\x00\x04", 0, 3)
  } catch {
    @bin.ParseError::UnexpectedEof(..) => eof = true
    _ => ()
  }
  assert_true(eof)
}
