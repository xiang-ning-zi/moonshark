///|
/// Decoded TCP control flags (RFC 9293).
#derive(Eq, Debug)
pub(all) struct TcpFlags {
  raw : UInt32
  ns : Bool
  cwr : Bool
  ece : Bool
  urg : Bool
  ack : Bool
  psh : Bool
  rst : Bool
  syn : Bool
  fin : Bool
}

///|
pub fn TcpFlags::from_u16(bits : UInt32) -> TcpFlags {
  let raw = bits & 0x01FFU
  {
    raw,
    ns: (raw & 0x0100U) != 0U,
    cwr: (raw & 0x0080U) != 0U,
    ece: (raw & 0x0040U) != 0U,
    urg: (raw & 0x0020U) != 0U,
    ack: (raw & 0x0010U) != 0U,
    psh: (raw & 0x0008U) != 0U,
    rst: (raw & 0x0004U) != 0U,
    syn: (raw & 0x0002U) != 0U,
    fin: (raw & 0x0001U) != 0U,
  }
}

///|
pub fn TcpFlags::label(self : TcpFlags) -> String {
  let names : Array[String] = []
  if self.syn {
    names.push("SYN")
  }
  if self.ack {
    names.push("ACK")
  }
  if self.psh {
    names.push("PSH")
  }
  if self.fin {
    names.push("FIN")
  }
  if self.rst {
    names.push("RST")
  }
  if self.urg {
    names.push("URG")
  }
  if self.ece {
    names.push("ECE")
  }
  if self.cwr {
    names.push("CWR")
  }
  if names.length() == 0 {
    return "[]"
  }
  let sb = StringBuilder()
  sb.write_char('[')
  for i = 0; i < names.length(); i = i + 1 {
    if i > 0 {
      sb.write_string(", ")
    }
    sb.write_string(names[i])
  }
  sb.write_char(']')
  sb.to_string()
}

///|
/// Decoded TCP Option items (MSS, Window Scale, SACK, Timestamps, etc.).
#derive(Eq, Debug)
pub(all) enum TcpOption {
  Mss(UInt32)
  WindowScale(Int32)
  SackPermitted
  Sack(Array[(UInt32, UInt32)])
  Timestamp(tsval~ : UInt32, tsecr~ : UInt32)
  Unknown(kind~ : Int32, len~ : Int32)
}

///|
/// Parsed RFC 9293 TCP Segment.
#derive(Eq, Debug)
pub(all) struct TcpSegment {
  src_port : UInt32
  dst_port : UInt32
  seq : UInt32
  ack : UInt32
  data_offset : Int32
  flags : TcpFlags
  window : UInt32
  checksum : UInt32
  checksum_valid : Bool?
  urgent_ptr : UInt32
  options : Array[TcpOption]
  header_offset : Int32
  header_len : Int32
  payload_offset : Int32
  payload_len : Int32
}

///|
/// Parsed RFC 768 UDP Datagram.
#derive(Eq, Debug)
pub(all) struct UdpDatagram {
  src_port : UInt32
  dst_port : UInt32
  length : Int32
  checksum : UInt32
  checksum_valid : Bool?
  header_offset : Int32
  header_len : Int32
  payload_offset : Int32
  payload_len : Int32
}

///|
/// Parse TCP options inside the TCP option region.
fn parse_tcp_options(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Array[TcpOption] {
  let opts : Array[TcpOption] = []
  let end = offset + len
  let mut i = offset
  while i < end {
    let kind = data[i].to_int()
    if kind == 0 {
      // End of Option List
      break
    } else if kind == 1 {
      // NOP
      i += 1
      continue
    }
    if i + 1 >= end {
      break
    }
    let opt_len = data[i + 1].to_int()
    if opt_len < 2 || i + opt_len > end {
      break
    }
    match kind {
      2 =>
        if opt_len == 4 {
          let mss = (data[i + 2].to_uint() << 8) | data[i + 3].to_uint()
          opts.push(Mss(mss))
        }
      3 => if opt_len == 3 { opts.push(WindowScale(data[i + 2].to_int())) }
      4 => if opt_len == 2 { opts.push(SackPermitted) }
      5 => {
        let blocks : Array[(UInt32, UInt32)] = []
        let mut p = i + 2
        while p + 8 <= i + opt_len {
          let left = (data[p].to_uint() << 24) |
            (data[p + 1].to_uint() << 16) |
            (data[p + 2].to_uint() << 8) |
            data[p + 3].to_uint()
          let right = (data[p + 4].to_uint() << 24) |
            (data[p + 5].to_uint() << 16) |
            (data[p + 6].to_uint() << 8) |
            data[p + 7].to_uint()
          blocks.push((left, right))
          p += 8
        }
        opts.push(Sack(blocks))
      }
      8 =>
        if opt_len == 10 {
          let tsval = (data[i + 2].to_uint() << 24) |
            (data[i + 3].to_uint() << 16) |
            (data[i + 4].to_uint() << 8) |
            data[i + 5].to_uint()
          let tsecr = (data[i + 6].to_uint() << 24) |
            (data[i + 7].to_uint() << 16) |
            (data[i + 8].to_uint() << 8) |
            data[i + 9].to_uint()
          opts.push(Timestamp(tsval~, tsecr~))
        }
      _ => opts.push(Unknown(kind~, len=opt_len))
    }
    i += opt_len
  }
  opts
}

///|
/// Parse an RFC 9293 TCP segment starting at `offset` within `data`.
pub fn parse_tcp(
  data : Bytes,
  offset : Int32,
  len : Int32,
  v4_src~ : UInt32? = None,
  v4_dst~ : UInt32? = None,
) -> TcpSegment raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(20)
  let src_port = r.read_u16_be()
  let dst_port = r.read_u16_be()
  let seq = r.read_u32_be()
  let ack = r.read_u32_be()
  let off_flags = r.read_u16_be()
  let data_offset = ((off_flags >> 12) & 0x0FU).reinterpret_as_int()
  let hdr_len = data_offset * 4
  if hdr_len < 20 || hdr_len > len {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="invalid TCP data offset header length: \{hdr_len}",
    )
  }
  let flags = TcpFlags::from_u16(off_flags)
  let window = r.read_u16_be()
  let checksum = r.read_u16_be()
  let urgent_ptr = r.read_u16_be()
  let options = if hdr_len > 20 {
    parse_tcp_options(data, offset + 20, hdr_len - 20)
  } else {
    []
  }
  let checksum_valid : Bool? = match (v4_src, v4_dst) {
    (Some(s), Some(d)) =>
      Some(@bin.ipv4_pseudo_checksum(s, d, 6U, data, offset, len) == 0U)
    _ => None
  }
  {
    src_port,
    dst_port,
    seq,
    ack,
    data_offset,
    flags,
    window,
    checksum,
    checksum_valid,
    urgent_ptr,
    options,
    header_offset: offset,
    header_len: hdr_len,
    payload_offset: offset + hdr_len,
    payload_len: len - hdr_len,
  }
}

