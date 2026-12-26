///|
test "packet v4: dissects MySQL, MQTT, and gRPC-over-HTTP/2 with valid layer spans" {
  let s = @bin.parse_ipv4("10.90.0.10").unwrap()
  let d = @bin.parse_ipv4("10.90.0.20").unwrap()
  let dst_mac = @bin.from_hex("aabbccddeeff")
  let src_mac = @bin.from_hex("001122334455")

  // MySQL server error on 3306
  let my_raw = @cloud.build_mysql_error(1045, "28000", "Access denied for user")
  let my_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      d,
      s,
      6,
      @l4.build_tcp_segment(
        d, s, 3306U, 50000U, 1U, 1U, 0x0018U, 65535U, my_raw,
      ),
    ),
  )
  let p_my = @packet.dissect_packet(@pcap.make_raw_packet(1, 1UL, 0U, my_eth))
  assert_eq(p_my.protocol, "MySQL")
  assert_true(p_my.mysql.unwrap().is_error)
  assert_layer_spans_valid(p_my)

  // MQTT PUBLISH on 1883
  let mq_raw = @cloud.build_mqtt_publish("home/meter/kw", "3.42", qos=0)
  let mq_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      6,
      @l4.build_tcp_segment(
        s, d, 50001U, 1883U, 1U, 1U, 0x0018U, 65535U, mq_raw,
      ),
    ),
  )
  let p_mq = @packet.dissect_packet(@pcap.make_raw_packet(2, 1UL, 0U, mq_eth))
  assert_eq(p_mq.protocol, "MQTT")
  assert_eq(p_mq.mqtt.unwrap().topic, Some("home/meter/kw"))
  assert_layer_spans_valid(p_mq)

  // gRPC over HTTP/2 DATA frame
  let grpc_raw = @http.build_http2_frame(
    0,
    1,
    3U,
    @cloud.build_grpc_protobuf([(1, "auth-svc")], [(2, 42UL)]),
  )
  let gr_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      6,
      @l4.build_tcp_segment(
        s, d, 50002U, 50051U, 1U, 1U, 0x0018U, 65535U, grpc_raw,
      ),
    ),
  )
  let p_gr = @packet.dissect_packet(@pcap.make_raw_packet(3, 1UL, 0U, gr_eth))
  assert_eq(p_gr.protocol, "gRPC")
  assert_eq(p_gr.grpc.unwrap().fields.length(), 2)
  assert_layer_spans_valid(p_gr)
}
