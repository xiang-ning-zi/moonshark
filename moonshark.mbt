///|
/// Complete analyzed capture report returned by MoonShark's high-level facade.
#derive(Eq, Debug)
pub(all) struct AnalysisReport {
  format : String
  total_packets : Int32
  matched_packets : Int32
  total_bytes : Int32
  duration_ms : Double
  filter_query : String
  filter_ast : String
  packets : Array[@packet.DissectedPacket]
  flows : Array[@flow.TcpFlow]
  diagnostics : Array[@flow.Diagnostic]
  protocol_counts : Array[(String, Int32)]
  reassembled_datagrams : Array[@l3.ReassembledDatagram]
  stats : @flow.CaptureStats
  health_score : Int32
  health_grade : String
  has_embedded_dsb : Bool
}

///|
fn merge_keylog_texts(dsb_keylog : String, user_keylog : String) -> String {
  if dsb_keylog.length() > 0 && user_keylog.length() > 0 {
    "\{dsb_keylog}\n\{user_keylog}"
  } else if dsb_keylog.length() > 0 {
    dsb_keylog
  } else {
    user_keylog
  }
}

///|
/// Parse, dissect, track TCP flows, detect anomalies, and optionally filter a PCAP/PCAPNG capture.
/// Automatically merges any embedded PCAPNG Decryption Secrets Block (0x0000000A, TLSK) with `keylog`.
pub fn analyze_capture(
  data : Bytes,
  filter_query~ : String = "",
  keylog~ : String = "",
) -> AnalysisReport raise {
  let unified = @pcapng.parse_any_capture(data)
  let base_ts_us = if unified.packets.length() > 0 {
    unified.packets[0].timestamp_us()
  } else {
    0UL
  }
  let all_pkts : Array[@packet.DissectedPacket] = []
  let mut total_bytes = 0
  let mut max_rel_ms = 0.0
  for raw in unified.packets {
    let dp = @packet.dissect_packet(raw, base_ts_us~)
    total_bytes += dp.captured_len
    if dp.relative_ms > max_rel_ms {
      max_rel_ms = dp.relative_ms
    }
    all_pkts.push(dp)
  }
  let has_embedded_dsb = unified.embedded_keylog.length() > 0
  let merged_keylog = merge_keylog_texts(unified.embedded_keylog, keylog)
  let kl_opt = if merged_keylog.length() > 0 {
    let kl = @tls.parse_sslkeylog(merged_keylog)
    if kl.is_empty() {
      None
    } else {
      Some(kl)
    }
  } else {
    None
  }
  let flow_res = @flow.analyze_flows(all_pkts, keylog=kl_opt)
  let mut has_non_ws = false
  for c in filter_query {
    if c != ' ' && c != '\t' && c != '\r' && c != '\n' {
      has_non_ws = true
      break
    }
  }
  let (matched, filter_ast) = if !has_non_ws {
    (all_pkts.copy(), "")
  } else {
    let ast = @filter.parse_filter(filter_query)
    let out : Array[@packet.DissectedPacket] = []
    for pkt in all_pkts {
      if @filter.eval_filter(ast, pkt) {
        out.push(pkt)
      }
    }
    (out, ast.to_canonical())
  }
  let fmt_str = match unified.format {
    ClassicPcap => "PCAP"
    PcapNg => "PCAPNG"
  }
  {
    format: fmt_str,
    total_packets: all_pkts.length(),
    matched_packets: matched.length(),
    total_bytes,
    duration_ms: max_rel_ms,
    filter_query,
    filter_ast,
    packets: matched,
    flows: flow_res.flows,
    diagnostics: flow_res.diagnostics,
    protocol_counts: flow_res.protocol_counts,
    reassembled_datagrams: flow_res.reassembled_datagrams,
    stats: flow_res.stats,
    health_score: flow_res.health_score,
    health_grade: flow_res.health_grade,
    has_embedded_dsb,
  }
}

