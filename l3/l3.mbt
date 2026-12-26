///|
/// RFC 791 IPv4 Packet header with checksum verification and exact byte offsets.
#derive(Eq, Debug)
pub(all) struct Ipv4Packet {
  version : Int32
  ihl : Int32
  dscp : Int32
  ecn : Int32
  total_length : Int32
  identification : UInt32
  dont_fragment : Bool
  more_fragments : Bool
  fragment_offset : Int32
  ttl : Int32
  protocol : Int32
  header_checksum : UInt32
  checksum_valid : Bool
  src_ip_raw : UInt32
  dst_ip_raw : UInt32
  src_ip : String
  dst_ip : String
  header_offset : Int32
  header_len : Int32
  payload_offset : Int32
  payload_len : Int32
}

///|
/// RFC 8200 IPv6 Packet header (walks standard extension headers to locate L4 protocol).
#derive(Eq, Debug)
pub(all) struct Ipv6Packet {
  version : Int32
  traffic_class : Int32
  flow_label : UInt32
  payload_length : Int32
  next_header : Int32
  hop_limit : Int32
  src_ip_bytes : Bytes
  dst_ip_bytes : Bytes
  src_ip : String
  dst_ip : String
  extension_headers : Array[Int32]
  header_offset : Int32
  header_len : Int32
  payload_offset : Int32
  payload_len : Int32
}

///|
/// Unified L3 Network Packet representation.
#derive(Eq, Debug)
pub(all) enum NetworkPacket {
  Ipv4(Ipv4Packet)
  Ipv6(Ipv6Packet)
}

///|
/// RFC 792 ICMP / RFC 4443 ICMPv6 Packet.
#derive(Eq, Debug)
pub(all) struct IcmpPacket {
  is_v6 : Bool
  icmp_type : Int32
  code : Int32
  checksum : UInt32
  checksum_valid : Bool
  identifier : UInt32?
  sequence : UInt32?
  offset : Int32
  length : Int32
}

///|
pub fn ip_protocol_name(proto : Int32) -> String {
  match proto {
    1 => "ICMP"
    2 => "IGMP"
    6 => "TCP"
    17 => "UDP"
    47 => "GRE"
    50 => "ESP"
    58 => "ICMPv6"
    89 => "OSPF"
    132 => "SCTP"
    other => "Proto(\{other})"
  }
}

///|
pub fn IcmpPacket::summary(self : IcmpPacket) -> String {
  if !self.is_v6 {
    match (self.icmp_type, self.code) {
      (8, 0) =>
        match (self.identifier, self.sequence) {
          (Some(id), Some(seq)) => "Echo (ping) request id=\{id} seq=\{seq}"
          _ => "Echo (ping) request"
        }
      (0, 0) =>
        match (self.identifier, self.sequence) {
          (Some(id), Some(seq)) => "Echo (ping) reply id=\{id} seq=\{seq}"
          _ => "Echo (ping) reply"
        }
      (3, 0) => "Destination unreachable (Network unreachable)"
      (3, 1) => "Destination unreachable (Host unreachable)"
      (3, 3) => "Destination unreachable (Port unreachable)"
      (3, 4) => "Destination unreachable (Fragmentation needed)"
      (11, 0) => "Time-to-live exceeded in transit"
      (t, c) => "ICMP type=\{t} code=\{c}"
    }
  } else {
    match (self.icmp_type, self.code) {
      (128, 0) => "ICMPv6 Echo Request"
      (129, 0) => "ICMPv6 Echo Reply"
      (135, 0) => "ICMPv6 Neighbor Solicitation"
      (136, 0) => "ICMPv6 Neighbor Advertisement"
      (1, _) => "ICMPv6 Destination Unreachable (code=\{self.code})"
      (3, _) => "ICMPv6 Time Exceeded"
      (t, c) => "ICMPv6 type=\{t} code=\{c}"
    }
  }
}

