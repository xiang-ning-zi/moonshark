///|
test "samples v4: generate_synthetic_capture clamps bounds and produces exact counts" {
  let c0 = @pcapng.parse_any_capture(@samples.generate_synthetic_capture(0))
  assert_eq(c0.packets.length(), 1)
  let c50 = @pcapng.parse_any_capture(@samples.generate_synthetic_capture(50))
  assert_eq(c50.packets.length(), 50)
}

///|
test "samples v4: new captures (mysql_mqtt, pentest_exfil, grpc_microservices) parse cleanly" {
  let c1 = @pcapng.parse_any_capture(@samples.sample_mysql_mqtt_iot_breach())
  assert_eq(c1.packets.length(), 12)
  let c2 = @pcapng.parse_any_capture(@samples.sample_security_pentest_exfil())
  assert_eq(c2.packets.length(), 9)
  let c3 = @pcapng.parse_any_capture(
    @samples.sample_grpc_protobuf_microservices(),
  )
  assert_eq(c3.packets.length(), 7)
}
