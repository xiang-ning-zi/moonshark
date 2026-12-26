///|
/// Standard libpcap / PCAPNG link-layer header types (LINKTYPE_*).
#derive(Eq, Debug)
pub(all) enum LinkType {
  NullLoopback
  Ethernet
  RawIp
  LinuxSll
  LinuxSll2
  Ieee80211
  Unknown(UInt32)
}

///|
pub fn LinkType::from_u32(v : UInt32) -> LinkType {
  match v {
    0U => NullLoopback
    1U => Ethernet
    101U => RawIp
    113U => LinuxSll
    276U => LinuxSll2
    105U => Ieee80211
    other => Unknown(other)
  }
}

///|
pub fn LinkType::to_u32(self : LinkType) -> UInt32 {
  match self {
    NullLoopback => 0U
    Ethernet => 1U
    RawIp => 101U
    LinuxSll => 113U
    LinuxSll2 => 276U
    Ieee80211 => 105U
    Unknown(v) => v
  }
}

///|
pub fn LinkType::name(self : LinkType) -> String {
  match self {
    NullLoopback => "LINKTYPE_NULL"
    Ethernet => "LINKTYPE_ETHERNET"
    RawIp => "LINKTYPE_RAW"
    LinuxSll => "LINKTYPE_LINUX_SLL"
    LinuxSll2 => "LINKTYPE_LINUX_SLL2"
    Ieee80211 => "LINKTYPE_IEEE802_11"
    Unknown(v) => "LINKTYPE_\{v}"
  }
}

///|
/// Classic PCAP global header metadata (24 bytes).
#derive(Eq, Debug)
pub(all) struct PcapHeader {
  little_endian : Bool
  nanosecond_precision : Bool
  version_major : UInt32
  version_minor : UInt32
  snaplen : UInt32
  link_type : LinkType
}

///|
/// A single captured packet frame normalized with nanosecond timestamp resolution.
#derive(Eq, Debug)
pub(all) struct RawPacket {
  /// 1-based packet sequence index inside the capture file.
  index : Int32
  /// Seconds since UNIX epoch.
  ts_sec : UInt64
  /// Sub-second nanoseconds (0..999_999_999).
  ts_nsec : UInt32
  /// Interface ID (0 for classic PCAP; actual IDB index for PCAPNG).
  interface_id : UInt32
  /// Link-layer encapsulation type for this frame.
  link_type : LinkType
  /// Captured payload length in bytes.
  captured_len : UInt32
  /// Original on-wire frame length in bytes.
  original_len : UInt32
  /// Byte offset of this packet payload in the capture file (for hex inspection).
  file_offset : Int32
  /// Optional PCAPNG packet comment.
  comment : String?
  /// Raw frame payload bytes.
  data : Bytes
}

///|
/// Compute packet timestamp in microseconds since UNIX epoch.
pub fn RawPacket::timestamp_us(self : RawPacket) -> UInt64 {
  self.ts_sec * 1_000_000UL + (self.ts_nsec / 1_000U).to_uint64()
}

///|
/// Parsed classic PCAP capture.
#derive(Eq, Debug)
pub(all) struct PcapCapture {
  header : PcapHeader
  packets : Array[RawPacket]
}

///|
/// Check whether raw bytes start with one of the 4 classic libpcap magic numbers.
pub fn is_classic_pcap(data : Bytes) -> Bool {
  if data.length() < 4 {
    return false
  }
  let m = (data[0].to_uint() << 24) |
    (data[1].to_uint() << 16) |
    (data[2].to_uint() << 8) |
    data[3].to_uint()
  m == 0xa1b2c3d4U || m == 0xd4c3b2a1U || m == 0xa1b23c4dU || m == 0x4d3cb2a1U
}

