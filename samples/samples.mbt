///|
/// Metadata describing a built-in diagnostic capture scenario.
#derive(Eq, Debug)
pub(all) struct SampleInfo {
  id : String
  title : String
  description : String
  format : String
}

///|
pub fn list_samples() -> Array[SampleInfo] {
  [
    {
      id: "incident_http_502",
      title: "HTTP 502 Outage + Slow Handshake + Retransmission + Zero-Window",
      description: "Production checkout API outage exhibiting DNS resolution, 235ms SYN RTT, TCP retransmission, HTTP 502 Bad Gateway, zero-window stall, and abrupt RST.",
      format: "PCAPNG",
    },
    {
      id: "tls_ja3_handshake",
      title: "TLS 1.3 Handshake + SNI/ALPN + JA3 Fingerprint",
      description: "Full HTTPS connection to api.moonbitlang.cn with GREASE-protected TLS 1.3 ClientHello, JA3 hash calculation, ServerHello cipher negotiation, and clean FIN teardown.",
      format: "PCAP",
    },
    {
      id: "syn_flood_security",
      title: "SYN Flood Attack Detection + ARP & ICMP Baseline",
      description: "Mixed corporate LAN trace with ARP resolution, ICMP ping, a healthy HTTPS flow, and a 6-source SYN flood targeting 10.0.10.80:443.",
      format: "PCAP",
    },
    {
      id: "dns_nxdomain_storm",
      title: "DNS NXDOMAIN Storm + QUIC v1 Initial",
      description: "Microservice cluster trace showing normal mooncakes.io DNS lookup alongside 4 NXDOMAIN/SERVFAIL failures and an HTTP/3 QUIC v1 Initial packet.",
      format: "PCAPNG",
    },
    {
      id: "websocket_realtime",
      title: "WebSocket Masked Frames + Out-of-Order TCP Recovery",
      description: "Realtime telemetry socket carrying HTTP Upgrade, RFC 6455 masked client text & ping/pong frames, and out-of-order TCP delivery.",
      format: "PCAP",
    },
    {
      id: "tls_fatal_cert_expired",
      title: "TLS 1.3 Fatal Alert (certificate_expired) + JA3/JA4 Fingerprint",
      description: "Client connects to expired-api.corp.internal, emits TLS 1.3 ClientHello (with JA3 & JA4 hashes), receives Fatal certificate_expired alert and abrupt RST.",
      format: "PCAPNG",
    },
    {
      id: "dhcp_http2_enterprise",
      title: "DHCP DORA + NAK + HTTP/2 GOAWAY (ENHANCE_YOUR_CALM)",
      description: "Enterprise subnet trace featuring DHCP DISCOVER/OFFER/REQUEST/ACK/NAK lease exchange followed by HTTP/2 Preface, SETTINGS, and GOAWAY rate-limit abort.",
      format: "PCAPNG",
    },
    {
      id: "db_redis_postgres_outage",
      title: "Redis OOM + PostgreSQL Deadlock (40P01) Backend Outage",
      description: "Production microservice data-tier failure showing Redis GET/SET hitting OOM maxmemory limit alongside PostgreSQL SELECT/UPDATE deadlock (SQLSTATE 40P01) and abrupt RST.",
      format: "PCAPNG",
    },
    {
      id: "ssh_vlan_ipv6_corp",
      title: "802.1Q VLAN + IPv6/ICMPv6 + Legacy SSH-1.99 Security Audit",
      description: "Dual-stack enterprise core capture with 802.1Q VLAN-tagged SSH-2.0 and deprecated SSH-1.99 banners plus IPv6 Neighbor Discovery and IPv6 HTTP traffic.",
      format: "PCAPNG",
    },
  ]
}

///|
fn mac(hex : String) -> Bytes {
  @bin.from_hex(hex) catch {
    _ => b"\x00\x00\x00\x00\x00\x00"
  }
}

///|
fn ip4(s : String) -> UInt32 {
  @bin.parse_ipv4(s).unwrap_or(0x7F000001U)
}

///|
fn ascii_bytes(s : String) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=s.length())
  w.write_ascii(s)
  w.to_bytes()
}

///|
fn tcp_eth(
  src_ip : String,
  dst_ip : String,
  sport : UInt32,
  dport : UInt32,
  seq : UInt32,
  ack : UInt32,
  flags : UInt32,
  win : UInt32,
  payload : Bytes,
  options~ : Bytes = b"",
) -> Bytes {
  let s = ip4(src_ip)
  let d = ip4(dst_ip)
  let seg = @l4.build_tcp_segment(
    s,
    d,
    sport,
    dport,
    seq,
    ack,
    flags,
    win,
    payload,
    options~,
  )
  let ip = @l3.build_ipv4_packet(s, d, 6, seg)
  @l2.build_ethernet_frame(
    mac("aabbccddeeff"),
    mac("001122334455"),
    0x0800U,
    ip,
  )
}

