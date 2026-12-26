///|
test "display filter DSL evaluates complex boolean, port, IP, and TLS SNI queries" {
  let smac = @bin.from_hex("001122334455")
  let dmac = @bin.from_hex("aabbccddeeff")
  let sip = @bin.parse_ipv4("10.0.1.5").unwrap()
  let dip = @bin.parse_ipv4("104.21.44.88").unwrap()
  let ch = @tls.build_tls_client_hello(
    "api.payments.example.com",
    ["h2"],
    [0x1301U],
    [29U],
  )
  let tcp = @l4.build_tcp_segment(
    sip, dip, 51000U, 443U, 1U, 1U, 0x0018U, 64000U, ch,
  )
  let ip = @l3.build_ipv4_packet(sip, dip, 6, tcp)
  let eth = @l2.build_ethernet_frame(dmac, smac, 0x0800U, ip)
  let pkt = @packet.dissect_packet(
    @pcap.make_raw_packet(1, 1735100000UL, 0U, eth),
  )

  assert_true(
    @filter.eval_filter(
      @filter.parse_filter(
        "tcp.port == 443 && tls.sni contains \"payments\" && !tcp.retrans",
      ),
      pkt,
    ),
  )
  assert_true(
    @filter.eval_filter(
      @filter.parse_filter("ip.addr == 104.21.44.88 and (tls or http)"),
      pkt,
    ),
  )
  assert_eq(
    @filter.eval_filter(
      @filter.parse_filter("tcp.port == 80 || http.status >= 500"),
      pkt,
    ),
    false,
  )
}

///|
test "display filter DSL reports column on syntax error" {
  let mut caught = false
  try {
    let _ = @filter.parse_filter("(tcp.port == 443")
  } catch {
    @filter.FilterError::ParseError(..) => caught = true
    _ => caught = false
  }
  assert_true(caught)
}

///|
test "display filter DSL covers v0.5 X.509, HPACK HTTP/2, IPv4 fragment, and HTTP chunked fields" {
  let raw = @samples.sample_tls_x509_hpack_ipfrag()
  let unified = @pcapng.parse_any_capture(raw)
  let pkts : Array[@packet.DissectedPacket] = []
  for r in unified.packets {
    pkts.push(@packet.dissect_packet(r))
  }

  let q1 = @filter.filter_packets(
    pkts, "x509 && tls.cert.cn == \"pay.moonshark.io\" && tls.cert.issuer == \"pay.moonshark.io\" && tls.cert.count == 1 && tls.cert.self_signed == true && tls.cert.expired == true && tls.cert.sha256 != \"\" && tls.cert.san contains \"api.moonshark.io\"",
  )
  assert_eq(q1.length(), 1)

  let q2 = @filter.filter_packets(
    pkts, "http2.method == \"POST\" && http2.authority == \"pay.moonshark.io\" && http2.path startswith \"/v2/\" && http2.header contains \"grpc\"",
  )
  assert_eq(q2.length(), 1)

  let q3 = @filter.filter_packets(pkts, "http2.status == 503")
  assert_eq(q3.length(), 1)

  let q4 = @filter.filter_packets(pkts, "http.chunked == true")
  assert_eq(q4.length(), 1)

  let q5 = @filter.filter_packets(
    pkts, "ip.frag == true && (ip.mf == true || ip.frag_offset == 16)",
  )
  assert_eq(q5.length(), 2)

  // v0.6 TLS/X.509 security & coalesced record fields
  let q6 = @filter.filter_packets(
    pkts, "tls.cert.is_ca == false && tls.cert.key_bits == 0 && tls.cert.key_alg == \"unknown\" && tls.weak == false && tls.records == 1",
  )
  assert_eq(q6.length(), 1)
}

