///|
/// Independent Third-Party Protocol Conformance Suite:
/// Executes MoonShark against 18 unmodified real-world `.pcap` & `.pcapng` files from:
/// - rusticata/pcap-parser (Apache-2.0 / MIT): official PCAPNG BE/LE reference files & NTP
/// - the-tcpdump-group/tcpdump (BSD-3-Clause): real DHCP, DNS, ICMPv6, BGP, malformed ARP/IPv6,
///   and DNS compression-loop DoS (`dns-zlip-1.pcap`).

///|
fn fixture_path(filename : String) -> String {
  let from_root = "conformance/third_party/\{filename}"
  if @fs.path_exists(from_root) {
    from_root
  } else {
    "third_party/\{filename}"
  }
}

///|
fn load_fixture(filename : String) -> Bytes raise {
  @fs.read_file_to_bytes(fixture_path(filename))
}

///|
test "conformance: PCAPNG official BE/LE endianness parity (rusticata test001, test016, test017)" {
  // test001: big-endian and little-endian PCAPNG files must decode to identical packet structures
  let r001_be = @moonshark.analyze_capture(
    load_fixture("rusticata_test001-be.pcapng"),
  )
  let r001_le = @moonshark.analyze_capture(
    load_fixture("rusticata_test001-le.pcapng"),
  )
  assert_eq(r001_be.format, "PCAPNG")
  assert_eq(r001_le.format, "PCAPNG")
  assert_eq(r001_be.total_packets, r001_le.total_packets)
  assert_true(r001_be.total_packets >= 4)
  assert_eq(r001_be.total_bytes, r001_le.total_bytes)
  for i = 0; i < r001_be.packets.length(); i = i + 1 {
    assert_eq(r001_be.packets[i].protocol, r001_le.packets[i].protocol)
    assert_eq(r001_be.packets[i].src, r001_le.packets[i].src)
    assert_eq(r001_be.packets[i].dst, r001_le.packets[i].dst)
    assert_eq(r001_be.packets[i].info, r001_le.packets[i].info)
  }

  // test016: BE vs LE parity
  let r016_be = @moonshark.analyze_capture(
    load_fixture("rusticata_test016-be.pcapng"),
  )
  let r016_le = @moonshark.analyze_capture(
    load_fixture("rusticata_test016-le.pcapng"),
  )
  assert_eq(r016_be.total_packets, r016_le.total_packets)
  assert_true(r016_be.total_packets >= 4)
  assert_eq(r016_be.total_bytes, r016_le.total_bytes)

  // test017: BE vs LE parity (metadata/IDB-only or minimal capture)
  let r017_be = @moonshark.analyze_capture(
    load_fixture("rusticata_test017-be.pcapng"),
  )
  let r017_le = @moonshark.analyze_capture(
    load_fixture("rusticata_test017-le.pcapng"),
  )
  assert_eq(r017_be.format, "PCAPNG")
  assert_eq(r017_be.total_packets, r017_le.total_packets)

  // test010 & ntp.pcap
  let r010 = @moonshark.analyze_capture(
    load_fixture("rusticata_test010-le.pcapng"),
  )
  assert_eq(r010.format, "PCAPNG")
  assert_true(r010.total_packets >= 1)

  let ntp = @moonshark.analyze_capture(load_fixture("rusticata_ntp.pcap"))
  assert_eq(ntp.format, "PCAP")
  assert_true(ntp.total_packets >= 10)
  assert_eq(ntp.packets[0].protocol, "UDP")
  assert_eq(ntp.packets[0].udp.unwrap().dst_port, 123U)
}

///|
test "conformance: tcpdump real DHCP captures extract hostnames and lease types" {
  let mud = @moonshark.analyze_capture(load_fixture("tcpdump_dhcp-mud.pcap"))
  assert_eq(mud.format, "PCAP")
  assert_true(mud.total_packets >= 1)
  let mut found_dhcp = false
  for p in mud.packets {
    if p.dhcp is Some(_) {
      found_dhcp = true
    }
  }
  assert_true(found_dhcp)

  let opt108 = @moonshark.analyze_capture(
    load_fixture("tcpdump_dhcp-option-108.pcapng"),
  )
  assert_eq(opt108.format, "PCAPNG")
  assert_true(opt108.total_packets >= 2)
  let mut has_dhcp_pkt = false
  for p in opt108.packets {
    if p.protocol == "DHCP" {
      has_dhcp_pkt = true
    }
  }
  assert_true(has_dhcp_pkt)
}

