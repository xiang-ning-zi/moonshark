///|
/// A single dissected protocol layer with exact byte offsets for UI tree & hex-view highlighting.
#derive(Eq, Debug)
pub(all) struct ProtocolLayer {
  name : String
  summary : String
  offset : Int32
  length : Int32
  fields : Array[(String, String)]
}

///|
/// Full multi-layer dissected network packet (L2 -> L3 -> L4 -> L7).
#derive(Eq, Debug)
pub(all) struct DissectedPacket {
  index : Int32
  ts_sec : UInt64
  ts_nsec : UInt32
  ts_us : UInt64
  relative_ms : Double
  captured_len : Int32
  original_len : Int32
  file_offset : Int32
  src : String
  dst : String
  mut protocol : String
  mut info : String
  layers : Array[ProtocolLayer]
  link : @l2.LinkFrame?
  arp : @l2.ArpPacket?
  ipv4 : @l3.Ipv4Packet?
  ipv6 : @l3.Ipv6Packet?
  icmp : @l3.IcmpPacket?
  tcp : @l4.TcpSegment?
  udp : @l4.UdpDatagram?
  dns : @dns.DnsMessage?
  dhcp : @dhcp.DhcpPacket?
  mut http : @http.HttpMessage?
  mut http2 : @http.Http2Frame?
  mut http3 : @http.Http3Message?
  ws : @http.WebSocketFrame?
  mut tls : @tls.TlsRecord?
  quic : @tls.QuicLongHeader?
  redis : @db.RedisMessage?
  postgres : @db.PostgresMessage?
  ssh : @db.SshBanner?
  mysql : @cloud.MysqlPacket?
  mqtt : @cloud.MqttPacket?
  grpc : @cloud.GrpcMessage?
  raw_data : Bytes
  mut decrypted_hex : String?
  mut flow_id : Int32?
  mut is_retransmission : Bool
  mut is_out_of_order : Bool
  mut is_zero_window : Bool
}

///|
fn format_tcp_options(opts : Array[@l4.TcpOption]) -> String {
  let sb = StringBuilder()
  for i = 0; i < opts.length(); i = i + 1 {
    if i > 0 {
      sb.write_string(", ")
    }
    match opts[i] {
      Mss(v) => sb.write_string("MSS=\{v}")
      WindowScale(s) => sb.write_string("WS=\{s}")
      SackPermitted => sb.write_string("SACK_PERM")
      Sack(blocks) => sb.write_string("SACK(\{blocks.length()} blocks)")
      Timestamp(tsval~, tsecr~) =>
        sb.write_string("TSval=\{tsval} TSecr=\{tsecr}")
      Unknown(kind~, len~) => sb.write_string("Opt(\{kind}, \{len}B)")
    }
  }
  sb.to_string()
}

