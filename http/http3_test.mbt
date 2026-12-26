///|
test "RFC 9204 Appendix A complete 99-entry QPACK Static Table boundary & spot verification" {
  // Verify all 99 indices 0..98 exist and indices <0 or >=99 return None
  assert_eq(@http.qpack_static_entry(-1), None)
  for i = 0; i <= 98; i = i + 1 {
    assert_true(@http.qpack_static_entry(i) is Some(_))
  }
  assert_eq(@http.qpack_static_entry(99), None)

  // Key spot checks across all sections of Appendix A
  assert_eq(@http.qpack_static_entry(0), Some((":authority", "")))
  assert_eq(@http.qpack_static_entry(1), Some((":path", "/")))
  assert_eq(@http.qpack_static_entry(17), Some((":method", "GET")))
  assert_eq(@http.qpack_static_entry(20), Some((":method", "POST")))
  assert_eq(@http.qpack_static_entry(23), Some((":scheme", "https")))
  assert_eq(@http.qpack_static_entry(25), Some((":status", "200")))
  assert_eq(
    @http.qpack_static_entry(31),
    Some(("accept-encoding", "gzip, deflate, br")),
  )
  assert_eq(@http.qpack_static_entry(42), Some(("content-encoding", "br")))
  assert_eq(
    @http.qpack_static_entry(46),
    Some(("content-type", "application/json")),
  )
  assert_eq(
    @http.qpack_static_entry(54),
    Some(("content-type", "text/plain;charset=utf-8")),
  )
  assert_eq(@http.qpack_static_entry(66), Some((":status", "302")))
  assert_eq(@http.qpack_static_entry(71), Some((":status", "500")))
  assert_eq(@http.qpack_static_entry(84), Some(("authorization", "")))
  assert_eq(@http.qpack_static_entry(95), Some(("user-agent", "")))
  assert_eq(
    @http.qpack_static_entry(98),
    Some(("x-frame-options", "sameorigin")),
  )
}