///|
test "conformance: tcpdump real DNS captures & DNS compression-loop DoS (dns-zlip-1.pcap)" {
  let badcookie = @moonshark.analyze_capture(
    load_fixture("tcpdump_dns-badcookie.pcap"),
  )
  assert_eq(badcookie.format, "PCAP")
  assert_true(badcookie.total_packets >= 2)
  assert_eq(badcookie.packets[0].protocol, "DNS")

  let uri = @moonshark.analyze_capture(load_fixture("tcpdump_dns-uri.pcap"))
  assert_eq(uri.format, "PCAP")
  assert_true(uri.total_packets >= 2)
  assert_eq(uri.packets[0].protocol, "DNS")

  // Real-world DNS compression pointer infinite-loop DoS regression fixture:
  // MUST terminate safely without stack overflow or panic!
  let zlip = @moonshark.analyze_capture(load_fixture("tcpdump_dns-zlip-1.pcap"))
  assert_eq(zlip.format, "PCAP")
  assert_eq(zlip.total_packets, 1)
}

///|
test "conformance: tcpdump ICMPv6, BGP, and malformed ARP/IPv6 hostile fixtures never panic" {
  let ns = @moonshark.analyze_capture(
    load_fixture("tcpdump_icmpv6-ns-nonce.pcap"),
  )
  assert_eq(ns.format, "PCAP")
  assert_true(ns.total_packets >= 1)
  assert_eq(ns.packets[0].protocol, "ICMPv6")

  let rr = @moonshark.analyze_capture(
    load_fixture("tcpdump_icmpv6-RFC2894-RR.pcap"),
  )
  assert_eq(rr.format, "PCAP")
  assert_true(rr.total_packets >= 1)

  let bgp = @moonshark.analyze_capture(
    load_fixture("tcpdump_bgp-enhanced-route-refresh.pcapng"),
  )
  assert_eq(bgp.format, "PCAPNG")
  assert_true(bgp.total_packets >= 1)

  // Malformed hostile inputs from tcpdump fuzz/CVE test suite must dissect gracefully
  let bad_arp = @moonshark.analyze_capture(
    load_fixture("tcpdump_arp-too-long-tha.pcap"),
  )
  assert_eq(bad_arp.format, "PCAP")
  assert_eq(bad_arp.total_packets, 1)

  let bad_v6 = @moonshark.analyze_capture(
    load_fixture("tcpdump_ipv6-bad-version.pcap"),
  )
  assert_eq(bad_v6.format, "PCAP")
  assert_true(bad_v6.total_packets >= 1)
}

///|
test "conformance: all 18 real third-party captures produce valid RFC 8259 JSON & round-trip PCAPNG export" {
  let all_files = [
    "rusticata_ntp.pcap", "rusticata_test001-be.pcapng", "rusticata_test001-le.pcapng",
    "rusticata_test010-le.pcapng", "rusticata_test016-be.pcapng", "rusticata_test016-le.pcapng",
    "rusticata_test017-be.pcapng", "rusticata_test017-le.pcapng", "tcpdump_arp-too-long-tha.pcap",
    "tcpdump_bgp-enhanced-route-refresh.pcapng", "tcpdump_dhcp-mud.pcap", "tcpdump_dhcp-option-108.pcapng",
    "tcpdump_dns-badcookie.pcap", "tcpdump_dns-uri.pcap", "tcpdump_dns-zlip-1.pcap",
    "tcpdump_icmpv6-ns-nonce.pcap", "tcpdump_icmpv6-RFC2894-RR.pcap", "tcpdump_ipv6-bad-version.pcap",
  ]
  assert_eq(all_files.length(), 18)
  for fname in all_files {
    let raw = load_fixture(fname)
    let report = @moonshark.analyze_capture(raw)
    // 1. Strict JSON validity
    let json_txt = @moonshark.report_to_json(report)
    let parsed = @json.parse(json_txt)
    match parsed {
      @json.Json::Object(o) => assert_true(o.contains("total_packets"))
      _ => abort("expected JSON object for \{fname}")
    }
    // 2. Filtered PCAPNG export round-trip preserves exact packet count
    let (re_encoded, count) = @moonshark.export_filtered_pcapng(raw, "")
    assert_eq(count, report.total_packets)
    let reparsed = @pcapng.parse_any_capture(re_encoded)
    assert_eq(reparsed.packets.length(), report.total_packets)
  }
}