///|
/// Dissect a raw captured frame through L2, L3, L4, and L7 protocols.
/// Never throws on malformed inner layers: records partial dissection cleanly.
pub fn dissect_packet(
  raw : @pcap.RawPacket,
  base_ts_us~ : UInt64 = 0UL,
) -> DissectedPacket {
  let data = raw.data
  let ts_us = raw.timestamp_us()
  let rel_us = if base_ts_us > 0UL && ts_us >= base_ts_us {
    ts_us - base_ts_us
  } else {
    0UL
  }
  let relative_ms = rel_us.to_double() / 1000.0
  let layers : Array[ProtocolLayer] = []
  let mut src = "unknown"
  let mut dst = "unknown"
  let mut protocol = raw.link_type.name()
  let mut info = "Raw frame (\{data.length()} bytes)"

  let mut link_opt : @l2.LinkFrame? = None
  let mut arp_opt : @l2.ArpPacket? = None
  let mut ipv4_opt : @l3.Ipv4Packet? = None
  let mut ipv6_opt : @l3.Ipv6Packet? = None
  let mut icmp_opt : @l3.IcmpPacket? = None
  let mut tcp_opt : @l4.TcpSegment? = None
  let mut udp_opt : @l4.UdpDatagram? = None
  let mut dns_opt : @dns.DnsMessage? = None
  let mut dhcp_opt : @dhcp.DhcpPacket? = None
  let mut http_opt : @http.HttpMessage? = None
  let mut http2_opt : @http.Http2Frame? = None
  let mut ws_opt : @http.WebSocketFrame? = None
  let mut tls_opt : @tls.TlsRecord? = None
  let mut quic_opt : @tls.QuicLongHeader? = None
  let mut redis_opt : @db.RedisMessage? = None
  let mut postgres_opt : @db.PostgresMessage? = None
  let mut ssh_opt : @db.SshBanner? = None
  let mut mysql_opt : @cloud.MysqlPacket? = None
  let mut mqtt_opt : @cloud.MqttPacket? = None
  let mut grpc_opt : @cloud.GrpcMessage? = None

  // Frame meta layer
  layers.push({
    name: "Frame",
    summary: "Frame #\{raw.index}: \{data.length()} bytes on wire (\{raw.original_len} bytes)",
    offset: 0,
    length: data.length(),
    fields: [
      ("Frame Number", raw.index.to_string()),
      ("Captured Length", "\{data.length()} bytes"),
      ("Original Length", "\{raw.original_len} bytes"),
      ("Link Type", raw.link_type.name()),
      ("Timestamp (epoch sec)", "\{raw.ts_sec}.\{raw.ts_nsec}"),
    ],
  })

  // L2
  let link_res : Result[@l2.LinkFrame, @bin.ParseError] = Ok(
    @l2.parse_link_frame(data, raw.link_type),
  ) catch {
    e => Err(e)
  }
  match link_res {
    Err(e) => info = "L2 parse error: \{e}"
    Ok(lf) => {
      link_opt = Some(lf)
      src = lf.src_mac
      dst = lf.dst_mac
      protocol = @l2.ethertype_name(lf.ethertype)
      let l2_fields : Array[(String, String)] = [
        ("Source MAC", lf.src_mac),
        ("Destination MAC", lf.dst_mac),
        ("EtherType", "\{@l2.ethertype_name(lf.ethertype)} (0x\{lf.ethertype})"),
      ]
      for v in lf.vlans {
        l2_fields.push(("802.1Q VLAN", "VID=\{v.vid}, PCP=\{v.pcp}"))
      }
      if lf.header_len > 0 {
        layers.push({
          name: "Ethernet II",
          summary: "Src: \{lf.src_mac}, Dst: \{lf.dst_mac}",
          offset: lf.header_offset,
          length: lf.header_len,
          fields: l2_fields,
        })
      }

      // L3 dispatch
      match lf.ethertype {
        0x0806U => {
          let arp_res : Result[@l2.ArpPacket, @bin.ParseError] = Ok(
            @l2.parse_arp(data, lf.payload_offset, lf.payload_len),
          ) catch {
            e => Err(e)
          }
          match arp_res {
            Ok(a) => {
              arp_opt = Some(a)
              src = a.sender_ip
              dst = a.target_ip
              protocol = "ARP"
              info = if a.opcode == 1U {
                "Who has \{a.target_ip}? Tell \{a.sender_ip}"
              } else {
                "\{a.sender_ip} is at \{a.sender_mac}"
              }
              layers.push({
                name: "ARP",
                summary: "ARP \{a.opcode_name()}",
                offset: a.offset,
                length: a.length,
                fields: [
                  ("Opcode", "\{a.opcode_name()} (\{a.opcode})"),
                  ("Sender MAC", a.sender_mac),
                  ("Sender IP", a.sender_ip),
                  ("Target MAC", a.target_mac),
                  ("Target IP", a.target_ip),
                ],
              })
            }
            Err(e) => info = "Malformed ARP: \{e}"
          }
        }
        0x0800U => {
          let ip_res : Result[@l3.Ipv4Packet, @bin.ParseError] = Ok(
            @l3.parse_ipv4(data, lf.payload_offset, lf.payload_len),
          ) catch {
            e => Err(e)
          }
          match ip_res {
            Ok(ip) => {
              ipv4_opt = Some(ip)
              src = ip.src_ip
              dst = ip.dst_ip
              protocol = @l3.ip_protocol_name(ip.protocol)
              info = "IPv4 \{ip.src_ip} -> \{ip.dst_ip} proto=\{protocol}"
              let ip4_fields : Array[(String, String)] = [
                ("Source Address", ip.src_ip),
                ("Destination Address", ip.dst_ip),
                ("Header Length", "\{ip.header_len} bytes (IHL=\{ip.ihl})"),
                ("Total Length", "\{ip.total_length} bytes"),
                ("Identification", "0x\{ip.identification}"),
                ("TTL", ip.ttl.to_string()),
                (
                  "Protocol",
                  "\{@l3.ip_protocol_name(ip.protocol)} (\{ip.protocol})",
                ),
                (
                  "Header Checksum",
                  if ip.checksum_valid {
                    "0x\{ip.header_checksum} [valid]"
                  } else {
                    "0x\{ip.header_checksum} [INVALID]"
                  },
                ),
              ]
              let is_fragment = ip.more_fragments || ip.fragment_offset > 0
              if is_fragment {
                ip4_fields.push(
                  (
                    "Fragmentation",
                    "Offset=\{ip.fragment_offset}B, MF=\{ip.more_fragments}",
                  ),
                )
              }
              layers.push({
                name: "IPv4",
                summary: "Src: \{ip.src_ip}, Dst: \{ip.dst_ip}, TTL: \{ip.ttl}",
                offset: ip.header_offset,
                length: ip.header_len,
                fields: ip4_fields,
              })
              if ip.fragment_offset > 0 {
                // Non-initial IPv4 fragment carries continuation payload rather than an L4 header
                protocol = "IPv4-Frag"
                let mf_s = if ip.more_fragments { " [MF]" } else { " [LAST]" }
                info = "IPv4 Fragment id=0x\{ip.identification} proto=\{@l3.ip_protocol_name(ip.protocol)} off=\{ip.fragment_offset}B len=\{ip.payload_len}B\{mf_s}"
              } else {
                dissect_l4(
                  data,
                  ip.protocol,
                  ip.payload_offset,
                  ip.payload_len,
                  Some(ip.src_ip_raw),
                  Some(ip.dst_ip_raw),
                  None,
                  None,
                  layers,
                  fn(
                    p,
                    i,
                    ic,
                    t,
                    u,
                    d,
                    dh,
                    h,
                    h2,
                    w,
                    tl,
                    q,
                    rd,
                    pg,
                    sh,
                    my,
                    mq,
                    gr,
                  ) {
                    protocol = p
                    info = i
                    icmp_opt = ic
                    tcp_opt = t
                    udp_opt = u
                    dns_opt = d
                    dhcp_opt = dh
                    http_opt = h
                    http2_opt = h2
                    ws_opt = w
                    tls_opt = tl
                    quic_opt = q
                    redis_opt = rd
                    postgres_opt = pg
                    ssh_opt = sh
                    mysql_opt = my
                    mqtt_opt = mq
                    grpc_opt = gr
                  },
                )
              }
            }
            Err(e) => info = "Malformed IPv4: \{e}"
          }
        }
        0x86DDU => {
          let ip6_res : Result[@l3.Ipv6Packet, @bin.ParseError] = Ok(
            @l3.parse_ipv6(data, lf.payload_offset, lf.payload_len),
          ) catch {
            e => Err(e)
          }
          match ip6_res {
            Ok(ip6) => {
              ipv6_opt = Some(ip6)
              src = ip6.src_ip
              dst = ip6.dst_ip
              protocol = @l3.ip_protocol_name(ip6.next_header)
              info = "IPv6 \{ip6.src_ip} -> \{ip6.dst_ip} next=\{protocol}"
              layers.push({
                name: "IPv6",
                summary: "Src: \{ip6.src_ip}, Dst: \{ip6.dst_ip}, Hop Limit: \{ip6.hop_limit}",
                offset: ip6.header_offset,
                length: ip6.header_len,
                fields: [
                  ("Source Address", ip6.src_ip),
                  ("Destination Address", ip6.dst_ip),
                  ("Payload Length", "\{ip6.payload_length} bytes"),
                  (
                    "Next Header",
                    "\{@l3.ip_protocol_name(ip6.next_header)} (\{ip6.next_header})",
                  ),
                  ("Hop Limit", ip6.hop_limit.to_string()),
                ],
              })
              dissect_l4(
                data,
                ip6.next_header,
                ip6.payload_offset,
                ip6.payload_len,
                None,
                None,
                Some(ip6.src_ip_bytes),
                Some(ip6.dst_ip_bytes),
                layers,
                fn(
                  p,
                  i,
                  ic,
                  t,
                  u,
                  d,
                  dh,
                  h,
                  h2,
                  w,
                  tl,
                  q,
                  rd,
                  pg,
                  sh,
                  my,
                  mq,
                  gr,
                ) {
                  protocol = p
                  info = i
                  icmp_opt = ic
                  tcp_opt = t
                  udp_opt = u
                  dns_opt = d
                  dhcp_opt = dh
                  http_opt = h
                  http2_opt = h2
                  ws_opt = w
                  tls_opt = tl
                  quic_opt = q
                  redis_opt = rd
                  postgres_opt = pg
                  ssh_opt = sh
                  mysql_opt = my
                  mqtt_opt = mq
                  grpc_opt = gr
                },
              )
            }
            Err(e) => info = "Malformed IPv6: \{e}"
          }
        }
        _ => ()
      }
    }
  }

  {
    index: raw.index,
    ts_sec: raw.ts_sec,
    ts_nsec: raw.ts_nsec,
    ts_us,
    relative_ms,
    captured_len: data.length(),
    original_len: raw.original_len.reinterpret_as_int(),
    file_offset: raw.file_offset,
    src,
    dst,
    protocol,
    info,
    layers,
    link: link_opt,
    arp: arp_opt,
    ipv4: ipv4_opt,
    ipv6: ipv6_opt,
    icmp: icmp_opt,
    tcp: tcp_opt,
    udp: udp_opt,
    dns: dns_opt,
    dhcp: dhcp_opt,
    http: http_opt,
    http2: http2_opt,
    http3: None,
    ws: ws_opt,
    tls: tls_opt,
    quic: quic_opt,
    redis: redis_opt,
    postgres: postgres_opt,
    ssh: ssh_opt,
    mysql: mysql_opt,
    mqtt: mqtt_opt,
    grpc: grpc_opt,
    raw_data: data,
    decrypted_hex: match quic_opt {
      Some(q) =>
        match q.decrypted {
          Some(dec) =>
            if dec.crypto_bytes.length() > 0 {
              Some(@bin.to_hex(dec.crypto_bytes))
            } else {
              None
            }
          None => None
        }
      None =>
        match http_opt {
          Some(h) =>
            match h.decompressed_body {
              Some(dec_b) =>
                if dec_b.length() > 0 {
                  Some(@bin.to_hex(dec_b))
                } else {
                  None
                }
              None => None
            }
          None => None
        }
    },
    flow_id: None,
    is_retransmission: false,
    is_out_of_order: false,
    is_zero_window: false,
  }
}