///|
/// Convenience helper to analyze one of the built-in diagnostic scenarios by ID.
pub fn analyze_sample(
  sample_id : String,
  filter_query~ : String = "",
  keylog~ : String = "",
) -> AnalysisReport raise {
  match @samples.generate_sample_by_id(sample_id) {
    Some(bytes) => analyze_capture(bytes, filter_query~, keylog~)
    None =>
      raise @bin.ParseError::UnsupportedFormat(
        reason="unknown sample capture id: \{sample_id}",
      )
  }
}

///|
/// List metadata for all built-in diagnostic scenarios.
pub fn list_builtin_samples() -> Array[@samples.SampleInfo] {
  @samples.list_samples()
}

///|
fn write_json_str(sb : StringBuilder, s : String) -> Unit {
  sb.write_char('"')
  for c in s {
    match c {
      '"' => sb.write_string("\\\"")
      '\\' => sb.write_string("\\\\")
      '\n' => sb.write_string("\\n")
      '\r' => sb.write_string("\\r")
      '\t' => sb.write_string("\\t")
      _ => {
        let code = c.to_int()
        if code < 0x20 {
          sb.write_string("\\u00")
          sb.write_string(@bin.hex_byte(code.to_byte()))
        } else {
          sb.write_char(c)
        }
      }
    }
  }
  sb.write_char('"')
}

///|
fn write_json_opt_str(sb : StringBuilder, opt : String?) -> Unit {
  match opt {
    Some(s) => write_json_str(sb, s)
    None => sb.write_string("null")
  }
}

///|
fn write_json_int_array(sb : StringBuilder, arr : Array[Int32]) -> Unit {
  sb.write_char('[')
  for i = 0; i < arr.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    sb.write_string(arr[i].to_string())
  }
  sb.write_char(']')
}