///|
/// Parse an IPv4 packet starting at `offset` within `data`.
pub fn parse_ipv4(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Ipv4Packet raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(20)
  let ver_ihl = r.read_u8_int()
  let version = (ver_ihl >> 4) & 0x0F
  let ihl = ver_ihl & 0x0F
  if version != 4 {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="expected IPv4 version 4, got \{version}",
    )
  }
  let hdr_len = ihl * 4
  if hdr_len < 20 || hdr_len > len {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="invalid IPv4 IHL header length: \{hdr_len}",
    )
  }
  let tos = r.read_u8_int()
  let dscp = (tos >> 2) & 0x3F
  let ecn = tos & 0x03
  let total_length = r.read_u16_be().reinterpret_as_int()
  let identification = r.read_u16_be()
  let flags_frag = r.read_u16_be().reinterpret_as_int()
  let dont_fragment = (flags_frag & 0x4000) != 0
  let more_fragments = (flags_frag & 0x2000) != 0
  let fragment_offset = (flags_frag & 0x1FFF) * 8
  let ttl = r.read_u8_int()
  let protocol = r.read_u8_int()
  let header_checksum = r.read_u16_be()
  let src_ip_raw = r.read_u32_be()
  let dst_ip_raw = r.read_u32_be()
  let checksum_valid = @bin.internet_checksum(data, offset, hdr_len) == 0U
  let effective_total = if total_length >= hdr_len && total_length <= len {
    total_length
  } else {
    len
  }
  let payload_len = effective_total - hdr_len
  {
    version,
    ihl,
    dscp,
    ecn,
    total_length,
    identification,
    dont_fragment,
    more_fragments,
    fragment_offset,
    ttl,
    protocol,
    header_checksum,
    checksum_valid,
    src_ip_raw,
    dst_ip_raw,
    src_ip: @bin.format_ipv4(src_ip_raw),
    dst_ip: @bin.format_ipv4(dst_ip_raw),
    header_offset: offset,
    header_len: hdr_len,
    payload_offset: offset + hdr_len,
    payload_len,
  }
}

///|
/// Parse an IPv6 packet starting at `offset` within `data`, skipping known extension headers.
pub fn parse_ipv6(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Ipv6Packet raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(40)
  let vtf = r.read_u32_be()
  let version = ((vtf >> 28) & 0x0FU).reinterpret_as_int()
  if version != 6 {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="expected IPv6 version 6, got \{version}",
    )
  }
  let traffic_class = ((vtf >> 20) & 0xFFU).reinterpret_as_int()
  let flow_label = vtf & 0xFFFFFU
  let payload_length = r.read_u16_be().reinterpret_as_int()
  let mut next_header = r.read_u8_int()
  let hop_limit = r.read_u8_int()
  let src_ip_bytes = r.read_bytes(16)
  let dst_ip_bytes = r.read_bytes(16)
  let extension_headers : Array[Int32] = []
  let mut ext_bytes = 0
  // Walk standard IPv6 extension headers: Hop-by-Hop(0), Routing(43), Fragment(44), DestOpts(60)
  while (
          next_header == 0 ||
          next_header == 43 ||
          next_header == 44 ||
          next_header == 60
        ) &&
        extension_headers.length() < 8 {
    extension_headers.push(next_header)
    if next_header == 44 {
      if r.remaining() < 8 {
        break
      }
      next_header = r.read_u8_int()
      r.skip(7)
      ext_bytes += 8
    } else {
      if r.remaining() < 2 {
        break
      }
      let nh = r.read_u8_int()
      let hdr_ext_len = (r.read_u8_int() + 1) * 8
      if r.remaining() < hdr_ext_len - 2 {
        break
      }
      r.skip(hdr_ext_len - 2)
      next_header = nh
      ext_bytes += hdr_ext_len
    }
  }
  let total_hdr = 40 + ext_bytes
  let avail_payload = len - total_hdr
  let declared_rem = payload_length - ext_bytes
  let payload_len = if declared_rem >= 0 && declared_rem <= avail_payload {
    declared_rem
  } else if avail_payload > 0 {
    avail_payload
  } else {
    0
  }
  {
    version,
    traffic_class,
    flow_label,
    payload_length,
    next_header,
    hop_limit,
    src_ip_bytes,
    dst_ip_bytes,
    src_ip: @bin.format_ipv6(src_ip_bytes, 0),
    dst_ip: @bin.format_ipv6(dst_ip_bytes, 0),
    extension_headers,
    header_offset: offset,
    header_len: total_hdr,
    payload_offset: offset + total_hdr,
    payload_len,
  }
}

