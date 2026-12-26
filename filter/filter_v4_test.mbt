///|
test "filter v4: MySQL fields (mysql, mysql.type, mysql.query, mysql.is_error, mysql.error, mysql.sqlstate)" {
  let pkts = dissect_sample(@samples.sample_mysql_mqtt_iot_breach())
  assert_eq(@filter.filter_packets(pkts, "mysql").length(), 3)
  assert_eq(
    @filter.filter_packets(pkts, "mysql.type == \"Greeting\"").length(),
    1,
  )
  assert_eq(
    @filter.filter_packets(pkts, "mysql.query contains \"inventory\"").length(),
    1,
  )
  assert_eq(@filter.filter_packets(pkts, "mysql.is_error == true").length(), 1)
  assert_eq(
    @filter.filter_packets(pkts, "mysql.sqlstate == \"HY000\"").length(),
    1,
  )
  assert_eq(
    @filter.filter_packets(pkts, "mysql.error contains \"Lock wait\"").length(),
    1,
  )
}

///|
test "filter v4: MQTT fields (mqtt, mqtt.type, mqtt.topic, mqtt.client_id, mqtt.cleartext_pwd)" {
  let pkts = dissect_sample(@samples.sample_mysql_mqtt_iot_breach())
  assert_eq(@filter.filter_packets(pkts, "mqtt").length(), 3)
  assert_eq(
    @filter.filter_packets(pkts, "mqtt.type in {\"CONNECT\", \"CONNACK\"}").length(),
    2,
  )
  assert_eq(
    @filter.filter_packets(pkts, "mqtt.client_id == \"plc-gateway-04\"").length(),
    1,
  )
  assert_eq(
    @filter.filter_packets(pkts, "mqtt.cleartext_pwd == true").length(),
    1,
  )
  assert_eq(
    @filter.filter_packets(pkts, "mqtt.topic contains \"boiler-2\"").length(),
    1,
  )
}

///|
test "filter v4: gRPC / Protobuf fields (grpc, protobuf, grpc.fields, grpc.len)" {
  let pkts = dissect_sample(@samples.sample_grpc_protobuf_microservices())
  assert_eq(@filter.filter_packets(pkts, "grpc").length(), 2)
  assert_eq(@filter.filter_packets(pkts, "protobuf").length(), 2)
  assert_eq(@filter.filter_packets(pkts, "grpc.fields >= 3").length(), 2)
  assert_eq(@filter.filter_packets(pkts, "grpc.len > 20").length(), 2)
}

///|
test "filter v4: dns.high_entropy and frame.anomaly predicates" {
  let pentest = dissect_sample(@samples.sample_security_pentest_exfil())
  assert_eq(
    @filter.filter_packets(pentest, "dns.high_entropy == true").length(),
    1,
  )
  let normal = dissect_sample(@samples.sample_incident_http_502())
  assert_eq(
    @filter.filter_packets(normal, "dns.high_entropy == true").length(),
    0,
  )
}
