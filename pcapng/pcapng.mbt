///|
/// PCAPNG Section Header metadata (Block Type 0x0A0D0D0A).
#derive(Eq, Debug)
pub(all) struct SectionInfo {
  little_endian : Bool
  major_version : UInt32
  minor_version : UInt32
  hardware : String?
  os : String?
  user_appl : String?
  comment : String?
}

///|
/// PCAPNG Interface Description metadata (Block Type 0x00000001).
#derive(Eq, Debug)
pub(all) struct InterfaceInfo {
  id : UInt32
  link_type : @pcap.LinkType
  snaplen : UInt32
  name : String?
  description : String?
  /// Raw if_tsresol option byte (default 6 => 10^-6 s = microseconds).
  ts_resol : Int32
}

///|
/// Parsed PCAPNG capture with sections, interfaces, and normalized packets.
#derive(Eq, Debug)
pub(all) struct PcapngCapture {
  sections : Array[SectionInfo]
  interfaces : Array[InterfaceInfo]
  packets : Array[@pcap.RawPacket]
}

///|
/// Unified capture format enum returned by `parse_any_capture`.
#derive(Eq, Debug)
pub(all) enum CaptureFormat {
  ClassicPcap
  PcapNg
}

///|
/// Unified capture container normalizing classic PCAP and PCAPNG into one view.
#derive(Eq, Debug)
pub(all) struct UnifiedCapture {
  format : CaptureFormat
  sections : Array[SectionInfo]
  interfaces : Array[InterfaceInfo]
  packets : Array[@pcap.RawPacket]
}

///|
/// Check whether raw bytes start with PCAPNG Section Header Block magic (0x0A0D0D0A).
pub fn is_pcapng(data : Bytes) -> Bool {
  if data.length() < 12 {
    return false
  }
  data[0] == b'\x0a' &&
  data[1] == b'\x0d' &&
  data[2] == b'\x0d' &&
  data[3] == b'\x0a'
}

///|
fn align4(n : Int32) -> Int32 {
  let rem = n % 4
  if rem == 0 {
    n
  } else {
    n + (4 - rem)
  }
}

///|
fn parse_options(
  r : @bin.ByteReader,
  le : Bool,
) -> Array[(UInt32, Bytes)] raise @bin.ParseError {
  let opts : Array[(UInt32, Bytes)] = []
  while r.remaining() >= 4 {
    let code = r.read_u16(le)
    let len = r.read_u16(le).reinterpret_as_int()
    if code == 0U {
      break
    }
    let val = r.read_bytes(len)
    let pad = align4(len) - len
    if pad > 0 && r.remaining() >= pad {
      r.skip(pad)
    }
    opts.push((code, val))
  }
  opts
}

///|
fn convert_pcapng_ts(ts_raw : UInt64, ts_resol : Int32) -> (UInt64, UInt32) {
  let is_binary = (ts_resol & 0x80) != 0
  let exp = ts_resol & 0x7F
  if !is_binary {
    // 10^-exp seconds
    if exp == 6 {
      let sec = ts_raw / 1_000_000UL
      let rem_us = (ts_raw % 1_000_000UL).to_uint()
      return (sec, rem_us * 1_000U)
    } else if exp == 9 {
      let sec = ts_raw / 1_000_000_000UL
      let rem_ns = (ts_raw % 1_000_000_000UL).to_uint()
      return (sec, rem_ns)
    } else if exp == 3 {
      let sec = ts_raw / 1_000UL
      let rem_ms = (ts_raw % 1_000UL).to_uint()
      return (sec, rem_ms * 1_000_000U)
    } else if exp == 0 {
      return (ts_raw, 0U)
    } else {
      let mut scale : UInt64 = 1UL
      let clamped = if exp > 12 { 12 } else { exp }
      for _i = 0; _i < clamped; _i = _i + 1 {
        scale = scale * 10UL
      }
      let sec = ts_raw / scale
      let frac = ts_raw % scale
      let nsec = if clamped < 9 {
        let mut mul : UInt64 = 1UL
        for _i = 0; _i < 9 - clamped; _i = _i + 1 {
          mul = mul * 10UL
        }
        (frac * mul).to_uint()
      } else {
        let mut div : UInt64 = 1UL
        for _i = 0; _i < clamped - 9; _i = _i + 1 {
          div = div * 10UL
        }
        (frac / div).to_uint()
      }
      return (sec, nsec)
    }
  } else {
    // 2^-exp seconds
    let shift = if exp > 30 { 30 } else { exp }
    let sec = ts_raw >> shift
    let mask = (1UL << shift) - 1UL
    let frac = ts_raw & mask
    let nsec = ((frac * 1_000_000_000UL) >> shift).to_uint()
    (sec, nsec)
  }
}

