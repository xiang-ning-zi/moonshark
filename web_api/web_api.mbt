///|
fn escape_json_str(s : String) -> String {
  let sb = StringBuilder()
  sb.write_char('"')
  for c in s {
    match c {
      '"' => sb.write_string("\\\"")
      '\\' => sb.write_string("\\\\")
      '\n' => sb.write_string("\\n")
      '\r' => sb.write_string("\\r")
      '\t' => sb.write_string("\\t")
      _ => sb.write_char(c)
    }
  }
  sb.write_char('"')
  sb.to_string()
}

///|
/// Return JSON list of all built-in diagnostic capture scenarios.
#export_name("list_samples_json")
pub fn list_samples_json() -> String {
  let samples = @moonshark.list_builtin_samples()
  let sb = StringBuilder()
  sb.write_char('[')
  for i = 0; i < samples.length(); i = i + 1 {
    if i > 0 {
      sb.write_char(',')
    }
    let s = samples[i]
    sb.write_string("{\"id\":")
    sb.write_string(escape_json_str(s.id))
    sb.write_string(",\"title\":")
    sb.write_string(escape_json_str(s.title))
    sb.write_string(",\"description\":")
    sb.write_string(escape_json_str(s.description))
    sb.write_string(",\"format\":")
    sb.write_string(escape_json_str(s.format))
    sb.write_char('}')
  }
  sb.write_char(']')
  sb.to_string()
}

