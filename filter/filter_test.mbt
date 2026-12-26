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

///|
fn make_base_test_pkt() -> @packet.DissectedPacket raise {
  let smac = @bin.from_hex("001122334455")
  let dmac = @bin.from_hex("aabbccddeeff")
  let sip = @bin.parse_ipv4("10.10.0.10").unwrap()
  let dip = @bin.parse_ipv4("10.10.0.20").unwrap()
  let udp = @l4.build_udp_datagram(sip, dip, 54321U, 443U, b"\x40\x00\x00\x01")
  let ip = @l3.build_ipv4_packet(sip, dip, 17, udp)
  let eth = @l2.build_ethernet_frame(dmac, smac, 0x0800U, ip)
  @packet.dissect_packet(@pcap.make_raw_packet(1, 1735100000UL, 0U, eth))
}

///|
test "v0.10 filter: HTTP/3, QUIC 1-RTT, Gzip decoded, and weak X.509 signature fields" {
  // 1. QUIC 1-RTT Short Header + HTTP/3 QPACK request
  let h3_req = make_base_test_pkt()
  h3_req.protocol = "HTTP3"
  h3_req.layers.push({
    name: "QUIC",
    summary: "QUIC 1-RTT (Short Header) PN=7 Stream=0",
    offset: 42,
    length: 4,
    fields: [
      ("Packet Type", "1-RTT (Short Header)"),
      ("RFC 9001 Decryption", "AES-128-GCM Verified (Client 1-RTT)"),
      ("Decrypted Packet Number", "7"),
      ("Stream ID", "0"),
    ],
  })
  h3_req.layers.push({
    name: "HTTP/3 (QUIC 1-RTT Decrypted)",
    summary: "POST /v2/payments",
    offset: 42,
    length: 4,
    fields: [
      ("Method", "POST"),
      ("Path", "/v2/payments"),
      ("Stream ID", "0"),
      ("QPACK :authority", "pay.moonshark.io"),
    ],
  })

  assert_true(
    @filter.eval_filter(
      @filter.parse_filter(
        "http3 && http3.method == \"POST\" && http3.path startswith \"/v2/\" && quic && quic.decrypted == true && quic.encrypted_1rtt == true && quic.stream_id == 0 && quic.pn == 7",
      ),
      h3_req,
    ),
  )
  assert_eq(
    @filter.eval_filter(@filter.parse_filter("http3.status == 200"), h3_req),
    false,
  )

  // 2. QUIC 1-RTT + HTTP/3 503 response with Gzip decompression & QPACK header keys
  let h3_resp = make_base_test_pkt()
  h3_resp.protocol = "HTTP3"
  h3_resp.layers.push({
    name: "QUIC",
    summary: "QUIC 1-RTT (Short Header) PN=8 Stream=4",
    offset: 42,
    length: 4,
    fields: [
      ("Packet Type", "1-RTT (Short Header)"),
      ("RFC 9001 Decryption", "AES-128-GCM Verified (Server 1-RTT)"),
      ("Decrypted Packet Number", "8"),
      ("Stream ID", "4"),
    ],
  })
  h3_resp.layers.push({
    name: "HTTP/3 (QUIC 1-RTT Decrypted)",
    summary: "HTTP/3 503 Service Unavailable",
    offset: 42,
    length: 4,
    fields: [
      ("QPACK :status", "503"),
      ("Stream ID", "4"),
      ("Gzip Decompressed", "96B -> 248B"),
    ],
  })
  assert_true(
    @filter.eval_filter(
      @filter.parse_filter(
        "http3 && http3.status >= 500 && quic.stream_id == 4 && http.gzip_decoded == true",
      ),
      h3_resp,
    ),
  )

  // 3. Decrypted TLS 1.3 HTTP with Gzip Decompressed vs plain HTTP without Gzip
  let gzip_http = make_base_test_pkt()
  gzip_http.protocol = "HTTPS"
  gzip_http.layers.push({
    name: "HTTP (TLS 1.3 Decrypted)",
    summary: "HTTP/1.1 200 OK",
    offset: 42,
    length: 4,
    fields: [
      ("Status", "200 OK"),
      ("Content-Encoding", "gzip"),
      ("Gzip Decompressed", "118B -> 412B"),
      ("Body Preview", "{\"ok\":true}"),
    ],
  })
  assert_true(
    @filter.eval_filter(
      @filter.parse_filter("https && http.gzip_decoded == true && !http3"),
      gzip_http,
    ),
  )

  let plain_http = make_base_test_pkt()
  plain_http.layers.push({
    name: "HTTP",
    summary: "HTTP/1.1 200 OK",
    offset: 42,
    length: 4,
    fields: [("Status", "200 OK")],
  })
  assert_true(
    @filter.eval_filter(
      @filter.parse_filter("http.gzip_decoded == false"),
      plain_http,
    ),
  )
  assert_eq(
    @filter.eval_filter(@filter.parse_filter("http.gzip_decoded"), plain_http),
    false,
  )

  // 4. X.509 weak signature detection (SHA-1 / MD5 vs SHA-256)
  let weak_cert_pkt = make_base_test_pkt()
  weak_cert_pkt.layers.push({
    name: "X.509 Certificate",
    summary: "CN=legacy.corp.local",
    offset: 42,
    length: 4,
    fields: [
      ("Signature Algorithm", "sha1WithRSAEncryption"),
      ("Weak Signature", "true"),
    ],
  })
  assert_true(
    @filter.eval_filter(
      @filter.parse_filter("x509 && tls.cert.weak_sig == true"),
      weak_cert_pkt,
    ),
  )

  let md5_cert_pkt = make_base_test_pkt()
  md5_cert_pkt.layers.push({
    name: "X.509 Certificate (TLS 1.3 Decrypted)",
    summary: "CN=old-ca.local",
    offset: 42,
    length: 4,
    fields: [("Signature Algorithm", "md5WithRSAEncryption")],
  })
  assert_true(
    @filter.eval_filter(@filter.parse_filter("tls.cert.weak_sig"), md5_cert_pkt),
  )

  let strong_cert_pkt = make_base_test_pkt()
  strong_cert_pkt.layers.push({
    name: "X.509 Certificate",
    summary: "CN=modern.moonshark.io",
    offset: 42,
    length: 4,
    fields: [("Signature Algorithm", "ecdsa-with-SHA256")],
  })
  assert_true(
    @filter.eval_filter(
      @filter.parse_filter("x509 && tls.cert.weak_sig == false"),
      strong_cert_pkt,
    ),
  )

  // Existing QUIC Initial sample should report quic.encrypted_1rtt == false
  let raw_q = @samples.sample_quic_v1_http3_decrypted()
  let uq = @pcapng.parse_any_capture(raw_q)
  let pq : Array[@packet.DissectedPacket] = []
  for r in uq.packets {
    pq.push(@packet.dissect_packet(r))
  }
  assert_eq(
    @filter.filter_packets(pq, "quic && quic.encrypted_1rtt == false").length(),
    2,
  )
  assert_eq(@filter.filter_packets(pq, "vxlan").length(), 1)
}

