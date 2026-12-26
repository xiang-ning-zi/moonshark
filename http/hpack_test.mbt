///|
test "RFC 7541 Appendix C.4 official Huffman decoding test vectors" {
  // C.4.1: "www.example.com" -> f1e3 c2e5 f23a 6ba0 ab90 f4ff
  let b1 = @bin.from_hex("f1e3c2e5f23a6ba0ab90f4ff")
  assert_eq(@http.hpack_huffman_decode(b1, 0, b1.length()), "www.example.com")
  assert_eq(@http.hpack_huffman_encode("www.example.com"), b1)

  // C.4.2: "no-cache" -> a8eb 1064 9cbf
  let b2 = @bin.from_hex("a8eb10649cbf")
  assert_eq(@http.hpack_huffman_decode(b2, 0, b2.length()), "no-cache")
  assert_eq(@http.hpack_huffman_encode("no-cache"), b2)

  // C.4.3: "custom-key" & "custom-value"
  let b3 = @bin.from_hex("25a849e95ba97d7f")
  let b4 = @bin.from_hex("25a849e95bb8e8b4bf")
  assert_eq(@http.hpack_huffman_decode(b3, 0, b3.length()), "custom-key")
  assert_eq(@http.hpack_huffman_decode(b4, 0, b4.length()), "custom-value")

  // C.6.1: "Mon, 21 Oct 2013 20:13:21 GMT"
  let b5 = @bin.from_hex("d07abe941054d444a8200595040b8166e082a62d1bff")
  assert_eq(
    @http.hpack_huffman_decode(b5, 0, b5.length()),
    "Mon, 21 Oct 2013 20:13:21 GMT",
  )

  // C.6.1: "https://www.example.com"
  let b6 = @bin.from_hex("9d29ad171863c78f0b97c8e9ae82ae43d3")
  assert_eq(
    @http.hpack_huffman_decode(b6, 0, b6.length()),
    "https://www.example.com",
  )
}

///|
test "RFC 7541 Appendix C.4 stateful multi-request HPACK decoding with Dynamic Table" {
  let dec = @http.HpackDecoder::new()

  // RFC 7541 §C.4.1 First Request (Huffman-encoded)
  let req1 = @bin.from_hex("8286 8441 8cf1 e3c2 e5f2 3a6b a0ab 90f4 ff")
  let h1 = dec.decode_block(req1, 0, req1.length())
  assert_eq(h1, [
    (":method", "GET"),
    (":scheme", "http"),
    (":path", "/"),
    (":authority", "www.example.com"),
  ])
  assert_eq(dec.dynamic_table_len(), 1)
  assert_eq(dec.dynamic_table_bytes(), 57)

  // RFC 7541 §C.4.2 Second Request (reuses dynamic index 62 + adds cache-control: no-cache)
  let req2 = @bin.from_hex("8286 84be 5886 a8eb 1064 9cbf")
  let h2 = dec.decode_block(req2, 0, req2.length())
  assert_eq(h2, [
    (":method", "GET"),
    (":scheme", "http"),
    (":path", "/"),
    (":authority", "www.example.com"),
    ("cache-control", "no-cache"),
  ])
  assert_eq(dec.dynamic_table_len(), 2)
  assert_eq(dec.dynamic_table_bytes(), 110)

  // RFC 7541 §C.4.3 Third Request (custom-key: custom-value)
  let req3 = @bin.from_hex(
    "8287 85bf 4088 25a8 49e9 5ba9 7d7f 8925 a849 e95b b8e8 b4bf",
  )
  let h3 = dec.decode_block(req3, 0, req3.length())
  assert_eq(h3, [
    (":method", "GET"),
    (":scheme", "https"),
    (":path", "/index.html"),
    (":authority", "www.example.com"),
    ("custom-key", "custom-value"),
  ])
  assert_eq(dec.dynamic_table_len(), 3)
  assert_eq(dec.dynamic_table_bytes(), 164)
}

///|
test "HPACK round-trip inside HTTP/2 HEADERS frame" {
  let headers = [
    (":method", "POST"),
    (":scheme", "https"),
    (":path", "/v2/billing/charge"),
    (":authority", "pay.moonshark.io"),
    ("content-type", "application/grpc"),
  ]
  let block = @http.encode_hpack_headers(headers, use_huffman=true)
  let frame_bytes = @http.build_http2_frame(1, 0x04, 3U, block)
  let frame = @http.parse_http2_frame(frame_bytes, 0, frame_bytes.length())
  assert_eq(frame.frame_type_name, "HEADERS")
  assert_eq(frame.stream_id, 3U)
  assert_eq(frame.headers, headers)
  assert_true(frame.summary().contains("POST /v2/billing/charge"))
}