///|
fn dissect_l4(
  data : Bytes,
  proto : Int32,
  offset : Int32,
  len : Int32,
  v4_src : UInt32?,
  v4_dst : UInt32?,
  v6_src : Bytes?,
  v6_dst : Bytes?,
  layers : Array[ProtocolLayer],
  on_result : (
    String,
    String,
    @l3.IcmpPacket?,
    @l4.TcpSegment?,
    @l4.UdpDatagram?,
    @dns.DnsMessage?,
    @dhcp.DhcpPacket?,
    @http.HttpMessage?,
    @http.Http2Frame?,
    @http.WebSocketFrame?,
    @tls.TlsRecord?,
    @tls.QuicLongHeader?,
    @db.RedisMessage?,
    @db.PostgresMessage?,
    @db.SshBanner?,
    @cloud.MysqlPacket?,
    @cloud.MqttPacket?,
    @cloud.GrpcMessage?,
  ) -> Unit,
) -> Unit {
  if proto == 1 || proto == 58 {
    let is_v6 = proto == 58
    let res : Result[@l3.IcmpPacket, @bin.ParseError] = Ok(
      @l3.parse_icmp(data, offset, len, is_v6~, v6_src~, v6_dst~),
    ) catch {
      e => Err(e)
    }
    match res {
      Ok(ic) => {
        let pname = if is_v6 { "ICMPv6" } else { "ICMP" }
        layers.push({
          name: pname,
          summary: ic.summary(),
          offset: ic.offset,
          length: ic.length,
          fields: [
            ("Type", ic.icmp_type.to_string()),
            ("Code", ic.code.to_string()),
            (
              "Checksum",
              if ic.checksum_valid {
                "0x\{ic.checksum} [valid]"
              } else {
                "0x\{ic.checksum} [INVALID]"
              },
            ),
            ("Summary", ic.summary()),
          ],
        })
        on_result(
          pname,
          ic.summary(),
          Some(ic),
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
          None,
        )
      }
      Err(_) => ()
    }
  } else if proto == 6 {
    let res : Result[@l4.TcpSegment, @bin.ParseError] = Ok(
      @l4.parse_tcp(data, offset, len, v4_src~, v4_dst~),
    ) catch {
      e => Err(e)
    }
    match res {
      Ok(tcp) => {
        let tcp_fields : Array[(String, String)] = [
          ("Source Port", tcp.src_port.to_string()),
          ("Destination Port", tcp.dst_port.to_string()),
          ("Sequence Number", tcp.seq.to_string()),
          ("Acknowledgment Number", tcp.ack.to_string()),
          ("Flags", tcp.flags.label()),
          ("Window Size", tcp.window.to_string()),
          ("Payload Length", "\{tcp.payload_len} bytes"),
        ]
        match tcp.checksum_valid {
          Some(true) =>
            tcp_fields.push(("Checksum", "0x\{tcp.checksum} [valid]"))
          Some(false) =>
            tcp_fields.push(("Checksum", "0x\{tcp.checksum} [INVALID]"))
          None => tcp_fields.push(("Checksum", "0x\{tcp.checksum}"))
        }
        if tcp.options.length() > 0 {
          tcp_fields.push(("Options", format_tcp_options(tcp.options)))
        }
        layers.push({
          name: "TCP",
          summary: "\{tcp.src_port} -> \{tcp.dst_port} \{tcp.flags.label()} Seq=\{tcp.seq} Ack=\{tcp.ack} Win=\{tcp.window} Len=\{tcp.payload_len}",
          offset: tcp.header_offset,
          length: tcp.header_len,
          fields: tcp_fields,
        })

        let mut top_proto = "TCP"
        let mut top_info = "\{tcp.src_port} -> \{tcp.dst_port} \{tcp.flags.label()} Seq=\{tcp.seq} Ack=\{tcp.ack} Win=\{tcp.window} Len=\{tcp.payload_len}"
        let mut http_opt : @http.HttpMessage? = None
        let mut http2_opt : @http.Http2Frame? = None
        let mut ws_opt : @http.WebSocketFrame? = None
        let mut tls_opt : @tls.TlsRecord? = None
        let mut redis_opt : @db.RedisMessage? = None
        let mut postgres_opt : @db.PostgresMessage? = None
        let mut ssh_opt : @db.SshBanner? = None
        let mut mysql_opt : @cloud.MysqlPacket? = None
        let mut mqtt_opt : @cloud.MqttPacket? = None
        let mut grpc_opt : @cloud.GrpcMessage? = None

        if tcp.payload_len > 0 {
          if @tls.looks_like_tls(data, tcp.payload_offset, tcp.payload_len) {
            let tls_res : Result[@tls.TlsRecord, @bin.ParseError] = Ok(
              @tls.parse_tls_record(data, tcp.payload_offset, tcp.payload_len),
            ) catch {
              e => Err(e)
            }
            match tls_res {
              Ok(tl) => {
                tls_opt = Some(tl)
                top_proto = "TLS"
                top_info = tl.summary()
                let tfields : Array[(String, String)] = [
                  ("Version", tl.effective_version),
                  ("Record Length", "\{tl.record_length} bytes"),
                ]
                match tl.sni {
                  Some(s) => tfields.push(("SNI", s))
                  None => ()
                }
                if tl.alpn.length() > 0 {
                  let sb = StringBuilder()
                  for i = 0; i < tl.alpn.length(); i = i + 1 {
                    if i > 0 {
                      sb.write_string(", ")
                    }
                    sb.write_string(tl.alpn[i])
                  }
                  tfields.push(("ALPN", sb.to_string()))
                }
                match tl.selected_cipher {
                  Some(c) =>
                    tfields.push(("Selected Cipher", @tls.cipher_suite_name(c)))
                  None => ()
                }
                match tl.ja3_hash {
                  Some(h) => tfields.push(("JA3 Fingerprint", h))
                  None => ()
                }
                match tl.ja3_string {
                  Some(js) => tfields.push(("JA3 String", js))
                  None => ()
                }
                match tl.ja4_fingerprint {
                  Some(j4) => tfields.push(("JA4 Fingerprint", j4))
                  None => ()
                }
                match tl.alert_level {
                  Some(al) => tfields.push(("Alert Level", al))
                  None => ()
                }
                match tl.alert_description {
                  Some(ad) => tfields.push(("Alert Description", ad))
                  None => ()
                }
                if tl.certs.length() > 0 {
                  tfields.push(
                    ("Certificate Chain", "\{tl.certs.length()} X.509 cert(s)"),
                  )
                }
                if tl.record_count > 1 {
                  tfields.push(
                    ("Coalesced Records", tl.record_count.to_string()),
                  )
                }
                if tl.is_weak_tls {
                  tfields.push(
                    (
                      "Security Warning", "Deprecated TLS Version or Weak Cipher",
                    ),
                  )
                }
                layers.push({
                  name: "TLS",
                  summary: tl.summary(),
                  offset: tl.offset,
                  length: tl.length,
                  fields: tfields,
                })
                for ci = 0; ci < tl.certs.length(); ci = ci + 1 {
                  let cert = tl.certs[ci]
                  let key_desc = if cert.public_key_bits > 0 {
                    "\{cert.public_key_algorithm} (\{cert.public_key_bits} bits)"
                  } else {
                    cert.public_key_algorithm
                  }
                  let cfields : Array[(String, String)] = [
                    ("Version", "v\{cert.version}"),
                    ("Serial Number", cert.serial_hex),
                    ("Signature Algorithm", cert.signature_alg),
                    ("Public Key", key_desc),
                    ("Is CA", cert.is_ca.to_string()),
                    ("Subject DN", cert.subject_dn),
                    ("Issuer DN", cert.issuer_dn),
                    ("Not Before", cert.not_before),
                    ("Not After", cert.not_after),
                    ("Self-Signed", cert.is_self_signed.to_string()),
                    ("SHA-256 Thumbprint", cert.sha256_fingerprint),
                  ]
                  if cert.weak_signature {
                    cfields.push(("Weak Signature", "true"))
                  }
                  if cert.key_usage.length() > 0 {
                    let ku_sb = StringBuilder()
                    for ki = 0; ki < cert.key_usage.length(); ki = ki + 1 {
                      if ki > 0 {
                        ku_sb.write_string(", ")
                      }
                      ku_sb.write_string(cert.key_usage[ki])
                    }
                    cfields.push(("Key Usage", ku_sb.to_string()))
                  }
                  if cert.ext_key_usage.length() > 0 {
                    let eku_sb = StringBuilder()
                    for ei = 0; ei < cert.ext_key_usage.length(); ei = ei + 1 {
                      if ei > 0 {
                        eku_sb.write_string(", ")
                      }
                      eku_sb.write_string(cert.ext_key_usage[ei])
                    }
                    cfields.push(("Extended Key Usage", eku_sb.to_string()))
                  }
                  if cert.san_dns_names.length() > 0 {
                    let san_sb = StringBuilder()
                    for si = 0; si < cert.san_dns_names.length(); si = si + 1 {
                      if si > 0 {
                        san_sb.write_string(", ")
                      }
                      san_sb.write_string(cert.san_dns_names[si])
                    }
                    cfields.push(("SAN DNS Names", san_sb.to_string()))
                  }
                  let label = if ci == 0 {
                    "X.509 Certificate"
                  } else {
                    "X.509 Chain Cert #\{ci + 1}"
                  }
                  layers.push({
                    name: label,
                    summary: cert.summary(),
                    offset: tl.offset,
                    length: tl.length,
                    fields: cfields,
                  })
                }
              }
              Err(_) => ()
            }
          } else if @http.looks_like_http(
              data,
              tcp.payload_offset,
              tcp.payload_len,
            ) {
            let http_res : Result[@http.HttpMessage, @bin.ParseError] = Ok(
              @http.parse_http(data, tcp.payload_offset, tcp.payload_len),
            ) catch {
              e => Err(e)
            }
            match http_res {
              Ok(h) => {
                http_opt = Some(h)
                top_proto = "HTTP"
                top_info = h.summary()
                let hfields : Array[(String, String)] = []
                if h.is_request {
                  hfields.push(("Method", h.method_name))
                  hfields.push(("URI", h.uri))
                } else {
                  hfields.push(("Status", "\{h.status_code} \{h.reason}"))
                }
                for kv in h.headers {
                  hfields.push((kv.0, kv.1))
                }
                match h.gzip_decompressed_info {
                  Some(gi) => hfields.push(("Gzip Decompressed", gi))
                  None => ()
                }
                if h.body_preview.length() > 0 {
                  hfields.push(("Body Preview", h.body_preview))
                }
                layers.push({
                  name: "HTTP",
                  summary: h.summary(),
                  offset: h.offset,
                  length: h.length,
                  fields: hfields,
                })
              }
              Err(_) => ()
            }
          } else if @http.looks_like_http2(
              data,
              tcp.payload_offset,
              tcp.payload_len,
            ) {
            let h2_res : Result[@http.Http2Frame, @bin.ParseError] = Ok(
              @http.parse_http2_frame(data, tcp.payload_offset, tcp.payload_len),
            ) catch {
              e => Err(e)
            }
            match h2_res {
              Ok(h2) => {
                http2_opt = Some(h2)
                top_proto = "HTTP2"
                top_info = h2.summary()
                let h2fields : Array[(String, String)] = [
                  ("Frame Type", h2.frame_type_name),
                  ("Stream ID", h2.stream_id.to_string()),
                  ("Flags", "0x\{@bin.hex_byte(h2.flags.to_byte())}"),
                  ("Payload Length", "\{h2.payload_len} bytes"),
                  ("Connection Preface", h2.has_preface.to_string()),
                ]
                if h2.coalesced_frames > 1 {
                  h2fields.push(
                    ("Coalesced Frames", h2.coalesced_frames.to_string()),
                  )
                }
                match h2.error_name {
                  Some(en) => h2fields.push(("Error Code", en))
                  None => ()
                }
                for kv in h2.headers {
                  h2fields.push(("HPACK \{kv.0}", kv.1))
                }
                layers.push({
                  name: "HTTP/2",
                  summary: h2.summary(),
                  offset: h2.offset,
                  length: h2.length,
                  fields: h2fields,
                })
                // Inspect HTTP/2 DATA payload for gRPC length-prefixed Protobuf messages
                if h2.frame_type == 0 && h2.payload_len >= 6 {
                  let grpc_off = (if h2.has_preface {
                      tcp.payload_offset + 24
                    } else {
                      tcp.payload_offset
                    }) +
                    9
                  if @cloud.looks_like_grpc_payload(
                      data,
                      grpc_off,
                      h2.payload_len,
                    ) {
                    let g_res : Result[@cloud.GrpcMessage, @bin.ParseError] = Ok(
                      @cloud.parse_grpc_message(data, grpc_off, h2.payload_len),
                    ) catch {
                      e => Err(e)
                    }
                    match g_res {
                      Ok(g) => {
                        grpc_opt = Some(g)
                        top_proto = "gRPC"
                        top_info = g.summary()
                        let gfields : Array[(String, String)] = [
                          ("Compressed", g.compressed.to_string()),
                          ("Message Length", "\{g.message_length} bytes"),
                        ]
                        for pf in g.fields {
                          gfields.push(
                            (
                              "Protobuf #\{pf.field_number} (wire \{pf.wire_type})",
                              pf.value_summary,
                            ),
                          )
                        }
                        layers.push({
                          name: "gRPC / Protobuf",
                          summary: g.summary(),
                          offset: g.offset,
                          length: g.length,
                          fields: gfields,
                        })
                      }
                      Err(_) => ()
                    }
                  }
                }
              }
              Err(_) => ()
            }
          } else if (tcp.src_port == 3306U || tcp.dst_port == 3306U) &&
            @cloud.looks_like_mysql(data, tcp.payload_offset, tcp.payload_len) {
            let my_res : Result[@cloud.MysqlPacket, @bin.ParseError] = Ok(
              @cloud.parse_mysql(
                data,
                tcp.payload_offset,
                tcp.payload_len,
                is_server_port=tcp.src_port == 3306U,
              ),
            ) catch {
              e => Err(e)
            }
            match my_res {
              Ok(my) => {
                mysql_opt = Some(my)
                top_proto = "MySQL"
                top_info = my.summary()
                let mfields : Array[(String, String)] = [
                  ("Packet Type", my.packet_type),
                  ("Sequence ID", my.seq_id.to_string()),
                ]
                match my.server_version {
                  Some(v) => mfields.push(("Server Version", v))
                  None => ()
                }
                match my.query {
                  Some(q) => mfields.push(("SQL Query", q))
                  None => ()
                }
                match my.error_code {
                  Some(ec) => mfields.push(("Error Code", ec.to_string()))
                  None => ()
                }
                match my.sqlstate {
                  Some(st) => mfields.push(("SQLSTATE", st))
                  None => ()
                }
                match my.error_message {
                  Some(em) => mfields.push(("Error Message", em))
                  None => ()
                }
                layers.push({
                  name: "MySQL",
                  summary: my.summary(),
                  offset: my.offset,
                  length: my.length,
                  fields: mfields,
                })
              }
              Err(_) => ()
            }
          } else if (tcp.src_port == 1883U || tcp.dst_port == 1883U) &&
            @cloud.looks_like_mqtt(data, tcp.payload_offset, tcp.payload_len) {
            let mq_res : Result[@cloud.MqttPacket, @bin.ParseError] = Ok(
              @cloud.parse_mqtt(data, tcp.payload_offset, tcp.payload_len),
            ) catch {
              e => Err(e)
            }
            match mq_res {
              Ok(mq) => {
                mqtt_opt = Some(mq)
                top_proto = "MQTT"
                top_info = mq.summary()
                let qfields : Array[(String, String)] = [
                  ("Packet Type", mq.packet_type_name),
                  ("QoS", mq.qos.to_string()),
                  ("Retain", mq.retain.to_string()),
                ]
                match mq.client_id {
                  Some(cid) => qfields.push(("Client ID", cid))
                  None => ()
                }
                match mq.username {
                  Some(u) => qfields.push(("Username", u))
                  None => ()
                }
                if mq.has_cleartext_password {
                  qfields.push(("Security Warning", "Cleartext Password Sent"))
                }
                match mq.topic {
                  Some(tp) => qfields.push(("Topic", tp))
                  None => ()
                }
                match mq.payload_preview {
                  Some(pp) => qfields.push(("Payload", pp))
                  None => ()
                }
                match mq.connack_reason {
                  Some(cr) => qfields.push(("CONNACK Reason", cr))
                  None => ()
                }
                layers.push({
                  name: "MQTT",
                  summary: mq.summary(),
                  offset: mq.offset,
                  length: mq.length,
                  fields: qfields,
                })
              }
              Err(_) => ()
            }
          } else if @db.looks_like_ssh(
              data,
              tcp.payload_offset,
              tcp.payload_len,
            ) {
            let ssh_res : Result[@db.SshBanner, @bin.ParseError] = Ok(
              @db.parse_ssh_banner(data, tcp.payload_offset, tcp.payload_len),
            ) catch {
              e => Err(e)
            }
            match ssh_res {
              Ok(sh) => {
                ssh_opt = Some(sh)
                top_proto = "SSH"
                top_info = sh.summary()
                layers.push({
                  name: "SSH",
                  summary: sh.summary(),
                  offset: sh.offset,
                  length: sh.length,
                  fields: [
                    ("Protocol Version", sh.protocol_version),
                    ("Software", sh.software),
                    ("Legacy SSHv1", sh.is_legacy_v1.to_string()),
                    ("Raw Banner", sh.raw_banner),
                  ],
                })
              }
              Err(_) => ()
            }
          } else if (
              tcp.src_port == 6379U ||
              tcp.dst_port == 6379U ||
              tcp.src_port == 6380U ||
              tcp.dst_port == 6380U
            ) &&
            @db.looks_like_redis(data, tcp.payload_offset, tcp.payload_len) {
            let rd_res : Result[@db.RedisMessage, @bin.ParseError] = Ok(
              @db.parse_redis(data, tcp.payload_offset, tcp.payload_len),
            ) catch {
              e => Err(e)
            }
            match rd_res {
              Ok(rd) => {
                redis_opt = Some(rd)
                top_proto = "Redis"
                top_info = rd.summary()
                let rfields : Array[(String, String)] = [
                  ("RESP Type", rd.resp_type),
                  ("Is Command", rd.is_command.to_string()),
                ]
                match rd.command {
                  Some(c) => rfields.push(("Command", c))
                  None => ()
                }
                match rd.key {
                  Some(k) => rfields.push(("Key", k))
                  None => ()
                }
                match rd.error_message {
                  Some(em) => rfields.push(("Error", em))
                  None => ()
                }
                rfields.push(("Summary", rd.summary_text))
                layers.push({
                  name: "Redis",
                  summary: rd.summary(),
                  offset: rd.offset,
                  length: rd.length,
                  fields: rfields,
                })
              }
              Err(_) => ()
            }
          } else if (
              tcp.src_port == 5432U ||
              tcp.dst_port == 5432U ||
              tcp.src_port == 6432U ||
              tcp.dst_port == 6432U
            ) &&
            @db.looks_like_postgres(data, tcp.payload_offset, tcp.payload_len) {
            let is_srv = tcp.src_port == 5432U || tcp.src_port == 6432U
            let pg_res : Result[@db.PostgresMessage, @bin.ParseError] = Ok(
              @db.parse_postgres(
                data,
                tcp.payload_offset,
                tcp.payload_len,
                is_server_port=is_srv,
              ),
            ) catch {
              e => Err(e)
            }
            match pg_res {
              Ok(pg) => {
                postgres_opt = Some(pg)
                top_proto = "PostgreSQL"
                top_info = pg.summary()
                let pfields : Array[(String, String)] = [
                  ("Direction", pg.direction),
                  ("Message Type", pg.msg_type),
                ]
                match pg.query {
                  Some(q) => pfields.push(("SQL Query", q))
                  None => ()
                }
                match pg.tag {
                  Some(tg) => pfields.push(("Tag", tg))
                  None => ()
                }
                match pg.severity {
                  Some(sv) => pfields.push(("Severity", sv))
                  None => ()
                }
                match pg.sqlstate {
                  Some(st) => pfields.push(("SQLSTATE", st))
                  None => ()
                }
                match pg.error_message {
                  Some(em) => pfields.push(("Error Message", em))
                  None => ()
                }
                layers.push({
                  name: "PostgreSQL",
                  summary: pg.summary(),
                  offset: pg.offset,
                  length: pg.length,
                  fields: pfields,
                })
              }
              Err(_) => ()
            }
          } else if tcp.src_port == 8080U ||
            tcp.dst_port == 8080U ||
            tcp.src_port == 8765U ||
            tcp.dst_port == 8765U {
            let b0 = data[tcp.payload_offset].to_int()
            let op = b0 & 0x0F
            if (b0 & 0x70) == 0 &&
              (op == 1 || op == 2 || op == 8 || op == 9 || op == 10) {
              let ws_res : Result[@http.WebSocketFrame, @bin.ParseError] = Ok(
                @http.parse_websocket_frame(
                  data,
                  tcp.payload_offset,
                  tcp.payload_len,
                ),
              ) catch {
                e => Err(e)
              }
              match ws_res {
                Ok(w) => {
                  ws_opt = Some(w)
                  top_proto = "WebSocket"
                  top_info = "WS \{w.opcode_name()} (\{w.payload_len}B) \{w.payload_text}"
                  layers.push({
                    name: "WebSocket",
                    summary: top_info,
                    offset: w.offset,
                    length: w.length,
                    fields: [
                      ("FIN", w.fin.to_string()),
                      ("Opcode", "\{w.opcode_name()} (\{w.opcode})"),
                      ("Masked", w.masked.to_string()),
                      ("Payload Length", w.payload_len.to_string()),
                      ("Payload", w.payload_text),
                    ],
                  })
                }
                Err(_) => ()
              }
            }
          }
        }

        on_result(
          top_proto,
          top_info,
          None,
          Some(tcp),
          None,
          None,
          None,
          http_opt,
          http2_opt,
          ws_opt,
          tls_opt,
          None,
          redis_opt,
          postgres_opt,
          ssh_opt,
          mysql_opt,
          mqtt_opt,
          grpc_opt,
        )
      }
      Err(_) => ()
    }
  } else if proto == 17 {
    let res : Result[@l4.UdpDatagram, @bin.ParseError] = Ok(
      @l4.parse_udp(data, offset, len, v4_src~, v4_dst~),
    ) catch {
      e => Err(e)
    }
    match res {
      Ok(udp) => {
        let ufields : Array[(String, String)] = [
          ("Source Port", udp.src_port.to_string()),
          ("Destination Port", udp.dst_port.to_string()),
          ("Length", "\{udp.length} bytes"),
          ("Payload Length", "\{udp.payload_len} bytes"),
        ]
        match udp.checksum_valid {
          Some(true) => ufields.push(("Checksum", "0x\{udp.checksum} [valid]"))
          Some(false) =>
            ufields.push(("Checksum", "0x\{udp.checksum} [INVALID]"))
          None => ufields.push(("Checksum", "0x\{udp.checksum}"))
        }
        layers.push({
          name: "UDP",
          summary: "\{udp.src_port} -> \{udp.dst_port} Len=\{udp.payload_len}",
          offset: udp.header_offset,
          length: udp.header_len,
          fields: ufields,
        })

        let mut top_proto = "UDP"
        let mut top_info = "\{udp.src_port} -> \{udp.dst_port} Len=\{udp.payload_len}"
        let mut dns_opt : @dns.DnsMessage? = None
        let mut dhcp_opt : @dhcp.DhcpPacket? = None
        let mut quic_opt : @tls.QuicLongHeader? = None
        let mut quic_tls_opt : @tls.TlsRecord? = None

        if udp.payload_len > 0 {
          if udp.src_port == 53U ||
            udp.dst_port == 53U ||
            udp.src_port == 5353U ||
            udp.dst_port == 5353U {
            let dns_res : Result[@dns.DnsMessage, @bin.ParseError] = Ok(
              @dns.parse_dns(data, udp.payload_offset, udp.payload_len),
            ) catch {
              e => Err(e)
            }
            match dns_res {
              Ok(d) => {
                dns_opt = Some(d)
                top_proto = "DNS"
                top_info = d.summary()
                let dfields : Array[(String, String)] = [
                  ("Transaction ID", "0x\{d.tx_id}"),
                  ("Kind", if d.is_response { "Response" } else { "Query" }),
                  ("RCODE", "\{@dns.rcode_name(d.rcode)} (\{d.rcode})"),
                ]
                for q in d.questions {
                  dfields.push(
                    ("Question", "\{@dns.rtype_name(q.qtype)} \{q.name}"),
                  )
                }
                for a in d.answers {
                  dfields.push(
                    (
                      "Answer",
                      "\{a.name} \{@dns.rtype_name(a.rtype)} TTL=\{a.ttl} -> \{a.rdata_summary}",
                    ),
                  )
                }
                layers.push({
                  name: "DNS",
                  summary: d.summary(),
                  offset: d.offset,
                  length: d.length,
                  fields: dfields,
                })
              }
              Err(_) => ()
            }
          } else if (
              udp.src_port == 67U ||
              udp.dst_port == 67U ||
              udp.src_port == 68U ||
              udp.dst_port == 68U
            ) &&
            @dhcp.looks_like_dhcp(data, udp.payload_offset, udp.payload_len) {
            let dh_res : Result[@dhcp.DhcpPacket, @bin.ParseError] = Ok(
              @dhcp.parse_dhcp(data, udp.payload_offset, udp.payload_len),
            ) catch {
              e => Err(e)
            }
            match dh_res {
              Ok(dh) => {
                dhcp_opt = Some(dh)
                top_proto = "DHCP"
                top_info = dh.summary()
                let dhfields : Array[(String, String)] = [
                  ("Message Type", dh.message_type_name),
                  ("Transaction ID", "0x\{dh.xid}"),
                  ("Client MAC", dh.chaddr),
                  ("Your IP (yiaddr)", dh.yiaddr),
                ]
                match dh.hostname {
                  Some(h) => dhfields.push(("Hostname", h))
                  None => ()
                }
                match dh.requested_ip {
                  Some(rip) => dhfields.push(("Requested IP", rip))
                  None => ()
                }
                match dh.server_id {
                  Some(sid) => dhfields.push(("Server ID", sid))
                  None => ()
                }
                match dh.lease_time_sec {
                  Some(lt) => dhfields.push(("Lease Time", "\{lt} s"))
                  None => ()
                }
                layers.push({
                  name: "DHCP",
                  summary: dh.summary(),
                  offset: dh.offset,
                  length: dh.length,
                  fields: dhfields,
                })
              }
              Err(_) => ()
            }
          } else if (udp.dst_port == 4789U || udp.src_port == 4789U) &&
            udp.payload_len >= 8 &&
            (data[udp.payload_offset].to_int() & 0x08) != 0 {
            // RFC 7348 VXLAN Tunnel Header: Flags(1) + Reserved(3) + VNI(3) + Reserved(1)
            let vflags = data[udp.payload_offset].to_int()
            let vni = (data[udp.payload_offset + 4].to_uint() << 16) |
              (data[udp.payload_offset + 5].to_uint() << 8) |
              data[udp.payload_offset + 6].to_uint()
            let inner_off = udp.payload_offset + 8
            let inner_len = udp.payload_len - 8
            let vfields : Array[(String, String)] = [
              ("Flags", "0x\{@bin.hex_byte(vflags.to_byte())} (VNI Valid)"),
              ("VNI", vni.to_string()),
              ("Inner Frame Length", "\{inner_len} bytes"),
            ]
            let mut inner_desc = ""
            if inner_len >= 14 {
              let inner_eth = (data[inner_off + 12].to_uint() << 8) |
                data[inner_off + 13].to_uint()
              let inner_dst_mac = @bin.format_mac(data, inner_off)
              let inner_src_mac = @bin.format_mac(data, inner_off + 6)
              vfields.push(("Inner Src MAC", inner_src_mac))
              vfields.push(("Inner Dst MAC", inner_dst_mac))
              vfields.push(("Inner EtherType", @l2.ethertype_name(inner_eth)))
              inner_desc = " -> Inner \{@l2.ethertype_name(inner_eth)}"
              if inner_eth == 0x0800U && inner_len >= 34 {
                let ip_off = inner_off + 14
                let isrc = (data[ip_off + 12].to_uint() << 24) |
                  (data[ip_off + 13].to_uint() << 16) |
                  (data[ip_off + 14].to_uint() << 8) |
                  data[ip_off + 15].to_uint()
                let idst = (data[ip_off + 16].to_uint() << 24) |
                  (data[ip_off + 17].to_uint() << 16) |
                  (data[ip_off + 18].to_uint() << 8) |
                  data[ip_off + 19].to_uint()
                let is_s = @bin.format_ipv4(isrc)
                let id_s = @bin.format_ipv4(idst)
                vfields.push(("Inner IPv4", "\{is_s} -> \{id_s}"))
                inner_desc = " -> Inner IPv4 \{is_s} -> \{id_s}"
              }
            }
            top_proto = "VXLAN"
            top_info = "VXLAN VNI=\{vni}\{inner_desc}"
            layers.push({
              name: "VXLAN",
              summary: top_info,
              offset: udp.payload_offset,
              length: 8,
              fields: vfields,
            })
          } else if @tls.looks_like_quic_long(
              data,
              udp.payload_offset,
              udp.payload_len,
            ) {
            let q_res : Result[@tls.QuicLongHeader, @bin.ParseError] = Ok(
              @tls.parse_quic_long_header(
                data,
                udp.payload_offset,
                udp.payload_len,
              ),
            ) catch {
              e => Err(e)
            }
            match q_res {
              Ok(q) => {
                quic_opt = Some(q)
                top_proto = "QUIC"
                top_info = q.summary()
                let qfields : Array[(String, String)] = [
                  ("Version", q.version_name),
                  ("Packet Type", q.packet_type),
                  ("DCID", q.dcid_hex),
                  ("SCID", q.scid_hex),
                  ("Token Length", q.token_len.to_string()),
                ]
                match q.decrypted {
                  Some(dec) => {
                    qfields.push(
                      (
                        "RFC 9001 Decryption",
                        "AES-128-GCM Verified (\{dec.direction})",
                      ),
                    )
                    qfields.push(
                      ("Decrypted Packet Number", dec.packet_number.to_string()),
                    )
                    qfields.push(
                      ("CRYPTO Frame Length", "\{dec.crypto_len} bytes"),
                    )
                  }
                  None => ()
                }
                layers.push({
                  name: "QUIC",
                  summary: top_info,
                  offset: q.offset,
                  length: q.length,
                  fields: qfields,
                })
                match q.decrypted {
                  Some(dec) =>
                    match dec.inner_tls {
                      Some(tl) => {
                        quic_tls_opt = Some(tl)
                        let tfields : Array[(String, String)] = [
                          ("Version", tl.effective_version),
                          (
                            "Transport", "QUIC CRYPTO Frame (RFC 9001 Decrypted)",
                          ),
                        ]
                        match tl.sni {
                          Some(s) => tfields.push(("SNI", s))
                          None => ()
                        }
                        if tl.alpn.length() > 0 {
                          let sb = StringBuilder()
                          for i = 0; i < tl.alpn.length(); i = i + 1 {
                            if i > 0 {
                              sb.write_string(", ")
                            }
                            sb.write_string(tl.alpn[i])
                          }
                          tfields.push(("ALPN", sb.to_string()))
                        }
                        match tl.ja3_hash {
                          Some(h) => tfields.push(("JA3 Fingerprint", h))
                          None => ()
                        }
                        match tl.ja4_fingerprint {
                          Some(j4) => tfields.push(("JA4 Fingerprint", j4))
                          None => ()
                        }
                        layers.push({
                          name: "TLS 1.3 (QUIC CRYPTO)",
                          summary: tl.summary(),
                          offset: q.offset,
                          length: q.length,
                          fields: tfields,
                        })
                      }
                      None => ()
                    }
                  None => ()
                }
              }
              Err(_) => ()
            }
          }
        }
        on_result(
          top_proto,
          top_info,
          None,
          None,
          Some(udp),
          dns_opt,
          dhcp_opt,
          None,
          None,
          None,
          quic_tls_opt,
          quic_opt,
          None,
          None,
          None,
          None,
          None,
          None,
        )
      }
      Err(_) => ()
    }
  }
}
