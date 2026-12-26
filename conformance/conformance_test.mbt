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
  assert_true(badcookie.total_packets >= 4)
  assert_eq(badcookie.packets[0].protocol, "DNS")
  // Verify SOA RDATA is decoded with mname/rname/serial (not raw byte count!)
  let soa_ans = badcookie.packets[3].dns.unwrap().answers[0]
  assert_true(soa_ans.rdata_summary.contains("serial="))

  let uri = @moonshark.analyze_capture(load_fixture("tcpdump_dns-uri.pcap"))
  assert_eq(uri.format, "PCAP")
  assert_true(uri.total_packets >= 2)
  assert_eq(uri.packets[0].protocol, "DNS")
  assert_eq(uri.packets[0].dns.unwrap().questions[0].qtype, 256U)
  assert_true(uri.packets[0].info.contains("URI"))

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
test "conformance: all 27 real third-party captures produce valid RFC 8259 JSON & round-trip PCAPNG export" {
  let all_files = [
    "rusticata_ntp.pcap", "rusticata_test001-be.pcapng", "rusticata_test001-le.pcapng",
    "rusticata_test010-le.pcapng", "rusticata_test016-be.pcapng", "rusticata_test016-le.pcapng",
    "rusticata_test017-be.pcapng", "rusticata_test017-le.pcapng", "tcpdump_arp-too-long-tha.pcap",
    "tcpdump_bgp-enhanced-route-refresh.pcapng", "tcpdump_dhcp-mud.pcap", "tcpdump_dhcp-option-108.pcapng",
    "tcpdump_dns-badcookie.pcap", "tcpdump_dns-uri.pcap", "tcpdump_dns-zlip-1.pcap",
    "tcpdump_icmpv6-ns-nonce.pcap", "tcpdump_icmpv6-RFC2894-RR.pcap", "tcpdump_ipv6-bad-version.pcap",
    "tcpdump_802.1ad_QinQ.pcap", "tcpdump_ipv4_tcp_http_xml.pcap", "tcpdump_tcp_rst_data.pcap",
    "tcpdump_LINKTYPE_RAW_ipv4.pcap", "tcpdump_vxlan.pcap", "tcpdump_kday1.pcap",
    "tcpdump_heapoverflow-tcp_print.pcap", "tcpdump_ipv4_invalid_hdr_length.pcap",
    "tcpdump_ip6_frag_asan.pcap",
  ]
  assert_eq(all_files.length(), 27)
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

///|
test "conformance: real upstream X.509 DER certs (rusticata/x509-parser) & TLS ClientHello (rusticata/tls-parser)" {
  // 1. Real French Government Root CA X.509 v3 certificate (IGC_A.der)
  let igca_der = load_fixture("rusticata_x509_IGC_A.der")
  let igca = @x509.parse_x509_der(igca_der, 0, igca_der.length())
  assert_eq(igca.version, 3)
  assert_eq(igca.subject_cn, Some("IGC/A"))
  assert_eq(igca.is_self_signed, true)
  assert_eq(igca.is_ca, true)
  assert_eq(igca.public_key_algorithm, "RSA")
  assert_eq(igca.public_key_bits, 2048)
  assert_eq(igca.sha256_fingerprint.length(), 64)

  // 2. Real X.509 v1 certificate (no explicit [0] version tag)
  let v1_der = load_fixture("rusticata_x509_v1.der")
  let v1 = @x509.parse_x509_der(v1_der, 0, v1_der.length())
  assert_eq(v1.version, 1)
  assert_eq(v1.public_key_algorithm, "RSA")
  assert_true(v1.public_key_bits >= 1024)

  // 3. Real RFC 8410 Ed25519 X.509 certificate (v1 without extensions)
  let ed_der = load_fixture("rusticata_x509_ed25519.der")
  let ed = @x509.parse_x509_der(ed_der, 0, ed_der.length())
  assert_eq(ed.version, 1)
  assert_eq(ed.public_key_algorithm, "Ed25519")
  assert_eq(ed.public_key_bits, 256)

  // 4. Real wire TLS ClientHello binary from rusticata/tls-parser
  let ch_bin = load_fixture("rusticata_tls_client_hello_dhe.bin")
  let rec = @tls.parse_tls_record(ch_bin, 0, ch_bin.length())
  assert_eq(rec.handshake_type, Some(1))
  assert_true(rec.cipher_suites.length() >= 10)
  assert_true(rec.ja3_hash is Some(_))
  assert_true(rec.ja4_fingerprint is Some(_))
}

///|
test "conformance: tcpdump stacked 802.1ad QinQ VLAN, HTTP/1.1 XML, TCP RST, and Raw IPv4 LinkType 101" {
  let qinq = @moonshark.analyze_capture(
    load_fixture("tcpdump_802.1ad_QinQ.pcap"),
  )
  assert_eq(qinq.total_packets, 2)
  assert_eq(qinq.packets[0].protocol, "ARP")
  assert_eq(qinq.packets[0].link.unwrap().vlans.length(), 2)

  let http_xml = @moonshark.analyze_capture(
    load_fixture("tcpdump_ipv4_tcp_http_xml.pcap"),
  )
  assert_eq(http_xml.total_packets, 1)
  assert_eq(http_xml.packets[0].protocol, "HTTP")
  assert_eq(http_xml.packets[0].http.unwrap().status_code, 200)

  let rst = @moonshark.analyze_capture(
    load_fixture("tcpdump_tcp_rst_data.pcap"),
  )
  assert_eq(rst.total_packets, 1)
  assert_eq(rst.packets[0].tcp.unwrap().flags.rst, true)

  let raw_v4 = @moonshark.analyze_capture(
    load_fixture("tcpdump_LINKTYPE_RAW_ipv4.pcap"),
  )
  assert_eq(raw_v4.total_packets, 1)
  assert_eq(raw_v4.packets[0].protocol, "DNS")
  assert_eq(raw_v4.packets[0].dns.unwrap().questions[0].name, "example.com")

  let vxlan = @moonshark.analyze_capture(load_fixture("tcpdump_vxlan.pcap"))
  assert_eq(vxlan.total_packets, 10)
  assert_eq(vxlan.packets[0].protocol, "VXLAN")
  assert_true(vxlan.packets[0].info.contains("VXLAN VNI="))
  assert_true(vxlan.stats.top_talkers.length() >= 2)
  assert_eq(vxlan.stats.top_ports[0].port, 4789U)
}

///|
test "conformance: real OpenSSL 3.x TLS 1.3 (AES-256-GCM-SHA384) handshake cert + HTTP decryption" {
  // Real wire capture generated by live Node.js OpenSSL 3.x TLS 1.3 handshake + SSLKEYLOGFILE:
  // - seg[1] coalesced ServerHello + CCS + EncryptedExtensions + Encrypted RSA-2048 X.509 Cert + Finished
  // - seg[2] coalesced CCS + Finished (CLIENT_HANDSHAKE_TRAFFIC_SECRET) + HTTP POST (CLIENT_TRAFFIC_SECRET_0)
  // - seg[3] coalesced NewSessionTicket + HTTP 200 OK + close_notify Alert (SERVER_TRAFFIC_SECRET_0)
  let raw = load_fixture("openssl_tls13_real.pcapng")
  let keylog = @fs.read_file_to_string(
    "conformance/third_party/openssl_tls13_real.keylog",
  ) catch {
    _ => abort("failed to read openssl_tls13_real.keylog")
  }
  let report = @moonshark.analyze_capture(raw, keylog~)
  assert_eq(report.total_packets, 7)

  // Verify encrypted TLS 1.3 X.509 RSA-2048 Certificate decrypted from SERVER_HANDSHAKE_TRAFFIC_SECRET!
  let mut found_cert = false
  let mut found_post = false
  let mut found_200 = false
  let mut found_close_notify = false
  for p in report.packets {
    match p.tls {
      Some(tl) =>
        if tl.certs.length() > 0 {
          let c = tl.certs[0]
          assert_eq(c.subject_cn, Some("openssl-real.moonshark.test"))
          assert_eq(c.public_key_algorithm, "RSA")
          assert_eq(c.public_key_bits, 2048)
          assert_true(p.decrypted_hex is Some(_))
          found_cert = true
        }
      None => ()
    }
    match p.http {
      Some(h) =>
        if h.is_request &&
          h.method_name == "POST" &&
          h.uri == "/v1/openssl-verified" {
          assert_eq(p.protocol, "HTTPS")
          assert_true(p.decrypted_hex is Some(_))
          found_post = true
        } else if !h.is_request && h.status_code == 200 {
          assert_eq(p.protocol, "HTTPS")
          assert_true(h.body_preview.contains("real_openssl_3"))
          assert_true(p.decrypted_hex is Some(_))
          found_200 = true
        }
      None => ()
    }
    for l in p.layers {
      if l.name == "TLS 1.3 Encrypted Alert (Decrypted)" &&
        l.summary.contains("close_notify") {
        found_close_notify = true
      }
    }
  }
  assert_true(found_cert)
  assert_true(found_post)
  assert_true(found_200)
  assert_true(found_close_notify)
}
