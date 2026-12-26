///|
/// A/B Packet Capture Diff Engine, Streaming Packet Iterator & Statistical CLI Formatter.
/// Enables SREs to compare a healthy baseline capture against an incident capture
/// (or client-side vs server-side captures) to instantly surface regressions.

///|
#derive(Eq, Debug)
pub(all) struct CaptureDiff {
  label_a : String
  label_b : String
  packets_a : Int32
  packets_b : Int32
  packets_delta : Int32
  bytes_a : Int32
  bytes_b : Int32
  bytes_delta : Int32
  flows_a : Int32
  flows_b : Int32
  health_score_a : Int32
  health_score_b : Int32
  health_score_delta : Int32
  health_grade_a : String
  health_grade_b : String
  rtt_p50_a : Double?
  rtt_p50_b : Double?
  new_anomalies : Array[String]
  resolved_anomalies : Array[String]
  shared_anomalies : Array[String]
  protocol_deltas : Array[(String, Int32, Int32, Int32)]
  verdict : String
}

///|
/// Compare two analyzed captures (`a` = Baseline, `b` = Target/Incident) and compute
/// quantitative health deltas, protocol traffic shifts, and newly introduced regressions.
pub fn diff_reports(
  a : AnalysisReport,
  b : AnalysisReport,
  label_a~ : String = "Baseline (A)",
  label_b~ : String = "Target (B)",
) -> CaptureDiff {
  let diag_a : Map[String, String] = Map([])
  for d in a.diagnostics {
    let key = "[\{d.severity.label()}][\{d.category}]"
    diag_a[key] = "\{key} \{d.title}"
  }
  let diag_b : Map[String, String] = Map([])
  for d in b.diagnostics {
    let key = "[\{d.severity.label()}][\{d.category}]"
    diag_b[key] = "\{key} \{d.title}"
  }

  let new_anomalies : Array[String] = []
  let resolved_anomalies : Array[String] = []
  let shared_anomalies : Array[String] = []
  diag_b.each(fn(k, desc) {
    if diag_a.contains(k) {
      shared_anomalies.push(desc)
    } else {
      new_anomalies.push(desc)
    }
  })
  diag_a.each(fn(k, desc) {
    if !diag_b.contains(k) {
      resolved_anomalies.push(desc)
    }
  })

  let map_a : Map[String, Int32] = Map([])
  let map_b : Map[String, Int32] = Map([])
  let all_protos : Map[String, Bool] = Map([])
  for kv in a.protocol_counts {
    map_a[kv.0] = kv.1
    all_protos[kv.0] = true
  }
  for kv in b.protocol_counts {
    map_b[kv.0] = kv.1
    all_protos[kv.0] = true
  }
  let protocol_deltas : Array[(String, Int32, Int32, Int32)] = []
  all_protos.each(fn(p, _) {
    let ca = map_a.get(p).unwrap_or(0)
    let cb = map_b.get(p).unwrap_or(0)
    protocol_deltas.push((p, ca, cb, cb - ca))
  })
  // Deterministic sort by protocol name
  for i = 1; i < protocol_deltas.length(); i = i + 1 {
    let cur = protocol_deltas[i]
    let mut j = i - 1
    while j >= 0 && protocol_deltas[j].0 > cur.0 {
      protocol_deltas[j + 1] = protocol_deltas[j]
      j -= 1
    }
    protocol_deltas[j + 1] = cur
  }

  let health_score_delta = b.health_score - a.health_score
  let verdict = if health_score_delta < 0 ||
    new_anomalies.length() > resolved_anomalies.length() {
    "REGRESSION"
  } else if health_score_delta > 0 ||
    resolved_anomalies.length() > new_anomalies.length() {
    "IMPROVED"
  } else {
    "UNCHANGED"
  }

  {
    label_a,
    label_b,
    packets_a: a.total_packets,
    packets_b: b.total_packets,
    packets_delta: b.total_packets - a.total_packets,
    bytes_a: a.total_bytes,
    bytes_b: b.total_bytes,
    bytes_delta: b.total_bytes - a.total_bytes,
    flows_a: a.flows.length(),
    flows_b: b.flows.length(),
    health_score_a: a.health_score,
    health_score_b: b.health_score,
    health_score_delta,
    health_grade_a: a.health_grade,
    health_grade_b: b.health_grade,
    rtt_p50_a: a.stats.rtt_p50_ms,
    rtt_p50_b: b.stats.rtt_p50_ms,
    new_anomalies,
    resolved_anomalies,
    shared_anomalies,
    protocol_deltas,
    verdict,
  }
}