///|
fn udp_eth(
  src_ip : String,
  dst_ip : String,
  sport : UInt32,
  dport : UInt32,
  payload : Bytes,
) -> Bytes {
  let s = ip4(src_ip)
  let d = ip4(dst_ip)
  let dg = @l4.build_udp_datagram(s, d, sport, dport, payload)
  let ip = @l3.build_ipv4_packet(s, d, 17, dg)
  @l2.build_ethernet_frame(
    mac("aabbccddeeff"),
    mac("001122334455"),
    0x0800U,
    ip,
  )
}

///|
fn icmp_echo_eth(
  src_ip : String,
  dst_ip : String,
  icmp_type : Int32,
  id : UInt32,
  seq : UInt32,
) -> Bytes {
  let w0 = @bin.ByteWriter::new(capacity=20)
  w0.write_u8(icmp_type)
  w0.write_u8(0)
  w0.write_u16_be(0U)
  w0.write_u16_be(id)
  w0.write_u16_be(seq)
  w0.write_ascii("moonshark!")
  let z = w0.to_bytes()
  let cs = @bin.internet_checksum(z, 0, z.length())
  let w1 = @bin.ByteWriter::new(capacity=20)
  w1.write_u8(icmp_type)
  w1.write_u8(0)
  w1.write_u16_be(cs)
  w1.write_u16_be(id)
  w1.write_u16_be(seq)
  w1.write_ascii("moonshark!")
  let ip = @l3.build_ipv4_packet(ip4(src_ip), ip4(dst_ip), 1, w1.to_bytes())
  @l2.build_ethernet_frame(
    mac("aabbccddeeff"),
    mac("001122334455"),
    0x0800U,
    ip,
  )
}

///|
fn build_tls_server_hello(selected_cipher : UInt32) -> Bytes {
  let exts = @bin.ByteWriter::new(capacity=16)
  // supported_versions = TLS 1.3 (0x0304)
  exts.write_u16_be(0x002BU)
  exts.write_u16_be(2U)
  exts.write_u16_be(0x0304U)
  let eb = exts.to_bytes()

  let body = @bin.ByteWriter::new(capacity=64)
  body.write_u16_be(0x0303U)
  body.write_zeros(32)
  body.write_u8(0)
  body.write_u16_be(selected_cipher)
  body.write_u8(0)
  body.write_u16_be(eb.length().reinterpret_as_uint())
  body.write_bytes(eb)
  let bb = body.to_bytes()

  let rec = @bin.ByteWriter::new(capacity=9 + bb.length())
  rec.write_u8(22)
  rec.write_u16_be(0x0303U)
  rec.write_u16_be((4 + bb.length()).reinterpret_as_uint())
  rec.write_u8(2) // ServerHello
  rec.write_u24_be(bb.length().reinterpret_as_uint())
  rec.write_bytes(bb)
  rec.to_bytes()
}

