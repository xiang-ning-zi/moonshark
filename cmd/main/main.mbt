///|
/// MoonShark runnable CLI entry point.
/// Usage:
///   moon run cmd/main -- --list
///   moon run cmd/main -- --sample incident_http_502
///   moon run cmd/main -- --sample tls_ja3_handshake --filter "tls.sni contains \"moonbitlang\""
///   moon run cmd/main -- --sample syn_flood_security --json
fn main {
  let args = @env.args()
  let mut sample_id = "incident_http_502"
  let mut filter_query = ""
  let mut json_mode = false
  let mut markdown_mode = false
  let mut list_mode = false
  let mut i = 1
  while i < args.length() {
    match args[i] {
      "--list" | "-l" => {
        list_mode = true
        i += 1
      }
      "--json" | "-j" => {
        json_mode = true
        i += 1
      }
      "--markdown" | "-m" => {
        markdown_mode = true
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
        println("MoonShark v0.3.0 — Pure MoonBit Network Capture Analyzer")
        println("Usage:")
        println("  moon run cmd/main -- --list")
        println(
          "  moon run cmd/main -- --sample <id> [--filter <expr>] [--json | --markdown]",
        )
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

  try {
    let report = @moonshark.analyze_sample(sample_id, filter_query~)
    if json_mode {
      println(@moonshark.report_to_json(report))
    } else if markdown_mode {
      println(@moonshark.format_markdown_report(report))
    } else {
      println(@moonshark.format_cli_report(report))
    }
  } catch {
    e => println("Error analyzing capture '\{sample_id}': \{e}")
  }
}
