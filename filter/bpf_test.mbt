///|
test "BPF/tcpdump compatibility compiler translates host, net, port, portrange & length to Wireshark AST" {
  let f1 = @filter.translate_bpf_to_display_filter(
    "host 10.12.0.21 and tcp dst port 80",
  )
  assert_eq(f1, "ip.addr == \"10.12.0.21\" and tcp.dstport == 80")

  let f2 = @filter.translate_bpf_to_display_filter(
    "bpf: src net 10.12.0.0/16 and not udp port 53 and greater 60",
  )
  assert_eq(
    f2, "ip.src == \"10.12.0.0/16\" and not udp.port == 53 and frame.len >= 60",
  )

  let f3 = @filter.translate_bpf_to_display_filter("tcp portrange 80-443")
  assert_eq(f3, "(tcp.port >= 80 && tcp.port <= 443)")

  // End-to-end execution of classic tcpdump BPF syntax directly inside filter_packets!
  let raw = @samples.sample_incident_http_502()
  let unified = @pcapng.parse_any_capture(raw)
  let pkts : Array[@packet.DissectedPacket] = []
  for r in unified.packets {
    pkts.push(@packet.dissect_packet(r))
  }

  let matched_http = @filter.filter_packets(
    pkts, "src net 10.12.0.0/16 and tcp dst port 80",
  )
  assert_eq(matched_http.length(), 4)

  let matched_dns = @filter.filter_packets(pkts, "udp port 53 and less 120")
  assert_eq(matched_dns.length(), 2)

  let matched_range = @filter.filter_packets(pkts, "portrange 50-90")
  assert_eq(matched_range.length(), 10)

  // Additional BPF qualifiers & error-path coverage
  assert_eq(
    @filter.translate_bpf_to_display_filter(
      "dst host 10.12.4.88 and tcp src port 48210",
    ),
    "ip.dst == \"10.12.4.88\" and tcp.srcport == 48210",
  )
  assert_eq(
    @filter.translate_bpf_to_display_filter("udp portrange 50-60 or port 443"),
    "(udp.port >= 50 && udp.port <= 60) or (tcp.port == 443 || udp.port == 443)",
  )
  let bad_pr : Result[String, @filter.FilterError] = Ok(
    @filter.translate_bpf_to_display_filter("portrange badvalue"),
  ) catch {
    e => Err(e)
  }
  assert_true(bad_pr is Err(_))
}