///|
/// Generate a realistic HTTP 502 outage capture in PCAPNG format.
pub fn sample_incident_http_502() -> Bytes {
  let t0 = 1735140000UL
  let req = ascii_bytes(
    "POST /v1/checkout HTTP/1.1\r\nHost: checkout.shop.internal\r\nContent-Type: application/json\r\nContent-Length: 29\r\nUser-Agent: OrderGateway/2.4\r\n\r\n{\"order_id\":98412,\"usd\":49.9}",
  )
  let resp = ascii_bytes(
    "HTTP/1.1 502 Bad Gateway\r\nContent-Type: application/json\r\nContent-Length: 42\r\n\r\n{\"error\":\"upstream payment pool timeout\"}",
  )
  let syn_opts = @bin.from_hex("020405b4040201030307") catch { _ => b"" }
  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      udp_eth(
        "10.12.0.21",
        "10.12.0.2",
        53100U,
        53U,
        @dns.build_dns_query(0x7A01U, "checkout.shop.internal", 1U),
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      4_500_000U,
      udp_eth(
        "10.12.0.2",
        "10.12.0.21",
        53U,
        53100U,
        @dns.build_dns_response_a(
          0x7A01U,
          "checkout.shop.internal",
          0,
          Some(ip4("10.12.4.88")),
          ttl=60U,
        ),
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      10_000_000U,
      tcp_eth(
        "10.12.0.21",
        "10.12.4.88",
        48210U,
        80U,
        10000U,
        0U,
        0x0002U,
        64240U,
        b"",
        options=syn_opts,
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      245_000_000U,
      tcp_eth(
        "10.12.4.88", "10.12.0.21", 80U, 48210U, 50000U, 10001U, 0x0012U, 65535U,
        b"",
      ),
      comment=Some("High 235ms SYN-ACK latency"),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      248_000_000U,
      tcp_eth(
        "10.12.0.21", "10.12.4.88", 48210U, 80U, 10001U, 50001U, 0x0010U, 64240U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      252_000_000U,
      tcp_eth(
        "10.12.0.21", "10.12.4.88", 48210U, 80U, 10001U, 50001U, 0x0018U, 64240U,
        req,
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      480_000_000U,
      tcp_eth(
        "10.12.0.21", "10.12.4.88", 48210U, 80U, 10001U, 50001U, 0x0018U, 64240U,
        req,
      ),
      comment=Some("Retransmitted POST request after timeout"),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      510_000_000U,
      tcp_eth(
        "10.12.4.88",
        "10.12.0.21",
        80U,
        48210U,
        50001U,
        10001U + req.length().reinterpret_as_uint(),
        0x0010U,
        0U,
        b"",
      ),
      comment=Some("Backend receive buffer full (Zero Window)"),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      620_000_000U,
      tcp_eth(
        "10.12.4.88",
        "10.12.0.21",
        80U,
        48210U,
        50001U,
        10001U + req.length().reinterpret_as_uint(),
        0x0018U,
        16384U,
        resp,
      ),
    ),
    @pcap.make_raw_packet(
      10,
      t0,
      625_000_000U,
      tcp_eth(
        "10.12.4.88",
        "10.12.0.21",
        80U,
        48210U,
        50001U + resp.length().reinterpret_as_uint(),
        10001U + req.length().reinterpret_as_uint(),
        0x0004U,
        0U,
        b"",
      ),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="eth0-prod", user_appl="MoonShark/0.1")
}

///|
/// Generate a TLS 1.3 handshake + JA3 fingerprint PCAP capture.
pub fn sample_tls_ja3_handshake() -> Bytes {
  let t0 = 1735141000UL
  let ch = @tls.build_tls_client_hello(
    "api.moonbitlang.cn",
    ["h2", "http/1.1"],
    [0x1301U, 0x1302U, 0x1303U, 0xC02FU, 0xC02BU],
    [29U, 23U, 24U],
    include_grease=true,
  )
  let sh = build_tls_server_hello(0x1301U)
  let app_data = @bin.from_hex("17 0303 0010 0102030405060708090a0b0c0d0e0f10") catch {
    _ => b""
  }
  let syn_opts = @bin.from_hex("020405b40402080a001122330000000001030307") catch {
    _ => b""
  }
  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      udp_eth(
        "192.168.1.42",
        "1.1.1.1",
        55123U,
        53U,
        @dns.build_dns_query(0xB101U, "api.moonbitlang.cn", 1U),
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      11_200_000U,
      udp_eth(
        "1.1.1.1",
        "192.168.1.42",
        53U,
        55123U,
        @dns.build_dns_response_a(
          0xB101U,
          "api.moonbitlang.cn",
          0,
          Some(ip4("47.110.88.24")),
        ),
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      14_000_000U,
      tcp_eth(
        "192.168.1.42",
        "47.110.88.24",
        59400U,
        443U,
        20000U,
        0U,
        0x0002U,
        65535U,
        b"",
        options=syn_opts,
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      36_500_000U,
      tcp_eth(
        "47.110.88.24", "192.168.1.42", 443U, 59400U, 80000U, 20001U, 0x0012U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      37_000_000U,
      tcp_eth(
        "192.168.1.42", "47.110.88.24", 59400U, 443U, 20001U, 80001U, 0x0010U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      38_500_000U,
      tcp_eth(
        "192.168.1.42", "47.110.88.24", 59400U, 443U, 20001U, 80001U, 0x0018U, 65535U,
        ch,
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      62_000_000U,
      tcp_eth(
        "47.110.88.24",
        "192.168.1.42",
        443U,
        59400U,
        80001U,
        20001U + ch.length().reinterpret_as_uint(),
        0x0018U,
        65535U,
        sh,
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      85_000_000U,
      tcp_eth(
        "192.168.1.42",
        "47.110.88.24",
        59400U,
        443U,
        20001U + ch.length().reinterpret_as_uint(),
        80001U + sh.length().reinterpret_as_uint(),
        0x0018U,
        65535U,
        app_data,
      ),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      110_000_000U,
      tcp_eth(
        "192.168.1.42",
        "47.110.88.24",
        59400U,
        443U,
        20001U +
        ch.length().reinterpret_as_uint() +
        app_data.length().reinterpret_as_uint(),
        80001U + sh.length().reinterpret_as_uint(),
        0x0011U,
        65535U,
        b"",
      ),
    ),
  ]
  @pcap.write_pcap(pkts)
}

///|
/// Generate a SYN flood security capture with ARP and ICMP baseline traffic.
pub fn sample_syn_flood_security() -> Bytes {
  let t0 = 1735142000UL
  let arp_req = @bin.from_hex(
    "ffffffffffff 001122334455 0806 0001 0800 06 04 0001 001122334455 0a000a01 000000000000 0a000a50",
  ) catch {
    _ => b""
  }
  let arp_rep = @bin.from_hex(
    "001122334455 aabbccddeeff 0806 0001 0800 06 04 0002 aabbccddeeff 0a000a50 001122334455 0a000a01",
  ) catch {
    _ => b""
  }
  let pkts = [
    @pcap.make_raw_packet(1, t0, 0U, arp_req),
    @pcap.make_raw_packet(2, t0, 800_000U, arp_rep),
    @pcap.make_raw_packet(
      3,
      t0,
      2_000_000U,
      icmp_echo_eth("10.0.10.1", "10.0.10.80", 8, 101U, 1U),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      3_100_000U,
      icmp_echo_eth("10.0.10.80", "10.0.10.1", 0, 101U, 1U),
    ),
    // 6 spoofed half-open SYN flood packets to 10.0.10.80:443
    @pcap.make_raw_packet(
      5,
      t0,
      10_000_000U,
      tcp_eth(
        "203.0.113.11", "10.0.10.80", 40001U, 443U, 1111U, 0U, 0x0002U, 1024U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      10_400_000U,
      tcp_eth(
        "203.0.113.12", "10.0.10.80", 40002U, 443U, 2222U, 0U, 0x0002U, 1024U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      10_800_000U,
      tcp_eth(
        "203.0.113.13", "10.0.10.80", 40003U, 443U, 3333U, 0U, 0x0002U, 1024U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      11_200_000U,
      tcp_eth(
        "203.0.113.14", "10.0.10.80", 40004U, 443U, 4444U, 0U, 0x0002U, 1024U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      11_600_000U,
      tcp_eth(
        "203.0.113.15", "10.0.10.80", 40005U, 443U, 5555U, 0U, 0x0002U, 1024U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      10,
      t0,
      12_000_000U,
      tcp_eth(
        "203.0.113.16", "10.0.10.80", 40006U, 443U, 6666U, 0U, 0x0002U, 1024U, b"",
      ),
    ),
  ]
  @pcap.write_pcap(pkts)
}

///|
/// Generate a DNS NXDOMAIN storm + QUIC v1 Initial capture in PCAPNG format.
pub fn sample_dns_nxdomain_storm() -> Bytes {
  let t0 = 1735143000UL
  let quic_init = @bin.from_hex(
    "c3 00000001 08 1122334455667788 04 deadbeef 00 4020 00010203",
  ) catch {
    _ => b""
  }
  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      udp_eth(
        "172.16.0.9",
        "172.16.0.53",
        51001U,
        53U,
        @dns.build_dns_query(0x3001U, "mooncakes.io", 1U),
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      3_000_000U,
      udp_eth(
        "172.16.0.53",
        "172.16.0.9",
        53U,
        51001U,
        @dns.build_dns_response_a(
          0x3001U,
          "mooncakes.io",
          0,
          Some(ip4("104.26.10.99")),
        ),
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      8_000_000U,
      udp_eth(
        "172.16.0.9",
        "172.16.0.53",
        51002U,
        53U,
        @dns.build_dns_query(
          0x3002U, "db-shard-9.default.svc.cluster.local", 1U,
        ),
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      10_000_000U,
      udp_eth(
        "172.16.0.53",
        "172.16.0.9",
        53U,
        51002U,
        @dns.build_dns_response_a(
          0x3002U,
          "db-shard-9.default.svc.cluster.local",
          3,
          None,
        ),
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      14_000_000U,
      udp_eth(
        "172.16.0.53",
        "172.16.0.9",
        53U,
        51003U,
        @dns.build_dns_response_a(
          0x3003U,
          "x9k2m1p0.suspicious-dga.invalid",
          3,
          None,
        ),
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      18_000_000U,
      udp_eth(
        "172.16.0.53",
        "172.16.0.9",
        53U,
        51004U,
        @dns.build_dns_response_a(
          0x3004U,
          "z4q8w2n1.suspicious-dga.invalid",
          3,
          None,
        ),
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      22_000_000U,
      udp_eth(
        "172.16.0.53",
        "172.16.0.9",
        53U,
        51005U,
        @dns.build_dns_response_a(0x3005U, "redis-primary.prod.local", 2, None),
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      30_000_000U,
      udp_eth("172.16.0.9", "104.26.10.99", 54443U, 443U, quic_init),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="cni0", user_appl="MoonShark/0.1")
}

///|
/// Generate a WebSocket masked frames + out-of-order TCP recovery capture.
pub fn sample_websocket_realtime() -> Bytes {
  let t0 = 1735144000UL
  let upgrade_req = ascii_bytes(
    "GET /ws/ticks HTTP/1.1\r\nHost: stream.exchange.io\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n\r\n",
  )
  let upgrade_resp = ascii_bytes(
    "HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n\r\n",
  )
  // Masked client WS text frame "Hello" (RFC 6455 §5.7)
  let ws_hello = @bin.from_hex("81 85 37fa213d 7f9f4d5158") catch { _ => b"" }
  // Server unmasked WS text frame "{\"px\":102.4}"
  let ws_tick_w = @bin.ByteWriter::new(capacity=32)
  ws_tick_w.write_u8(0x81)
  ws_tick_w.write_u8(12)
  ws_tick_w.write_ascii("{\"px\":102.4}")
  let ws_tick = ws_tick_w.to_bytes()
  // Server unmasked WS text frame #2 (arrives BEFORE #1 to trigger out-of-order!)
  let ws_tick2_w = @bin.ByteWriter::new(capacity=32)
  ws_tick2_w.write_u8(0x81)
  ws_tick2_w.write_u8(12)
  ws_tick2_w.write_ascii("{\"px\":102.9}")
  let ws_tick2 = ws_tick2_w.to_bytes()

  let s0 = 30001U
  let c0 = 10001U
  let c1 = c0 + upgrade_req.length().reinterpret_as_uint()
  let s1 = s0 + upgrade_resp.length().reinterpret_as_uint()
  let s2 = s1 + ws_tick.length().reinterpret_as_uint()

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      tcp_eth(
        "10.5.0.8", "10.5.0.99", 61000U, 8080U, 10000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      5_000_000U,
      tcp_eth(
        "10.5.0.99", "10.5.0.8", 8080U, 61000U, 30000U, 10001U, 0x0012U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      5_500_000U,
      tcp_eth(
        "10.5.0.8", "10.5.0.99", 61000U, 8080U, c0, s0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      6_000_000U,
      tcp_eth(
        "10.5.0.8", "10.5.0.99", 61000U, 8080U, c0, s0, 0x0018U, 65535U, upgrade_req,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      12_000_000U,
      tcp_eth(
        "10.5.0.99", "10.5.0.8", 8080U, 61000U, s0, c1, 0x0018U, 65535U, upgrade_resp,
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      20_000_000U,
      tcp_eth(
        "10.5.0.8", "10.5.0.99", 61000U, 8080U, c1, s1, 0x0018U, 65535U, ws_hello,
      ),
    ),
    // Out-of-order: s2 arrives BEFORE s1!
    @pcap.make_raw_packet(
      7,
      t0,
      28_000_000U,
      tcp_eth(
        "10.5.0.99",
        "10.5.0.8",
        8080U,
        61000U,
        s2,
        c1 + 11U,
        0x0018U,
        65535U,
        ws_tick2,
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      31_000_000U,
      tcp_eth(
        "10.5.0.99",
        "10.5.0.8",
        8080U,
        61000U,
        s1,
        c1 + 11U,
        0x0018U,
        65535U,
        ws_tick,
      ),
    ),
  ]
  @pcap.write_pcap(pkts)
}

///|
/// Generate a TLS 1.3 Fatal Alert (certificate_expired) + JA3/JA4 PCAPNG scenario.
pub fn sample_tls_fatal_cert_expired() -> Bytes {
  let t0 = 1735145000UL
  let ch = @tls.build_tls_client_hello(
    "expired-api.corp.internal",
    ["h2", "http/1.1"],
    [0x1301U, 0x1302U, 0xC02FU],
    [29U, 23U],
    include_grease=true,
  )
  let alert_fatal = @tls.build_tls_alert(2, 45) // Fatal: certificate_expired
  let c0 = 40001U
  let s0 = 90001U
  let c1 = c0 + ch.length().reinterpret_as_uint()
  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      tcp_eth(
        "10.30.1.14", "10.30.9.50", 52100U, 443U, 40000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      14_000_000U,
      tcp_eth(
        "10.30.9.50", "10.30.1.14", 443U, 52100U, 90000U, c0, 0x0012U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      14_500_000U,
      tcp_eth(
        "10.30.1.14", "10.30.9.50", 52100U, 443U, c0, s0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      16_000_000U,
      tcp_eth(
        "10.30.1.14", "10.30.9.50", 52100U, 443U, c0, s0, 0x0018U, 65535U, ch,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      32_000_000U,
      tcp_eth(
        "10.30.9.50", "10.30.1.14", 443U, 52100U, s0, c1, 0x0018U, 65535U, alert_fatal,
      ),
      comment=Some("Server rejected handshake: certificate_expired"),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      33_000_000U,
      tcp_eth(
        "10.30.9.50",
        "10.30.1.14",
        443U,
        52100U,
        s0 + alert_fatal.length().reinterpret_as_uint(),
        c1,
        0x0004U,
        0U,
        b"",
      ),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="eth0-edge", user_appl="MoonShark/0.2")
}

///|
/// Generate a DHCP DORA + NAK + HTTP/2 GOAWAY enterprise trace in PCAPNG format.
pub fn sample_dhcp_http2_enterprise() -> Bytes {
  let t0 = 1735146000UL
  let cmac = mac("001122334455")
  let srv = ip4("10.20.0.1")
  let assigned = ip4("10.20.0.77")
  let d_disc = @dhcp.build_dhcp_packet(
    1,
    0xCAFE0001U,
    cmac,
    1,
    hostname=Some("dev-laptop"),
  )
  let d_offer = @dhcp.build_dhcp_packet(
    2,
    0xCAFE0001U,
    cmac,
    2,
    yiaddr=assigned,
    server_id=Some(srv),
    lease_time_sec=Some(3600U),
  )
  let d_req = @dhcp.build_dhcp_packet(
    1,
    0xCAFE0001U,
    cmac,
    3,
    requested_ip=Some(assigned),
    server_id=Some(srv),
    hostname=Some("dev-laptop"),
  )
  let d_ack = @dhcp.build_dhcp_packet(
    2,
    0xCAFE0001U,
    cmac,
    5,
    yiaddr=assigned,
    server_id=Some(srv),
    lease_time_sec=Some(3600U),
  )
  let d_nak = @dhcp.build_dhcp_packet(
    2,
    0xCAFE0002U,
    mac("66778899aabb"),
    6,
    server_id=Some(srv),
  )
  let h2_settings = @http.build_http2_frame(4, 0, 0U, b"", with_preface=true)
  let gw_body = @bin.from_hex("00000007 0000000b") catch { _ => b"" }
  let h2_goaway = @http.build_http2_frame(7, 0, 0U, gw_body)
  let c0 = 60001U
  let s0 = 70001U
  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      udp_eth("0.0.0.0", "255.255.255.255", 68U, 67U, d_disc),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      5_000_000U,
      udp_eth("10.20.0.1", "255.255.255.255", 67U, 68U, d_offer),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      8_000_000U,
      udp_eth("0.0.0.0", "255.255.255.255", 68U, 67U, d_req),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      12_000_000U,
      udp_eth("10.20.0.1", "10.20.0.77", 67U, 68U, d_ack),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      20_000_000U,
      udp_eth("10.20.0.1", "255.255.255.255", 67U, 68U, d_nak),
      comment=Some("Stale lease rejected with DHCP NAK"),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      30_000_000U,
      tcp_eth(
        "10.20.0.77", "10.20.1.90", 54100U, 8080U, 60000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      36_000_000U,
      tcp_eth(
        "10.20.1.90", "10.20.0.77", 8080U, 54100U, 70000U, c0, 0x0012U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      37_000_000U,
      tcp_eth(
        "10.20.0.77", "10.20.1.90", 54100U, 8080U, c0, s0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      40_000_000U,
      tcp_eth(
        "10.20.0.77", "10.20.1.90", 54100U, 8080U, c0, s0, 0x0018U, 65535U, h2_settings,
      ),
    ),
    @pcap.make_raw_packet(
      10,
      t0,
      58_000_000U,
      tcp_eth(
        "10.20.1.90",
        "10.20.0.77",
        8080U,
        54100U,
        s0,
        c0 + h2_settings.length().reinterpret_as_uint(),
        0x0018U,
        65535U,
        h2_goaway,
      ),
      comment=Some("HTTP/2 rate limit triggered GOAWAY ENHANCE_YOUR_CALM"),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="vlan20-corp", user_appl="MoonShark/0.2")
}

///|
/// Generate a production Redis OOM + PostgreSQL Deadlock (40P01) outage trace in PCAPNG format.
pub fn sample_db_redis_postgres_outage() -> Bytes {
  let t0 = 1735147000UL
  let r_get = @db.build_redis_command(["GET", "session:u98412"])
  let r_hit = @db.build_redis_reply('$', "{\"uid\":98412,\"tier\":\"vip\"}")
  let r_set = @db.build_redis_command([
    "SET", "cart:u98412", "items=14", "EX", "300",
  ])
  let r_oom = @db.build_redis_reply(
    '-', "OOM command not allowed when used memory > 'maxmemory'",
  )

  let pg_sel = @db.build_pg_query(
    "SELECT balance FROM wallets WHERE user_id = 98412 FOR UPDATE;",
  )
  let pg_ok = @db.build_pg_command_complete("SELECT 1")
  let pg_upd = @db.build_pg_query(
    "UPDATE wallets SET balance = balance - 49.90 WHERE user_id = 98412;",
  )
  let pg_deadlock = @db.build_pg_error(
    "ERROR", "40P01", "deadlock detected on relation wallets",
  )

  let rc0 = 10001U
  let rs0 = 20001U
  let rc1 = rc0 + r_get.length().reinterpret_as_uint()
  let rs1 = rs0 + r_hit.length().reinterpret_as_uint()
  let rc2 = rc1 + r_set.length().reinterpret_as_uint()

  let pc0 = 30001U
  let ps0 = 40001U
  let pc1 = pc0 + pg_sel.length().reinterpret_as_uint()
  let ps1 = ps0 + pg_ok.length().reinterpret_as_uint()
  let pc2 = pc1 + pg_upd.length().reinterpret_as_uint()
  let ps2 = ps1 + pg_deadlock.length().reinterpret_as_uint()

  let pkts = [
    // Flow 0: Microservice -> Redis (10.40.1.10 -> 10.40.2.63:6379)
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      tcp_eth(
        "10.40.1.10", "10.40.2.63", 51000U, 6379U, 10000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      1_200_000U,
      tcp_eth(
        "10.40.2.63", "10.40.1.10", 6379U, 51000U, 20000U, rc0, 0x0012U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      1_500_000U,
      tcp_eth(
        "10.40.1.10", "10.40.2.63", 51000U, 6379U, rc0, rs0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      3_000_000U,
      tcp_eth(
        "10.40.1.10", "10.40.2.63", 51000U, 6379U, rc0, rs0, 0x0018U, 65535U, r_get,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      4_500_000U,
      tcp_eth(
        "10.40.2.63", "10.40.1.10", 6379U, 51000U, rs0, rc1, 0x0018U, 65535U, r_hit,
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      6_000_000U,
      tcp_eth(
        "10.40.1.10", "10.40.2.63", 51000U, 6379U, rc1, rs1, 0x0018U, 65535U, r_set,
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      7_500_000U,
      tcp_eth(
        "10.40.2.63", "10.40.1.10", 6379U, 51000U, rs1, rc2, 0x0018U, 65535U, r_oom,
      ),
      comment=Some("Redis maxmemory OOM failure"),
    ),
    // Flow 1: Microservice -> PostgreSQL (10.40.1.10 -> 10.40.3.54:5432)
    @pcap.make_raw_packet(
      8,
      t0,
      10_000_000U,
      tcp_eth(
        "10.40.1.10", "10.40.3.54", 51001U, 5432U, 30000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      12_000_000U,
      tcp_eth(
        "10.40.3.54", "10.40.1.10", 5432U, 51001U, 40000U, pc0, 0x0012U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      10,
      t0,
      12_400_000U,
      tcp_eth(
        "10.40.1.10", "10.40.3.54", 51001U, 5432U, pc0, ps0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      11,
      t0,
      14_000_000U,
      tcp_eth(
        "10.40.1.10", "10.40.3.54", 51001U, 5432U, pc0, ps0, 0x0018U, 65535U, pg_sel,
      ),
    ),
    @pcap.make_raw_packet(
      12,
      t0,
      18_000_000U,
      tcp_eth(
        "10.40.3.54", "10.40.1.10", 5432U, 51001U, ps0, pc1, 0x0018U, 65535U, pg_ok,
      ),
    ),
    @pcap.make_raw_packet(
      13,
      t0,
      20_000_000U,
      tcp_eth(
        "10.40.1.10", "10.40.3.54", 51001U, 5432U, pc1, ps1, 0x0018U, 65535U, pg_upd,
      ),
    ),
    @pcap.make_raw_packet(
      14,
      t0,
      85_000_000U,
      tcp_eth(
        "10.40.3.54", "10.40.1.10", 5432U, 51001U, ps1, pc2, 0x0018U, 65535U, pg_deadlock,
      ),
      comment=Some("PostgreSQL SQLSTATE 40P01 deadlock detected"),
    ),
    @pcap.make_raw_packet(
      15,
      t0,
      86_000_000U,
      tcp_eth(
        "10.40.3.54", "10.40.1.10", 5432U, 51001U, ps2, pc2, 0x0004U, 0U, b"",
      ),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="eth0-db-tier", user_appl="MoonShark/0.3")
}

///|
fn vlan_tcp_eth(
  vid : Int32,
  src_ip : String,
  dst_ip : String,
  sport : UInt32,
  dport : UInt32,
  seq : UInt32,
  ack : UInt32,
  flags : UInt32,
  payload : Bytes,
) -> Bytes {
  let s = ip4(src_ip)
  let d = ip4(dst_ip)
  let seg = @l4.build_tcp_segment(
    s, d, sport, dport, seq, ack, flags, 65535U, payload,
  )
  let ip = @l3.build_ipv4_packet(s, d, 6, seg)
  let w = @bin.ByteWriter::new(capacity=18 + ip.length())
  w.write_bytes(mac("aabbccddeeff"))
  w.write_bytes(mac("001122334455"))
  w.write_u16_be(0x8100U)
  w.write_u16_be((vid & 0x0FFF).reinterpret_as_uint())
  w.write_u16_be(0x0800U)
  w.write_bytes(ip)
  w.to_bytes()
}

///|
/// Generate an 802.1Q VLAN + IPv6/ICMPv6 + SSH-2.0 / Legacy SSH-1.99 security audit PCAPNG trace.
pub fn sample_ssh_vlan_ipv6_corp() -> Bytes {
  let t0 = 1735148000UL
  let ssh_cli = @db.build_ssh_banner("2.0", "OpenSSH_9.6p1")
  let ssh_legacy = @db.build_ssh_banner("1.99", "OpenSSH_3.9p1-legacy-switch")
  let c0 = 1001U
  let s0 = 2001U
  let c1 = c0 + ssh_cli.length().reinterpret_as_uint()

  // IPv6 ICMPv6 Neighbor Solicitation
  let src6 = @bin.from_hex("20010db8000000000000000000000010") catch {
    _ => b""
  }
  let dst6 = @bin.from_hex("20010db8000000000000000000000020") catch {
    _ => b""
  }
  let icmp0 = @bin.from_hex("87 00 0000 00000000") catch { _ => b"" }
  let cs6 = @bin.ipv6_pseudo_checksum(src6, dst6, 58U, icmp0, 0, 8)
  let v6_icmp = @bin.ByteWriter::new(capacity=70)
  v6_icmp.write_bytes(mac("333300000001"))
  v6_icmp.write_bytes(mac("001122334455"))
  v6_icmp.write_u16_be(0x86DDU)
  v6_icmp.write_u32_be(0x60000000U)
  v6_icmp.write_u16_be(8U)
  v6_icmp.write_u8(58)
  v6_icmp.write_u8(255)
  v6_icmp.write_bytes(src6)
  v6_icmp.write_bytes(dst6)
  v6_icmp.write_u8(135)
  v6_icmp.write_u8(0)
  v6_icmp.write_u16_be(cs6)
  v6_icmp.write_u32_be(0U)

  // IPv6 TCP HTTP GET
  let http_v6 = ascii_bytes(
    "GET /healthz HTTP/1.1\r\nHost: ipv6-edge.corp.internal\r\n\r\n",
  )
  let tcp_v6 = @bin.ByteWriter::new(capacity=20 + http_v6.length())
  tcp_v6.write_u16_be(54000U)
  tcp_v6.write_u16_be(80U)
  tcp_v6.write_u32_be(5001U)
  tcp_v6.write_u32_be(6001U)
  tcp_v6.write_u16_be(0x5018U)
  tcp_v6.write_u16_be(65535U)
  tcp_v6.write_u16_be(0U)
  tcp_v6.write_u16_be(0U)
  tcp_v6.write_bytes(http_v6)
  let tcp_v6_b = tcp_v6.to_bytes()
  let v6_http = @bin.ByteWriter::new(capacity=54 + tcp_v6_b.length())
  v6_http.write_bytes(mac("aabbccddeeff"))
  v6_http.write_bytes(mac("001122334455"))
  v6_http.write_u16_be(0x86DDU)
  v6_http.write_u32_be(0x60000000U)
  v6_http.write_u16_be(tcp_v6_b.length().reinterpret_as_uint())
  v6_http.write_u8(6)
  v6_http.write_u8(64)
  v6_http.write_bytes(src6)
  v6_http.write_bytes(dst6)
  v6_http.write_bytes(tcp_v6_b)

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      vlan_tcp_eth(
        100, "10.99.0.5", "10.99.0.254", 58200U, 22U, 1000U, 0U, 0x0002U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      2_000_000U,
      vlan_tcp_eth(
        100, "10.99.0.254", "10.99.0.5", 22U, 58200U, 2000U, c0, 0x0012U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      2_500_000U,
      vlan_tcp_eth(
        100, "10.99.0.5", "10.99.0.254", 58200U, 22U, c0, s0, 0x0010U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      4_000_000U,
      vlan_tcp_eth(
        100, "10.99.0.5", "10.99.0.254", 58200U, 22U, c0, s0, 0x0018U, ssh_cli,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      6_000_000U,
      vlan_tcp_eth(
        100, "10.99.0.254", "10.99.0.5", 22U, 58200U, s0, c1, 0x0018U, ssh_legacy,
      ),
      comment=Some("Legacy SSH-1.99 banner detected on VLAN 100 core switch"),
    ),
    @pcap.make_raw_packet(6, t0, 10_000_000U, v6_icmp.to_bytes()),
    @pcap.make_raw_packet(7, t0, 14_000_000U, v6_http.to_bytes()),
  ]
  @pcapng.write_pcapng(pkts, if_name="bond0.100", user_appl="MoonShark/0.3")
}

///|
/// Look up and generate a built-in diagnostic capture by its scenario ID.
pub fn generate_sample_by_id(id : String) -> Bytes? {
  match id {
    "incident_http_502" => Some(sample_incident_http_502())
    "tls_ja3_handshake" => Some(sample_tls_ja3_handshake())
    "syn_flood_security" => Some(sample_syn_flood_security())
    "dns_nxdomain_storm" => Some(sample_dns_nxdomain_storm())
    "websocket_realtime" => Some(sample_websocket_realtime())
    "tls_fatal_cert_expired" => Some(sample_tls_fatal_cert_expired())
    "dhcp_http2_enterprise" => Some(sample_dhcp_http2_enterprise())
    "db_redis_postgres_outage" => Some(sample_db_redis_postgres_outage())
    "ssh_vlan_ipv6_corp" => Some(sample_ssh_vlan_ipv6_corp())
    _ => None
  }
}
