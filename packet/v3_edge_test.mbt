///|
test "packet v3: dissects Redis on port 6380, PostgreSQL on PgBouncer 6432, and SSH with valid layer spans" {
  let s = @bin.parse_ipv4("10.50.0.10").unwrap()
  let d = @bin.parse_ipv4("10.50.0.20").unwrap()
  let dst_mac = @bin.from_hex("aabbccddeeff")
  let src_mac = @bin.from_hex("001122334455")

  // Redis on alt port 6380
  let rd_raw = @db.build_redis_command(["HGETALL", "session:7"])
  let rd_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      6,
      @l4.build_tcp_segment(
        s, d, 50000U, 6380U, 1U, 1U, 0x0018U, 65535U, rd_raw,
      ),
    ),
  )
  let p_rd = @packet.dissect_packet(@pcap.make_raw_packet(1, 1UL, 0U, rd_eth))
  assert_eq(p_rd.protocol, "Redis")
  assert_eq(p_rd.redis.unwrap().command, Some("HGETALL"))
  assert_layer_spans_valid(p_rd)

  // PostgreSQL ErrorResponse on PgBouncer port 6432
  let pg_raw = @db.build_pg_error("FATAL", "53300", "too many clients already")
  let pg_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      d,
      s,
      6,
      @l4.build_tcp_segment(
        d, s, 6432U, 50001U, 1U, 1U, 0x0018U, 65535U, pg_raw,
      ),
    ),
  )
  let p_pg = @packet.dissect_packet(@pcap.make_raw_packet(2, 1UL, 0U, pg_eth))
  assert_eq(p_pg.protocol, "PostgreSQL")
  assert_eq(p_pg.postgres.unwrap().sqlstate, Some("53300"))
  assert_layer_spans_valid(p_pg)

  // SSH banner on non-standard port 2222
  let sh_raw = @db.build_ssh_banner("2.0", "Dropbear_2024.85")
  let sh_eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      6,
      @l4.build_tcp_segment(
        s, d, 50002U, 2222U, 1U, 1U, 0x0018U, 65535U, sh_raw,
      ),
    ),
  )
  let p_sh = @packet.dissect_packet(@pcap.make_raw_packet(3, 1UL, 0U, sh_eth))
  assert_eq(p_sh.protocol, "SSH")
  assert_eq(p_sh.ssh.unwrap().software, "Dropbear_2024.85")
  assert_layer_spans_valid(p_sh)
}

///|
test "packet v3: random binary on non-DB port does not falsely trigger Redis or PostgreSQL" {
  let s = @bin.parse_ipv4("10.50.0.10").unwrap()
  let d = @bin.parse_ipv4("10.50.0.20").unwrap()
  let dst_mac = @bin.from_hex("aabbccddeeff")
  let src_mac = @bin.from_hex("001122334455")
  let payload = b"+OK\r\n"
  let eth = @l2.build_ethernet_frame(
    dst_mac,
    src_mac,
    0x0800U,
    @l3.build_ipv4_packet(
      s,
      d,
      6,
      @l4.build_tcp_segment(
        s, d, 50000U, 9999U, 1U, 1U, 0x0018U, 65535U, payload,
      ),
    ),
  )
  let p = @packet.dissect_packet(@pcap.make_raw_packet(1, 1UL, 0U, eth))
  assert_eq(p.protocol, "TCP")
  assert_eq(p.redis, None)
  assert_eq(p.postgres, None)
}