///|
/// Serialize a full `AnalysisReport` to standards-compliant JSON for CLI & Wasm Studio consumers.
pub fn report_to_json(report : AnalysisReport) -> String {
  let sb = StringBuilder()
  sb.write_string("{\"format\":")
  write_json_str(sb, report.format)
  sb.write_string(",\"total_packets\":")
  sb.write_string(report.total_packets.to_string())
  sb.write_string(",\"matched_packets\":")
  sb.write_string(report.matched_packets.to_string())
  sb.write_string(",\"total_bytes\":")
  sb.write_string(report.total_bytes.to_string())
  sb.write_string(",\"duration_ms\":")
  sb.write_string(report.duration_ms.to_string())
  sb.write_string(",\"filter_query\":")
  write_json_str(sb, report.filter_query)
  sb.write_string(",\"filter_ast\":")
  write_json_str(sb, report.filter_ast)
  sb.write_string(",\"health_score\":")
  sb.write_string(report.health_score.to_string())
  sb.write_string(",\"health_grade\":")
  write_json_str(sb, report.health_grade)
  sb.write_string(",\"has_embedded_dsb\":")
  sb.write_string(report.has_embedded_dsb.to_string())
  sb.write_string(",\"reassembled_datagrams\":")
  sb.write_string(report.reassembled_datagrams.length().to_string())

  // stats (top talkers, top ports, RTT percentiles)
  let st = report.stats
  sb.write_string(",\"stats\":{\"avg_packet_bytes\":")
  sb.write_string(st.avg_packet_bytes.to_string())
  sb.write_string(",\"rtt_min_ms\":")
  match st.rtt_min_ms {
    Some(v) => sb.write_string(v.to_string())
    None => sb.write_string("null")
  }
  sb.write_string(",\"rtt_p50_ms\":")
  match st.rtt_p50_ms {
    Some(v) => sb.write_string(v.to_string())
    None => sb.write_string("null")
  }
  sb.write_string(",\"rtt_p95_ms\":")
  match st.rtt_p95_ms {
    Some(v) => sb.write_string(v.to_string())
    None => sb.write_string("null")
  }
  sb.write_string(",\"rtt_max_ms\":")
  match st.rtt_max_ms {
    Some(v) => sb.write_string(v.to_string())
    None => sb.write_string("null")
  }
  sb.write_string(",\"top_talkers\":[")
  for i = 0; i < st.top_talkers.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let tk = st.top_talkers[i]
    sb.write_string("{\"endpoint\":")
    write_json_str(sb, tk.endpoint)
    sb.write_string(",\"packets\":")
    sb.write_string(tk.packets.to_string())
    sb.write_string(",\"bytes\":")
    sb.write_string(tk.bytes.to_string())
    sb.write_char('}')
  }
  sb.write_string("],\"top_ports\":[")
  for i = 0; i < st.top_ports.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let tp = st.top_ports[i]
    sb.write_string("{\"port\":")
    sb.write_string(tp.port.to_string())
    sb.write_string(",\"transport\":")
    write_json_str(sb, tp.transport)
    sb.write_string(",\"packets\":")
    sb.write_string(tp.packets.to_string())
    sb.write_char('}')
  }
  sb.write_string("]}")

  // protocol_counts
  sb.write_string(",\"protocol_counts\":[")
  for i = 0; i < report.protocol_counts.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let (k, v) = report.protocol_counts[i]
    sb.write_string("{\"protocol\":")
    write_json_str(sb, k)
    sb.write_string(",\"count\":")
    sb.write_string(v.to_string())
    sb.write_char('}')
  }
  sb.write_char(']')

  // diagnostics
  sb.write_string(",\"diagnostics\":[")
  for i = 0; i < report.diagnostics.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let d = report.diagnostics[i]
    sb.write_string("{\"severity\":")
    write_json_str(sb, d.severity.label())
    sb.write_string(",\"category\":")
    write_json_str(sb, d.category)
    sb.write_string(",\"title\":")
    write_json_str(sb, d.title)
    sb.write_string(",\"detail\":")
    write_json_str(sb, d.detail)
    sb.write_string(",\"packet_indices\":")
    write_json_int_array(sb, d.packet_indices)
    sb.write_string(",\"flow_id\":")
    match d.flow_id {
      Some(fid) => sb.write_string(fid.to_string())
      None => sb.write_string("null")
    }
    sb.write_char('}')
  }
  sb.write_char(']')

  // flows
  sb.write_string(",\"flows\":[")
  for i = 0; i < report.flows.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let f = report.flows[i]
    sb.write_string("{\"id\":")
    sb.write_string(f.id.to_string())
    sb.write_string(",\"client_ip\":")
    write_json_str(sb, f.client_ip)
    sb.write_string(",\"client_port\":")
    sb.write_string(f.client_port.to_string())
    sb.write_string(",\"server_ip\":")
    write_json_str(sb, f.server_ip)
    sb.write_string(",\"server_port\":")
    sb.write_string(f.server_port.to_string())
    sb.write_string(",\"state\":")
    write_json_str(sb, f.state)
    sb.write_string(",\"total_packets\":")
    sb.write_string(f.total_packets.to_string())
    sb.write_string(",\"client_bytes\":")
    sb.write_string(f.client_bytes.to_string())
    sb.write_string(",\"server_bytes\":")
    sb.write_string(f.server_bytes.to_string())
    sb.write_string(",\"handshake_rtt_ms\":")
    match f.handshake_rtt_ms {
      Some(rtt) => sb.write_string(rtt.to_string())
      None => sb.write_string("null")
    }
    sb.write_string(",\"retransmissions\":")
    sb.write_string(f.retransmissions.to_string())
    sb.write_string(",\"out_of_order\":")
    sb.write_string(f.out_of_order.to_string())
    sb.write_string(",\"zero_windows\":")
    sb.write_string(f.zero_windows.to_string())
    sb.write_string(",\"rst_count\":")
    sb.write_string(f.rst_count.to_string())
    sb.write_string(",\"sni\":")
    write_json_opt_str(sb, f.sni)
    sb.write_string(",\"http_host\":")
    write_json_opt_str(sb, f.http_host)
    sb.write_string(",\"packet_indices\":")
    write_json_int_array(sb, f.packet_indices)
    sb.write_string(",\"client_stream_preview\":")
    write_json_str(sb, f.client_stream_preview)
    sb.write_string(",\"server_stream_preview\":")
    write_json_str(sb, f.server_stream_preview)
    sb.write_string(",\"stream_turns\":[")
    for t = 0; t < f.stream_turns.length(); t = t + 1 {
      if t > 0 {
        sb.write_char(',')
      }
      let turn = f.stream_turns[t]
      sb.write_string("{\"packet_index\":")
      sb.write_string(turn.packet_index.to_string())
      sb.write_string(",\"is_client\":")
      sb.write_string(turn.is_client.to_string())
      sb.write_string(",\"seq\":")
      sb.write_string(turn.seq.to_string())
      sb.write_string(",\"byte_len\":")
      sb.write_string(turn.byte_len.to_string())
      sb.write_string(",\"text\":")
      write_json_str(sb, turn.text)
      sb.write_string(",\"hex\":")
      write_json_str(sb, turn.hex)
      sb.write_char('}')
    }
    sb.write_char(']')
    sb.write_char('}')
  }
  sb.write_char(']')

  // packets
  sb.write_string(",\"packets\":[")
  for i = 0; i < report.packets.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let p = report.packets[i]
    sb.write_string("{\"index\":")
    sb.write_string(p.index.to_string())
    sb.write_string(",\"relative_ms\":")
    sb.write_string(p.relative_ms.to_string())
    sb.write_string(",\"captured_len\":")
    sb.write_string(p.captured_len.to_string())
    sb.write_string(",\"src\":")
    write_json_str(sb, p.src)
    sb.write_string(",\"dst\":")
    write_json_str(sb, p.dst)
    sb.write_string(",\"protocol\":")
    write_json_str(sb, p.protocol)
    sb.write_string(",\"info\":")
    write_json_str(sb, p.info)
    sb.write_string(",\"flow_id\":")
    match p.flow_id {
      Some(fid) => sb.write_string(fid.to_string())
      None => sb.write_string("null")
    }
    sb.write_string(",\"is_retransmission\":")
    sb.write_string(p.is_retransmission.to_string())
    sb.write_string(",\"is_out_of_order\":")
    sb.write_string(p.is_out_of_order.to_string())
    sb.write_string(",\"is_zero_window\":")
    sb.write_string(p.is_zero_window.to_string())
    let dport = match p.tcp {
      Some(t) => t.dst_port
      None => 80U
    }
    let curl_opt : String? = match p.http {
      Some(h) => h.to_curl(p.dst, dport, is_https=p.protocol == "HTTPS")
      None =>
        match p.http2 {
          Some(h2) => h2.to_curl(p.dst, dport)
          None =>
            match p.http3 {
              Some(h3) => {
                let c = h3.to_curl(host_fallback=p.dst)
                if c.length() > 0 {
                  Some(c)
                } else {
                  None
                }
              }
              None => None
            }
        }
    }
    sb.write_string(",\"curl\":")
    write_json_opt_str(sb, curl_opt)
    sb.write_string(",\"decrypted_hex\":")
    write_json_opt_str(sb, p.decrypted_hex)
    sb.write_string(",\"hex\":")
    write_json_str(sb, @bin.to_hex(p.raw_data))
    sb.write_string(",\"layers\":[")
    for j = 0; j < p.layers.length(); j = j + 1 {
      if j > 0 {
        sb.write_char(',')
      }
      let l = p.layers[j]
      sb.write_string("{\"name\":")
      write_json_str(sb, l.name)
      sb.write_string(",\"summary\":")
      write_json_str(sb, l.summary)
      sb.write_string(",\"offset\":")
      sb.write_string(l.offset.to_string())
      sb.write_string(",\"length\":")
      sb.write_string(l.length.to_string())
      sb.write_string(",\"fields\":[")
      for k = 0; k < l.fields.length(); k = k + 1 {
        if k > 0 {
          sb.write_char(',')
        }
        sb.write_string("{\"k\":")
        write_json_str(sb, l.fields[k].0)
        sb.write_string(",\"v\":")
        write_json_str(sb, l.fields[k].1)
        sb.write_char('}')
      }
      sb.write_string("]}")
    }
    sb.write_string("]}")
  }
  sb.write_string("]}")
  sb.to_string()
}