///|
/// Parse a PCAPNG capture file supporting SHB, IDB, EPB, SPB, and options.
pub fn parse_pcapng(data : Bytes) -> PcapngCapture raise @bin.ParseError {
  if !is_pcapng(data) {
    raise @bin.ParseError::InvalidHeader(
      offset=0,
      reason="missing PCAPNG Section Header Block magic (0x0A0D0D0A)",
    )
  }
  let r = @bin.ByteReader::new(data)
  let sections : Array[SectionInfo] = []
  let interfaces : Array[InterfaceInfo] = []
  let packets : Array[@pcap.RawPacket] = []
  let mut le = true
  let mut pkt_idx = 1

  while r.remaining() >= 12 {
    let block_start = r.offset()
    let raw_type_be = r.read_u32_be()
    let is_shb = raw_type_be == 0x0A0D0D0AU
    if is_shb {
      // Peek byte-order magic at block_start + 8 to determine section endianness
      if block_start + 12 > data.length() {
        raise @bin.ParseError::UnexpectedEof(
          offset=block_start,
          needed=12,
          remaining=data.length() - block_start,
        )
      }
      let bom_be = (data[block_start + 8].to_uint() << 24) |
        (data[block_start + 9].to_uint() << 16) |
        (data[block_start + 10].to_uint() << 8) |
        data[block_start + 11].to_uint()
      if bom_be == 0x4D3C2B1AU {
        le = true
      } else if bom_be == 0x1A2B3C4DU {
        le = false
      } else {
        raise @bin.ParseError::InvalidHeader(
          offset=block_start + 8,
          reason="invalid PCAPNG byte-order magic: 0x\{bom_be}",
        )
      }
    }
    let block_type = if is_shb {
      0x0A0D0D0AU
    } else if le {
      // Re-interpret raw_type_be as little-endian
      ((raw_type_be & 0xFFU) << 24) |
      (((raw_type_be >> 8) & 0xFFU) << 16) |
      (((raw_type_be >> 16) & 0xFFU) << 8) |
      ((raw_type_be >> 24) & 0xFFU)
    } else {
      raw_type_be
    }
    let block_len = r.read_u32(le).reinterpret_as_int()
    if block_len < 12 || block_len % 4 != 0 {
      raise @bin.ParseError::InvalidHeader(
        offset=block_start,
        reason="invalid PCAPNG block length: \{block_len}",
      )
    }
    let body_len = block_len - 12
    let body = r.sub_reader(body_len)
    let trailing_len = r.read_u32(le).reinterpret_as_int()
    if trailing_len != block_len {
      raise @bin.ParseError::InvalidHeader(
        offset=block_start + block_len - 4,
        reason="PCAPNG trailing length mismatch: \{trailing_len} != \{block_len}",
      )
    }

    match block_type {
      0x0A0D0D0AU => {
        // Section Header Block
        let _bom = body.read_u32(le)
        let major_version = body.read_u16(le)
        let minor_version = body.read_u16(le)
        let _section_len = body.read_u64_le() // signed 64-bit, may be -1
        let opts = parse_options(body, le)
        let mut hardware : String? = None
        let mut os : String? = None
        let mut user_appl : String? = None
        let mut comment : String? = None
        for opt in opts {
          let (code, val) = opt
          let text = @bin.bytes_to_ascii_lossy(val, 0, val.length())
          match code {
            1U => comment = Some(text)
            2U => hardware = Some(text)
            3U => os = Some(text)
            4U => user_appl = Some(text)
            _ => ()
          }
        }
        sections.push({
          little_endian: le,
          major_version,
          minor_version,
          hardware,
          os,
          user_appl,
          comment,
        })
      }
      0x00000001U => {
        // Interface Description Block (IDB)
        let link_u16 = body.read_u16(le)
        let _reserved = body.read_u16(le)
        let snaplen = body.read_u32(le)
        let opts = parse_options(body, le)
        let mut name : String? = None
        let mut description : String? = None
        let mut ts_resol = 6
        for opt in opts {
          let (code, val) = opt
          match code {
            2U => name = Some(@bin.bytes_to_ascii_lossy(val, 0, val.length()))
            3U =>
              description = Some(
                @bin.bytes_to_ascii_lossy(val, 0, val.length()),
              )
            9U => if val.length() >= 1 { ts_resol = val[0].to_int() }
            _ => ()
          }
        }
        let id = interfaces.length().reinterpret_as_uint()
        interfaces.push({
          id,
          link_type: @pcap.LinkType::from_u32(link_u16),
          snaplen,
          name,
          description,
          ts_resol,
        })
      }
      0x00000006U => {
        // Enhanced Packet Block (EPB)
        let iface_id = body.read_u32(le)
        let ts_high = body.read_u32(le).to_uint64()
        let ts_low = body.read_u32(le).to_uint64()
        let captured_len = body.read_u32(le)
        let original_len = body.read_u32(le)
        let cap_int = captured_len.reinterpret_as_int()
        let payload_offset = body.offset()
        let payload = body.read_bytes(cap_int)
        let pad = align4(cap_int) - cap_int
        if pad > 0 && body.remaining() >= pad {
          body.skip(pad)
        }
        let opts = parse_options(body, le)
        let mut comment : String? = None
        for opt in opts {
          if opt.0 == 1U {
            comment = Some(@bin.bytes_to_ascii_lossy(opt.1, 0, opt.1.length()))
          }
        }
        let iface_idx = iface_id.reinterpret_as_int()
        let (link_type, ts_resol) = if iface_idx >= 0 &&
          iface_idx < interfaces.length() {
          (interfaces[iface_idx].link_type, interfaces[iface_idx].ts_resol)
        } else {
          (@pcap.LinkType::Ethernet, 6)
        }
        let ts_raw = (ts_high << 32) | ts_low
        let (ts_sec, ts_nsec) = convert_pcapng_ts(ts_raw, ts_resol)
        packets.push({
          index: pkt_idx,
          ts_sec,
          ts_nsec,
          interface_id: iface_id,
          link_type,
          captured_len,
          original_len,
          file_offset: payload_offset,
          comment,
          data: payload,
        })
        pkt_idx += 1
      }
      0x00000003U => {
        // Simple Packet Block (SPB)
        let original_len = body.read_u32(le)
        let payload_offset = body.offset()
        let avail = body.remaining()
        let orig_int = original_len.reinterpret_as_int()
        let cap_int = if orig_int < avail { orig_int } else { avail }
        let payload = body.read_bytes(cap_int)
        let link_type = if interfaces.length() > 0 {
          interfaces[0].link_type
        } else {
          @pcap.LinkType::Ethernet
        }
        packets.push({
          index: pkt_idx,
          ts_sec: 0UL,
          ts_nsec: 0U,
          interface_id: 0U,
          link_type,
          captured_len: cap_int.reinterpret_as_uint(),
          original_len,
          file_offset: payload_offset,
          comment: None,
          data: payload,
        })
        pkt_idx += 1
      }
      _ => () // Skip ISB, Name Resolution Block, Custom Blocks cleanly
    }
  }
  { sections, interfaces, packets, }
}

