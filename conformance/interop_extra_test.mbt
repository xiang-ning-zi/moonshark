///|
/// Live OpenSSL 3.x `TLS_CHACHA20_POLY1305_SHA256` (0x1303) Interoperability Conformance Suite.
/// Verifies MoonShark's zero-FFI pure-MoonBit ChaCha20-Poly1305 + HKDF-SHA256 TLS 1.3 decryptor
/// against a genuine live OpenSSL 3.x wire capture and `SSLKEYLOGFILE`.

///|
test "conformance: real live OpenSSL 3.x TLS 1.3 (ChaCha20-Poly1305) handshake cert + HTTP POST/200 + close_notify" {
  let raw = load_fixture("openssl_tls13_chacha20_real.pcapng")
  let keylog = @fs.read_file_to_string(
    fixture_path("openssl_tls13_chacha20_real.keylog"),
  ) catch {
    _ => abort("failed to read openssl_tls13_chacha20_real.keylog")
  }
  let report = @moonshark.analyze_capture(raw, keylog~)
  assert_true(report.total_packets >= 7)

  let mut saw_chacha_server_hello = false
  let mut found_cert = false
  let mut found_post = false
  let mut found_200 = false
  let mut found_close_notify = false
  let mut found_chacha_layer_label = false

  for p in report.packets {
    match p.tls {
      Some(tl) => {
        if tl.selected_cipher == Some(0x1303U) {
          saw_chacha_server_hello = true
        }
        if tl.certs.length() > 0 {
          let c = tl.certs[0]
          assert_eq(c.subject_cn, Some("openssl-chacha20.moonshark.test"))
          assert_eq(c.public_key_algorithm, "RSA")
          assert_eq(c.public_key_bits, 2048)
          assert_true(
            c.san_dns_names.contains("openssl-chacha20.moonshark.test"),
          )
          assert_true(p.decrypted_hex is Some(_))
          found_cert = true
        }
      }
      None => ()
    }
    match p.http {
      Some(h) =>
        if h.is_request &&
          h.method_name == "POST" &&
          h.uri == "/v1/chacha20-verified" {
          assert_eq(p.protocol, "HTTPS")
          assert_true(h.body_preview.contains("TLS_CHACHA20_POLY1305_SHA256"))
          assert_true(p.decrypted_hex is Some(_))
          found_post = true
        } else if !h.is_request && h.status_code == 200 {
          assert_eq(p.protocol, "HTTPS")
          assert_true(h.body_preview.contains("real_openssl_chacha20"))
          assert_true(p.decrypted_hex is Some(_))
          found_200 = true
        }
      None => ()
    }
    for l in p.layers {
      if l.name == "TLS 1.3 Encrypted Alert (Decrypted)" &&
        l.summary.contains("close_notify") {
        found_close_notify = true
      }
      for kv in l.fields {
        if kv.0 == "TLS 1.3 Decryption" &&
          kv.1.contains("TLS_CHACHA20_POLY1305_SHA256") {
          found_chacha_layer_label = true
        }
      }
    }
  }

  assert_true(saw_chacha_server_hello)
  assert_true(found_cert)
  assert_true(found_post)
  assert_true(found_200)
  assert_true(found_close_notify)
  assert_true(found_chacha_layer_label)

  // Verify JSON export validity and PCAPNG round-trip preservation
  let json_txt = @moonshark.report_to_json(report)
  let parsed = @json.parse(json_txt)
  match parsed {
    @json.Json::Object(o) => assert_true(o.contains("total_packets"))
    _ => abort("expected JSON object for ChaCha20-Poly1305 capture")
  }
  let (re_encoded, count) = @moonshark.export_filtered_pcapng(raw, "")
  assert_eq(count, report.total_packets)
  let reparsed = @pcapng.parse_any_capture(re_encoded)
  assert_eq(reparsed.packets.length(), report.total_packets)
}