///|
/// Format a crisp terminal-friendly summary table of the analyzed capture.
pub fn format_cli_report(report : AnalysisReport) -> String {
  let sb = StringBuilder()
  sb.write_string("=== MoonShark Capture Analysis (\{report.format}) ===\n")
  sb.write_string(
    "Packets: \{report.matched_packets}/\{report.total_packets} | Bytes: \{report.total_bytes} | Duration: \{report.duration_ms} ms | TCP Flows: \{report.flows.length()} | Health: \{report.health_grade} (\{report.health_score}/100)\n",
  )
  if report.has_embedded_dsb {
    sb.write_string(
      "Embedded PCAPNG DSB (0x0000000A TLSK): auto-loaded decryption secrets\n",
    )
  }
  if report.filter_query.length() > 0 {
    sb.write_string("Display Filter: \{report.filter_query}\n")
  }
  sb.write_string("\n--- Packets ---\n")
  for p in report.packets {
    let flags_tag = StringBuilder()
    if p.is_retransmission {
      flags_tag.write_string(" [RETRANS]")
    }
    if p.is_out_of_order {
      flags_tag.write_string(" [OOO]")
    }
    if p.is_zero_window {
      flags_tag.write_string(" [ZERO-WIN]")
    }
    sb.write_string(
      "#\{p.index}  \{p.relative_ms}ms  \{p.src} -> \{p.dst}  [\{p.protocol}]  \{p.captured_len}B  \{p.info}\{flags_tag.to_string()}\n",
    )
  }
  if report.diagnostics.length() > 0 {
    sb.write_string(
      "\n--- Automated Diagnostics (\{report.diagnostics.length()}) ---\n",
    )
    for d in report.diagnostics {
      sb.write_string("[\{d.severity.label()}][\{d.category}] \{d.title}\n")
      sb.write_string("  -> \{d.detail}\n")
    }
  }
  sb.to_string()
}