///|
fn write_block(w : @bin.ByteWriter, block_type : UInt32, body : Bytes) -> Unit {
  let pad = align4(body.length()) - body.length()
  let total_len = (12 + body.length() + pad).reinterpret_as_uint()
  w.write_u32_le(block_type)
  w.write_u32_le(total_len)
  w.write_bytes(body)
  w.write_zeros(pad)
  w.write_u32_le(total_len)
}

///|
fn write_opt_str(w : @bin.ByteWriter, code : UInt32, s : String) -> Unit {
  let len = s.length()
  w.write_u16_le(code)
  w.write_u16_le(len.reinterpret_as_uint())
  w.write_ascii(s)
  w.write_zeros(align4(len) - len)
}

///|
fn write_opt_end(w : @bin.ByteWriter) -> Unit {
  w.write_u16_le(0U)
  w.write_u16_le(0U)
}

///|
/// Write normalized packets into a valid little-endian PCAPNG file with nanosecond precision.
pub fn write_pcapng(
  packets : Array[@pcap.RawPacket],
  link_type~ : @pcap.LinkType = Ethernet,
  if_name~ : String = "eth0",
  user_appl~ : String = "MoonShark/0.1",
) -> Bytes {
  let out = @bin.ByteWriter::new(capacity=256 + packets.length() * 128)
  // 1. Section Header Block
  let shb = @bin.ByteWriter::new(capacity=64)
  shb.write_u32_le(0x1A2B3C4DU)
  shb.write_u16_le(1U)
  shb.write_u16_le(0U)
  shb.write_u64_le(0xFFFFFFFFFFFFFFFFUL)
  write_opt_str(shb, 4U, user_appl)
  write_opt_end(shb)
  write_block(out, 0x0A0D0D0AU, shb.to_bytes())

  // 2. Interface Description Block (nanosecond ts_resol = 9)
  let idb = @bin.ByteWriter::new(capacity=64)
  idb.write_u16_le(link_type.to_u32())
  idb.write_u16_le(0U)
  idb.write_u32_le(65535U)
  write_opt_str(idb, 2U, if_name)
  // if_tsresol = 9 (10^-9 s)
  idb.write_u16_le(9U)
  idb.write_u16_le(1U)
  idb.write_u8(9)
  idb.write_zeros(3)
  write_opt_end(idb)
  write_block(out, 0x00000001U, idb.to_bytes())

  // 3. Enhanced Packet Blocks
  for pkt in packets {
    let epb = @bin.ByteWriter::new(capacity=32 + pkt.data.length())
    epb.write_u32_le(pkt.interface_id)
    let ts_ns = pkt.ts_sec * 1_000_000_000UL + pkt.ts_nsec.to_uint64()
    epb.write_u32_le(((ts_ns >> 32) & 0xFFFFFFFFUL).to_uint())
    epb.write_u32_le((ts_ns & 0xFFFFFFFFUL).to_uint())
    let cap_len = pkt.data.length().reinterpret_as_uint()
    let orig_len = if pkt.original_len > cap_len {
      pkt.original_len
    } else {
      cap_len
    }
    epb.write_u32_le(cap_len)
    epb.write_u32_le(orig_len)
    epb.write_bytes(pkt.data)
    epb.write_zeros(align4(pkt.data.length()) - pkt.data.length())
    match pkt.comment {
      Some(c) => {
        write_opt_str(epb, 1U, c)
        write_opt_end(epb)
      }
      None => ()
    }
    write_block(out, 0x00000006U, epb.to_bytes())
  }
  out.to_bytes()
}

///|
/// Auto-detect classic PCAP or PCAPNG and return a unified capture representation.
pub fn parse_any_capture(data : Bytes) -> UnifiedCapture raise @bin.ParseError {
  if is_pcapng(data) {
    let ng = parse_pcapng(data)
    {
      format: PcapNg,
      sections: ng.sections,
      interfaces: ng.interfaces,
      packets: ng.packets,
    }
  } else if @pcap.is_classic_pcap(data) {
    let classic = @pcap.parse_pcap(data)
    let iface : InterfaceInfo = {
      id: 0U,
      link_type: classic.header.link_type,
      snaplen: classic.header.snaplen,
      name: Some("capture0"),
      description: None,
      ts_resol: if classic.header.nanosecond_precision {
        9
      } else {
        6
      },
    }
    {
      format: ClassicPcap,
      sections: [],
      interfaces: [iface],
      packets: classic.packets,
    }
  } else {
    raise @bin.ParseError::UnsupportedFormat(
      reason="input is neither classic PCAP nor PCAPNG",
    )
  }
}
