///|
test "RFC 8446 TLS 1.3 SSLKEYLOGFILE parsing & AES-128-GCM Application Data decryption" {
  let crand = "0102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f20"
  let csec_hex = "a1a2a3a4a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebfc0"
  let ssec_hex = "d1d2d3d4d5d6d7d8d9dadbdcdddedfe0e1e2e3e4e5e6e7e8e9eaebecedeeeff0"
  let keylog_txt = "# Wireshark / Chrome SSLKEYLOGFILE\nCLIENT_TRAFFIC_SECRET_0 \{crand} \{csec_hex}\nSERVER_TRAFFIC_SECRET_0 \{crand} \{ssec_hex}\n"
  let kl = @tls.parse_sslkeylog(keylog_txt)
  assert_eq(kl.is_empty(), false)
  let csec = kl.client_traffic_secrets.get(crand).unwrap()
  let ssec = kl.server_traffic_secrets.get(crand).unwrap()

  // ClientHello captures exact 32-byte client_random_hex
  let ch = @tls.build_tls_client_hello(
    "api.bank.internal",
    ["http/1.1"],
    [0x1301U],
    [29U],
    client_random=Some(@bin.from_hex(crand)),
  )
  let ch_parsed = @tls.parse_tls_record(ch, 0, ch.length())
  assert_eq(ch_parsed.client_random_hex, Some(crand))

  // Encrypt & decrypt TLS 1.3 seq=0 client HTTP request & seq=0 server HTTP response
  let req_pt = b"POST /v1/transfer HTTP/1.1\r\nHost: api.bank.internal\r\nAuthorization: Bearer sk_live_demo_secret\r\n\r\n{\"amount\":500}"
  let rec0 = @tls.encrypt_tls13_record(csec, 0UL, 23, req_pt)
  let dec0 = @tls.decrypt_tls13_record(rec0, 0, rec0.length(), csec, 0UL).unwrap()
  assert_eq(dec0.inner_content_type, 23)
  assert_eq(dec0.seq_num, 0UL)
  assert_eq(dec0.plaintext, req_pt)

  // Wrong sequence number or wrong secret MUST fail GCM authentication cleanly
  assert_eq(@tls.decrypt_tls13_record(rec0, 0, rec0.length(), csec, 1UL), None)
  assert_eq(@tls.decrypt_tls13_record(rec0, 0, rec0.length(), ssec, 0UL), None)

  // Server seq=0 response
  let resp_pt = b"HTTP/1.1 200 OK\r\nContent-Type: application/json\r\n\r\n{\"approved\":true}"
  let srec0 = @tls.encrypt_tls13_record(ssec, 0UL, 23, resp_pt)
  let sdec0 = @tls.decrypt_tls13_record(srec0, 0, srec0.length(), ssec, 0UL).unwrap()
  assert_eq(sdec0.plaintext, resp_pt)

  // Malformed SSLKEYLOGFILE resilience + handshake secrets + tampered/truncated record rejection
  let messy = "\n   \n# comment\nBAD_LINE_ONLY_TWO aabb\nCLIENT_TRAFFIC_SECRET_0 zzz nothex\nCLIENT_TRAFFIC_SECRET_0 0102 0304\nCLIENT_HANDSHAKE_TRAFFIC_SECRET \{crand} \{csec_hex}\nSERVER_HANDSHAKE_TRAFFIC_SECRET \{crand} \{ssec_hex}\n"
  let kl2 = @tls.parse_sslkeylog(messy)
  assert_eq(kl2.is_empty(), false)
  assert_true(kl2.client_handshake_secrets.contains(crand))
  assert_true(kl2.server_handshake_secrets.contains(crand))
  assert_eq(@tls.parse_sslkeylog("# empty only\n").is_empty(), true)

  // Truncated / non-application-data / wrong-secret-length / tampered tag rejected
  assert_eq(
    @tls.decrypt_tls13_record(b"\x17\x03\x03\x00\x02\x00\x00", 0, 7, csec, 0UL),
    None,
  )
  assert_eq(
    @tls.decrypt_tls13_record(
      b"\x16\x03\x03\x00\x14\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00",
      0, 25, csec, 0UL,
    ),
    None,
  )
  assert_eq(
    @tls.decrypt_tls13_record(rec0, 0, rec0.length(), b"\x01\x02", 0UL),
    None,
  )
  let tampered = Bytes::makei(rec0.length(), fn(i) {
    if i == rec0.length() - 1 {
      (rec0[i].to_int() ^ 0xFF).to_byte()
    } else {
      rec0[i]
    }
  })
  assert_eq(
    @tls.decrypt_tls13_record(tampered, 0, tampered.length(), csec, 0UL),
    None,
  )
}
