///|
/// Wireshark-grade statistical capture analytics:
/// Top IP/MAC talkers by volume, Top L4 service ports, average frame size,
/// and TCP handshake RTT percentiles (min / p50 / p95 / max).

///|
#derive(Eq, Debug)
pub(all) struct TalkerStat {
  endpoint : String
  packets : Int32
  bytes : Int32
}

///|
#derive(Eq, Debug)
pub(all) struct PortStat {
  port : UInt32
  transport : String
  packets : Int32
}

///|
#derive(Eq, Debug)
pub(all) struct CaptureStats {
  top_talkers : Array[TalkerStat]
  top_ports : Array[PortStat]
  rtt_min_ms : Double?
  rtt_p50_ms : Double?
  rtt_p95_ms : Double?
  rtt_max_ms : Double?
  avg_packet_bytes : Double
}

///|
/// Compute Top Talkers, Top L4 Ports, average packet size, and TCP SYN/SYN-ACK RTT percentiles.
pub fn compute_capture_stats(
  packets : Array[@packet.DissectedPacket],
  flows : Array[TcpFlow],
) -> CaptureStats {
  let ep_pkts : Map[String, Int32] = Map([])
  let ep_bytes : Map[String, Int32] = Map([])
  let port_counts : Map[String, Int32] = Map([])
  let mut total_bytes = 0

  for p in packets {
    total_bytes += p.captured_len
    if p.src != "unknown" {
      ep_pkts[p.src] = ep_pkts.get(p.src).unwrap_or(0) + 1
      ep_bytes[p.src] = ep_bytes.get(p.src).unwrap_or(0) + p.captured_len
    }
    if p.dst != "unknown" && p.dst != p.src {
      ep_pkts[p.dst] = ep_pkts.get(p.dst).unwrap_or(0) + 1
      ep_bytes[p.dst] = ep_bytes.get(p.dst).unwrap_or(0) + p.captured_len
    }
    match p.tcp {
      Some(t) => {
        let svc = if t.src_port < t.dst_port { t.src_port } else { t.dst_port }
        let k = "TCP:\{svc}"
        port_counts[k] = port_counts.get(k).unwrap_or(0) + 1
      }
      None => ()
    }
    match p.udp {
      Some(u) => {
        let svc = if u.src_port < u.dst_port { u.src_port } else { u.dst_port }
        let k = "UDP:\{svc}"
        port_counts[k] = port_counts.get(k).unwrap_or(0) + 1
      }
      None => ()
    }
  }

  let talkers : Array[TalkerStat] = []
  ep_bytes.each(fn(ep, b) {
    talkers.push({
      endpoint: ep,
      packets: ep_pkts.get(ep).unwrap_or(0),
      bytes: b,
    })
  })
  // Sort talkers descending by bytes (tie-break by endpoint for determinism)
  for i = 1; i < talkers.length(); i = i + 1 {
    let cur = talkers[i]
    let mut j = i - 1
    while j >= 0 &&
          (
            talkers[j].bytes < cur.bytes ||
            (
              talkers[j].bytes == cur.bytes &&
              talkers[j].endpoint > cur.endpoint
            )
          ) {
      talkers[j + 1] = talkers[j]
      j -= 1
    }
    talkers[j + 1] = cur
  }
  let top_talkers : Array[TalkerStat] = []
  for i = 0; i < talkers.length() && i < 8; i = i + 1 {
    top_talkers.push(talkers[i])
  }

  let ports : Array[PortStat] = []
  port_counts.each(fn(k, cnt) {
    let is_tcp = k.has_prefix("TCP:")
    let transport = if is_tcp { "TCP" } else { "UDP" }
    let mut port_val = 0U
    let mut seen_colon = false
    for c in k {
      if seen_colon {
        let d = c.to_int() - 48
        if d >= 0 && d <= 9 {
          port_val = port_val * 10U + d.reinterpret_as_uint()
        }
      } else if c == ':' {
        seen_colon = true
      }
    }
    ports.push({ port: port_val, transport, packets: cnt, })
  })
  for i = 1; i < ports.length(); i = i + 1 {
    let cur = ports[i]
    let mut j = i - 1
    while j >= 0 &&
          (
            ports[j].packets < cur.packets ||
            (ports[j].packets == cur.packets && ports[j].port > cur.port)
          ) {
      ports[j + 1] = ports[j]
      j -= 1
    }
    ports[j + 1] = cur
  }
  let top_ports : Array[PortStat] = []
  for i = 0; i < ports.length() && i < 8; i = i + 1 {
    top_ports.push(ports[i])
  }

  // TCP Handshake RTT percentiles
  let rtts : Array[Double] = []
  for f in flows {
    match f.handshake_rtt_ms {
      Some(v) => rtts.push(v)
      None => ()
    }
  }
  rtts.sort()
  let n = rtts.length()
  let (rtt_min_ms, rtt_p50_ms, rtt_p95_ms, rtt_max_ms) = if n == 0 {
    (None, None, None, None)
  } else {
    let p50_idx = (n - 1) / 2
    let p95_idx = (n - 1) * 95 / 100
    (Some(rtts[0]), Some(rtts[p50_idx]), Some(rtts[p95_idx]), Some(rtts[n - 1]))
  }

  let avg_packet_bytes = if packets.length() > 0 {
    total_bytes.to_double() / packets.length().to_double()
  } else {
    0.0
  }

  {
    top_talkers,
    top_ports,
    rtt_min_ms,
    rtt_p50_ms,
    rtt_p95_ms,
    rtt_max_ms,
    avg_packet_bytes,
  }
}