///|
test "HPACK dynamic table eviction, size update, literal-without/never-indexed, and error paths" {
  // Dynamic table size update (0x20 = max 0 -> evicts all) + literal without indexing (0x04) + never indexed (0x10)
  let dec = @http.HpackDecoder::new(max_table_size=128)
  let b1 = @bin.from_hex("400a637573746f6d2d6b65790d637573746f6d2d686561646572")
  let h1 = dec.decode_block(b1, 0, b1.length())
  assert_eq(h1, [("custom-key", "custom-header")])
  assert_eq(dec.dynamic_table_len(), 1)

  // Shrink table size to 0 via §6.3 Dynamic Table Size Update (0x20)
  let shrink = @bin.from_hex("20")
  let _ = dec.decode_block(shrink, 0, shrink.length())
  assert_eq(dec.dynamic_table_len(), 0)
  assert_eq(dec.dynamic_table_bytes(), 0)

  // Literal without indexing (0x04 => static index 4 ":path", plain value "/sample/path")
  let no_idx = @bin.from_hex("040c2f73616d706c652f70617468")
  assert_eq(dec.decode_block(no_idx, 0, no_idx.length()), [
    (":path", "/sample/path"),
  ])
  assert_eq(dec.dynamic_table_len(), 0)

  // Literal never indexed (0x10 => literal name "password" + literal value "secret")
  let never_idx = @bin.from_hex("100870617373776f726406736563726574")
  assert_eq(dec.decode_block(never_idx, 0, never_idx.length()), [
    ("password", "secret"),
  ])
  assert_eq(dec.dynamic_table_len(), 0)

  // Reject invalid HPACK index 0 (0x80) and out-of-bounds index (0xFE)
  let bad_idx0 : Result[Array[(String, String)], @bin.ParseError] = Ok(
    @http.decode_hpack_block(b"\x80", 0, 1),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_idx0 is Err(_))

  let bad_oob : Result[Array[(String, String)], @bin.ParseError] = Ok(
    @http.decode_hpack_block(b"\xfe", 0, 1),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_oob is Err(_))

  // Reject invalid Huffman trailing padding (00000='0' followed by 000) and EOS-only stream (0xFFFFFFFF)
  let bad_pad : Result[String, @bin.ParseError] = Ok(
    @http.hpack_huffman_decode(b"\x00", 0, 1),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_pad is Err(_))

  let eos_err : Result[String, @bin.ParseError] = Ok(
    @http.hpack_huffman_decode(b"\xff\xff\xff\xff", 0, 4),
  ) catch {
    e => Err(e)
  }
  assert_true(eos_err is Err(_))
}

///|
test "HTTP/2 coalesced frames (Magic Preface + SETTINGS + HPACK HEADERS in one TCP segment)" {
  let settings = @http.build_http2_frame(4, 0, 0U, b"", with_preface=true)
  let hblock = @http.encode_hpack_headers(
    [
      (":method", "GET"),
      (":path", "/v2/status"),
      (":authority", "edge.moonshark.dev"),
    ],
    use_huffman=true,
  )
  let headers_f = @http.build_http2_frame(1, 0x05, 1U, hblock)
  let w = @bin.ByteWriter::new(capacity=settings.length() + headers_f.length())
  w.write_bytes(settings)
  w.write_bytes(headers_f)
  let wire = w.to_bytes()

  assert_true(@http.looks_like_http2(wire, 0, wire.length()))
  let all = @http.parse_http2_frames(wire, 0, wire.length())
  assert_eq(all.length(), 2)
  assert_eq(all[0].frame_type_name, "SETTINGS")
  assert_eq(all[1].frame_type_name, "HEADERS")
  assert_eq(all[1].headers.length(), 3)

  let merged = @http.parse_http2_frame(wire, 0, wire.length())
  assert_eq(merged.coalesced_frames, 2)
  assert_eq(merged.stream_id, 1U)
  assert_eq(merged.headers, [
    (":method", "GET"),
    (":path", "/v2/status"),
    (":authority", "edge.moonshark.dev"),
  ])
  assert_true(merged.summary().contains("GET /v2/status"))
  assert_true(merged.summary().contains("[2 frames]"))
}

///|
test "HPACK & Huffman 60-iteration deterministic bitstream fuzzer never panics" {
  let mut state : UInt32 = 0xCAFEBABEU
  let next_u32 = fn() -> UInt32 {
    state = state * 1664525U + 1013904223U
    state
  }
  for _i = 0; _i < 60; _i = _i + 1 {
    let n = (next_u32() % 64U).reinterpret_as_int()
    let w = @bin.ByteWriter::new(capacity=n)
    for _k = 0; _k < n; _k = _k + 1 {
      w.write_u8((next_u32() & 0xFFU).reinterpret_as_int())
    }
    let buf = w.to_bytes()
    let _ : Result[Array[(String, String)], @bin.ParseError] = Ok(
      @http.decode_hpack_block(buf, 0, buf.length()),
    ) catch {
      e => Err(e)
    }
    let _ : Result[String, @bin.ParseError] = Ok(
      @http.hpack_huffman_decode(buf, 0, buf.length()),
    ) catch {
      e => Err(e)
    }
  }
}
