///|
fn make_tcp_pkt(
  idx : Int32,
  ts_us : UInt64,
  src : String,
  dst : String,
  sport : UInt32,
  dport : UInt32,
  seq : UInt32,
  ack : UInt32,
  flags : UInt32,
  payload : Bytes,
) -> @packet.DissectedPacket {
  let s = @bin.parse_ipv4(src).unwrap()
  let d = @bin.parse_ipv4(dst).unwrap()
  let seg = @l4.build_tcp_segment(
    s, d, sport, dport, seq, ack, flags, 65535U, payload,
  )
  let ip = @l3.build_ipv4_packet(s, d, 6, seg)
  let eth = @l2.build_ethernet_frame(
    @bin.from_hex("aabbccddeeff") catch {
      _ => b""
    },
    @bin.from_hex("001122334455") catch {
      _ => b""
    },
    0x0800U,
    ip,
  )
  let raw = @pcap.make_raw_packet(
    idx,
    ts_us / 1_000_000UL,
    (ts_us % 1_000_000UL * 1000UL).to_uint(),
    eth,
  )
  @packet.dissect_packet(raw, base_ts_us=0UL)
}

///|
test "flow: RFC 1982 32-bit sequence wraparound and out-of-order reassembly" {
  // Sequence numbers wrap across 0xFFFFFFFF -> 0x00000000!
  // Segment 2 (seq=0x00000002, "WORLD") arrives BEFORE Segment 1 (seq=0xFFFFFFFD, "HELLO")
  let p1 = make_tcp_pkt(
    1, 1000UL, "10.0.0.1", "10.0.0.2", 50000U, 9000U, 0x00000002U, 100U, 0x0018U,
    b"WORLD",
  )
  let p2 = make_tcp_pkt(
    2, 2000UL, "10.0.0.1", "10.0.0.2", 50000U, 9000U, 0xFFFFFFFDU, 100U, 0x0018U,
    b"HELLO",
  )
  let res = @flow.analyze_flows([p1, p2])
  assert_eq(res.flows.length(), 1)
  assert_eq(res.flows[0].state, "MIDSTREAM")
  assert_eq(res.flows[0].out_of_order, 1)
  // Reassembled stream must place "HELLO" (0xFFFFFFFD) before "WORLD" (0x00000002)
  assert_eq(res.flows[0].client_stream_preview, "HELLOWORLD")
}

///|
test "flow: bad IPv4 checksum triggers Checksum Integrity diagnostic" {
  // Corrupt IPv4 header checksum (0xDEAD)
  let bad_ip = @bin.from_hex(
    "4500 001c 0001 4000 40 11 dead 0a000001 0a000002 0035 0035 0008 0000",
  )
  let eth = @l2.build_ethernet_frame(
    @bin.from_hex("aabbccddeeff") catch {
      _ => b""
    },
    @bin.from_hex("001122334455") catch {
      _ => b""
    },
    0x0800U,
    bad_ip,
  )
  let pkt = @packet.dissect_packet(@pcap.make_raw_packet(1, 100UL, 0U, eth))
  let res = @flow.analyze_flows([pkt])
  let mut found = false
  for d in res.diagnostics {
    if d.title.contains("Checksum") || d.category.contains("Integrity") {
      found = true
    }
  }
  assert_true(found)
}

///|
test "flow: TLS Fatal Alert, HTTP/2 GOAWAY, and DHCP NAK trigger dedicated diagnostics" {
  let tls_alert_pkt = make_tcp_pkt(
    1,
    1000UL,
    "10.0.0.2",
    "10.0.0.1",
    443U,
    51000U,
    100U,
    200U,
    0x0018U,
    @tls.build_tls_alert(2, 45),
  )
  let h2_goaway_pkt = make_tcp_pkt(
    2,
    2000UL,
    "10.0.0.3",
    "10.0.0.1",
    8080U,
    52000U,
    100U,
    200U,
    0x0018U,
    @http.build_http2_frame(7, 0, 0U, @bin.from_hex("00000001 0000000b")),
  )
  let dhcp_nak_payload = @dhcp.build_dhcp_packet(
    2,
    0x12345678U,
    @bin.from_hex("aabbccddeeff") catch {
      _ => b""
    },
    6,
  )
  let s = @bin.parse_ipv4("10.0.0.1").unwrap()
  let d = @bin.parse_ipv4("255.255.255.255").unwrap()
  let udp = @l4.build_udp_datagram(s, d, 67U, 68U, dhcp_nak_payload)
  let ip = @l3.build_ipv4_packet(s, d, 17, udp)
  let eth = @l2.build_ethernet_frame(
    @bin.from_hex("ffffffffffff") catch {
      _ => b""
    },
    @bin.from_hex("001122334455") catch {
      _ => b""
    },
    0x0800U,
    ip,
  )
  let dhcp_pkt = @packet.dissect_packet(@pcap.make_raw_packet(3, 1UL, 0U, eth))

  let res = @flow.analyze_flows([tls_alert_pkt, h2_goaway_pkt, dhcp_pkt])
  let mut has_tls = false
  let mut has_h2 = false
  let mut has_dhcp = false
  for diag in res.diagnostics {
    if diag.category == "TLS Security" {
      has_tls = true
    }
    if diag.category == "HTTP/2 Error" {
      has_h2 = true
    }
    if diag.category == "DHCP Provisioning" {
      has_dhcp = true
    }
  }
  assert_true(has_tls)
  assert_true(has_h2)
  assert_true(has_dhcp)
}

///|
test "flow: SYN flood threshold distinguishes normal (<5 SYNs) from flood (>=5 SYNs)" {
  let normal : Array[@packet.DissectedPacket] = []
  for i = 0; i < 4; i = i + 1 {
    normal.push(
      make_tcp_pkt(
        i + 1,
        i.to_uint64() * 1000UL,
        "198.51.100.\{i + 1}",
        "10.0.0.80",
        (40000 + i).reinterpret_as_uint(),
        443U,
        1000U,
        0U,
        0x0002U,
        b"",
      ),
    )
  }
  let res_norm = @flow.analyze_flows(normal)
  for d in res_norm.diagnostics {
    assert_eq(d.title.contains("SYN Flood"), false)
  }

  normal.push(
    make_tcp_pkt(
      5, 5000UL, "198.51.100.5", "10.0.0.80", 40005U, 443U, 1000U, 0U, 0x0002U, b"",
    ),
  )
  let res_flood = @flow.analyze_flows(normal)
  let mut triggered = false
  for d in res_flood.diagnostics {
    if d.title.contains("SYN Flood") {
      triggered = true
    }
  }
  assert_true(triggered)
}
