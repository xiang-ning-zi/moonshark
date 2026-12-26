///|
test "filter v3: Redis fields (redis, redis.cmd, redis.key, redis.is_error, redis.error)" {
  let pkts = dissect_sample(@samples.sample_db_redis_postgres_outage())
  assert_eq(@filter.filter_packets(pkts, "redis").length(), 4)
  assert_eq(
    @filter.filter_packets(pkts, "redis.cmd in {\"GET\", \"SET\"}").length(),
    2,
  )
  assert_eq(
    @filter.filter_packets(pkts, "redis.key contains \"u98412\"").length(),
    2,
  )
  assert_eq(@filter.filter_packets(pkts, "redis.is_error == true").length(), 1)
  assert_eq(
    @filter.filter_packets(pkts, "redis.error contains \"maxmemory\"").length(),
    1,
  )
}

///|
test "filter v3: PostgreSQL fields (pg, postgres, pg.type, pg.query, pg.sqlstate, pg.is_error, pg.error)" {
  let pkts = dissect_sample(@samples.sample_db_redis_postgres_outage())
  assert_eq(@filter.filter_packets(pkts, "pg").length(), 4)
  assert_eq(@filter.filter_packets(pkts, "postgres").length(), 4)
  assert_eq(@filter.filter_packets(pkts, "postgresql").length(), 4)
  assert_eq(@filter.filter_packets(pkts, "pg.type == \"Query\"").length(), 2)
  assert_eq(
    @filter.filter_packets(pkts, "pg.query contains \"UPDATE wallets\"").length(),
    1,
  )
  assert_eq(
    @filter.filter_packets(pkts, "pg.sqlstate == \"40P01\"").length(),
    1,
  )
  assert_eq(@filter.filter_packets(pkts, "pg.is_error == true").length(), 1)
  assert_eq(
    @filter.filter_packets(pkts, "pg.error contains \"deadlock\"").length(),
    1,
  )
}

///|
test "filter v3: SSH fields and IPv6 hop_limit filtering" {
  let pkts = dissect_sample(@samples.sample_ssh_vlan_ipv6_corp())
  assert_eq(@filter.filter_packets(pkts, "ssh").length(), 2)
  assert_eq(@filter.filter_packets(pkts, "ssh.version == \"2.0\"").length(), 1)
  assert_eq(
    @filter.filter_packets(pkts, "ssh.software contains \"OpenSSH_3.9\"").length(),
    1,
  )
  assert_eq(@filter.filter_packets(pkts, "ssh.legacy == true").length(), 1)
  assert_eq(@filter.filter_packets(pkts, "ipv6 && ip.ttl >= 64").length(), 2)
}

///|
test "filter v3: combined CIDR + multi-database anomaly expression" {
  let pkts = dissect_sample(@samples.sample_db_redis_postgres_outage())
  let matched = @filter.filter_packets(
    pkts, "(redis.is_error || pg.is_error) && ip.addr == 10.40.0.0/16",
  )
  assert_eq(matched.length(), 2)
}
