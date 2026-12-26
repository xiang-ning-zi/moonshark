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
/// MoonShark runnable CLI entry point (supports real disk `.pcap`/`.pcapng` I/O, A/B diff, stats & slicing).
/// Usage:
///   moon run cmd/main -- -r <capture.pcap|.pcapng> [-Y <filter>] [-w <out.pcapng>] [-o <report>] [--limit N] [--stats | --json | --markdown | --csv | --mermaid]
///   moon run cmd/main -- --diff <baseline.pcap> <incident.pcap> [--json]
///   moon run cmd/main -- --sample <id> [-Y <filter>] [-w <out.pcapng>] [--stats | --json | --markdown | --csv | --mermaid]
///   moon run cmd/main -- --list
///   moon run cmd/main -- --bench <packet_count>
fn main {
  let args = @env.args()
  let mut input_path = ""
  let mut keylog_path = ""
  let mut diff_path_a = ""
  let mut diff_path_b = ""
  let mut write_pcapng_path = ""
  let mut output_report_path = ""
  let mut sample_id = "incident_http_502"
  let mut filter_query = ""
  let mut mode = "text"
  let mut list_mode = false
  let mut embed_secrets = false
  let mut bench_count = 0
  let mut limit_count = 0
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
      "--stats" => {
        mode = "stats"
        i += 1
      }
      "--ndjson" => {
        mode = "ndjson"
        i += 1
      }
      "--embed-secrets" => {
        embed_secrets = true
        i += 1
      }
      "--diff" =>
        if i + 2 < args.length() {
          diff_path_a = args[i + 1]
          diff_path_b = args[i + 2]
          i += 3
        } else {
          i += 1
        }
      "--limit" | "-c" =>
        if i + 1 < args.length() {
          limit_count = parse_pos_int(args[i + 1], 0)
          i += 2
        } else {
          i += 1
        }
      "--read" | "-r" =>
        if i + 1 < args.length() {
          input_path = args[i + 1]
          i += 2
        } else {
          i += 1
        }
      "--keylog" | "-k" =>
        if i + 1 < args.length() {
          keylog_path = args[i + 1]
          i += 2
        } else {
          i += 1
        }
      "--write" | "-w" =>
        if i + 1 < args.length() {
          write_pcapng_path = args[i + 1]
          i += 2
        } else {
          i += 1
        }
      "--output" | "-o" =>
        if i + 1 < args.length() {
          output_report_path = args[i + 1]
          i += 2
        } else {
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
      "--filter" | "-f" | "-Y" =>
        if i + 1 < args.length() {
          filter_query = args[i + 1]
          i += 2
        } else {
          i += 1
        }
      "--help" | "-h" => {
        println(
          "MoonShark v0.10.0 — Pure MoonBit Network Capture Analyzer (tshark-compatible CLI)",
        )
        println("Usage:")
        println(
          "  moon run cmd/main -- -r <file.pcap|.pcapng> [-k|--keylog <sslkeylog>] [-Y <expr>] [-w <out.pcapng> [--embed-secrets]] [-o <file>] [-c <limit>] [--stats|--json|--ndjson|--markdown|--csv|--mermaid]",
        )
        println("  moon run cmd/main -- --diff <a.pcap> <b.pcap> [--json]")
        println(
          "  moon run cmd/main -- --sample <id> [-Y <expr>] [-w <out.pcapng> [--embed-secrets]] [--stats|--json|--ndjson|--markdown|--csv|--mermaid]",
        )
        println("  moon run cmd/main -- --list")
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

  if diff_path_a.length() > 0 && diff_path_b.length() > 0 {
    try {
      let ba = @fs.read_file_to_bytes(diff_path_a)
      let bb = @fs.read_file_to_bytes(diff_path_b)
      let d = @moonshark.diff_captures(
        ba,
        bb,
        label_a=diff_path_a,
        label_b=diff_path_b,
      )
      let out = if mode == "json" {
        @moonshark.diff_to_json(d)
      } else {
        @moonshark.format_diff_report(d)
      }
      if output_report_path.length() > 0 {
        @fs.write_string_to_file(output_report_path, out)
        println("Saved diff report to \{output_report_path}")
      } else {
        println(out)
      }
    } catch {
      e => println("Diff error: \{e}")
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

  let source_label = if input_path.length() > 0 {
    input_path
  } else {
    sample_id
  }
  try {
    let raw_bytes : Bytes = if input_path.length() > 0 {
      @fs.read_file_to_bytes(input_path)
    } else {
      match @samples.generate_sample_by_id(sample_id) {
        Some(b) => b
        None => {
          println("Error: unknown built-in sample id '\{sample_id}'")
          return
        }
      }
    }

    let keylog_text = if keylog_path.length() > 0 {
      @fs.read_file_to_string(keylog_path)
    } else {
      ""
    }
    if write_pcapng_path.length() > 0 {
      let (sliced, count) = @moonshark.export_filtered_pcapng(
        raw_bytes,
        filter_query,
        keylog=keylog_text,
        embed_secrets~,
      )
      @fs.write_bytes_to_file(write_pcapng_path, sliced)
      let dsb_note = if embed_secrets { " [embedded TLSK DSB]" } else { "" }
      println(
        "Wrote \{count} filtered packet(s) (\{sliced.length()} bytes)\{dsb_note} to \{write_pcapng_path}",
      )
    }

    let full_report = @moonshark.analyze_capture(
      raw_bytes,
      filter_query~,
      keylog=keylog_text,
    )
    let report = if limit_count > 0 &&
      limit_count < full_report.packets.length() {
      let capped = []
      for k = 0; k < limit_count; k = k + 1 {
        capped.push(full_report.packets[k])
      }
      { ..full_report, packets: capped, matched_packets: capped.length(), }
    } else {
      full_report
    }

    let output = match mode {
      "json" => @moonshark.report_to_json(report)
      "markdown" => @moonshark.format_markdown_report(report)
      "csv" => @moonshark.format_csv_report(report)
      "mermaid" => @moonshark.format_mermaid_sequence(report)
      "stats" => @moonshark.format_stats_report(report)
      "ndjson" => @moonshark.format_ndjson_report(report)
      _ => @moonshark.format_cli_report(report)
    }

    if output_report_path.length() > 0 {
      @fs.write_string_to_file(output_report_path, output)
      println(
        "Saved \{mode} report (\{output.length()} chars) to \{output_report_path}",
      )
    } else if write_pcapng_path.length() == 0 || mode != "text" {
      println(output)
    }
  } catch {
    e => println("Error analyzing capture '\{source_label}': \{e}")
  }
}
