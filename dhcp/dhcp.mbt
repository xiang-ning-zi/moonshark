///|
/// Parsed RFC 2131 DHCPv4 Packet with decoded TLV options.
#derive(Eq, Debug)
pub(all) struct DhcpPacket {
  op : Int32
  htype : Int32
  hlen : Int32
  hops : Int32
  xid : UInt32
  ciaddr : String
  yiaddr : String
  siaddr : String
  giaddr : String
  chaddr : String
  message_type : Int32?
  message_type_name : String
  hostname : String?
  requested_ip : String?
  server_id : String?
  subnet_mask : String?
  router : String?
  dns_servers : Array[String]
  lease_time_sec : UInt32?
  offset : Int32
  length : Int32
}

///|
pub fn dhcp_message_type_name(code : Int32) -> String {
  match code {
    1 => "DISCOVER"
    2 => "OFFER"
    3 => "REQUEST"
    4 => "DECLINE"
    5 => "ACK"
    6 => "NAK"
    7 => "RELEASE"
    8 => "INFORM"
    other => "TYPE(\{other})"
  }
}

///|
pub fn DhcpPacket::summary(self : DhcpPacket) -> String {
  let host_part = match self.hostname {
    Some(h) => " host=\{h}"
    None => ""
  }
  let ip_part = if self.yiaddr != "0.0.0.0" {
    " yiaddr=\{self.yiaddr}"
  } else {
    match self.requested_ip {
      Some(rip) => " req=\{rip}"
      None => ""
    }
  }
  "DHCP \{self.message_type_name} xid=0x\{@bin.hex_byte(((self.xid >> 24) & 0xFFU).to_byte())}\{@bin.hex_byte(((self.xid >> 16) & 0xFFU).to_byte())}\{@bin.hex_byte(((self.xid >> 8) & 0xFFU).to_byte())}\{@bin.hex_byte((self.xid & 0xFFU).to_byte())}\{ip_part}\{host_part}"
}

///|
/// Check whether UDP payload carries the RFC 2131 DHCP magic cookie (`0x63825363`) at byte 236.
pub fn looks_like_dhcp(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 240 || offset < 0 || offset + len > data.length() {
    return false
  }
  data[offset + 236] == b'\x63' &&
  data[offset + 237] == b'\x82' &&
  data[offset + 238] == b'\x53' &&
  data[offset + 239] == b'\x63'
}

///|
fn read_ip4_at(data : Bytes, pos : Int32) -> String {
  let v = (data[pos].to_uint() << 24) |
    (data[pos + 1].to_uint() << 16) |
    (data[pos + 2].to_uint() << 8) |
    data[pos + 3].to_uint()
  @bin.format_ipv4(v)
}