///|
/// Parse and compare two raw `.pcap` / `.pcapng` byte captures directly.
pub fn diff_captures(
  bytes_a : Bytes,
  bytes_b : Bytes,
  label_a~ : String = "Baseline (A)",
  label_b~ : String = "Target (B)",
) -> CaptureDiff raise {
  let ra = analyze_capture(bytes_a)
  let rb = analyze_capture(bytes_b)
  diff_reports(ra, rb, label_a~, label_b~)
}

///|
fn write_json_str_array(sb : StringBuilder, arr : Array[String]) -> Unit {
  sb.write_char('[')
  for i = 0; i < arr.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    write_json_str(sb, arr[i])
  }
  sb.write_char(']')
}

///|
/// Serialize a `CaptureDiff` into standards-compliant JSON for CLI & Studio A/B comparison.
pub fn diff_to_json(d : CaptureDiff) -> String {
  let sb = StringBuilder()
  sb.write_string("{\"label_a\":")
  write_json_str(sb, d.label_a)
  sb.write_string(",\"label_b\":")
  write_json_str(sb, d.label_b)
  sb.write_string(",\"verdict\":")
  write_json_str(sb, d.verdict)
  sb.write_string(",\"packets_a\":")
  sb.write_string(d.packets_a.to_string())
  sb.write_string(",\"packets_b\":")
  sb.write_string(d.packets_b.to_string())
  sb.write_string(",\"packets_delta\":")
  sb.write_string(d.packets_delta.to_string())
  sb.write_string(",\"bytes_a\":")
  sb.write_string(d.bytes_a.to_string())
  sb.write_string(",\"bytes_b\":")
  sb.write_string(d.bytes_b.to_string())
  sb.write_string(",\"bytes_delta\":")
  sb.write_string(d.bytes_delta.to_string())
  sb.write_string(",\"flows_a\":")
  sb.write_string(d.flows_a.to_string())
  sb.write_string(",\"flows_b\":")
  sb.write_string(d.flows_b.to_string())
  sb.write_string(",\"health_score_a\":")
  sb.write_string(d.health_score_a.to_string())
  sb.write_string(",\"health_score_b\":")
  sb.write_string(d.health_score_b.to_string())
  sb.write_string(",\"health_score_delta\":")
  sb.write_string(d.health_score_delta.to_string())
  sb.write_string(",\"health_grade_a\":")
  write_json_str(sb, d.health_grade_a)
  sb.write_string(",\"health_grade_b\":")
  write_json_str(sb, d.health_grade_b)
  sb.write_string(",\"rtt_p50_a\":")
  match d.rtt_p50_a {
    Some(v) => sb.write_string(v.to_string())
    None => sb.write_string("null")
  }
  sb.write_string(",\"rtt_p50_b\":")
  match d.rtt_p50_b {
    Some(v) => sb.write_string(v.to_string())
    None => sb.write_string("null")
  }
  sb.write_string(",\"new_anomalies\":")
  write_json_str_array(sb, d.new_anomalies)
  sb.write_string(",\"resolved_anomalies\":")
  write_json_str_array(sb, d.resolved_anomalies)
  sb.write_string(",\"shared_anomalies\":")
  write_json_str_array(sb, d.shared_anomalies)
  sb.write_string(",\"protocol_deltas\":[")
  for i = 0; i < d.protocol_deltas.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let (p, ca, cb, delta) = d.protocol_deltas[i]
    sb.write_string("{\"protocol\":")
    write_json_str(sb, p)
    sb.write_string(",\"a\":")
    sb.write_string(ca.to_string())
    sb.write_string(",\"b\":")
    sb.write_string(cb.to_string())
    sb.write_string(",\"delta\":")
    sb.write_string(delta.to_string())
    sb.write_char('}')
  }
  sb.write_string("]}")
  sb.to_string()
}

