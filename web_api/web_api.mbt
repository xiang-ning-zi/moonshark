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
/// Return JSON list of all 5 built-in diagnostic capture scenarios.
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
