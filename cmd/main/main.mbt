///|
/// Parse a positive decimal integer from CLI arguments.
fn parse_pos_int(s : String, fallback : Int32) -> Int32 {
  let mut val = 0
  let mut any = false
  for c in s {
    let code = c.to_int()
    if code >= 48 && code <= 57 {
      val = val * 10 + (code - 48)
      any = true
    } else {
      return fallback
    }
  }
  if any && val > 0 {
    val
  } else {
    fallback
  }
}

///|
/// MoonShark runnable CLI entry point.
/// Usage:
///   moon run cmd/main -- --list
///   moon run cmd/main -- --sample incident_http_502 [--filter <expr>] [--json | --markdown | --csv | --mermaid]
///   moon run cmd/main -- --bench 2000
fn main {
  let args = @env.args()
  let mut sample_id = "incident_http_502"
  let mut filter_query = ""
  let mut mode = "text"
  let mut list_mode = false
  let mut bench_count = 0
  let mut i = 1
  while i < args.length() {
    match args[i] {
      "--list" | "-l" => {
        list_mode = true
        i += 1
      }
      "--json" | "-j" => {
        mode = "json"
        i += 1
      }
      "--markdown" | "-m" => {
        mode = "markdown"
        i += 1
      }
      "--csv" => {
        mode = "csv"
        i += 1
      }
      "--mermaid" => {
        mode = "mermaid"
        i += 1
      }
      "--bench" | "-b" =>
        if i + 1 < args.length() {
          bench_count = parse_pos_int(args[i + 1], 1000)
          i += 2
        } else {
          bench_count = 1000
          i += 1
        }
      "--sample" | "-s" =>
        if i + 1 < args.length() {
          sample_id = args[i + 1]
          i += 2
        } else {
          i += 1
        }
      "--filter" | "-f" =>
        if i + 1 < args.length() {
          filter_query = args[i + 1]
          i += 2
        } else {
          i += 1
        }
      "--help" | "-h" => {
        println("MoonShark v0.4.0 — Pure MoonBit Network Capture Analyzer")
        println("Usage:")
        println("  moon run cmd/main -- --list")
        println(
          "  moon run cmd/main -- --sample <id> [--filter <expr>] [--json | --markdown | --csv | --mermaid]",
        )
        println("  moon run cmd/main -- --bench <packet_count>")
        return
      }
      _ => i += 1
    }
  }

  if list_mode {
    println("=== MoonShark Built-in Diagnostic Captures ===")
    for s in @moonshark.list_builtin_samples() {
      println("- \{s.id} [\{s.format}]: \{s.title}")
      println("    \{s.description}")
    }
    return
  }

  if bench_count > 0 {
    try {
      let raw = @samples.generate_synthetic_capture(bench_count)
      let report = @moonshark.analyze_capture(raw, filter_query~)
      println(
        "=== MoonShark Single-Capture Stress Benchmark (\{bench_count} packets) ===",
      )
      println(
        "Format: \{report.format} | File Size: \{raw.length()} B | Dissected: \{report.matched_packets}/\{report.total_packets} pkts | Flows: \{report.flows.length()} | Diagnostics: \{report.diagnostics.length()} | Health: \{report.health_grade} (\{report.health_score}/100)",
      )
    } catch {
      e => println("Benchmark error: \{e}")
    }
    return
  }

  try {
    let report = @moonshark.analyze_sample(sample_id, filter_query~)
    match mode {
      "json" => println(@moonshark.report_to_json(report))
      "markdown" => println(@moonshark.format_markdown_report(report))
      "csv" => println(@moonshark.format_csv_report(report))
      "mermaid" => println(@moonshark.format_mermaid_sequence(report))
      _ => println(@moonshark.format_cli_report(report))
    }
  } catch {
    e => println("Error analyzing capture '\{sample_id}': \{e}")
  }
}
