///|
/// MoonShark Library Quickstart Example
/// Run with: `moon run --target wasm-gc examples/quickstart`
fn main {
  println("=== MoonShark Quickstart Demo (Pure MoonBit, Zero FFI) ===\n")

  // 1. Build a real Ethernet + IPv4 + UDP + DNS packet capture in memory
  let src_ip = @bin.parse_ipv4("10.88.0.12").unwrap()
  let dst_ip = @bin.parse_ipv4("10.88.0.53").unwrap()
  let dns_query = @dns.build_dns_query(0x4242U, "mooncakes.io", 1U)
  let udp = @l4.build_udp_datagram(src_ip, dst_ip, 53120U, 53U, dns_query)
  let ip = @l3.build_ipv4_packet(src_ip, dst_ip, 17, udp)
  let dst_mac = @bin.from_hex("aabbccddeeff") catch { _ => b"" }
  let src_mac = @bin.from_hex("001122334455") catch { _ => b"" }
  let eth = @l2.build_ethernet_frame(dst_mac, src_mac, 0x0800U, ip)

  let pcap_bytes = @pcap.write_pcap([
    @pcap.make_raw_packet(1, 1735200000UL, 0U, eth),
  ])
  let custom_report = @moonshark.analyze_capture(pcap_bytes) catch {
    e => {
      println("Unexpected error: \{e}")
      return
    }
  }
  println(
    "[1] Custom PCAP roundtrip: \{custom_report.total_packets} pkt (\{custom_report.total_bytes} B) -> [\{custom_report.packets[0].protocol}] \{custom_report.packets[0].info}",
  )

  // 2. Compile & evaluate a Wireshark-style CIDR + Set filter against a real outage trace
  let query = "ip.addr == 10.12.0.0/16 && tcp.port in {80, 443} && (tcp.retrans || http.status >= 500)"
  let ast = @filter.parse_filter(query) catch {
    e => {
      println("Filter error: \{e}")
      return
    }
  }
  println("\n[2] Compiled Display Filter AST:\n    \{ast.to_canonical()}")

  let incident = @moonshark.analyze_sample(
    "incident_http_502",
    filter_query=query,
  ) catch {
    e => {
      println("Analysis error: \{e}")
      return
    }
  }
  println(
    "    Matched \{incident.matched_packets}/\{incident.total_packets} frames; detected \{incident.diagnostics.length()} automated anomalies:",
  )
  for d in incident.diagnostics {
    println("    - [\{d.severity.label()}][\{d.category}] \{d.title}")
  }

  // 3. Extract TLS 1.3 JA3 + FoxIO JA4 fingerprint & Fatal Alert from enterprise capture
  let tls_report = @moonshark.analyze_sample(
    "tls_fatal_cert_expired",
    filter_query="tls",
  ) catch {
    e => {
      println("TLS error: \{e}")
      return
    }
  }
  println("\n[3] TLS 1.3 Fingerprinting & Fatal Alert Detection:")
  for p in tls_report.packets {
    match p.tls {
      Some(t) =>
        match t.ja4_fingerprint {
          Some(ja4) => {
            let sni = t.sni.unwrap_or("-")
            let ja3 = t.ja3_hash.unwrap_or("-")
            println(
              "    Frame #\{p.index}: SNI=\{sni} | JA4=\{ja4} | JA3=\{ja3}",
            )
          }
          None => println("    Frame #\{p.index}: \{t.summary()}")
        }
      None => ()
    }
  }
}
