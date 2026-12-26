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