///|
test "RFC 9114 HTTP/3 GET/POST HEADERS + DATA + SETTINGS + GOAWAY + MAX_PUSH_ID + Huffman QPACK" {
  // 1) HTTP/3 POST request with Huffman-encoded static-name-ref & literal-name QPACK headers + JSON DATA
  let post_body = b"{\"service\":\"moonshark\",\"quic\":3}"
  let req_bytes = @http.build_http3_request(
    "POST",
    "h3.moonshark.io",
    "/v3/telemetry",
    headers=[
      ("content-type", "application/json"),
      ("accept", "*/*"),
      ("user-agent", "MoonShark-H3/1.0"),
      ("x-trace-id", "trace-9114-qpack"),
    ],
    body=post_body,
    use_huffman=true,
  )
  let req = @http.parse_http3_stream(req_bytes).unwrap()
  assert_eq(req.is_request, true)
  assert_eq(req.method_name, "POST")
  assert_eq(req.scheme, "https")
  assert_eq(req.authority, "h3.moonshark.io")
  assert_eq(req.path, "/v3/telemetry")
  assert_eq(req.body, post_body)
  assert_eq(req.body_preview, "{\"service\":\"moonshark\",\"quic\":3}")
  assert_eq(req.frames.length(), 2)
  assert_eq(req.frames[0].name(), "HEADERS")
  assert_eq(req.frames[1].name(), "DATA")
  assert_eq(req.headers, [
    (":method", "POST"),
    (":scheme", "https"),
    (":authority", "h3.moonshark.io"),
    (":path", "/v3/telemetry"),
    ("content-type", "application/json"),
    ("accept", "*/*"),
    ("user-agent", "MoonShark-H3/1.0"),
    ("x-trace-id", "trace-9114-qpack"),
  ])
  assert_true(
    req.summary().contains("HTTP/3 POST /v3/telemetry (h3.moonshark.io)"),
  )

  // Verify shell-safe `curl --http3` command generation
  let curl_cmd = req.to_curl()
  assert_eq(
    curl_cmd, "curl --http3 -X POST 'https://h3.moonshark.io/v3/telemetry' -H 'content-type: application/json' -H 'accept: */*' -H 'user-agent: MoonShark-H3/1.0' -H 'x-trace-id: trace-9114-qpack' --data-raw '{\"service\":\"moonshark\",\"quic\":3}'",
  )

  // 2) HTTP/3 200 OK response with HEADERS + DATA (and to_curl returns "" on response)
  let resp_bytes = @http.build_http3_response(
    "200",
    headers=[
      ("content-type", "application/json"),
      ("x-content-type-options", "nosniff"),
      ("x-frame-options", "sameorigin"),
    ],
    body=b"{\"ok\":true}",
    use_huffman=true,
  )
  let resp = @http.parse_http3_stream(resp_bytes).unwrap()
  assert_eq(resp.is_request, false)
  assert_eq(resp.status, "200")
  assert_eq(resp.body_preview, "{\"ok\":true}")
  assert_eq(resp.summary(), "HTTP/3 200")
  assert_eq(resp.to_curl(), "")

  // 3) Control frames: SETTINGS + GOAWAY + MAX_PUSH_ID in one stream
  let ctrl_w = @bin.ByteWriter::new(capacity=64)
  ctrl_w.write_bytes(
    @http.build_http3_settings([
      (0x01UL, 4096UL),
      (0x06UL, 65536UL),
      (0x07UL, 100UL),
    ]),
  )
  ctrl_w.write_bytes(@http.build_http3_max_push_id(16UL))
  ctrl_w.write_bytes(@http.build_http3_goaway(8UL))
  let ctrl = @http.parse_http3_stream(ctrl_w.to_bytes()).unwrap()
  assert_eq(ctrl.is_request, false)
  assert_eq(ctrl.settings, [(1UL, 4096UL), (6UL, 65536UL), (7UL, 100UL)])
  assert_eq(ctrl.max_push_id, Some(16UL))
  assert_eq(ctrl.goaway_id, Some(8UL))
  assert_eq(@http.http3_setting_name(0x01UL), "QPACK_MAX_TABLE_CAPACITY")
  assert_eq(@http.http3_setting_name(0x06UL), "MAX_FIELD_SECTION_SIZE")
  assert_eq(@http.http3_setting_name(0x07UL), "QPACK_BLOCKED_STREAMS")
}

///|
test "RFC 9204 QPACK raw wire decoding (Indexed static >=63, Huffman literal name & value) & shell-safe curl" {
  // Hand-crafted RFC 9204 QPACK block:
  // Prefix: RIC=0 (0x00), DeltaBase=0 (0x00)
  // 1) Indexed static 17 (:method: GET) -> 0xC0 | 17 = 0xD1
  // 2) Indexed static 23 (:scheme: https) -> 0xC0 | 23 = 0xD7
  // 3) Indexed static 1 (:path: /) -> 0xC0 | 1 = 0xC1
  // 4) Indexed static 98 (x-frame-options: sameorigin) -> 0xC0 | 63 = 0xFF, 98 - 63 = 35 (0x23)
  // 5) Literal w/ static name ref 0 (:authority) + Huffman "www.example.com" (0x8c + f1e3c2e5f23a6ba0ab90f4ff)
  // 6) Literal w/ Huffman literal name "custom-key" (len=8 -> 0x28|7=0x2f, 0x01, 25a849e95ba97d7f)
  //    + Huffman value "custom-value" (0x89, 25a849e95bb8e8b4bf)
  let qpack_wire = @bin.from_hex(
    "0000 d1 d7 c1 ff23 508cf1e3c2e5f23a6ba0ab90f4ff 2f0125a849e95ba97d7f 8925a849e95bb8e8b4bf",
  )
  let hdrs = @http.decode_qpack_field_section(
    qpack_wire,
    0,
    qpack_wire.length(),
  )
  assert_eq(hdrs, [
    (":method", "GET"),
    (":scheme", "https"),
    (":path", "/"),
    ("x-frame-options", "sameorigin"),
    (":authority", "www.example.com"),
    ("custom-key", "custom-value"),
  ])

  // Hostile single-quote / newline injection in HTTP/3 headers & path MUST be safely escaped by to_curl!
  let hostile = @http.build_http3_request(
    "GET",
    "",
    "/search?q=';id;'",
    headers=[("x-evil", "val'$(whoami)\r\n")],
    use_huffman=false,
  )
  let hmsg = @http.parse_http3_stream(hostile).unwrap()
  let cmd = hmsg.to_curl(host_fallback="edge.example.com:443")
  assert_eq(
    cmd, "curl --http3 -X GET 'https://edge.example.com:443/search?q='\\'';id;'\\''' -H 'x-evil: val'\\''$(whoami)'",
  )

  // Truncated / empty / invalid HTTP/3 streams return None cleanly
  assert_eq(@http.parse_http3_stream(b""), None)
  assert_eq(@http.parse_http3_stream(b"\x01\x10\x00\x00"), None)
  assert_eq(@http.parse_http3_stream(b"\x01\x02\x00\x00\xff"), None)
}