///|
/// Parse an RFC 2131 DHCPv4 message and decode standard TLV options.
pub fn parse_dhcp(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> DhcpPacket raise @bin.ParseError {
  if !looks_like_dhcp(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="missing RFC 2131 DHCP magic cookie (0x63825363)",
    )
  }
  let r = @bin.ByteReader::from_range(data, offset, len)
  let op = r.read_u8_int()
  let htype = r.read_u8_int()
  let hlen = r.read_u8_int()
  let hops = r.read_u8_int()
  let xid = r.read_u32_be()
  r.skip(4) // secs + flags
  let ciaddr = @bin.format_ipv4(r.read_u32_be())
  let yiaddr = @bin.format_ipv4(r.read_u32_be())
  let siaddr = @bin.format_ipv4(r.read_u32_be())
  let giaddr = @bin.format_ipv4(r.read_u32_be())
  let chaddr_off = r.offset()
  let chaddr = @bin.format_mac(data, chaddr_off)
  r.skip(16 + 64 + 128 + 4) // chaddr(16) + sname(64) + file(128) + magic(4)

  let mut message_type : Int32? = None
  let mut hostname : String? = None
  let mut requested_ip : String? = None
  let mut server_id : String? = None
  let mut subnet_mask : String? = None
  let mut router : String? = None
  let dns_servers : Array[String] = []
  let mut lease_time_sec : UInt32? = None

  while r.remaining() >= 1 {
    let code = r.read_u8_int()
    if code == 255 {
      break // End option
    } else if code == 0 {
      continue // Pad
    }
    if r.remaining() < 1 {
      break
    }
    let olen = r.read_u8_int()
    if r.remaining() < olen {
      break
    }
    let val_off = r.offset()
    match code {
      53 => if olen >= 1 { message_type = Some(data[val_off].to_int()) }
      12 => hostname = Some(@bin.bytes_to_ascii_lossy(data, val_off, olen))
      50 => if olen == 4 { requested_ip = Some(read_ip4_at(data, val_off)) }
      54 => if olen == 4 { server_id = Some(read_ip4_at(data, val_off)) }
      1 => if olen == 4 { subnet_mask = Some(read_ip4_at(data, val_off)) }
      3 => if olen >= 4 { router = Some(read_ip4_at(data, val_off)) }
      6 => {
        let mut p = 0
        while p + 4 <= olen {
          dns_servers.push(read_ip4_at(data, val_off + p))
          p += 4
        }
      }
      51 =>
        if olen == 4 {
          let lt = (data[val_off].to_uint() << 24) |
            (data[val_off + 1].to_uint() << 16) |
            (data[val_off + 2].to_uint() << 8) |
            data[val_off + 3].to_uint()
          lease_time_sec = Some(lt)
        }
      _ => ()
    }
    r.skip(olen)
  }

  let message_type_name = match message_type {
    Some(c) => dhcp_message_type_name(c)
    None => if op == 1 { "BOOTREQUEST" } else { "BOOTREPLY" }
  }

  {
    op,
    htype,
    hlen,
    hops,
    xid,
    ciaddr,
    yiaddr,
    siaddr,
    giaddr,
    chaddr,
    message_type,
    message_type_name,
    hostname,
    requested_ip,
    server_id,
    subnet_mask,
    router,
    dns_servers,
    lease_time_sec,
    offset,
    length: len,
  }
}

///|
/// Construct a valid RFC 2131 DHCPv4 packet for testing and diagnostic capture generation.
pub fn build_dhcp_packet(
  op : Int32,
  xid : UInt32,
  chaddr : Bytes,
  msg_type : Int32,
  yiaddr~ : UInt32 = 0U,
  requested_ip~ : UInt32? = None,
  server_id~ : UInt32? = None,
  hostname~ : String? = None,
  lease_time_sec~ : UInt32? = None,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=300)
  w.write_u8(op)
  w.write_u8(1) // Ethernet
  w.write_u8(6) // MAC len
  w.write_u8(0) // hops
  w.write_u32_be(xid)
  w.write_zeros(4) // secs + flags
  w.write_u32_be(0U) // ciaddr
  w.write_u32_be(yiaddr)
  w.write_u32_be(0U) // siaddr
  w.write_u32_be(0U) // giaddr
  w.write_bytes(chaddr)
  w.write_zeros(16 - chaddr.length())
  w.write_zeros(64 + 128) // sname + file
  w.write_u32_be(0x63825363U) // magic cookie

  // Option 53: DHCP Message Type
  w.write_u8(53)
  w.write_u8(1)
  w.write_u8(msg_type)

  match requested_ip {
    Some(ip) => {
      w.write_u8(50)
      w.write_u8(4)
      w.write_u32_be(ip)
    }
    None => ()
  }
  match server_id {
    Some(sid) => {
      w.write_u8(54)
      w.write_u8(4)
      w.write_u32_be(sid)
    }
    None => ()
  }
  match hostname {
    Some(h) => {
      w.write_u8(12)
      w.write_u8(h.length())
      w.write_ascii(h)
    }
    None => ()
  }
  match lease_time_sec {
    Some(lt) => {
      w.write_u8(51)
      w.write_u8(4)
      w.write_u32_be(lt)
    }
    None => ()
  }
  w.write_u8(255) // End
  w.to_bytes()
}
