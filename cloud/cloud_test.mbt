///|
test "cloud: MySQL Greeting, COM_QUERY, OK, and ERR_Packet parsing" {
  let greet = @cloud.build_mysql_greeting("8.0.36-commercial")
  assert_true(@cloud.looks_like_mysql(greet, 0, greet.length()))
  let pg = @cloud.parse_mysql(greet, 0, greet.length(), is_server_port=true)
  assert_eq(pg.packet_type, "Greeting")
  assert_eq(pg.server_version, Some("8.0.36-commercial"))
  assert_true(pg.summary().contains("8.0.36"))

  let q = @cloud.build_mysql_query(
    "UPDATE inventory SET stock = stock - 1 WHERE sku = 'MB-01';",
  )
  let pq = @cloud.parse_mysql(q, 0, q.length(), is_server_port=false)
  assert_eq(pq.packet_type, "COM_QUERY")
  assert_true(pq.query.unwrap().contains("UPDATE inventory"))

  let ok = @cloud.build_mysql_ok()
  assert_eq(
    @cloud.parse_mysql(ok, 0, ok.length(), is_server_port=true).packet_type,
    "OK",
  )

  let err = @cloud.build_mysql_error(
    1205, "HY000", "Lock wait timeout exceeded; try restarting transaction",
  )
  let pe = @cloud.parse_mysql(err, 0, err.length(), is_server_port=true)
  assert_true(pe.is_error)
  assert_eq(pe.error_code, Some(1205))
  assert_eq(pe.sqlstate, Some("HY000"))
  assert_true(pe.summary().contains("1205"))
  assert_true(pe.summary().contains("Lock wait timeout"))
}

///|
test "cloud: MQTT CONNECT (cleartext password), CONNACK refusal, PUBLISH, and SUBSCRIBE" {
  let conn = @cloud.build_mqtt_connect(
    "plc-sensor-09",
    username=Some("iot_admin"),
    password=Some("supersecret123"),
  )
  assert_true(@cloud.looks_like_mqtt(conn, 0, conn.length()))
  let pc = @cloud.parse_mqtt(conn, 0, conn.length())
  assert_eq(pc.packet_type_name, "CONNECT")
  assert_eq(pc.client_id, Some("plc-sensor-09"))
  assert_eq(pc.username, Some("iot_admin"))
  assert_true(pc.has_cleartext_password)
  assert_true(pc.summary().contains("CLEARTEXT PWD"))

  let ca_fail = @cloud.build_mqtt_connack(5) // Not Authorized
  let pca = @cloud.parse_mqtt(ca_fail, 0, ca_fail.length())
  assert_eq(pca.connack_code, Some(5))
  assert_eq(pca.connack_reason, Some("Not Authorized"))

  let pub_pkt = @cloud.build_mqtt_publish(
    "factory/line1/temp",
    "{\"c\":98.4}",
    qos=1,
  )
  let pp = @cloud.parse_mqtt(pub_pkt, 0, pub_pkt.length())
  assert_eq(pp.packet_type_name, "PUBLISH")
  assert_eq(pp.qos, 1)
  assert_eq(pp.topic, Some("factory/line1/temp"))
  assert_eq(pp.payload_preview, Some("{\"c\":98.4}"))
}

///|
test "cloud: gRPC length-prefixed schemaless Protobuf decoding" {
  let msg = @cloud.build_grpc_protobuf(
    [(1, "checkout-svc"), (2, "ord-99812")],
    [(3, 4990UL), (4, 1UL)],
  )
  assert_true(@cloud.looks_like_grpc_payload(msg, 0, msg.length()))
  let parsed = @cloud.parse_grpc_message(msg, 0, msg.length())
  assert_eq(parsed.compressed, false)
  assert_eq(parsed.fields.length(), 4)
  assert_eq(parsed.fields[0].value_summary, "\"checkout-svc\"")
  assert_eq(parsed.fields[1].value_summary, "\"ord-99812\"")
  assert_eq(parsed.fields[2].value_summary, "4990")
  assert_true(parsed.summary().contains("checkout-svc"))
}

///|
test "cloud: Shannon entropy distinguishes normal domains from high-entropy DGA tunneling" {
  let low = @bin.shannon_entropy_string("aaaaaaaaaaaa")
  assert_true(low < 0.01)
  let normal = @bin.shannon_entropy_string("api.moonbitlang.cn")
  let dga = @bin.shannon_entropy_string("a9f3k2x8m1q7p4z0w6v2b5n8c4j1h6y3")
  assert_true(dga > 4.0)
  assert_true(dga > normal)
  let b_ent = @bin.shannon_entropy_bytes(b"0123456789abcdef", 0, 16)
  assert_true(b_ent > 3.9 && b_ent < 4.1)
}