///|
/// Parse an ICMP or ICMPv6 packet at `offset`.
pub fn parse_icmp(
  data : Bytes,
  offset : Int32,
  len : Int32,
  is_v6~ : Bool = false,
  v6_src~ : Bytes? = None,
  v6_dst~ : Bytes? = None,
) -> IcmpPacket raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(4)
  let icmp_type = r.read_u8_int()
  let code = r.read_u8_int()
  let checksum = r.read_u16_be()
  let checksum_valid = if !is_v6 {
    @bin.internet_checksum(data, offset, len) == 0U
  } else {
    match (v6_src, v6_dst) {
      (Some(s), Some(d)) =>
        @bin.ipv6_pseudo_checksum(s, d, 58U, data, offset, len) == 0U
      _ => true
    }
  }
  let (identifier, sequence) = if r.remaining() >= 4 &&
    (
      (!is_v6 && (icmp_type == 0 || icmp_type == 8)) ||
      (is_v6 && (icmp_type == 128 || icmp_type == 129))
    ) {
    (Some(r.read_u16_be()), Some(r.read_u16_be()))
  } else {
    (None, None)
  }
  {
    is_v6,
    icmp_type,
    code,
    checksum,
    checksum_valid,
    identifier,
    sequence,
    offset,
    length: len,
  }
}

///|
/// Construct a valid RFC 791 IPv4 packet with computed header checksum.
pub fn build_ipv4_packet(
  src_ip : UInt32,
  dst_ip : UInt32,
  protocol : Int32,
  payload : Bytes,
  ttl~ : Int32 = 64,
  identification~ : UInt32 = 0x1234U,
  dont_fragment~ : Bool = true,
) -> Bytes {
  let total_len = (20 + payload.length()).reinterpret_as_uint()
  let w0 = @bin.ByteWriter::new(capacity=20)
  w0.write_u8(0x45)
  w0.write_u8(0x00)
  w0.write_u16_be(total_len)
  w0.write_u16_be(identification)
  w0.write_u16_be(if dont_fragment { 0x4000U } else { 0U })
  w0.write_u8(ttl)
  w0.write_u8(protocol)
  w0.write_u16_be(0U)
  w0.write_u32_be(src_ip)
  w0.write_u32_be(dst_ip)
  let hdr_zero = w0.to_bytes()
  let csum = @bin.internet_checksum(hdr_zero, 0, 20)
  let out = @bin.ByteWriter::new(capacity=20 + payload.length())
  out.write_u8(0x45)
  out.write_u8(0x00)
  out.write_u16_be(total_len)
  out.write_u16_be(identification)
  out.write_u16_be(if dont_fragment { 0x4000U } else { 0U })
  out.write_u8(ttl)
  out.write_u8(protocol)
  out.write_u16_be(csum)
  out.write_u32_be(src_ip)
  out.write_u32_be(dst_ip)
  out.write_bytes(payload)
  out.to_bytes()
}

///|
/// Construct a valid RFC 791 IPv4 fragment packet (`fragment_offset_bytes` must be a multiple of 8).
pub fn build_ipv4_fragment(
  src_ip : UInt32,
  dst_ip : UInt32,
  protocol : Int32,
  payload : Bytes,
  ttl~ : Int32 = 64,
  identification~ : UInt32 = 0x1234U,
  fragment_offset_bytes~ : Int32 = 0,
  more_fragments~ : Bool = false,
) -> Bytes {
  let total_len = (20 + payload.length()).reinterpret_as_uint()
  let off_units = (fragment_offset_bytes / 8).reinterpret_as_uint() & 0x1FFFU
  let flags_frag = (if more_fragments { 0x2000U } else { 0U }) | off_units
  let w0 = @bin.ByteWriter::new(capacity=20)
  w0.write_u8(0x45)
  w0.write_u8(0x00)
  w0.write_u16_be(total_len)
  w0.write_u16_be(identification)
  w0.write_u16_be(flags_frag)
  w0.write_u8(ttl)
  w0.write_u8(protocol)
  w0.write_u16_be(0U)
  w0.write_u32_be(src_ip)
  w0.write_u32_be(dst_ip)
  let hdr_zero = w0.to_bytes()
  let csum = @bin.internet_checksum(hdr_zero, 0, 20)
  let out = @bin.ByteWriter::new(capacity=20 + payload.length())
  out.write_u8(0x45)
  out.write_u8(0x00)
  out.write_u16_be(total_len)
  out.write_u16_be(identification)
  out.write_u16_be(flags_frag)
  out.write_u8(ttl)
  out.write_u8(protocol)
  out.write_u16_be(csum)
  out.write_u32_be(src_ip)
  out.write_u32_be(dst_ip)
  out.write_bytes(payload)
  out.to_bytes()
}
