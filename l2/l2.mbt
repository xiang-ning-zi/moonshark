///|
/// IEEE 802.1Q / 802.1ad VLAN Tag.
#derive(Eq, Debug)
pub(all) struct VlanTag {
  tpid : UInt32
  pcp : Int32
  dei : Bool
  vid : Int32
}

///|
/// Parsed Link-Layer (L2) frame metadata with exact byte ranges.
#derive(Eq, Debug)
pub(all) struct LinkFrame {
  link_type : @pcap.LinkType
  src_mac : String
  dst_mac : String
  vlans : Array[VlanTag]
  ethertype : UInt32
  header_offset : Int32
  header_len : Int32
  payload_offset : Int32
  payload_len : Int32
}

///|
/// RFC 826 ARP Packet (IPv4 over Ethernet).
#derive(Eq, Debug)
pub(all) struct ArpPacket {
  hw_type : UInt32
  proto_type : UInt32
  hw_len : Int32
  proto_len : Int32
  opcode : UInt32
  sender_mac : String
  sender_ip : String
  target_mac : String
  target_ip : String
  offset : Int32
  length : Int32
}

///|
pub fn ArpPacket::opcode_name(self : ArpPacket) -> String {
  match self.opcode {
    1U => "Request"
    2U => "Reply"
    3U => "RARP Request"
    4U => "RARP Reply"
    other => "Opcode(\{other})"
  }
}

///|
pub fn ethertype_name(ethertype : UInt32) -> String {
  match ethertype {
    0x0800U => "IPv4"
    0x0806U => "ARP"
    0x86DDU => "IPv6"
    0x8100U => "802.1Q"
    0x88A8U => "802.1ad"
    0x88CCU => "LLDP"
    other => "0x\{other}"
  }
}

///|
/// Dissect L2 frame according to the capture's `LinkType` (Ethernet, VLAN, Linux SLL, Null, RawIP).
pub fn parse_link_frame(
  data : Bytes,
  link_type : @pcap.LinkType,
) -> LinkFrame raise @bin.ParseError {
  let r = @bin.ByteReader::new(data)
  match link_type {
    Ethernet => {
      r.ensure(14)
      let dst_mac = @bin.format_mac(data, 0)
      let src_mac = @bin.format_mac(data, 6)
      r.skip(12)
      let mut etype = r.read_u16_be()
      let vlans : Array[VlanTag] = []
      // Support stacked 802.1Q / 802.1ad QinQ VLAN tags (cap at 4 to prevent abuse)
      while (etype == 0x8100U || etype == 0x88A8U || etype == 0x9100U) &&
            vlans.length() < 4 {
        let tci = r.read_u16_be().reinterpret_as_int()
        let pcp = (tci >> 13) & 0x7
        let dei = ((tci >> 12) & 0x1) != 0
        let vid = tci & 0x0FFF
        vlans.push({ tpid: etype, pcp, dei, vid, })
        etype = r.read_u16_be()
      }
      let hdr_len = r.offset()
      {
        link_type,
        src_mac,
        dst_mac,
        vlans,
        ethertype: etype,
        header_offset: 0,
        header_len: hdr_len,
        payload_offset: hdr_len,
        payload_len: data.length() - hdr_len,
      }
    }
    LinuxSll => {
      // Linux cooked capture v1 (16 bytes)
      r.ensure(16)
      let _pkt_type = r.read_u16_be()
      let _arphrd = r.read_u16_be()
      let addr_len = r.read_u16_be().reinterpret_as_int()
      let src_mac = if addr_len >= 6 {
        @bin.format_mac(data, 6)
      } else {
        "00:00:00:00:00:00"
      }
      r.skip(8)
      let etype = r.read_u16_be()
      {
        link_type,
        src_mac,
        dst_mac: "00:00:00:00:00:00",
        vlans: [],
        ethertype: etype,
        header_offset: 0,
        header_len: 16,
        payload_offset: 16,
        payload_len: data.length() - 16,
      }
    }
    LinuxSll2 => {
      // Linux cooked capture v2 (20 bytes)
      r.ensure(20)
      let etype = r.read_u16_be()
      r.skip(9)
      let addr_len = r.read_u8_int()
      let src_mac = if addr_len >= 6 {
        @bin.format_mac(data, 12)
      } else {
        "00:00:00:00:00:00"
      }
      {
        link_type,
        src_mac,
        dst_mac: "00:00:00:00:00:00",
        vlans: [],
        ethertype: etype,
        header_offset: 0,
        header_len: 20,
        payload_offset: 20,
        payload_len: data.length() - 20,
      }
    }
    NullLoopback => {
      r.ensure(4)
      let af_le = r.read_u32_le()
      let etype = match af_le {
        2U => 0x0800U // AF_INET
        24U | 28U | 30U | 10U => 0x86DDU // AF_INET6 across BSD/macOS/Linux
        _ => 0x0800U
      }
      {
        link_type,
        src_mac: "lo0",
        dst_mac: "lo0",
        vlans: [],
        ethertype: etype,
        header_offset: 0,
        header_len: 4,
        payload_offset: 4,
        payload_len: data.length() - 4,
      }
    }
    RawIp => {
      r.ensure(1)
      let ver = (data[0].to_int() >> 4) & 0x0F
      let etype = if ver == 6 { 0x86DDU } else { 0x0800U }
      {
        link_type,
        src_mac: "raw",
        dst_mac: "raw",
        vlans: [],
        ethertype: etype,
        header_offset: 0,
        header_len: 0,
        payload_offset: 0,
        payload_len: data.length(),
      }
    }
    _ =>
      raise @bin.ParseError::UnsupportedFormat(
        reason="unsupported link-layer type: \{link_type.name()}",
      )
  }
}

///|
/// Parse an RFC 826 ARP packet starting at `offset` within `data`.
pub fn parse_arp(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> ArpPacket raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(28)
  let hw_type = r.read_u16_be()
  let proto_type = r.read_u16_be()
  let hw_len = r.read_u8_int()
  let proto_len = r.read_u8_int()
  let opcode = r.read_u16_be()
  if hw_len != 6 || proto_len != 4 {
    raise @bin.ParseError::UnsupportedFormat(
      reason="non-Ethernet/IPv4 ARP lengths: hw=\{hw_len}, proto=\{proto_len}",
    )
  }
  let smac_off = r.offset()
  let sender_mac = @bin.format_mac(data, smac_off)
  r.skip(6)
  let sender_ip = @bin.format_ipv4(r.read_u32_be())
  let tmac_off = r.offset()
  let target_mac = @bin.format_mac(data, tmac_off)
  r.skip(6)
  let target_ip = @bin.format_ipv4(r.read_u32_be())
  {
    hw_type,
    proto_type,
    hw_len,
    proto_len,
    opcode,
    sender_mac,
    sender_ip,
    target_mac,
    target_ip,
    offset,
    length: 28,
  }
}

///|
/// Build an Ethernet II frame from MAC bytes, EtherType, and L3 payload.
pub fn build_ethernet_frame(
  dst_mac : Bytes,
  src_mac : Bytes,
  ethertype : UInt32,
  payload : Bytes,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=14 + payload.length())
  w.write_bytes(dst_mac)
  w.write_bytes(src_mac)
  w.write_u16_be(ethertype)
  w.write_bytes(payload)
  w.to_bytes()
}