///|
/// Format a human-readable A/B capture diff report for CLI terminals.
pub fn format_diff_report(d : CaptureDiff) -> String {
  let sb = StringBuilder()
  sb.write_string("=== MoonShark A/B Capture Diff [\{d.verdict}] ===\n")
  sb.write_string("A (Baseline): \{d.label_a}\n")
  sb.write_string("B (Target)  : \{d.label_b}\n")
  sb.write_string(
    "Health      : \{d.health_grade_a} (\{d.health_score_a}/100) -> \{d.health_grade_b} (\{d.health_score_b}/100) [delta \{d.health_score_delta}]\n",
  )
  sb.write_string(
    "Packets     : \{d.packets_a} -> \{d.packets_b} [delta \{d.packets_delta}] | Bytes: \{d.bytes_a} -> \{d.bytes_b} [delta \{d.bytes_delta}]\n",
  )
  sb.write_string("TCP Flows   : \{d.flows_a} -> \{d.flows_b}\n")
  if d.new_anomalies.length() > 0 {
    sb.write_string("\n+ New Anomalies in B (\{d.new_anomalies.length()}):\n")
    for a in d.new_anomalies {
      sb.write_string("  + \{a}\n")
    }
  }
  if d.resolved_anomalies.length() > 0 {
    sb.write_string(
      "\n- Resolved Anomalies from A (\{d.resolved_anomalies.length()}):\n",
    )
    for a in d.resolved_anomalies {
      sb.write_string("  - \{a}\n")
    }
  }
  sb.write_string("\nProtocol Delta (A -> B):\n")
  for item in d.protocol_deltas {
    let (p, ca, cb, delta) = item
    let sign = if delta > 0 { "+" } else { "" }
    sb.write_string("  \{p}: \{ca} -> \{cb} (\{sign}\{delta})\n")
  }
  sb.to_string()
}

///|
/// Format Wireshark-style statistical summary (Top Talkers, Top Ports, RTT Percentiles).
pub fn format_stats_report(report : AnalysisReport) -> String {
  let st = report.stats
  let sb = StringBuilder()
  sb.write_string(
    "=== MoonShark Statistical Analytics (\{report.format}) ===\n",
  )
  sb.write_string(
    "Packets: \{report.total_packets} | Bytes: \{report.total_bytes} B | Avg Frame: \{st.avg_packet_bytes} B | Duration: \{report.duration_ms} ms | Health: \{report.health_grade} (\{report.health_score}/100)\n",
  )
  match (st.rtt_min_ms, st.rtt_p50_ms, st.rtt_p95_ms, st.rtt_max_ms) {
    (Some(mn), Some(p50), Some(p95), Some(mx)) =>
      sb.write_string(
        "TCP Handshake RTT: min=\{mn}ms | p50=\{p50}ms | p95=\{p95}ms | max=\{mx}ms\n",
      )
    _ => sb.write_string("TCP Handshake RTT: n/a (no completed SYN/SYN-ACK)\n")
  }
  sb.write_string("\n--- Top Talkers (by Bytes) ---\n")
  for tk in st.top_talkers {
    sb.write_string(
      "  \{tk.endpoint}  |  \{tk.packets} pkts  |  \{tk.bytes} B\n",
    )
  }
  sb.write_string("\n--- Top Service Ports ---\n")
  for tp in st.top_ports {
    sb.write_string("  \{tp.transport}/\{tp.port}  |  \{tp.packets} pkts\n")
  }
  sb.to_string()
}

///|
/// Streaming early-stop packet iterator: dissects packets one-by-one and halts immediately
/// when `on_packet` returns `false`, returning the number of packets inspected.
pub fn for_each_packet(
  data : Bytes,
  on_packet : (@packet.DissectedPacket) -> Bool,
) -> Int32 raise {
  let unified = @pcapng.parse_any_capture(data)
  let base_ts_us = if unified.packets.length() > 0 {
    unified.packets[0].timestamp_us()
  } else {
    0UL
  }
  let mut count = 0
  for raw in unified.packets {
    let dp = @packet.dissect_packet(raw, base_ts_us~)
    count += 1
    if !on_packet(dp) {
      break
    }
  }
  count
}

///|
/// Export matched packets as NDJSON (Newline-Delimited JSON, 1 packet per line)
/// for direct ingestion into `jq`, ClickHouse, DuckDB, Elasticsearch, or SIEM pipelines.
pub fn format_ndjson_report(report : AnalysisReport) -> String {
  let sb = StringBuilder()
  for i = 0; i < report.packets.length(); i = i + 1 {
    if i > 0 {
      sb.write_char('\n')
    }
    let p = report.packets[i]
    sb.write_string("{\"index\":")
    sb.write_string(p.index.to_string())
    sb.write_string(",\"relative_ms\":")
    sb.write_string(p.relative_ms.to_string())
    sb.write_string(",\"src\":")
    write_json_str(sb, p.src)
    sb.write_string(",\"dst\":")
    write_json_str(sb, p.dst)
    sb.write_string(",\"protocol\":")
    write_json_str(sb, p.protocol)
    sb.write_string(",\"len\":")
    sb.write_string(p.captured_len.to_string())
    sb.write_string(",\"info\":")
    write_json_str(sb, p.info)
    sb.write_string(",\"anomaly\":")
    sb.write_string(
      (p.is_retransmission || p.is_out_of_order || p.is_zero_window).to_string(),
    )
    sb.write_char('}')
  }
  sb.to_string()
}