///|
/// Slice any PCAP or PCAPNG capture by a Wireshark display filter expression and export
/// only the matched packets into a fresh RFC-valid PCAPNG file (like `tshark -Y <expr> -w out.pcapng`).
/// When `embed_secrets=true`, embeds merged DSB + user `keylog` into an IETF `0x0000000A` (`TLSK`) block
/// so desktop Wireshark and MoonShark auto-decrypt the exported `.pcapng` with zero extra files.
/// Returns `(pcapng_bytes, matched_count)`.
pub fn export_filtered_pcapng(
  data : Bytes,
  filter_query : String,
  keylog~ : String = "",
  embed_secrets~ : Bool = false,
) -> (Bytes, Int32) raise {
  let unified = @pcapng.parse_any_capture(data)
  let base_ts_us = if unified.packets.length() > 0 {
    unified.packets[0].timestamp_us()
  } else {
    0UL
  }
  let all_pkts : Array[@packet.DissectedPacket] = []
  for raw in unified.packets {
    all_pkts.push(@packet.dissect_packet(raw, base_ts_us~))
  }
  // Annotate flow IDs, retransmissions, out-of-order, zero-window, and TLS 1.3 / QUIC decryption before filtering
  let merged_keylog = merge_keylog_texts(unified.embedded_keylog, keylog)
  let kl_opt : @tls.TlsKeyLog? = if merged_keylog.length() > 0 {
    let kl = @tls.parse_sslkeylog(merged_keylog)
    if kl.is_empty() {
      None
    } else {
      Some(kl)
    }
  } else {
    None
  }
  let _ = @flow.analyze_flows(all_pkts, keylog=kl_opt)
  let mut has_non_ws = false
  for c in filter_query {
    if c != ' ' && c != '\t' && c != '\r' && c != '\n' {
      has_non_ws = true
      break
    }
  }
  let selected_raw : Array[@pcap.RawPacket] = []
  if !has_non_ws {
    for raw in unified.packets {
      selected_raw.push(raw)
    }
  } else {
    let ast = @filter.parse_filter(filter_query)
    for i = 0; i < all_pkts.length(); i = i + 1 {
      if @filter.eval_filter(ast, all_pkts[i]) {
        selected_raw.push(unified.packets[i])
      }
    }
  }
  let link_type = if selected_raw.length() > 0 {
    selected_raw[0].link_type
  } else if unified.interfaces.length() > 0 {
    unified.interfaces[0].link_type
  } else {
    @pcap.LinkType::Ethernet
  }
  let dsb_out = if embed_secrets { merged_keylog } else { "" }
  let out = @pcapng.write_pcapng(
    selected_raw,
    link_type~,
    if_name="moonshark-filtered",
    user_appl="MoonShark/0.10",
    dsb_keylog=dsb_out,
  )
  (out, selected_raw.length())
}