///|
test "v0.10 filter: typo-aware Levenshtein suggestions and parse_filter error diagnostics" {
  // Direct suggestion checks
  assert_eq(@filter.suggest_filter_field("tcp.prot"), Some("tcp.port"))
  assert_eq(@filter.suggest_filter_field("htp.status"), Some("http.status"))
  assert_eq(
    @filter.suggest_filter_field("quic.decrypt"),
    Some("quic.decrypted"),
  )
  assert_eq(@filter.suggest_filter_field("http3.stat"), Some("http3.status"))
  assert_eq(
    @filter.suggest_filter_field("tls.cert.weaksig"),
    Some("tls.cert.weak_sig"),
  )
  assert_eq(
    @filter.suggest_filter_field("http.gzip"),
    Some("http.gzip_decoded"),
  )
  assert_eq(@filter.suggest_filter_field("quic.stream"), Some("quic.stream_id"))

  // Valid fields and unrelated gibberish return None
  assert_eq(@filter.suggest_filter_field("tcp.port"), None)
  assert_eq(@filter.suggest_filter_field("http3.method"), None)
  assert_eq(@filter.suggest_filter_field("tls.cert.weak_sig"), None)
  assert_eq(@filter.suggest_filter_field("ab"), None)
  assert_eq(@filter.suggest_filter_field("completely_bogus_identifier"), None)

  // Every registered known field must parse cleanly
  let all_fields = @filter.known_filter_fields()
  assert_true(all_fields.length() >= 90)
  for f in all_fields {
    assert_true(@filter.is_known_filter_field(f))
    let ast = @filter.parse_filter(f)
    assert_eq(ast.to_canonical(), f)
  }

  // parse_filter raises ParseError with "did you mean '...'?" on mistyped fields
  let expect_hint = fn(query : String, expected_sug : String) -> Unit raise {
    let mut msg = ""
    try {
      let _ = @filter.parse_filter(query)
    } catch {
      e => msg = "\{e}"
    }
    assert_true(msg.contains("did you mean '\{expected_sug}'?"))
  }
  expect_hint("tcp.prot == 443", "tcp.port")
  expect_hint("htp.status >= 500", "http.status")
  expect_hint("quic.decrypt", "quic.decrypted")
  expect_hint("http3.stat == 503", "http3.status")
  expect_hint("tls.cert.weaksig == true", "tls.cert.weak_sig")

  // Unknown field with no close match still produces clean ParseError without bogus hint
  let mut bogus_msg = ""
  try {
    let _ = @filter.parse_filter("completely_bogus_identifier == 1")
  } catch {
    e => bogus_msg = "\{e}"
  }
  assert_true(bogus_msg.contains("unknown filter field"))
  assert_eq(bogus_msg.contains("did you mean"), false)
}