///|
/// Parse an RFC 768 UDP datagram starting at `offset` within `data`.
pub fn parse_udp(
  data : Bytes,
  offset : Int32,
  len : Int32,
  v4_src~ : UInt32? = None,
  v4_dst~ : UInt32? = None,
) -> UdpDatagram raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(8)
  let src_port = r.read_u16_be()
  let dst_port = r.read_u16_be()
  let udp_len = r.read_u16_be().reinterpret_as_int()
  let checksum = r.read_u16_be()
  let eff_len = if udp_len >= 8 && udp_len <= len { udp_len } else { len }
  let checksum_valid : Bool? = if checksum == 0U {
    None // Optional for IPv4
  } else {
    match (v4_src, v4_dst) {
      (Some(s), Some(d)) =>
        Some(@bin.ipv4_pseudo_checksum(s, d, 17U, data, offset, eff_len) == 0U)
      _ => None
    }
  }
  {
    src_port,
    dst_port,
    length: udp_len,
    checksum,
    checksum_valid,
    header_offset: offset,
    header_len: 8,
    payload_offset: offset + 8,
    payload_len: eff_len - 8,
  }
}

///|
/// Build a valid RFC 9293 TCP segment with computed IPv4 pseudo-header checksum.
pub fn build_tcp_segment(
  src_ip : UInt32,
  dst_ip : UInt32,
  src_port : UInt32,
  dst_port : UInt32,
  seq : UInt32,
  ack : UInt32,
  flags : UInt32,
  window : UInt32,
  payload : Bytes,
  options~ : Bytes = b"",
) -> Bytes {
  let opt_pad = (4 - options.length() % 4) % 4
  let hdr_len = 20 + options.length() + opt_pad
  let data_off = (hdr_len / 4).reinterpret_as_uint()
  let off_flags = (data_off << 12) | (flags & 0x01FFU)

  let w0 = @bin.ByteWriter::new(capacity=hdr_len + payload.length())
  w0.write_u16_be(src_port)
  w0.write_u16_be(dst_port)
  w0.write_u32_be(seq)
  w0.write_u32_be(ack)
  w0.write_u16_be(off_flags)
  w0.write_u16_be(window)
  w0.write_u16_be(0U)
  w0.write_u16_be(0U)
  w0.write_bytes(options)
  w0.write_zeros(opt_pad)
  w0.write_bytes(payload)
  let zero_seg = w0.to_bytes()
  let csum = @bin.ipv4_pseudo_checksum(
    src_ip,
    dst_ip,
    6U,
    zero_seg,
    0,
    zero_seg.length(),
  )

  let out = @bin.ByteWriter::new(capacity=zero_seg.length())
  out.write_u16_be(src_port)
  out.write_u16_be(dst_port)
  out.write_u32_be(seq)
  out.write_u32_be(ack)
  out.write_u16_be(off_flags)
  out.write_u16_be(window)
  out.write_u16_be(csum)
  out.write_u16_be(0U)
  out.write_bytes(options)
  out.write_zeros(opt_pad)
  out.write_bytes(payload)
  out.to_bytes()
}

///|
/// Build a valid RFC 768 UDP datagram with computed IPv4 pseudo-header checksum.
pub fn build_udp_datagram(
  src_ip : UInt32,
  dst_ip : UInt32,
  src_port : UInt32,
  dst_port : UInt32,
  payload : Bytes,
) -> Bytes {
  let total_len = (8 + payload.length()).reinterpret_as_uint()
  let w0 = @bin.ByteWriter::new(capacity=8 + payload.length())
  w0.write_u16_be(src_port)
  w0.write_u16_be(dst_port)
  w0.write_u16_be(total_len)
  w0.write_u16_be(0U)
  w0.write_bytes(payload)
  let zero = w0.to_bytes()
  let raw_csum = @bin.ipv4_pseudo_checksum(
    src_ip,
    dst_ip,
    17U,
    zero,
    0,
    zero.length(),
  )
  let csum = if raw_csum == 0U { 0xFFFFU } else { raw_csum }
  let out = @bin.ByteWriter::new(capacity=zero.length())
  out.write_u16_be(src_port)
  out.write_u16_be(dst_port)
  out.write_u16_be(total_len)
  out.write_u16_be(csum)
  out.write_bytes(payload)
  out.to_bytes()
}