///|
fn md_escape_cell(s : String) -> String {
  let sb = StringBuilder()
  for c in s {
    match c {
      '|' => sb.write_string("\\|")
      '\r' | '\n' => sb.write_char(' ')
      _ => sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
/// Generate a structured Markdown incident postmortem report ready for GitHub, Feishu, or Slack.
pub fn format_markdown_report(report : AnalysisReport) -> String {
  let sb = StringBuilder()
  sb.write_string("# MoonShark Packet Capture Incident Report\n\n")
  sb.write_string("| Metric | Value |\n| :--- | :--- |\n")
  sb.write_string("| **Capture Format** | `\{report.format}` |\n")
  sb.write_string(
    "| **Matched / Total Packets** | `\{report.matched_packets} / \{report.total_packets}` |\n",
  )
  sb.write_string("| **Total Captured Bytes** | `\{report.total_bytes} B` |\n")
  sb.write_string("| **Capture Duration** | `\{report.duration_ms} ms` |\n")
  sb.write_string("| **Tracked TCP Flows** | `\{report.flows.length()}` |\n")
  sb.write_string(
    "| **Automated Diagnostics** | `\{report.diagnostics.length()}` |\n",
  )
  sb.write_string(
    "| **Capture Health Grade** | **\{report.health_grade}** (`\{report.health_score}/100`) |\n",
  )
  if report.has_embedded_dsb {
    sb.write_string(
      "| **Embedded PCAPNG DSB** | `TLSK (0x0000000A, Auto-Decrypted)` |\n",
    )
  }
  if report.filter_query.length() > 0 {
    sb.write_string(
      "| **Display Filter** | `\{md_escape_cell(report.filter_query)}` |\n",
    )
    sb.write_string(
      "| **Compiled Filter AST** | `\{md_escape_cell(report.filter_ast)}` |\n",
    )
  }

  sb.write_string("\n## Automated Diagnostics\n\n")
  if report.diagnostics.length() == 0 {
    sb.write_string("No network or protocol anomalies detected.\n")
  } else {
    sb.write_string(
      "| Severity | Category | Finding | Affected Frames |\n| :--- | :--- | :--- | :--- |\n",
    )
    for d in report.diagnostics {
      let f_sb = StringBuilder()
      for j = 0; j < d.packet_indices.length(); j = j + 1 {
        if j > 0 {
          f_sb.write_string(", ")
        }
        f_sb.write_string("#\{d.packet_indices[j]}")
      }
      sb.write_string(
        "| **\{d.severity.label()}** | \{md_escape_cell(d.category)} | **\{md_escape_cell(d.title)}** — \{md_escape_cell(d.detail)} | `\{f_sb.to_string()}` |\n",
      )
    }
  }

  if report.flows.length() > 0 {
    sb.write_string("\n## Stateful TCP Flows\n\n")
    sb.write_string(
      "| Flow | Endpoints | State | Pkts | C->S / S->C | RTT | Anomalies |\n| :--- | :--- | :--- | :---: | :---: | :---: | :--- |\n",
    )
    for f in report.flows {
      let rtt_str = match f.handshake_rtt_ms {
        Some(v) => "\{v} ms"
        None => "-"
      }
      sb.write_string(
        "| #\{f.id} | `\{f.client_ip}:\{f.client_port}` <-> `\{f.server_ip}:\{f.server_port}` | `\{f.state}` | \{f.total_packets} | \{f.client_bytes}B / \{f.server_bytes}B | \{rtt_str} | Retrans=\{f.retransmissions}, OOO=\{f.out_of_order}, ZeroWin=\{f.zero_windows}, RST=\{f.rst_count} |\n",
      )
    }
  }

  sb.write_string("\n## Packet Summary\n\n")
  sb.write_string(
    "| No. | Time (ms) | Source | Destination | Protocol | Len | Info |\n| :---: | :---: | :--- | :--- | :---: | :---: | :--- |\n",
  )
  for p in report.packets {
    sb.write_string(
      "| \{p.index} | \{p.relative_ms} | `\{p.src}` | `\{p.dst}` | **\{p.protocol}** | \{p.captured_len} | \{md_escape_cell(p.info)} |\n",
    )
  }
  sb.to_string()
}

///|
fn csv_escape(s : String) -> String {
  let sb = StringBuilder()
  sb.write_char('"')
  for c in s {
    match c {
      '"' => sb.write_string("\"\"")
      '\r' | '\n' => sb.write_char(' ')
      _ => sb.write_char(c)
    }
  }
  sb.write_char('"')
  sb.to_string()
}

///|
/// Export matched packets as RFC 4180 CSV ready for Excel, Pandas, DuckDB, or SIEM ingestion.
pub fn format_csv_report(report : AnalysisReport) -> String {
  let sb = StringBuilder()
  sb.write_string(
    "No,TimeMs,Source,Destination,Protocol,Length,FlowId,Retransmission,OutOfOrder,ZeroWindow,Info\n",
  )
  for p in report.packets {
    let fid = match p.flow_id {
      Some(id) => id.to_string()
      None => ""
    }
    sb.write_string(
      "\{p.index},\{p.relative_ms},\{csv_escape(p.src)},\{csv_escape(p.dst)},\{csv_escape(p.protocol)},\{p.captured_len},\{fid},\{p.is_retransmission},\{p.is_out_of_order},\{p.is_zero_window},\{csv_escape(p.info)}\n",
    )
  }
  sb.to_string()
}

///|
fn mermaid_sanitize(s : String) -> String {
  let sb = StringBuilder()
  let mut n = 0
  for c in s {
    if n >= 64 {
      sb.write_string("...")
      break
    }
    match c {
      ';' | ':' | '#' | '\r' | '\n' => sb.write_char(' ')
      _ => sb.write_char(c)
    }
    n += 1
  }
  sb.to_string()
}

///|
/// Export matched packets (up to 50 frames) as a Mermaid `sequenceDiagram` for GitHub / Notion / Feishu Docs.
pub fn format_mermaid_sequence(report : AnalysisReport) -> String {
  let sb = StringBuilder()
  sb.write_string("sequenceDiagram\n")
  let hosts : Array[String] = []
  let host_ids : Map[String, String] = Map([])
  let limit = if report.packets.length() > 50 {
    50
  } else {
    report.packets.length()
  }
  for i = 0; i < limit; i = i + 1 {
    let p = report.packets[i]
    for h in [p.src, p.dst] {
      if !host_ids.contains(h) {
        let id = "H\{hosts.length()}"
        host_ids[h] = id
        hosts.push(h)
        sb.write_string("    participant \{id} as \{h}\n")
      }
    }
  }
  for i = 0; i < limit; i = i + 1 {
    let p = report.packets[i]
    let s_id = host_ids.get(p.src).unwrap_or("H0")
    let d_id = host_ids.get(p.dst).unwrap_or("H0")
    let arrow = if p.is_retransmission || p.is_out_of_order || p.is_zero_window {
      "--x"
    } else {
      "->>"
    }
    sb.write_string(
      "    \{s_id}\{arrow}\{d_id}: #\{p.index} [\{p.protocol}] \{mermaid_sanitize(p.info)}\n",
    )
  }
  sb.to_string()
}
