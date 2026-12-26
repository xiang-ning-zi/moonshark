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
    {
      id: "mysql_mqtt_iot_breach",
      title: "MySQL Lock Timeout (#1205) + MQTT IoT Cleartext Password & Auth Refusal",
      description: "Industrial backend capture featuring MySQL 8.0 greeting, inventory UPDATE hitting ERR #1205 lock wait timeout, and MQTT IoT CONNECT exposing cleartext password with CONNACK Not Authorized.",
      format: "PCAPNG",
    },
    {
      id: "security_pentest_exfil",
      title: "Nmap Port Scan + High-Entropy DNS Exfiltration + Cleartext Bearer/Redis AUTH Leak",
      description: "Red-team intrusion scenario combining a 6-port TCP SYN scan, high-entropy DNS tunneling exfiltration (>4.0 bits/char), HTTP Bearer secret exposure, and cleartext Redis AUTH.",
      format: "PCAPNG",
    },
    {
      id: "grpc_protobuf_microservices",
      title: "Cloud-Native HTTP/2 + Schemaless gRPC/Protobuf Microservice RPCs",
      description: "Service mesh capture decoding HTTP/2 preface, SETTINGS, schemaless gRPC length-prefixed Protobuf request/response fields, and WINDOW_UPDATE flow control.",
      format: "PCAPNG",
    },
    {
      id: "tls_x509_hpack_ipfrag",
      title: "X.509v3 Cert Audit + RFC 7541 HPACK HTTP/2 + Chunked HTTP + IPv4 Fragments",
      description: "Deep protocol suite exercising pure-MoonBit ASN.1 DER X.509 certificate chain inspection (expired/self-signed alert), Huffman HPACK HTTP/2 HEADERS, chunked HTTP/1.1 body reassembly, and 2-packet IPv4 fragment reassembly.",
      format: "PCAPNG",
    },
    {
      id: "quic_v1_http3_decrypted",
      title: "RFC 9001 Encrypted QUIC v1/HTTP3 Decryption (AES-128-GCM) + Coalesced TLS + VXLAN",
      description: "Decrypts genuine RFC 9001 AES-128-GCM encrypted QUIC v1 Initial packets (incl. official IETF RFC 9001 Appendix A.2) purely in MoonBit to reveal hidden TLS 1.3 SNI/ALPN(h3)/JA4, alongside coalesced weak-cipher TLS+X.509 and VXLAN.",
      format: "PCAPNG",
    },
    {
      id: "https_tls13_keylog_demo",
      title: "Encrypted TLS 1.3 HTTPS/1.1 + HTTP/2 (AES-128-GCM & AES-256-GCM) + SSLKEYLOGFILE",
      description: "Multi-cipher RFC 8446 TLS 1.3 outage combining AES-128-GCM HTTPS/1.1 (502) and AES-256-GCM-SHA384 HTTP/2 h2 (coalesced NewSessionTicket + HPACK 503 + encrypted Fatal Alert). Load SSLKEYLOGFILE to decrypt live & Copy as cURL.",
      format: "PCAPNG",
    },
    {
      id: "quic_http3_dsb_gzip_demo",
      title: "Self-Decrypting PCAPNG DSB (TLSK): QUIC 1-RTT HTTP/3 QPACK + Gzip HTTPS + SHA-1 X.509",
      description: "Single self-contained PCAPNG with embedded IETF 0x0000000A (TLSK) Decryption Secrets Block: auto-decrypts RFC 9001 QUIC ChaCha20-Poly1305 Handshake & 1-RTT HTTP/3 QPACK (curl --http3) + TLS 1.3 Gzip JSON 503 + SHA-1 X.509 audit on 1 click!",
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
/// Generate a MySQL Lock Wait Timeout (#1205) + MQTT IoT Cleartext Credential & Refusal PCAPNG trace.
pub fn sample_mysql_mqtt_iot_breach() -> Bytes {
  let t0 = 1735149000UL
  let m_greet = @cloud.build_mysql_greeting("8.0.36-prod")
  let m_query = @cloud.build_mysql_query(
    "UPDATE inventory SET qty = qty - 1 WHERE sku = 'SKU-8842';",
  )
  let m_err = @cloud.build_mysql_error(
    1205, "HY000", "Lock wait timeout exceeded; try restarting transaction",
  )
  let mq_conn = @cloud.build_mqtt_connect(
    "plc-gateway-04",
    username=Some("factory_ops"),
    password=Some("ProdMqtt#2026!"),
  )
  let mq_refuse = @cloud.build_mqtt_connack(5) // Not Authorized
  let mq_pub = @cloud.build_mqtt_publish(
    "factory/boiler-2/temp",
    "{\"celsius\":104.7}",
    qos=1,
  )

  let mc0 = 10001U
  let ms0 = 20001U
  let ms1 = ms0 + m_greet.length().reinterpret_as_uint()
  let mc1 = mc0 + m_query.length().reinterpret_as_uint()

  let qc0 = 30001U
  let qs0 = 40001U
  let qc1 = qc0 + mq_conn.length().reinterpret_as_uint()
  let qs1 = qs0 + mq_refuse.length().reinterpret_as_uint()

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      tcp_eth(
        "10.60.1.15", "10.60.2.33", 52000U, 3306U, 10000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      1_500_000U,
      tcp_eth(
        "10.60.2.33", "10.60.1.15", 3306U, 52000U, 20000U, mc0, 0x0012U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      2_000_000U,
      tcp_eth(
        "10.60.1.15", "10.60.2.33", 52000U, 3306U, mc0, ms0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      3_000_000U,
      tcp_eth(
        "10.60.2.33", "10.60.1.15", 3306U, 52000U, ms0, mc0, 0x0018U, 65535U, m_greet,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      5_000_000U,
      tcp_eth(
        "10.60.1.15", "10.60.2.33", 52000U, 3306U, mc0, ms1, 0x0018U, 65535U, m_query,
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      55_000_000U,
      tcp_eth(
        "10.60.2.33", "10.60.1.15", 3306U, 52000U, ms1, mc1, 0x0018U, 65535U, m_err,
      ),
      comment=Some("MySQL ERR #1205 lock wait timeout"),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      60_000_000U,
      tcp_eth(
        "10.60.9.4", "10.60.2.88", 49100U, 1883U, 30000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      62_000_000U,
      tcp_eth(
        "10.60.2.88", "10.60.9.4", 1883U, 49100U, 40000U, qc0, 0x0012U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      63_000_000U,
      tcp_eth(
        "10.60.9.4", "10.60.2.88", 49100U, 1883U, qc0, qs0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      10,
      t0,
      65_000_000U,
      tcp_eth(
        "10.60.9.4", "10.60.2.88", 49100U, 1883U, qc0, qs0, 0x0018U, 65535U, mq_conn,
      ),
      comment=Some("MQTT CONNECT sent cleartext password"),
    ),
    @pcap.make_raw_packet(
      11,
      t0,
      67_000_000U,
      tcp_eth(
        "10.60.2.88", "10.60.9.4", 1883U, 49100U, qs0, qc1, 0x0018U, 65535U, mq_refuse,
      ),
    ),
    @pcap.make_raw_packet(
      12,
      t0,
      72_000_000U,
      tcp_eth(
        "10.60.9.4", "10.60.2.88", 49100U, 1883U, qc1, qs1, 0x0018U, 65535U, mq_pub,
      ),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="eth0-iot", user_appl="MoonShark/1.0")
}

///|
/// Generate a Red-Team Intrusion Capture: Nmap Port Scan + High-Entropy DNS Exfiltration + Secret Leaks.
pub fn sample_security_pentest_exfil() -> Bytes {
  let t0 = 1735150000UL
  let scan_ports : Array[UInt32] = [22U, 80U, 443U, 3306U, 5432U, 6379U]
  let pkts : Array[@pcap.RawPacket] = []
  let mut idx = 1
  for p in scan_ports {
    pkts.push(
      @pcap.make_raw_packet(
        idx,
        t0,
        (idx * 500_000).reinterpret_as_uint(),
        tcp_eth(
          "198.51.100.77",
          "10.70.0.10",
          (45000 + idx).reinterpret_as_uint(),
          p,
          (9000 + idx).reinterpret_as_uint(),
          0U,
          0x0002U,
          1024U,
          b"",
        ),
      ),
    )
    idx += 1
  }
  // High-entropy DNS exfiltration query (>4.0 bits/char)
  pkts.push(
    @pcap.make_raw_packet(
      idx,
      t0,
      10_000_000U,
      udp_eth(
        "10.70.0.10",
        "10.70.0.53",
        53200U,
        53U,
        @dns.build_dns_query(
          0xE101U, "a9f3k2x8m1q7p4z0w6v2b5n8c4j1h6y3.exfil.evil.invalid", 16U,
        ),
      ),
      comment=Some("High-entropy DNS tunneling exfiltration payload"),
    ),
  )
  idx += 1
  // Cleartext HTTP Bearer token leak
  let http_leak = ascii_bytes(
    "GET /api/v1/export?api_key=sk_live_9918273645 HTTP/1.1\r\nHost: internal.corp\r\nAuthorization: Bearer eyJhbGciOiJIUzI1NiJ9.secret\r\n\r\n",
  )
  pkts.push(
    @pcap.make_raw_packet(
      idx,
      t0,
      15_000_000U,
      tcp_eth(
        "10.70.0.10", "10.70.0.80", 54111U, 80U, 1001U, 2001U, 0x0018U, 65535U, http_leak,
      ),
      comment=Some("Cleartext HTTP Bearer token + api_key query param"),
    ),
  )
  idx += 1
  // Cleartext Redis AUTH password leak
  let redis_auth = @db.build_redis_command(["AUTH", "SuperSecretRedis2026"])
  pkts.push(
    @pcap.make_raw_packet(
      idx,
      t0,
      20_000_000U,
      tcp_eth(
        "10.70.0.10", "10.70.0.63", 54112U, 6379U, 3001U, 4001U, 0x0018U, 65535U,
        redis_auth,
      ),
      comment=Some("Cleartext Redis AUTH command"),
    ),
  )
  @pcapng.write_pcapng(pkts, if_name="ids0-tap", user_appl="MoonShark/1.0")
}

///|
/// Generate a Cloud-Native HTTP/2 + Schemaless gRPC/Protobuf Microservice Capture.
pub fn sample_grpc_protobuf_microservices() -> Bytes {
  let t0 = 1735151000UL
  let h2_pref = @http.build_http2_frame(4, 0, 0U, b"", with_preface=true)
  let grpc_req_pb = @cloud.build_grpc_protobuf(
    [(1, "checkout-svc"), (2, "ord-2026-99812"), (3, "CNY")],
    [(4, 12000UL)],
  )
  let h2_grpc_req = @http.build_http2_frame(0, 1, 1U, grpc_req_pb)
  let grpc_resp_pb = @cloud.build_grpc_protobuf(
    [(1, "APPROVED"), (2, "tx-88a7f2c1")],
    [(3, 200UL)],
  )
  let h2_grpc_resp = @http.build_http2_frame(0, 1, 1U, grpc_resp_pb)
  let h2_wu = @http.build_http2_frame(
    8,
    0,
    0U,
    @bin.from_hex("00010000") catch {
      _ => b""
    },
  )

  let c0 = 10001U
  let s0 = 20001U
  let c1 = c0 + h2_pref.length().reinterpret_as_uint()
  let c2 = c1 + h2_grpc_req.length().reinterpret_as_uint()
  let s1 = s0 + h2_grpc_resp.length().reinterpret_as_uint()

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      tcp_eth(
        "10.80.1.5", "10.80.2.50", 56000U, 50051U, 10000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      1_000_000U,
      tcp_eth(
        "10.80.2.50", "10.80.1.5", 50051U, 56000U, 20000U, c0, 0x0012U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      1_200_000U,
      tcp_eth(
        "10.80.1.5", "10.80.2.50", 56000U, 50051U, c0, s0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      2_000_000U,
      tcp_eth(
        "10.80.1.5", "10.80.2.50", 56000U, 50051U, c0, s0, 0x0018U, 65535U, h2_pref,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      3_500_000U,
      tcp_eth(
        "10.80.1.5", "10.80.2.50", 56000U, 50051U, c1, s0, 0x0018U, 65535U, h2_grpc_req,
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      8_000_000U,
      tcp_eth(
        "10.80.2.50", "10.80.1.5", 50051U, 56000U, s0, c2, 0x0018U, 65535U, h2_grpc_resp,
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      9_000_000U,
      tcp_eth(
        "10.80.1.5", "10.80.2.50", 56000U, 50051U, c2, s1, 0x0018U, 65535U, h2_wu,
      ),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="envoy0", user_appl="MoonShark/1.0")
}

///|
/// Generate a deterministic single-file PCAPNG stress capture containing `packet_count`
/// realistic mixed L2-L7 packets (DNS, HTTP, TLS, Redis, PostgreSQL, gRPC) for real benchmarking.
pub fn generate_synthetic_capture(packet_count : Int32) -> Bytes {
  let n = if packet_count < 1 {
    1
  } else if packet_count > 20000 {
    20000
  } else {
    packet_count
  }
  let t0 = 1735160000UL
  let f_dns = udp_eth(
    "10.100.0.10",
    "10.100.0.2",
    53001U,
    53U,
    @dns.build_dns_query(0x1234U, "api.moonshark.dev", 1U),
  )
  let f_http = tcp_eth(
    "10.100.0.10",
    "10.100.1.80",
    51000U,
    80U,
    1000U,
    2000U,
    0x0018U,
    65535U,
    ascii_bytes("GET /v1/health HTTP/1.1\r\nHost: api.moonshark.dev\r\n\r\n"),
  )
  let f_redis = tcp_eth(
    "10.100.0.10",
    "10.100.2.63",
    51001U,
    6379U,
    1000U,
    2000U,
    0x0018U,
    65535U,
    @db.build_redis_command(["GET", "cfg:rate_limit"]),
  )
  let f_pg = tcp_eth(
    "10.100.0.10",
    "10.100.3.54",
    51002U,
    5432U,
    1000U,
    2000U,
    0x0018U,
    65535U,
    @db.build_pg_query("SELECT now();"),
  )
  let f_grpc = tcp_eth(
    "10.100.0.10",
    "10.100.4.50",
    51003U,
    50051U,
    1000U,
    2000U,
    0x0018U,
    65535U,
    @http.build_http2_frame(
      0,
      1,
      1U,
      @cloud.build_grpc_protobuf([(1, "ping-svc")], [(2, 1UL)]),
    ),
  )
  let templates = [f_dns, f_http, f_redis, f_pg, f_grpc]
  let pkts : Array[@pcap.RawPacket] = []
  for i = 0; i < n; i = i + 1 {
    let sec = t0 + (i / 1000).to_uint64()
    let nsec = (i % 1000 * 1_000_000).reinterpret_as_uint()
    pkts.push(@pcap.make_raw_packet(i + 1, sec, nsec, templates[i % 5]))
  }
  @pcapng.write_pcapng(pkts, if_name="bench0", user_appl="MoonShark/1.0")
}

///|
/// Generate a Deep Protocol Suite capture combining TLS X.509 v3 Certificate Chain,
/// RFC 7541 HPACK Huffman HTTP/2 HEADERS, HTTP/1.1 Chunked Transfer-Encoding,
/// and RFC 791 IPv4 Fragment Reassembly.
pub fn sample_tls_x509_hpack_ipfrag() -> Bytes {
  let t0 = 1735155000UL
  let ch = @tls.build_tls_client_hello(
    "pay.moonshark.io",
    ["h2", "http/1.1"],
    [0x1301U, 0xC02FU],
    [29U, 23U],
    include_grease=true,
  )
  // Self-signed & expired leaf certificate to trigger X.509 PKI audit + SAN inspection
  let leaf_cert = @x509.build_test_x509_cert(
    "pay.moonshark.io",
    "pay.moonshark.io",
    "220101000000Z",
    "241231235959Z",
    ["pay.moonshark.io", "api.moonshark.io"],
    org="MoonShark Edge Security",
  )
  let tls_cert_rec = @tls.build_tls_certificate([leaf_cert])

  // RFC 7541 HPACK Huffman-encoded HTTP/2 HEADERS request & 503 response
  let h2_req_block = @http.encode_hpack_headers(
    [
      (":method", "POST"),
      (":scheme", "https"),
      (":path", "/v2/billing/settle"),
      (":authority", "pay.moonshark.io"),
      ("content-type", "application/grpc"),
    ],
    use_huffman=true,
  )
  let h2_req_frame = @http.build_http2_frame(1, 0x04, 1U, h2_req_block)
  let h2_resp_block = @http.encode_hpack_headers(
    [(":status", "503"), ("server", "moonshark-edge/0.5")],
    use_huffman=true,
  )
  let h2_resp_frame = @http.build_http2_frame(1, 0x05, 1U, h2_resp_block)

  // HTTP/1.1 Transfer-Encoding: chunked response
  let chunked_resp = ascii_bytes(
    "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nTransfer-Encoding: chunked\r\n\r\n9\r\n{\"status\"\r\n7\r\n:\"ok\", \r\n15\r\n\"mode\":\"reassembled\"}\r\n0\r\n\r\n",
  )

  // 2-packet RFC 791 IPv4 fragmented ICMP Echo datagram (id=0xCAFE)
  let icmp_w0 = @bin.ByteWriter::new(capacity=24)
  icmp_w0.write_u8(8)
  icmp_w0.write_u8(0)
  icmp_w0.write_u16_be(0U)
  icmp_w0.write_u16_be(0x0500U)
  icmp_w0.write_u16_be(1U)
  icmp_w0.write_ascii("MOONSHARK-FRAG!!")
  let icmp_z = icmp_w0.to_bytes()
  let icmp_cs = @bin.internet_checksum(icmp_z, 0, icmp_z.length())
  let icmp_w1 = @bin.ByteWriter::new(capacity=24)
  icmp_w1.write_u8(8)
  icmp_w1.write_u8(0)
  icmp_w1.write_u16_be(icmp_cs)
  icmp_w1.write_u16_be(0x0500U)
  icmp_w1.write_u16_be(1U)
  icmp_w1.write_ascii("MOONSHARK-FRAG!!")
  let icmp_full = icmp_w1.to_bytes()
  let f0_w = @bin.ByteWriter::new(capacity=16)
  for k = 0; k < 16; k = k + 1 {
    f0_w.write_byte(icmp_full[k])
  }
  let f1_w = @bin.ByteWriter::new(capacity=8)
  for k = 16; k < 24; k = k + 1 {
    f1_w.write_byte(icmp_full[k])
  }
  let ip_f0 = @l3.build_ipv4_fragment(
    ip4("10.90.1.10"),
    ip4("10.90.4.44"),
    1,
    f0_w.to_bytes(),
    identification=0xCAFEU,
    fragment_offset_bytes=0,
    more_fragments=true,
  )
  let ip_f1 = @l3.build_ipv4_fragment(
    ip4("10.90.1.10"),
    ip4("10.90.4.44"),
    1,
    f1_w.to_bytes(),
    identification=0xCAFEU,
    fragment_offset_bytes=16,
    more_fragments=false,
  )
  let eth_f0 = @l2.build_ethernet_frame(
    mac("aabbccddeeff"),
    mac("001122334455"),
    0x0800U,
    ip_f0,
  )
  let eth_f1 = @l2.build_ethernet_frame(
    mac("aabbccddeeff"),
    mac("001122334455"),
    0x0800U,
    ip_f1,
  )

  let c0 = 10001U
  let s0 = 20001U
  let c1 = c0 + ch.length().reinterpret_as_uint()
  let s1 = s0 + tls_cert_rec.length().reinterpret_as_uint()

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      tcp_eth(
        "10.90.1.10", "10.90.4.44", 58100U, 443U, 10000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      2_000_000U,
      tcp_eth(
        "10.90.4.44", "10.90.1.10", 443U, 58100U, 20000U, c0, 0x0012U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      2_500_000U,
      tcp_eth(
        "10.90.1.10", "10.90.4.44", 58100U, 443U, c0, s0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      4_000_000U,
      tcp_eth(
        "10.90.1.10", "10.90.4.44", 58100U, 443U, c0, s0, 0x0018U, 65535U, ch,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      7_000_000U,
      tcp_eth(
        "10.90.4.44", "10.90.1.10", 443U, 58100U, s0, c1, 0x0018U, 65535U, tls_cert_rec,
      ),
      comment=Some("Expired self-signed X.509 v3 certificate"),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      12_000_000U,
      tcp_eth(
        "10.90.1.10", "10.90.4.44", 58101U, 8080U, 30001U, 40001U, 0x0018U, 65535U,
        h2_req_frame,
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      16_000_000U,
      tcp_eth(
        "10.90.4.44",
        "10.90.1.10",
        8080U,
        58101U,
        40001U,
        30001U + h2_req_frame.length().reinterpret_as_uint(),
        0x0018U,
        65535U,
        h2_resp_frame,
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      20_000_000U,
      tcp_eth(
        "10.90.4.44", "10.90.1.10", 80U, 58102U, 50001U, 60001U, 0x0018U, 65535U,
        chunked_resp,
      ),
    ),
    @pcap.make_raw_packet(9, t0, 25_000_000U, eth_f0),
    @pcap.make_raw_packet(
      10,
      t0,
      26_000_000U,
      eth_f1,
      comment=Some("Final IPv4 fragment completes id=0xCAFE"),
    ),
    @pcap.make_raw_packet(
      11,
      t0,
      30_000_000U,
      tcp_eth(
        "10.90.4.44", "10.90.1.10", 443U, 58100U, s1, c1, 0x0011U, 65535U, b"",
      ),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="edge0", user_appl="MoonShark/0.5")
}

///|
/// Generate Flagship Scenario #14: Genuine RFC 9001 AES-128-GCM Encrypted QUIC v1 Initial
/// Decryption (incl. official IETF RFC 9001 §A.2 packet) + Coalesced Weak-TLS/X.509 + VXLAN.
pub fn sample_quic_v1_http3_decrypted() -> Bytes {
  let t0 = 1735165000UL

  // 1. Encrypted HTTP/3 QUIC v1 Client Initial carrying TLS 1.3 ClientHello (SNI=h3.moonbitlang.cn, ALPN=h3)
  let h3_ch = @tls.build_tls_client_hello(
    "h3.moonbitlang.cn",
    ["h3", "h3-29"],
    [0x1301U, 0x1302U, 0x1303U],
    [29U, 23U],
    include_grease=true,
  )
  let quic_h3 = @tls.build_encrypted_quic_initial(
    @bin.from_hex("1122334455667788") catch {
      _ => b"\x11\x22\x33\x44\x55\x66\x77\x88"
    },
    @bin.from_hex("aabbccdd") catch {
      _ => b"\xaa\xbb\xcc\xdd"
    },
    1UL,
    h3_ch,
    min_udp_bytes=320,
  )

  // 2. Official IETF RFC 9001 Appendix A.2 Client Initial (DCID=8394c8f03e515708, PN=2, SNI=example.com)
  let rfc_a2_hs = @bin.from_hex(
    "010000ed0303ebf8fa56f12939b9584a3896472ec40bb863cfd3e868" +
    "04fe3a47f06a2b69484c00000413011302010000c000000010000e00000b6578" +
    "616d706c652e636f6dff01000100000a00080006001d00170018001000070005" +
    "04616c706e000500050100000000003300260024001d00209370b2c9caa47fba" +
    "baf4559fedba753de171fa71f50f1ce15d43e994ec74d748002b000302030400" +
    "0d0010000e0403050306030203080408050806002d00020101001c0002400100" +
    "3900320408ffffffffffffffff05048000ffff07048000ffff08011001048000" +
    "75300901100f088394c8f03e51570806048000ffff",
  ) catch {
    _ => h3_ch
  }
  let quic_ietf = @tls.build_encrypted_quic_initial(
    @bin.from_hex("8394c8f03e515708") catch {
      _ => b"\x83\x94\xc8\xf0\x3e\x51\x57\x08"
    },
    b"",
    2UL,
    rfc_a2_hs,
    min_udp_bytes=1200,
  )

  // 3. Coalesced TLS 1.2 ServerHello (weak RC4 cipher 0x0005) + X.509 Certificate in a single TCP segment
  let sh_w = @bin.ByteWriter::new(capacity=64)
  sh_w.write_u8(22)
  sh_w.write_u16_be(0x0303U)
  sh_w.write_u16_be(42U)
  sh_w.write_u8(2) // ServerHello
  sh_w.write_u24_be(38U)
  sh_w.write_u16_be(0x0303U)
  sh_w.write_zeros(32)
  sh_w.write_u8(0)
  sh_w.write_u16_be(0x0005U) // TLS_RSA_WITH_RC4_128_SHA (weak!)
  sh_w.write_u8(0)
  let fallback_cert = @x509.build_test_x509_cert(
    "legacy-edge.moonbitlang.cn",
    "MoonBit Edge CA",
    "250101000000Z",
    "271231235959Z",
    ["legacy-edge.moonbitlang.cn"],
    org="MoonBit Cloud Edge",
  )
  let cert_rec = @tls.build_tls_certificate([fallback_cert])
  let coalesced_w = @bin.ByteWriter::new(
    capacity=sh_w.to_bytes().length() + cert_rec.length(),
  )
  coalesced_w.write_bytes(sh_w.to_bytes())
  coalesced_w.write_bytes(cert_rec)
  let coalesced_tls = coalesced_w.to_bytes()

  // 4. RFC 7348 VXLAN Tunnel Packet (VNI=10042) carrying inner Ethernet + IPv4
  let inner_ip = @l3.build_ipv4_packet(
    ip4("172.16.10.5"),
    ip4("172.16.20.9"),
    1,
    b"\x08\x00\xf7\xff\x00\x01\x00\x01",
  )
  let inner_eth = @l2.build_ethernet_frame(
    mac("112233445566"),
    mac("665544332211"),
    0x0800U,
    inner_ip,
  )
  let vxlan_w = @bin.ByteWriter::new(capacity=8 + inner_eth.length())
  vxlan_w.write_u8(0x08) // VNI valid flag
  vxlan_w.write_zeros(3)
  vxlan_w.write_u24_be(10042U) // VNI = 10042
  vxlan_w.write_u8(0)
  vxlan_w.write_bytes(inner_eth)
  let vxlan_payload = vxlan_w.to_bytes()

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      udp_eth(
        "10.95.0.10",
        "10.95.0.2",
        54300U,
        53U,
        @dns.build_dns_query(0x9001U, "h3.moonbitlang.cn", 1U),
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      3_000_000U,
      udp_eth(
        "10.95.0.2",
        "10.95.0.10",
        53U,
        54300U,
        @dns.build_dns_response_a(
          0x9001U,
          "h3.moonbitlang.cn",
          0,
          Some(ip4("104.21.44.88")),
          ttl=120U,
        ),
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      6_000_000U,
      udp_eth("10.95.0.10", "104.21.44.88", 54321U, 443U, quic_h3),
      comment=Some("RFC 9001 AES-128-GCM Encrypted HTTP/3 QUIC v1 Initial"),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      9_500_000U,
      udp_eth("10.95.0.10", "104.21.44.88", 54322U, 443U, quic_ietf),
      comment=Some("Official IETF RFC 9001 Appendix A.2 Client Initial (1200B)"),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      14_000_000U,
      tcp_eth(
        "10.95.0.10", "10.95.2.44", 55100U, 443U, 10000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      18_000_000U,
      tcp_eth(
        "10.95.2.44", "10.95.0.10", 443U, 55100U, 20000U, 10001U, 0x0012U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      19_000_000U,
      tcp_eth(
        "10.95.0.10", "10.95.2.44", 55100U, 443U, 10001U, 20001U, 0x0010U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      23_000_000U,
      tcp_eth(
        "10.95.2.44", "10.95.0.10", 443U, 55100U, 20001U, 10001U, 0x0018U, 65535U,
        coalesced_tls,
      ),
      comment=Some("Coalesced TLS ServerHello (weak RC4) + X.509 Certificate"),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      28_000_000U,
      udp_eth("10.95.8.1", "10.95.8.2", 49152U, 4789U, vxlan_payload),
      comment=Some("RFC 7348 VXLAN Tunnel VNI=10042"),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="quic0", user_appl="MoonShark/0.7")
}

///|
/// Return the matching NSS `SSLKEYLOGFILE` for `sample_https_tls13_keylog_demo`
/// (covers both 32-byte AES-128-GCM-SHA256 & 48-byte AES-256-GCM-SHA384 flows!).
pub fn demo_tls13_keylog() -> String {
  "# MoonShark Demo SSLKEYLOGFILE (RFC 8446 TLS 1.3 AES-128-GCM + AES-256-GCM-SHA384)\n" +
  "CLIENT_TRAFFIC_SECRET_0 1112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f30 a1a2a3a4a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebfc0\n" +
  "SERVER_TRAFFIC_SECRET_0 1112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f30 b1b2b3b4b5b6b7b8b9babbbcbdbebfc0c1c2c3c4c5c6c7c8c9cacbcccdcecfd0\n" +
  "CLIENT_TRAFFIC_SECRET_0 2122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f40 c1c2c3c4c5c6c7c8c9cacbcccdcecfd0d1d2d3d4d5d6d7d8d9dadbdcdddedfe0e1e2e3e4e5e6e7e8e9eaebecedeeeff0\n" +
  "SERVER_TRAFFIC_SECRET_0 2122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f40 d1d2d3d4d5d6d7d8d9dadbdcdddedfe0e1e2e3e4e5e6e7e8e9eaebecedeeeff0f1f2f3f4f5f6f7f8f9fafbfcfdfeff00\n"
}

///|
/// Generate Scenario #15: Multi-Cipher RFC 8446 TLS 1.3 HTTPS/1.1 (AES-128-GCM) + HTTPS/2 (AES-256-GCM-SHA384)
/// decryptable live with `demo_tls13_keylog()` via CLI `--keylog` or Studio Keylog drawer.
pub fn sample_https_tls13_keylog_demo() -> Bytes {
  let t0 = 1735170000UL
  let crand = @bin.from_hex(
    "1112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f30",
  ) catch {
    _ => Bytes::make(32, b'\x11')
  }
  let csec = @bin.from_hex(
    "a1a2a3a4a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebfc0",
  ) catch {
    _ => Bytes::make(32, b'\xa1')
  }
  let ssec = @bin.from_hex(
    "b1b2b3b4b5b6b7b8b9babbbcbdbebfc0c1c2c3c4c5c6c7c8c9cacbcccdcecfd0",
  ) catch {
    _ => Bytes::make(32, b'\xb1')
  }

  let ch = @tls.build_tls_client_hello(
    "checkout.moonshark.io",
    ["http/1.1"],
    [0x1301U, 0x1302U],
    [29U, 23U],
    include_grease=true,
    client_random=Some(crand),
  )
  let sh = build_tls_server_hello(0x1301U)
  let enc_req = @tls.encrypt_tls13_record(
    csec,
    0UL,
    23,
    ascii_bytes(
      "POST /v1/checkout/pay HTTP/1.1\r\nHost: checkout.moonshark.io\r\nContent-Type: application/json\r\nAuthorization: Bearer sk_live_moonshark_demo\r\n\r\n{\"order\":\"ORD-2026-88\",\"amount\":12000}",
    ),
  )
  let enc_resp = @tls.encrypt_tls13_record(
    ssec,
    0UL,
    23,
    ascii_bytes(
      "HTTP/1.1 502 Bad Gateway\r\nContent-Type: application/json\r\n\r\n{\"error\":\"payment_gateway_timeout\",\"retry\":true}",
    ),
  )

  let c0 = 10001U
  let s0 = 20001U
  let c1 = c0 + ch.length().reinterpret_as_uint()
  let c2 = c1 + enc_req.length().reinterpret_as_uint()
  let s1 = s0 + sh.length().reinterpret_as_uint()
  let s2 = s1 + enc_resp.length().reinterpret_as_uint()

  // Flow #2: TLS_AES_256_GCM_SHA384 (0x1302) carrying coalesced NewSessionTicket + HTTP/2 (h2) HPACK + Encrypted Fatal Alert
  let crand2 = @bin.from_hex(
    "2122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f40",
  ) catch {
    _ => Bytes::make(32, b'\x21')
  }
  let csec2 = @bin.from_hex(
    "c1c2c3c4c5c6c7c8c9cacbcccdcecfd0d1d2d3d4d5d6d7d8d9dadbdcdddedfe0e1e2e3e4e5e6e7e8e9eaebecedeeeff0",
  ) catch {
    _ => Bytes::make(48, b'\xc1')
  }
  let ssec2 = @bin.from_hex(
    "d1d2d3d4d5d6d7d8d9dadbdcdddedfe0e1e2e3e4e5e6e7e8e9eaebecedeeeff0f1f2f3f4f5f6f7f8f9fafbfcfdfeff00",
  ) catch {
    _ => Bytes::make(48, b'\xd1')
  }
  let ch2 = @tls.build_tls_client_hello(
    "ledger-h2.moonshark.io",
    ["h2", "http/1.1"],
    [0x1302U, 0x1303U, 0x1301U],
    [29U, 23U],
    include_grease=true,
    client_random=Some(crand2),
  )
  let sh2 = build_tls_server_hello(0x1302U)
  let h2_req_w = @bin.ByteWriter::new()
  h2_req_w.write_bytes(
    @http.build_http2_frame(4, 0, 0U, b"", with_preface=true),
  )
  let h2_req_hdrs = @http.encode_hpack_headers([
    (":method", "POST"),
    (":scheme", "https"),
    (":authority", "ledger-h2.moonshark.io"),
    (":path", "/v2/ledger/commit"),
    ("content-type", "application/json"),
  ])
  h2_req_w.write_bytes(@http.build_http2_frame(1, 0x05, 1U, h2_req_hdrs))
  let enc_h2_req = @tls.encrypt_tls13_record(
    csec2,
    0UL,
    23,
    h2_req_w.to_bytes(),
    cipher_suite=0x1302U,
  )
  // Server coalesces NewSessionTicket (inner 0x16 seq=0) + HTTP/2 503 HEADERS (inner 0x17 seq=1) + Fatal internal_error Alert (inner 0x15 seq=2)
  let h2_resp_hdrs = @http.encode_hpack_headers([
    (":status", "503"),
    ("content-type", "application/json"),
  ])
  let srv2_w = @bin.ByteWriter::new()
  srv2_w.write_bytes(
    @tls.encrypt_tls13_record(
      ssec2,
      0UL,
      22,
      b"\x04\x00\x00\x04\x00\x00\x0e\x10",
      cipher_suite=0x1302U,
    ),
  )
  srv2_w.write_bytes(
    @tls.encrypt_tls13_record(
      ssec2,
      1UL,
      23,
      @http.build_http2_frame(1, 0x05, 1U, h2_resp_hdrs),
      cipher_suite=0x1302U,
    ),
  )
  srv2_w.write_bytes(
    @tls.encrypt_tls13_record(ssec2, 2UL, 21, b"\x02\x50", cipher_suite=0x1302U),
  )
  let enc_h2_resp = srv2_w.to_bytes()

  let fc0 = 30001U
  let fs0 = 40001U
  let fc1 = fc0 + ch2.length().reinterpret_as_uint()
  let fc2 = fc1 + enc_h2_req.length().reinterpret_as_uint()
  let fs1 = fs0 + sh2.length().reinterpret_as_uint()

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      tcp_eth(
        "10.98.1.10", "10.98.4.44", 57200U, 443U, 10000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      4_200_000U,
      tcp_eth(
        "10.98.4.44", "10.98.1.10", 443U, 57200U, 20000U, c0, 0x0012U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      4_500_000U,
      tcp_eth(
        "10.98.1.10", "10.98.4.44", 57200U, 443U, c0, s0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      6_000_000U,
      tcp_eth(
        "10.98.1.10", "10.98.4.44", 57200U, 443U, c0, s0, 0x0018U, 65535U, ch,
      ),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      11_000_000U,
      tcp_eth(
        "10.98.4.44", "10.98.1.10", 443U, 57200U, s0, c1, 0x0018U, 65535U, sh,
      ),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      15_000_000U,
      tcp_eth(
        "10.98.1.10", "10.98.4.44", 57200U, 443U, c1, s1, 0x0018U, 65535U, enc_req,
      ),
      comment=Some("Encrypted TLS 1.3 AES-128-GCM (Client HTTP/1.1 POST)"),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      26_000_000U,
      tcp_eth(
        "10.98.4.44", "10.98.1.10", 443U, 57200U, s1, c2, 0x0018U, 65535U, enc_resp,
      ),
      comment=Some("Encrypted TLS 1.3 AES-128-GCM (Server 502)"),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      30_000_000U,
      tcp_eth(
        "10.98.4.44", "10.98.1.10", 443U, 57200U, s2, c2, 0x0011U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      35_000_000U,
      tcp_eth(
        "10.98.1.10", "10.98.5.55", 57310U, 443U, 30000U, 0U, 0x0002U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      10,
      t0,
      38_500_000U,
      tcp_eth(
        "10.98.5.55", "10.98.1.10", 443U, 57310U, 40000U, fc0, 0x0012U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      11,
      t0,
      40_000_000U,
      tcp_eth(
        "10.98.1.10", "10.98.5.55", 57310U, 443U, fc0, fs0, 0x0018U, 65535U, ch2,
      ),
    ),
    @pcap.make_raw_packet(
      12,
      t0,
      44_000_000U,
      tcp_eth(
        "10.98.5.55", "10.98.1.10", 443U, 57310U, fs0, fc1, 0x0018U, 65535U, sh2,
      ),
    ),
    @pcap.make_raw_packet(
      13,
      t0,
      48_000_000U,
      tcp_eth(
        "10.98.1.10", "10.98.5.55", 57310U, 443U, fc1, fs1, 0x0018U, 65535U, enc_h2_req,
      ),
      comment=Some("Encrypted TLS 1.3 AES-256-GCM-SHA384 (HTTP/2 h2 POST)"),
    ),
    @pcap.make_raw_packet(
      14,
      t0,
      58_000_000U,
      tcp_eth(
        "10.98.5.55", "10.98.1.10", 443U, 57310U, fs1, fc2, 0x0018U, 65535U, enc_h2_resp,
      ),
      comment=Some(
        "Coalesced TLS 1.3 AES-256-GCM-SHA384 (NewSessionTicket + HTTP/2 503 + Fatal Alert)",
      ),
    ),
  ]
  @pcapng.write_pcapng(pkts, if_name="tls0", user_appl="MoonShark/0.9")
}

///|
fn build_tls13_cert_handshake(cert_der : Bytes) -> Bytes {
  // RFC 8446 §4.4.2: EncryptedExtensions (empty) + Certificate message
  let entry_len = 3 + cert_der.length() + 2
  let cert_body_len = 1 + 3 + entry_len
  let w = @bin.ByteWriter::new(capacity=6 + 4 + cert_body_len)
  // EncryptedExtensions: type=8, len=2, extensions_len=0
  w.write_u8(8)
  w.write_u24_be(2U)
  w.write_u16_be(0U)
  // Certificate: type=11, len=cert_body_len
  w.write_u8(11)
  w.write_u24_be(cert_body_len.reinterpret_as_uint())
  w.write_u8(0) // certificate_request_context len = 0
  w.write_u24_be(entry_len.reinterpret_as_uint())
  w.write_u24_be(cert_der.length().reinterpret_as_uint())
  w.write_bytes(cert_der)
  w.write_u16_be(0U) // per-cert extensions len = 0
  w.to_bytes()
}

///|
/// Generate Flagship Scenario #16: Self-Decrypting PCAPNG with Embedded IETF `0x0000000A` (`TLSK`) DSB!
/// Contains RFC 9001 QUIC Initial + ChaCha20-Poly1305 QUIC Handshake + 1-RTT HTTP/3 QPACK (POST + Gzip 200 + CONNECTION_CLOSE)
/// AND TLS 1.3 AES-128-GCM HTTPS with legacy SHA-1 X.509 cert + RFC 1952 Gzip-compressed 503 JSON response.
/// Opens & auto-decrypts + auto-gunzips on 1 click in BOTH MoonShark Studio and desktop Wireshark!
pub fn sample_quic_http3_dsb_gzip_demo() -> Bytes {
  let t0 = 1735180000UL

  // QUIC ChaCha20-Poly1305 (0x1303) connection secrets
  let q_crand_hex = "3132333435363738393a3b3c3d3e3f404142434445464748494a4b4c4d4e4f50"
  let q_s_hs_hex = "5152535455565758595a5b5c5d5e5f606162636465666768696a6b6c6d6e6f70"
  let q_c_app_hex = "6162636465666768696a6b6c6d6e6f707172737475767778797a7b7c7d7e7f80"
  let q_s_app_hex = "7172737475767778797a7b7c7d7e7f808182838485868788898a8b8c8d8e8f90"
  let q_crand = @bin.from_hex(q_crand_hex) catch {
    _ => Bytes::make(32, b'\x31')
  }
  let q_s_hs = @bin.from_hex(q_s_hs_hex) catch { _ => Bytes::make(32, b'\x51') }
  let q_c_app = @bin.from_hex(q_c_app_hex) catch {
    _ => Bytes::make(32, b'\x61')
  }
  let q_s_app = @bin.from_hex(q_s_app_hex) catch {
    _ => Bytes::make(32, b'\x71')
  }

  let srv_cid = @bin.from_hex("a1b2c3d4e5f60708") catch {
    _ => b"\xa1\xb2\xc3\xd4\xe5\xf6\x07\x08"
  }
  let cli_cid = @bin.from_hex("0102030405060708") catch {
    _ => b"\x01\x02\x03\x04\x05\x06\x07\x08"
  }

  // 1. QUIC v1 Initial carrying TLS 1.3 ClientHello (SNI=h3-api.moonshark.io, ALPN=h3, ChaCha20)
  let q_ch = @tls.build_tls_client_hello(
    "h3-api.moonshark.io",
    ["h3", "h3-29"],
    [0x1303U, 0x1301U, 0x1302U],
    [29U, 23U],
    include_grease=true,
    client_random=Some(q_crand),
  )
  let quic_init = @tls.build_encrypted_quic_initial(
    srv_cid,
    cli_cid,
    0UL,
    q_ch,
    min_udp_bytes=320,
  )

  // 2. QUIC Handshake carrying encrypted TLS 1.3 EncryptedExtensions + X.509 cert (KeyUsage + EKU serverAuth)
  let h3_cert = @x509.build_test_x509_cert(
    "h3-api.moonshark.io",
    "MoonShark Edge Root CA",
    "250101000000Z",
    "281231235959Z",
    ["h3-api.moonshark.io", "*.edge.moonshark.io"],
    org="MoonShark Edge Network",
    key_usage_byte=0xA0, // digitalSignature + keyEncipherment
    eku_oids=[b"\x2b\x06\x01\x05\x05\x07\x03\x01"], // id-kp-serverAuth
  )
  let q_hs_crypto = @tls.build_quic_crypto_frame(
    0UL,
    build_tls13_cert_handshake(h3_cert),
  )
  let quic_hs = @tls.encrypt_quic_handshake_for_test(
    cli_cid,
    srv_cid,
    0UL,
    q_s_hs,
    q_hs_crypto,
    cipher_suite=0x1303U,
  )

  // 3. QUIC 1-RTT Client -> Server: RFC 9114 HTTP/3 + RFC 9204 QPACK POST request with JSON body
  let h3_req_stream = @http.build_http3_request(
    "POST",
    "h3-api.moonshark.io",
    "/v3/edge/telemetry",
    headers=[
      ("content-type", "application/json"),
      ("accept-encoding", "gzip"),
      ("user-agent", "MoonShark-H3/0.10"),
    ],
    body=ascii_bytes(
      "{\"service\":\"edge-router\",\"region\":\"ap-east-1\",\"rtt_ms\":4.2}",
    ),
    use_huffman=true,
  )
  let q_req_frame = @tls.build_quic_stream_frame(0UL, 0UL, true, h3_req_stream)
  let quic_1rtt_req = @tls.encrypt_quic_1rtt_for_test(
    srv_cid,
    1UL,
    q_c_app,
    q_req_frame,
    cipher_suite=0x1303U,
  )

  // 4. QUIC 1-RTT Server -> Client: HTTP/3 200 OK with real Node zlib.gzipSync JSON body!
  // Decodes to: {"ok":true,"protocol":"HTTP/3","qpack":"RFC 9204","cipher":"TLS_CHACHA20_POLY1305_SHA256","edge_pop":"hkg-01","latency_ms":3.8}
  let h3_gz_json = @bin.from_hex(
    "1f8b080000000000000a05c1410bc2201806e0bf12efd9cab916f5dd44080f8346f3d24986c9365c69668788fe7bcff3450ca092df9e21e558a28b0b08da986e5b83e199061740b89cd4ea28f80e0c6e4e93cf2098b6b74a4ba5a5e0b63bb7d7aae68dedb514cd1e0cfe367a9b6202610ae39a57605886e21fee63ef2f50bd39fcfe0592c0247f000000",
  ) catch {
    _ => b""
  }
  let h3_resp_stream = @http.build_http3_response(
    "200",
    headers=[
      ("content-type", "application/json"),
      ("content-encoding", "gzip"),
      ("server", "moonshark-h3/0.10"),
    ],
    body=h3_gz_json,
    use_huffman=true,
  )
  let q_resp_frame = @tls.build_quic_stream_frame(
    0UL, 0UL, true, h3_resp_stream,
  )
  let quic_1rtt_resp = @tls.encrypt_quic_1rtt_for_test(
    cli_cid,
    1UL,
    q_s_app,
    q_resp_frame,
    cipher_suite=0x1303U,
  )

  // 5. QUIC 1-RTT Server -> Client: RFC 9000 Application CONNECTION_CLOSE (0x1d, H3_REQUEST_CANCELLED 0x010c)
  let cc_w = @bin.ByteWriter::new(capacity=32)
  cc_w.write_u8(0x1d) // CONNECTION_CLOSE (app)
  cc_w.write_u16_be(0x410CU) // varint 0x010c (268 = H3_REQUEST_CANCELLED)
  cc_w.write_u8(17) // reason len
  cc_w.write_ascii("upstream_h3_reset")
  let quic_1rtt_close = @tls.encrypt_quic_1rtt_for_test(
    cli_cid,
    2UL,
    q_s_app,
    cc_w.to_bytes(),
    cipher_suite=0x1303U,
  )

  // 6. TLS 1.3 AES-128-GCM HTTPS flow with legacy SHA-1 X.509 Cert + Real RFC 1952 Gzip-Compressed 503 JSON!
  let t_crand_hex = "4142434445464748494a4b4c4d4e4f505152535455565758595a5b5c5d5e5f60"
  let t_s_hs_hex = "8182838485868788898a8b8c8d8e8f909192939495969798999a9b9c9d9e9fa0"
  let t_c_app_hex = "9192939495969798999a9b9c9d9e9fa0a1a2a3a4a5a6a7a8a9aaabacadaeafb0"
  let t_s_app_hex = "a1a2a3a4a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebfc0"
  let t_crand = @bin.from_hex(t_crand_hex) catch {
    _ => Bytes::make(32, b'\x41')
  }
  let t_s_hs = @bin.from_hex(t_s_hs_hex) catch { _ => Bytes::make(32, b'\x81') }
  let t_c_app = @bin.from_hex(t_c_app_hex) catch {
    _ => Bytes::make(32, b'\x91')
  }
  let t_s_app = @bin.from_hex(t_s_app_hex) catch {
    _ => Bytes::make(32, b'\xa1')
  }

  let tls_ch = @tls.build_tls_client_hello(
    "status.moonshark.io",
    ["http/1.1"],
    [0x1301U, 0x1302U],
    [29U, 23U],
    include_grease=true,
    client_random=Some(t_crand),
  )
  let tls_sh = build_tls_server_hello(0x1301U)
  // Legacy SHA-1 X.509 certificate (OID 1.2.840.113549.1.1.5 = 2a 86 48 86 f7 0d 01 01 05) -> Detector #24!
  let weak_sha1_cert = @x509.build_test_x509_cert(
    "status.moonshark.io",
    "Legacy Corp SHA-1 CA",
    "250101000000Z",
    "271231235959Z",
    ["status.moonshark.io"],
    org="Legacy Monitoring Corp",
    sig_oid=b"\x2a\x86\x48\x86\xf7\x0d\x01\x01\x05",
    key_usage_byte=0xA0,
    eku_oids=[b"\x2b\x06\x01\x05\x05\x07\x03\x01"],
  )
  let enc_tls_hs = @tls.encrypt_tls13_record(
    t_s_hs,
    0UL,
    22,
    build_tls13_cert_handshake(weak_sha1_cert),
    cipher_suite=0x1301U,
  )
  let srv_sh_and_cert_w = @bin.ByteWriter::new(
    capacity=tls_sh.length() + enc_tls_hs.length(),
  )
  srv_sh_and_cert_w.write_bytes(tls_sh)
  srv_sh_and_cert_w.write_bytes(enc_tls_hs)
  let srv_sh_and_cert = srv_sh_and_cert_w.to_bytes()

  let enc_http_req = @tls.encrypt_tls13_record(
    t_c_app,
    0UL,
    23,
    ascii_bytes(
      "GET /v1/cluster/status HTTP/1.1\r\nHost: status.moonshark.io\r\nAccept: application/json\r\nAccept-Encoding: gzip\r\n\r\n",
    ),
    cipher_suite=0x1301U,
  )

  // Real Node zlib.gzipSync JSON response (148B gzip -> 170B JSON)
  let https_gz_body = @bin.from_hex(
    "1f8b080000000000000a1dcc410a83301005d0bbfc75526a715173993038a31dd0244c46a12dbd7bc1d5dbbd2fba931f1d092cab110b2360de8eee6248685639528b42dde380009a5d4fc9a5b274a447c042ba09e7fe2263245cc6fb88808d5ccafcce6d9af2de91c6e1717b06ac1f6df914d3458591dc0e0930d985955c6b41bace7a8a652dea4a2e8cdf1fcc3c3dcfaa000000",
  ) catch {
    _ => b""
  }
  let resp_hdr = ascii_bytes(
    "HTTP/1.1 503 Service Unavailable\r\nContent-Type: application/json\r\nContent-Encoding: gzip\r\nContent-Length: \{https_gz_body.length()}\r\n\r\n",
  )
  let resp_full_w = @bin.ByteWriter::new(
    capacity=resp_hdr.length() + https_gz_body.length(),
  )
  resp_full_w.write_bytes(resp_hdr)
  resp_full_w.write_bytes(https_gz_body)
  let enc_http_resp = @tls.encrypt_tls13_record(
    t_s_app,
    0UL,
    23,
    resp_full_w.to_bytes(),
    cipher_suite=0x1301U,
  )

  let c0 = 10001U
  let s0 = 20001U
  let c1 = c0 + tls_ch.length().reinterpret_as_uint()
  let c2 = c1 + enc_http_req.length().reinterpret_as_uint()
  let s1 = s0 + srv_sh_and_cert.length().reinterpret_as_uint()

  let pkts = [
    @pcap.make_raw_packet(
      1,
      t0,
      0U,
      udp_eth(
        "10.100.1.10",
        "10.100.0.2",
        54799U,
        53U,
        @dns.build_dns_query(0xA301U, "h3-api.moonshark.io", 1U),
      ),
    ),
    @pcap.make_raw_packet(
      2,
      t0,
      2_100_000U,
      udp_eth(
        "10.100.0.2",
        "10.100.1.10",
        53U,
        54799U,
        @dns.build_dns_response_a(
          0xA301U,
          "h3-api.moonshark.io",
          0,
          Some(ip4("104.21.88.44")),
          ttl=120U,
        ),
      ),
    ),
    @pcap.make_raw_packet(
      3,
      t0,
      5_000_000U,
      udp_eth("10.100.1.10", "104.21.88.44", 54800U, 443U, quic_init),
      comment=Some("QUIC v1 Initial (SNI=h3-api.moonshark.io, ALPN=h3)"),
    ),
    @pcap.make_raw_packet(
      4,
      t0,
      9_500_000U,
      udp_eth("104.21.88.44", "10.100.1.10", 443U, 54800U, quic_hs),
      comment=Some("QUIC Handshake (ChaCha20-Poly1305 encrypted X.509 cert)"),
    ),
    @pcap.make_raw_packet(
      5,
      t0,
      14_000_000U,
      udp_eth("10.100.1.10", "104.21.88.44", 54800U, 443U, quic_1rtt_req),
      comment=Some("QUIC 1-RTT HTTP/3 QPACK POST /v3/edge/telemetry"),
    ),
    @pcap.make_raw_packet(
      6,
      t0,
      18_500_000U,
      udp_eth("104.21.88.44", "10.100.1.10", 443U, 54800U, quic_1rtt_resp),
      comment=Some("QUIC 1-RTT HTTP/3 200 OK (Gzip-compressed JSON)"),
    ),
    @pcap.make_raw_packet(
      7,
      t0,
      23_000_000U,
      udp_eth("104.21.88.44", "10.100.1.10", 443U, 54800U, quic_1rtt_close),
      comment=Some("QUIC 1-RTT CONNECTION_CLOSE (H3_REQUEST_CANCELLED)"),
    ),
    @pcap.make_raw_packet(
      8,
      t0,
      30_000_000U,
      tcp_eth(
        "10.100.1.10", "10.100.4.88", 55200U, 443U, 10000U, 0U, 0x0002U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      9,
      t0,
      33_000_000U,
      tcp_eth(
        "10.100.4.88", "10.100.1.10", 443U, 55200U, 20000U, c0, 0x0012U, 65535U,
        b"",
      ),
    ),
    @pcap.make_raw_packet(
      10,
      t0,
      33_500_000U,
      tcp_eth(
        "10.100.1.10", "10.100.4.88", 55200U, 443U, c0, s0, 0x0010U, 65535U, b"",
      ),
    ),
    @pcap.make_raw_packet(
      11,
      t0,
      35_000_000U,
      tcp_eth(
        "10.100.1.10", "10.100.4.88", 55200U, 443U, c0, s0, 0x0018U, 65535U, tls_ch,
      ),
    ),
    @pcap.make_raw_packet(
      12,
      t0,
      39_000_000U,
      tcp_eth(
        "10.100.4.88", "10.100.1.10", 443U, 55200U, s0, c1, 0x0018U, 65535U, srv_sh_and_cert,
      ),
      comment=Some("TLS 1.3 ServerHello + Encrypted Legacy SHA-1 X.509 Cert"),
    ),
    @pcap.make_raw_packet(
      13,
      t0,
      43_000_000U,
      tcp_eth(
        "10.100.1.10", "10.100.4.88", 55200U, 443U, c1, s1, 0x0018U, 65535U, enc_http_req,
      ),
      comment=Some("Encrypted TLS 1.3 HTTPS GET /v1/cluster/status"),
    ),
    @pcap.make_raw_packet(
      14,
      t0,
      51_000_000U,
      tcp_eth(
        "10.100.4.88", "10.100.1.10", 443U, 55200U, s1, c2, 0x0018U, 65535U, enc_http_resp,
      ),
      comment=Some(
        "Encrypted TLS 1.3 HTTPS 503 with RFC 1952 Gzip-compressed JSON",
      ),
    ),
  ]

  let dsb_keylog = "# MoonShark Embedded PCAPNG DSB (0x0000000A TLSK) — QUIC 1-RTT ChaCha20 + TLS 1.3 AES-128-GCM\n" +
    "SERVER_HANDSHAKE_TRAFFIC_SECRET \{q_crand_hex} \{q_s_hs_hex}\n" +
    "CLIENT_TRAFFIC_SECRET_0 \{q_crand_hex} \{q_c_app_hex}\n" +
    "SERVER_TRAFFIC_SECRET_0 \{q_crand_hex} \{q_s_app_hex}\n" +
    "SERVER_HANDSHAKE_TRAFFIC_SECRET \{t_crand_hex} \{t_s_hs_hex}\n" +
    "CLIENT_TRAFFIC_SECRET_0 \{t_crand_hex} \{t_c_app_hex}\n" +
    "SERVER_TRAFFIC_SECRET_0 \{t_crand_hex} \{t_s_app_hex}\n"

  @pcapng.write_pcapng_with_dsb(
    pkts,
    dsb_keylog,
    if_name="h3-dsb0",
    user_appl="MoonShark/0.10",
  )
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
    "mysql_mqtt_iot_breach" => Some(sample_mysql_mqtt_iot_breach())
    "security_pentest_exfil" => Some(sample_security_pentest_exfil())
    "grpc_protobuf_microservices" => Some(sample_grpc_protobuf_microservices())
    "tls_x509_hpack_ipfrag" => Some(sample_tls_x509_hpack_ipfrag())
    "quic_v1_http3_decrypted" => Some(sample_quic_v1_http3_decrypted())
    "https_tls13_keylog_demo" => Some(sample_https_tls13_keylog_demo())
    "quic_http3_dsb_gzip_demo" => Some(sample_quic_http3_dsb_gzip_demo())
    _ => None
  }
}
