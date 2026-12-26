///|
test "RFC 791 IPv4 out-of-order 3-fragment reassembly" {
  let src = @bin.parse_ipv4("10.0.1.5").unwrap()
  let dst = @bin.parse_ipv4("10.0.1.9").unwrap()
  // Build 24-byte payload split into 3 x 8-byte fragments delivered out-of-order (2, 0, 1)
  let p0 = b"ABCDEFGH"
  let p1 = b"IJKLMNOP"
  let p2 = b"QRSTUVWX"
  let pkt2 = @l3.build_ipv4_fragment(
    src,
    dst,
    1,
    p2,
    identification=0xCAFEU,
    fragment_offset_bytes=16,
    more_fragments=false,
  )
  let pkt0 = @l3.build_ipv4_fragment(
    src,
    dst,
    1,
    p0,
    identification=0xCAFEU,
    fragment_offset_bytes=0,
    more_fragments=true,
  )
  let pkt1 = @l3.build_ipv4_fragment(
    src,
    dst,
    1,
    p1,
    identification=0xCAFEU,
    fragment_offset_bytes=8,
    more_fragments=true,
  )
  let ip2 = @l3.parse_ipv4(pkt2, 0, pkt2.length())
  let ip0 = @l3.parse_ipv4(pkt0, 0, pkt0.length())
  let ip1 = @l3.parse_ipv4(pkt1, 0, pkt1.length())
  assert_true(ip0.checksum_valid && ip1.checksum_valid && ip2.checksum_valid)
  assert_eq(ip0.more_fragments, true)
  assert_eq(ip0.fragment_offset, 0)
  assert_eq(ip1.fragment_offset, 8)
  assert_eq(ip2.more_fragments, false)
  assert_eq(ip2.fragment_offset, 16)

  let res = @l3.reassemble_ipv4_fragments([
    {
      packet_index: 1,
      src_ip: ip2.src_ip,
      dst_ip: ip2.dst_ip,
      src_ip_raw: ip2.src_ip_raw,
      dst_ip_raw: ip2.dst_ip_raw,
      identification: ip2.identification,
      protocol: ip2.protocol,
      fragment_offset: ip2.fragment_offset,
      more_fragments: ip2.more_fragments,
      payload: p2,
    },
    {
      packet_index: 2,
      src_ip: ip0.src_ip,
      dst_ip: ip0.dst_ip,
      src_ip_raw: ip0.src_ip_raw,
      dst_ip_raw: ip0.dst_ip_raw,
      identification: ip0.identification,
      protocol: ip0.protocol,
      fragment_offset: ip0.fragment_offset,
      more_fragments: ip0.more_fragments,
      payload: p0,
    },
    {
      packet_index: 3,
      src_ip: ip1.src_ip,
      dst_ip: ip1.dst_ip,
      src_ip_raw: ip1.src_ip_raw,
      dst_ip_raw: ip1.dst_ip_raw,
      identification: ip1.identification,
      protocol: ip1.protocol,
      fragment_offset: ip1.fragment_offset,
      more_fragments: ip1.more_fragments,
      payload: p1,
    },
  ])
  assert_eq(res.length(), 1)
  assert_eq(res[0].complete, true)
  assert_eq(res[0].has_overlap, false)
  assert_eq(res[0].total_bytes, 24)
  assert_eq(res[0].payload, b"ABCDEFGHIJKLMNOPQRSTUVWX")
}

///|
test "IPv4 fragment reassembly detects missing hole and overlapping Teardrop attack" {
  // Missing middle fragment (offset 0 len 8, offset 16 len 8)
  let hole = @l3.reassemble_ipv4_fragments([
    {
      packet_index: 1,
      src_ip: "1.1.1.1",
      dst_ip: "2.2.2.2",
      src_ip_raw: 0x01010101U,
      dst_ip_raw: 0x02020202U,
      identification: 0x0010U,
      protocol: 17,
      fragment_offset: 0,
      more_fragments: true,
      payload: b"12345678",
    },
    {
      packet_index: 2,
      src_ip: "1.1.1.1",
      dst_ip: "2.2.2.2",
      src_ip_raw: 0x01010101U,
      dst_ip_raw: 0x02020202U,
      identification: 0x0010U,
      protocol: 17,
      fragment_offset: 16,
      more_fragments: false,
      payload: b"abcdefgh",
    },
  ])
  assert_eq(hole.length(), 1)
  assert_eq(hole[0].complete, false)
  assert_eq(hole[0].has_overlap, false)

  // Overlapping fragment (offset 0 len 12, offset 8 len 8)
  let ov = @l3.reassemble_ipv4_fragments([
    {
      packet_index: 3,
      src_ip: "1.1.1.1",
      dst_ip: "2.2.2.2",
      src_ip_raw: 0x01010101U,
      dst_ip_raw: 0x02020202U,
      identification: 0x0020U,
      protocol: 17,
      fragment_offset: 0,
      more_fragments: true,
      payload: b"123456789012",
    },
    {
      packet_index: 4,
      src_ip: "1.1.1.1",
      dst_ip: "2.2.2.2",
      src_ip_raw: 0x01010101U,
      dst_ip_raw: 0x02020202U,
      identification: 0x0020U,
      protocol: 17,
      fragment_offset: 8,
      more_fragments: false,
      payload: b"OVERLAPS",
    },
  ])
  assert_eq(ov.length(), 1)
  assert_eq(ov[0].complete, true)
  assert_eq(ov[0].has_overlap, true)
  assert_true(hole[0].summary().contains("INCOMPLETE"))
  assert_true(ov[0].summary().contains("OVERLAP"))
}

///|
test "IPv4 fragment reassembly 50-iteration random offset/boundary fuzzer never panics" {
  let mut state : UInt32 = 0x1337F00DU
  let next_u32 = fn() -> UInt32 {
    state = state * 1664525U + 1013904223U
    state
  }
  for i = 0; i < 50; i = i + 1 {
    let frags : Array[@l3.IpFragmentInput] = []
    let cnt = 1 + (next_u32() % 5U).reinterpret_as_int()
    for j = 0; j < cnt; j = j + 1 {
      let off = (next_u32() % 8200U * 8U).reinterpret_as_int()
      let plen = 1 + (next_u32() % 32U).reinterpret_as_int()
      frags.push({
        packet_index: j + 1,
        src_ip: "10.0.0.1",
        dst_ip: "10.0.0.2",
        src_ip_raw: 0x0A000001U,
        dst_ip_raw: 0x0A000002U,
        identification: (i + 1).reinterpret_as_uint(),
        protocol: 17,
        fragment_offset: off,
        more_fragments: j + 1 < cnt,
        payload: Bytes::make(plen, b'\x42'),
      })
    }
    let out = @l3.reassemble_ipv4_fragments(frags)
    assert_eq(out.length(), 1)
    assert_true(out[0].total_bytes <= 65535)
  }
}