///|
/// Parse a classic libpcap file supporting LE/BE byte order and microsecond/nanosecond timestamps.
pub fn parse_pcap(data : Bytes) -> PcapCapture raise @bin.ParseError {
  let r = @bin.ByteReader::new(data)
  let magic = r.read_u32_be()
  let (little_endian, nanosecond_precision) = match magic {
    0xa1b2c3d4U => (false, false) // BE microsecond
    0xd4c3b2a1U => (true, false) // LE microsecond
    0xa1b23c4dU => (false, true) // BE nanosecond
    0x4d3cb2a1U => (true, true) // LE nanosecond
    _ =>
      raise @bin.ParseError::InvalidHeader(
        offset=0,
        reason="unrecognized PCAP magic number: 0x\{magic}",
      )
  }
  let version_major = r.read_u16(little_endian)
  let version_minor = r.read_u16(little_endian)
  let _thiszone = r.read_u32(little_endian)
  let _sigfigs = r.read_u32(little_endian)
  let snaplen = r.read_u32(little_endian)
  let network = r.read_u32(little_endian)
  let link_type = LinkType::from_u32(network)
  let header : PcapHeader = {
    little_endian,
    nanosecond_precision,
    version_major,
    version_minor,
    snaplen,
    link_type,
  }
  let packets : Array[RawPacket] = []
  let mut idx = 1
  while r.remaining() > 0 {
    if r.remaining() < 16 {
      raise @bin.ParseError::UnexpectedEof(
        offset=r.offset(),
        needed=16,
        remaining=r.remaining(),
      )
    }
    let ts_sec = r.read_u32(little_endian).to_uint64()
    let ts_sub = r.read_u32(little_endian)
    let ts_nsec = if nanosecond_precision { ts_sub } else { ts_sub * 1000U }
    let incl_len = r.read_u32(little_endian)
    let orig_len = r.read_u32(little_endian)
    let incl_int = incl_len.reinterpret_as_int()
    if incl_int < 0 || incl_int > 64 * 1024 * 1024 {
      raise @bin.ParseError::LimitExceeded(
        reason="PCAP packet #\{idx} captured length out of range: \{incl_len}",
      )
    }
    let payload_offset = r.offset()
    let payload = r.read_bytes(incl_int)
    packets.push({
      index: idx,
      ts_sec,
      ts_nsec,
      interface_id: 0U,
      link_type,
      captured_len: incl_len,
      original_len: orig_len,
      file_offset: payload_offset,
      comment: None,
      data: payload,
    })
    idx += 1
  }
  { header, packets, }
}

///|
/// Write a list of frames into a valid classic libpcap binary file.
pub fn write_pcap(
  packets : Array[RawPacket],
  link_type~ : LinkType = Ethernet,
  little_endian~ : Bool = true,
  nanosecond_precision~ : Bool = false,
  snaplen~ : UInt32 = 65535U,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=24 + packets.length() * 96)
  // Always write magic in big-endian byte sequence matching desired endianness
  let magic = match (little_endian, nanosecond_precision) {
    (false, false) => 0xa1b2c3d4U
    (true, false) => 0xd4c3b2a1U
    (false, true) => 0xa1b23c4dU
    (true, true) => 0x4d3cb2a1U
  }
  w.write_u32_be(magic)
  write_u16(w, 2U, little_endian)
  write_u16(w, 4U, little_endian)
  write_u32(w, 0U, little_endian) // thiszone
  write_u32(w, 0U, little_endian) // sigfigs
  write_u32(w, snaplen, little_endian)
  write_u32(w, link_type.to_u32(), little_endian)
  for pkt in packets {
    let sec32 = (pkt.ts_sec & 0xFFFFFFFFUL).to_uint()
    let sub = if nanosecond_precision {
      pkt.ts_nsec
    } else {
      pkt.ts_nsec / 1000U
    }
    let cap_len = pkt.data.length().reinterpret_as_uint()
    let orig_len = if pkt.original_len > cap_len {
      pkt.original_len
    } else {
      cap_len
    }
    write_u32(w, sec32, little_endian)
    write_u32(w, sub, little_endian)
    write_u32(w, cap_len, little_endian)
    write_u32(w, orig_len, little_endian)
    w.write_bytes(pkt.data)
  }
  w.to_bytes()
}

///|
fn write_u16(w : @bin.ByteWriter, v : UInt32, le : Bool) -> Unit {
  if le {
    w.write_u16_le(v)
  } else {
    w.write_u16_be(v)
  }
}

///|
fn write_u32(w : @bin.ByteWriter, v : UInt32, le : Bool) -> Unit {
  if le {
    w.write_u32_le(v)
  } else {
    w.write_u32_be(v)
  }
}

///|
/// Helper constructor for building a `RawPacket` cleanly in generators and tests.
pub fn make_raw_packet(
  index : Int32,
  ts_sec : UInt64,
  ts_nsec : UInt32,
  data : Bytes,
  link_type~ : LinkType = Ethernet,
  comment~ : String? = None,
) -> RawPacket {
  let len = data.length().reinterpret_as_uint()
  {
    index,
    ts_sec,
    ts_nsec,
    interface_id: 0U,
    link_type,
    captured_len: len,
    original_len: len,
    file_offset: 0,
    comment,
    data,
  }
}