///|
test "RFC 9114/9204 HTTP/3 & QPACK error handling, GREASE frames, and 40-iteration fuzzer" {
  // GREASE unknown frame (0x21) + CANCEL_PUSH (0x03) + SETTINGS
  let w = @bin.ByteWriter::new(capacity=32)
  w.write_bytes(@http.build_http3_frame(0x21UL, b"grease"))
  w.write_bytes(@http.build_http3_frame(0x03UL, b"\x05"))
  w.write_bytes(@http.build_http3_settings([(0x08UL, 1UL), (0x33UL, 1UL)]))
  let msg = @http.parse_http3_stream(w.to_bytes()).unwrap()
  assert_eq(msg.frames.length(), 3)
  assert_eq(msg.frames[0].name(), "FRAME(0x21)")
  assert_eq(msg.frames[1].name(), "CANCEL_PUSH")
  assert_eq(msg.frames[2].name(), "SETTINGS")
  assert_eq(msg.summary(), "HTTP/3 SETTINGS (2 params)")
  assert_eq(@http.http3_setting_name(0x08UL), "ENABLE_CONNECT_PROTOCOL")
  assert_eq(@http.http3_setting_name(0x33UL), "H3_DATAGRAM")
  assert_eq(@http.http3_setting_name(0x1f21UL), "SETTING(0x1f21)")

  // GOAWAY-only & MAX_PUSH_ID-only summaries
  assert_eq(
    @http.parse_http3_stream(@http.build_http3_goaway(12UL)).unwrap().summary(),
    "HTTP/3 GOAWAY id=12",
  )
  assert_eq(
    @http.parse_http3_stream(@http.build_http3_max_push_id(7UL))
    .unwrap()
    .summary(),
    "HTTP/3 MAX_PUSH_ID id=7",
  )

  // QPACK invalid static index 99 & dynamic index with RIC=0 MUST raise ParseError
  let bad_static : Result[Array[(String, String)], @bin.ParseError] = Ok(
    @http.decode_qpack_field_section(b"\x00\x00\xff\x24", 0, 4),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_static is Err(_))

  let bad_dyn : Result[Array[(String, String)], @bin.ParseError] = Ok(
    @http.decode_qpack_field_section(b"\x00\x00\x80", 0, 3),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_dyn is Err(_))

  // 40-iteration deterministic bitstream fuzzer never panics
  let mut st : UInt32 = 0xDEADBEEFU
  for _i = 0; _i < 40; _i = _i + 1 {
    st = st * 1664525U + 1013904223U
    let n = (st % 48U).reinterpret_as_int()
    let fw = @bin.ByteWriter::new(capacity=n)
    for _k = 0; _k < n; _k = _k + 1 {
      st = st * 1664525U + 1013904223U
      fw.write_u8((st & 0xFFU).reinterpret_as_int())
    }
    let buf = fw.to_bytes()
    let _ = @http.parse_http3_stream(buf)
    let _ : Result[Array[(String, String)], @bin.ParseError] = Ok(
      @http.decode_qpack_field_section(buf, 0, buf.length()),
    ) catch {
      e => Err(e)
    }
  }
}
