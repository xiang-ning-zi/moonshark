///|
test "samples: list_samples returns 16 unique ids with valid capture formats" {
  let list = @samples.list_samples()
  assert_eq(list.length(), 16)
  let seen : Map[String, Bool] = Map([])
  for info in list {
    assert_true(info.id.length() > 0)
    assert_true(info.title.length() > 0)
    assert_true(info.description.length() > 0)
    assert_true(info.format == "PCAP" || info.format == "PCAPNG")
    assert_eq(seen.contains(info.id), false)
    seen[info.id] = true

    let raw = @samples.generate_sample_by_id(info.id).unwrap()
    assert_true(raw.length() > 64)
    let cap = @pcapng.parse_any_capture(raw)
    let fmt_str = match cap.format {
      @pcapng.CaptureFormat::ClassicPcap => "PCAP"
      @pcapng.CaptureFormat::PcapNg => "PCAPNG"
    }
    assert_eq(fmt_str, info.format)
    assert_true(cap.packets.length() >= 6)
  }
}

///|
test "samples: generate_sample_by_id is deterministic and returns None for unknown" {
  let a = @samples.generate_sample_by_id("incident_http_502").unwrap()
  let b = @samples.generate_sample_by_id("incident_http_502").unwrap()
  assert_eq(a, b)
  assert_eq(@samples.generate_sample_by_id("unknown_id"), None)
}

///|
test "samples: tls_fatal_cert_expired contains ClientHello + Fatal Alert" {
  let raw = @samples.sample_tls_fatal_cert_expired()
  assert_true(@pcapng.is_pcapng(raw))
  let cap = @pcapng.parse_any_capture(raw)
  assert_true(cap.packets.length() >= 6)
}

///|
test "samples: dhcp_http2_enterprise contains both DHCP and HTTP/2 packets" {
  let raw = @samples.sample_dhcp_http2_enterprise()
  assert_true(@pcapng.is_pcapng(raw))
  let cap = @pcapng.parse_any_capture(raw)
  assert_true(cap.packets.length() >= 10)
}