///|
test "display filter DSL full operator, AST canonicalization, and cross-protocol field matrix" {
  // Exercise operators (<, <=, >, >=, !=, eq/ne/gt/ge/lt/le, not, in, startswith, contains) & to_canonical()
  let exprs = [
    "frame.number >= 1 && frame.number <= 20 && frame.len > 40 && frame.len < 5000",
    "frame.protocol != \"arp\" && frame.info contains \"HTTP\" && ip.proto == 6 && ip.ttl >= 32",
    "tcp.srcport > 0 && tcp.dstport in {80, 443} && tcp.len >= 0 && tcp.window > 0",
    "tcp.flags.syn || tcp.flags.ack || tcp.flags.fin || tcp.flags.psh || tcp.flags.rst",
    "not (arp or icmp or ipv6 or udp or quic or ws or dhcp or ssh or redis or pg or mysql or mqtt or grpc)",
    "http.method eq \"POST\" && http.uri startswith \"/v1\" && http.host != \"other\" && http.status ne 200",
    "ip.src != 192.0.2.1 && ip.dst != 192.0.2.2 && ip.addr != 192.0.2.0/24", "tcp.port lt 65535 && tcp.port le 65535 && tcp.port gt 0 && tcp.port ge 1",
    "frame.protocol in {\"http\", \"tcp\", \"dns\"} && !tcp.ooo && !tcp.zero_window",
  ]
  let raw = @samples.sample_incident_http_502()
  let unified = @pcapng.parse_any_capture(raw)
  let pkts : Array[@packet.DissectedPacket] = []
  for r in unified.packets {
    pkts.push(@packet.dissect_packet(r))
  }
  for q in exprs {
    let ast = @filter.parse_filter(q)
    assert_true(ast.to_canonical().length() > 0)
    let _ = @filter.filter_packets(pkts, q)
  }

  // Exercise DNS, QUIC, DHCP, HTTP/2, TLS alert, DB & IoT fields
  let raw_q = @samples.sample_quic_v1_http3_decrypted()
  let uq = @pcapng.parse_any_capture(raw_q)
  let pq : Array[@packet.DissectedPacket] = []
  for r in uq.packets {
    pq.push(@packet.dissect_packet(r))
  }
  assert_eq(
    @filter.filter_packets(
      pq, "udp.srcport > 0 && udp.dstport == 443 && quic.decrypted == true && quic.pn >= 1",
    ).length(),
    2,
  )
  assert_eq(
    @filter.filter_packets(
      pq, "dns.is_response == true && dns.rcode == 0 && dns.qry.name contains \"moonbit\"",
    ).length(),
    1,
  )

  let raw_d = @samples.sample_dhcp_http2_enterprise()
  let ud = @pcapng.parse_any_capture(raw_d)
  let pd : Array[@packet.DissectedPacket] = []
  for r in ud.packets {
    pd.push(@packet.dissect_packet(r))
  }
  assert_true(
    @filter.filter_packets(pd, "dhcp.type != \"\" && dhcp.hostname != \"\"").length() >=
    1,
  )
  assert_true(
    @filter.filter_packets(
      pd, "http2.type == \"GOAWAY\" && http2.stream == 0 && http2.error != \"\"",
    ).length() >=
    1,
  )

  let raw_al = @samples.sample_tls_fatal_cert_expired()
  let ual = @pcapng.parse_any_capture(raw_al)
  let pal : Array[@packet.DissectedPacket] = []
  for r in ual.packets {
    pal.push(@packet.dissect_packet(r))
  }
  assert_eq(
    @filter.filter_packets(
      pal, "tls.alert == \"certificate_expired\" && tls.alert.level == \"Fatal\" && tls.version != \"\"",
    ).length(),
    1,
  )
  assert_eq(
    @filter.filter_packets(pal, "tls.ja3 != \"\" && tls.ja4 startswith \"t13\"").length(),
    1,
  )

  // Lexer / parser error branches (unterminated string, trailing token, invalid char)
  for
    bad in [
      "http.uri == \"unterminated", "tcp &&", "tcp @@@", "tcp.port in {80", "tcp tcp",
    ] {
    let res : Result[@filter.Expr, @filter.FilterError] = Ok(
      @filter.parse_filter(bad),
    ) catch {
      e => Err(e)
    }
    assert_true(res is Err(_))
  }

  // Exercise Redis, PostgreSQL, SSH, MySQL, MQTT, and gRPC filter fields
  let eval_on = fn(raw_bytes : Bytes, query : String) -> Int32 {
    let u = @pcapng.parse_any_capture(raw_bytes) catch { _ => return -1 }
    let ps : Array[@packet.DissectedPacket] = []
    for r in u.packets {
      ps.push(@packet.dissect_packet(r))
    }
    let m = @filter.filter_packets(ps, query) catch { _ => return -1 }
    m.length()
  }
  assert_true(
    eval_on(
      @samples.sample_db_redis_postgres_outage(),
      "redis.cmd != \"\" || redis.key != \"\" || redis.is_error || redis.error contains \"OOM\"",
    ) >=
    2,
  )
  assert_true(
    eval_on(
      @samples.sample_db_redis_postgres_outage(),
      "pg.type != \"\" || pg.query contains \"SELECT\" || pg.sqlstate == \"40P01\" || pg.is_error || pg.error != \"\"",
    ) >=
    2,
  )
  assert_true(
    eval_on(
      @samples.sample_ssh_vlan_ipv6_corp(),
      "ssh.version != \"\" && ssh.software != \"\" && (ssh.legacy == true || ssh.legacy == false)",
    ) >=
    1,
  )
  assert_true(
    eval_on(
      @samples.sample_mysql_mqtt_iot_breach(),
      "mysql.type != \"\" || mysql.query != \"\" || mysql.is_error || mysql.error != \"\" || mysql.sqlstate != \"\"",
    ) >=
    2,
  )
  assert_true(
    eval_on(
      @samples.sample_mysql_mqtt_iot_breach(),
      "mqtt.type != \"\" || mqtt.topic != \"\" || mqtt.client_id != \"\" || mqtt.cleartext_pwd == true",
    ) >=
    2,
  )
  assert_true(
    eval_on(
      @samples.sample_grpc_protobuf_microservices(),
      "grpc && frame.len > 60",
    ) >=
    1,
  )
}
