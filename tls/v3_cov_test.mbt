///|
test "tls cov: all cipher suite names and alert description names" {
  let ciphers : Array[UInt32] = [
    0x1301U, 0x1302U, 0x1303U, 0xC02FU, 0xC030U, 0xC02BU, 0xC02CU, 0xCCA8U, 0xCCA9U,
    0x002FU, 0x009CU, 0x9999U,
  ]
  for c in ciphers {
    assert_true(@tls.cipher_suite_name(c).length() > 0)
  }
  let alerts = [
    0, 10, 20, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 70, 71, 80, 112, 255,
  ]
  for a in alerts {
    assert_true(@tls.tls_alert_description_name(a).length() > 0)
  }
}

///|
test "tls cov: Certificate, ServerHelloDone, ClientKeyExchange, Finished handshake summaries" {
  let types = [11, 14, 16, 20, 24]
  for ht in types {
    let w = @bin.ByteWriter::new(capacity=12)
    w.write_u8(22)
    w.write_u16_be(0x0303U)
    w.write_u16_be(4U)
    w.write_u8(ht)
    w.write_u24_be(0U)
    let raw = w.to_bytes()
    let rec = @tls.parse_tls_record(raw, 0, raw.length())
    assert_eq(rec.handshake_type, Some(ht))
    assert_true(rec.summary().length() > 0)
  }
}