///|
/// Analyze one of the built-in diagnostic scenarios with an optional Wireshark display filter.
/// Returns a JSON object `{ "ok": true, "report": ... }` or `{ "ok": false, "error": "..." }`.
#export_name("analyze_sample_json")
pub fn analyze_sample_json(sample_id : String, filter_query : String) -> String {
  try {
    let report = @moonshark.analyze_sample(sample_id, filter_query~)
    "{\"ok\":true,\"report\":\{@moonshark.report_to_json(report)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Analyze arbitrary local PCAP or PCAPNG bytes (passed as lowercase hex) entirely client-side.
#export_name("analyze_hex_json")
pub fn analyze_hex_json(hex_capture : String, filter_query : String) -> String {
  try {
    let raw = @bin.from_hex(hex_capture)
    let report = @moonshark.analyze_capture(raw, filter_query~)
    "{\"ok\":true,\"report\":\{@moonshark.report_to_json(report)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Export any built-in sample capture as hex so browser users can download real .pcap/.pcapng files.
#export_name("get_sample_hex")
pub fn get_sample_hex(sample_id : String) -> String {
  match @samples.generate_sample_by_id(sample_id) {
    Some(data) => @bin.to_hex(data)
    None => ""
  }
}

///|
/// Export only packets matching `filter_query` into a new RFC-valid PCAPNG file (returned as hex JSON).
/// Pass either a non-empty `sample_id` or raw `hex_capture`.
#export_name("export_filtered_pcapng_hex")
pub fn export_filtered_pcapng_hex(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
) -> String {
  try {
    let raw = if hex_capture.length() > 0 {
      @bin.from_hex(hex_capture)
    } else {
      match @samples.generate_sample_by_id(sample_id) {
        Some(b) => b
        None =>
          raise @bin.ParseError::UnsupportedFormat(
            reason="unknown sample id: \{sample_id}",
          )
      }
    }
    let (out_bytes, matched) = @moonshark.export_filtered_pcapng(
      raw, filter_query,
    )
    "{\"ok\":true,\"matched\":\{matched},\"hex\":\{escape_json_str(@bin.to_hex(out_bytes))}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Filter & slice a capture into PCAPNG while applying an optional SSLKEYLOGFILE before filtering.
#export_name("export_filtered_pcapng_with_keylog_hex")
pub fn export_filtered_pcapng_with_keylog_hex(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
  keylog : String,
) -> String {
  try {
    let raw = if hex_capture.length() > 0 {
      @bin.from_hex(hex_capture)
    } else {
      match @samples.generate_sample_by_id(sample_id) {
        Some(b) => b
        None =>
          raise @bin.ParseError::UnsupportedFormat(
            reason="unknown sample id: \{sample_id}",
          )
      }
    }
    let (out_bytes, matched) = @moonshark.export_filtered_pcapng(
      raw,
      filter_query,
      keylog~,
    )
    "{\"ok\":true,\"matched\":\{matched},\"hex\":\{escape_json_str(@bin.to_hex(out_bytes))}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Filter & slice a capture into a self-decrypting PCAPNG embedding an IETF `0x0000000A` (`TLSK`)
/// Decryption Secrets Block (merging any source DSB keylog + user `keylog`) so desktop Wireshark
/// and MoonShark auto-decrypt the exported `.pcapng` with zero separate keylog files.
#export_name("export_filtered_pcapng_with_dsb_hex")
pub fn export_filtered_pcapng_with_dsb_hex(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
  keylog : String,
) -> String {
  try {
    let raw = if hex_capture.length() > 0 {
      @bin.from_hex(hex_capture)
    } else {
      match @samples.generate_sample_by_id(sample_id) {
        Some(b) => b
        None =>
          raise @bin.ParseError::UnsupportedFormat(
            reason="unknown sample id: \{sample_id}",
          )
      }
    }
    let (out_bytes, matched) = @moonshark.export_filtered_pcapng(
      raw,
      filter_query,
      keylog~,
      embed_secrets=true,
    )
    let has_dsb = @pcapng.extract_dsb_keylog(out_bytes).length() > 0
    "{\"ok\":true,\"matched\":\{matched},\"has_dsb\":\{has_dsb},\"hex\":\{escape_json_str(@bin.to_hex(out_bytes))}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Generate a structured Markdown incident report from either a built-in sample or local capture hex.
#export_name("export_markdown_report")
pub fn export_markdown_report(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
) -> String {
  export_markdown_with_keylog(sample_id, hex_capture, filter_query, "")
}

///|
/// Generate a Markdown incident report preserving live RFC 8446 TLS 1.3 SSLKEYLOGFILE decryption.
#export_name("export_markdown_with_keylog")
pub fn export_markdown_with_keylog(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
  keylog : String,
) -> String {
  try {
    let report = if hex_capture.length() > 0 {
      let raw = @bin.from_hex(hex_capture)
      @moonshark.analyze_capture(raw, filter_query~, keylog~)
    } else {
      @moonshark.analyze_sample(sample_id, filter_query~, keylog~)
    }
    let md = @moonshark.format_markdown_report(report)
    "{\"ok\":true,\"markdown\":\{escape_json_str(md)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Export matched packets as RFC 4180 CSV JSON `{ "ok": true, "csv": "..." }`.
#export_name("export_csv_report")
pub fn export_csv_report(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
) -> String {
  export_csv_with_keylog(sample_id, hex_capture, filter_query, "")
}

///|
/// Export RFC 4180 CSV preserving live RFC 8446 TLS 1.3 SSLKEYLOGFILE decryption.
#export_name("export_csv_with_keylog")
pub fn export_csv_with_keylog(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
  keylog : String,
) -> String {
  try {
    let report = if hex_capture.length() > 0 {
      @moonshark.analyze_capture(
        @bin.from_hex(hex_capture),
        filter_query~,
        keylog~,
      )
    } else {
      @moonshark.analyze_sample(sample_id, filter_query~, keylog~)
    }
    "{\"ok\":true,\"csv\":\{escape_json_str(@moonshark.format_csv_report(report))}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Export matched packets as Mermaid `sequenceDiagram` JSON `{ "ok": true, "mermaid": "..." }`.
#export_name("export_mermaid_sequence")
pub fn export_mermaid_sequence(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
) -> String {
  export_mermaid_with_keylog(sample_id, hex_capture, filter_query, "")
}

///|
/// Export Mermaid `sequenceDiagram` preserving live RFC 8446 TLS 1.3 SSLKEYLOGFILE decryption.
#export_name("export_mermaid_with_keylog")
pub fn export_mermaid_with_keylog(
  sample_id : String,
  hex_capture : String,
  filter_query : String,
  keylog : String,
) -> String {
  try {
    let report = if hex_capture.length() > 0 {
      @moonshark.analyze_capture(
        @bin.from_hex(hex_capture),
        filter_query~,
        keylog~,
      )
    } else {
      @moonshark.analyze_sample(sample_id, filter_query~, keylog~)
    }
    "{\"ok\":true,\"mermaid\":\{escape_json_str(@moonshark.format_mermaid_sequence(report))}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Generate and analyze a single multi-thousand-packet synthetic PCAPNG capture for authentic benchmarking.
#export_name("run_synthetic_bench_json")
pub fn run_synthetic_bench_json(packet_count : Int32) -> String {
  try {
    let raw = @samples.generate_synthetic_capture(packet_count)
    let report = @moonshark.analyze_capture(raw)
    "{\"ok\":true,\"file_bytes\":\{raw.length()},\"packets\":\{report.total_packets},\"flows\":\{report.flows.length()},\"diagnostics\":\{report.diagnostics.length()},\"health_grade\":\{escape_json_str(report.health_grade)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Compare two built-in diagnostic scenarios (A = baseline, B = target) and return structured JSON diff.
#export_name("diff_samples_json")
pub fn diff_samples_json(sample_a : String, sample_b : String) -> String {
  try {
    let ra = @moonshark.analyze_sample(sample_a)
    let rb = @moonshark.analyze_sample(sample_b)
    let d = @moonshark.diff_reports(ra, rb, label_a=sample_a, label_b=sample_b)
    "{\"ok\":true,\"diff\":\{@moonshark.diff_to_json(d)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Compare two arbitrary local PCAP/PCAPNG captures (hex) client-side and return structured JSON diff.
#export_name("diff_hex_json")
pub fn diff_hex_json(
  hex_a : String,
  hex_b : String,
  label_a : String,
  label_b : String,
) -> String {
  try {
    let ba = @bin.from_hex(hex_a)
    let bb = @bin.from_hex(hex_b)
    let d = @moonshark.diff_captures(ba, bb, label_a~, label_b~)
    "{\"ok\":true,\"diff\":\{@moonshark.diff_to_json(d)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Analyze a built-in capture with optional Wireshark/BPF filter and NSS SSLKEYLOGFILE text.
#export_name("analyze_sample_with_keylog_json")
pub fn analyze_sample_with_keylog_json(
  sample_id : String,
  filter_query : String,
  keylog : String,
) -> String {
  try {
    let report = @moonshark.analyze_sample(sample_id, filter_query~, keylog~)
    "{\"ok\":true,\"report\":\{@moonshark.report_to_json(report)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Analyze arbitrary local capture bytes (hex) with optional filter and NSS SSLKEYLOGFILE text.
#export_name("analyze_hex_with_keylog_json")
pub fn analyze_hex_with_keylog_json(
  hex_capture : String,
  filter_query : String,
  keylog : String,
) -> String {
  try {
    let raw = @bin.from_hex(hex_capture)
    let report = @moonshark.analyze_capture(raw, filter_query~, keylog~)
    "{\"ok\":true,\"report\":\{@moonshark.report_to_json(report)}}"
  } catch {
    e => "{\"ok\":false,\"error\":\{escape_json_str(e.to_string())}}"
  }
}

///|
/// Return the demo NSS SSLKEYLOGFILE matching `https_tls13_keylog_demo` for 1-click browser decryption.
#export_name("get_demo_keylog")
pub fn get_demo_keylog() -> String {
  @samples.demo_tls13_keylog()
}
