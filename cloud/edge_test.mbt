///|
test "cloud edge: MySQL COM_QUIT, COM_PING, ResultSet, unknown CMD, and long SQL truncation" {
  let quit = @bin.from_hex("01 00 00 00 01")
  assert_eq(@cloud.parse_mysql(quit, 0, quit.length()).packet_type, "COM_QUIT")

  let ping = @bin.from_hex("01 00 00 00 0e")
  assert_eq(@cloud.parse_mysql(ping, 0, ping.length()).packet_type, "COM_PING")

  let unk = @bin.from_hex("01 00 00 00 1f")
  assert_true(
    @cloud.parse_mysql(unk, 0, unk.length()).packet_type.contains("CMD"),
  )

  let rs = @bin.from_hex("02 00 00 01 03 00")
  assert_eq(
    @cloud.parse_mysql(rs, 0, rs.length(), is_server_port=true).packet_type,
    "ResultSet",
  )

  let long_q = @cloud.build_mysql_query(
    "SELECT id, sku, qty, warehouse_id, updated_at FROM inventory WHERE qty < reorder_threshold ORDER BY updated_at ASC LIMIT 50;",
  )
  let pq = @cloud.parse_mysql(long_q, 0, long_q.length())
  assert_true(pq.summary().contains("..."))

  // ERR without '#' sqlstate marker
  let err_bare = @bin.from_hex("07 00 00 01 ff 15 04 62 61 64 21")
  let pe = @cloud.parse_mysql(
    err_bare,
    0,
    err_bare.length(),
    is_server_port=true,
  )
  assert_true(pe.is_error)
  assert_eq(pe.sqlstate, None)
  assert_eq(pe.error_message, Some("bad!"))
}

///|
test "cloud edge: MySQL rejects short or inconsistent length frames" {
  assert_eq(@cloud.looks_like_mysql(b"\x01\x00", 0, 2), false)
  assert_eq(@cloud.looks_like_mysql(b"\xff\x00\x00\x00\x03", 0, 5), false)
  let mut caught = false
  try {
    let _ = @cloud.parse_mysql(b"\xff\x00\x00\x00\x03", 0, 5)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "cloud edge: MQTT SUBSCRIBE, PINGREQ, DISCONNECT, QoS 0 publish, and multi-byte varint (>127B)" {
  // SUBSCRIBE topic "sensors/#"
  let sub = @bin.ByteWriter::new(capacity=32)
  sub.write_u8(0x82)
  sub.write_u8(14)
  sub.write_u16_be(1U) // packet_id
  sub.write_u16_be(9U)
  sub.write_ascii("sensors/#")
  sub.write_u8(1) // qos
  let ps = @cloud.parse_mqtt(sub.to_bytes(), 0, 16)
  assert_eq(ps.packet_type_name, "SUBSCRIBE")
  assert_eq(ps.topic, Some("sensors/#"))
  assert_true(ps.summary().contains("sensors/#"))

  // PINGREQ & DISCONNECT
  assert_eq(@cloud.parse_mqtt(b"\xc0\x00", 0, 2).packet_type_name, "PINGREQ")
  assert_eq(@cloud.parse_mqtt(b"\xe0\x00", 0, 2).packet_type_name, "DISCONNECT")

  // QoS 0 PUBLISH with >130-byte payload (exercises 2-byte MQTT varint remaining length!)
  let big_payload = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789"
  let pub_big = @cloud.build_mqtt_publish("telemetry/raw", big_payload, qos=0)
  let pp = @cloud.parse_mqtt(pub_big, 0, pub_big.length())
  assert_eq(pp.topic, Some("telemetry/raw"))
  assert_eq(pp.qos, 0)
  assert_true(pp.payload_preview.unwrap().length() == 64)
}

///|
test "cloud edge: MQTT all packet type names, CONNACK reasons, and invalid input rejection" {
  let types = [1, 2, 3, 4, 8, 9, 10, 12, 13, 14, 15]
  for t in types {
    assert_true(@cloud.mqtt_type_name(t).length() > 0)
  }
  for rc = 0; rc <= 6; rc = rc + 1 {
    assert_true(@cloud.mqtt_connack_reason(rc).length() > 0)
  }
  assert_eq(@cloud.looks_like_mqtt(b"\x00\x00", 0, 2), false)
  let mut caught = false
  try {
    let _ = @cloud.parse_mqtt(b"\x00\x00", 0, 2)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "cloud edge: gRPC compressed flag, fixed64, fixed32, raw binary bytes, and >4 fields summary" {
  // Compressed gRPC frame (flag=1)
  let comp = @bin.from_hex("01 00000004 1f8b0800")
  let pc = @cloud.parse_grpc_message(comp, 0, comp.length())
  assert_true(pc.compressed)
  assert_true(pc.summary().contains("gzip"))

  // Hand-crafted Protobuf with wire types: 0 (varint), 1 (fixed64), 2 (non-ASCII bytes), 5 (fixed32), plus 5th field
  let pb = @bin.ByteWriter::new(capacity=48)
  pb.write_bytes(@bin.from_hex("08 9601")) // #1 varint = 150
  pb.write_bytes(@bin.from_hex("11 0102030405060708")) // #2 fixed64
  pb.write_bytes(@bin.from_hex("1a 03 ff00fe")) // #3 binary bytes(3B)
  pb.write_bytes(@bin.from_hex("25 01020304")) // #4 fixed32
  pb.write_bytes(@bin.from_hex("28 07")) // #5 varint = 7
  let body = pb.to_bytes()
  let frame = @bin.ByteWriter::new(capacity=5 + body.length())
  frame.write_u8(0)
  frame.write_u32_be(body.length().reinterpret_as_uint())
  frame.write_bytes(body)
  let raw = frame.to_bytes()

  let pg = @cloud.parse_grpc_message(raw, 0, raw.length())
  assert_eq(pg.fields.length(), 5)
  assert_eq(pg.fields[0].value_summary, "150")
  assert_eq(pg.fields[1].value_summary, "fixed64")
  assert_eq(pg.fields[2].value_summary, "bytes(3B)")
  assert_eq(pg.fields[3].value_summary, "fixed32")
  assert_eq(pg.fields[4].value_summary, "7")

  // Invalid gRPC compression flag (2) rejected
  let mut caught = false
  try {
    let _ = @cloud.parse_grpc_message(@bin.from_hex("02 00000002 aabb"), 0, 7)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}
