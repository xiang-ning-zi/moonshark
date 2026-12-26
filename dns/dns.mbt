///|
/// RFC 1035 DNS Question entry.
#derive(Eq, Debug)
pub(all) struct DnsQuestion {
  name : String
  qtype : UInt32
  qclass : UInt32
}

///|
/// RFC 1035 DNS Resource Record (Answer / Authority / Additional).
#derive(Eq, Debug)
pub(all) struct DnsRecord {
  name : String
  rtype : UInt32
  rclass : UInt32
  ttl : UInt32
  rdata_summary : String
}

///|
/// Parsed RFC 1035 DNS Message.
#derive(Eq, Debug)
pub(all) struct DnsMessage {
  tx_id : UInt32
  is_response : Bool
  opcode : Int32
  authoritative : Bool
  truncated : Bool
  recursion_desired : Bool
  recursion_available : Bool
  rcode : Int32
  questions : Array[DnsQuestion]
  answers : Array[DnsRecord]
  authorities : Array[DnsRecord]
  additionals : Array[DnsRecord]
  offset : Int32
  length : Int32
}

///|
pub fn rtype_name(t : UInt32) -> String {
  match t {
    1U => "A"
    2U => "NS"
    5U => "CNAME"
    6U => "SOA"
    12U => "PTR"
    15U => "MX"
    16U => "TXT"
    28U => "AAAA"
    33U => "SRV"
    41U => "OPT"
    65U => "HTTPS"
    256U => "URI"
    257U => "CAA"
    other => "TYPE\{other}"
  }
}

///|
pub fn rcode_name(code : Int32) -> String {
  match code {
    0 => "NOERROR"
    1 => "FORMERR"
    2 => "SERVFAIL"
    3 => "NXDOMAIN"
    4 => "NOTIMP"
    5 => "REFUSED"
    other => "RCODE(\{other})"
  }
}

///|
pub fn DnsMessage::summary(self : DnsMessage) -> String {
  let kind = if self.is_response { "Response" } else { "Query" }
  let qdesc = if self.questions.length() > 0 {
    let q = self.questions[0]
    "\{rtype_name(q.qtype)} \{q.name}"
  } else {
    "(no question)"
  }
  if self.is_response {
    let rc = rcode_name(self.rcode)
    if self.answers.length() > 0 {
      "Standard \{kind} 0x\{@bin.hex_byte(((self.tx_id >> 8) & 0xFFU).to_byte())}\{@bin.hex_byte((self.tx_id & 0xFFU).to_byte())} \{rc} \{qdesc} -> \{self.answers[0].rdata_summary}"
    } else {
      "Standard \{kind} 0x\{@bin.hex_byte(((self.tx_id >> 8) & 0xFFU).to_byte())}\{@bin.hex_byte((self.tx_id & 0xFFU).to_byte())} \{rc} \{qdesc}"
    }
  } else {
    "Standard \{kind} 0x\{@bin.hex_byte(((self.tx_id >> 8) & 0xFFU).to_byte())}\{@bin.hex_byte((self.tx_id & 0xFFU).to_byte())} \{qdesc}"
  }
}

///|
/// Decompress an RFC 1035 domain name with pointer-cycle protection.
/// Returns `(decoded_domain_name, next_offset_after_name_in_packet)`.
fn read_dns_name(
  data : Bytes,
  dns_base : Int32,
  dns_end : Int32,
  start_pos : Int32,
) -> (String, Int32) raise @bin.ParseError {
  let labels : Array[String] = []
  let mut pos = start_pos
  let mut jumped = false
  let mut return_pos = start_pos
  let mut jumps = 0

  while true {
    if pos < dns_base || pos >= dns_end {
      raise @bin.ParseError::UnexpectedEof(
        offset=pos,
        needed=1,
        remaining=dns_end - pos,
      )
    }
    let len_byte = data[pos].to_int()
    if len_byte == 0 {
      if !jumped {
        return_pos = pos + 1
      }
      break
    }
    if (len_byte & 0xC0) == 0xC0 {
      // Compression pointer (2 bytes)
      if pos + 1 >= dns_end {
        raise @bin.ParseError::UnexpectedEof(
          offset=pos,
          needed=2,
          remaining=dns_end - pos,
        )
      }
      let ptr = ((len_byte & 0x3F) << 8) | data[pos + 1].to_int()
      if !jumped {
        return_pos = pos + 2
        jumped = true
      }
      jumps += 1
      if jumps > 32 {
        raise @bin.ParseError::LimitExceeded(
          reason="DNS compression pointer loop detected",
        )
      }
      let target = dns_base + ptr
      if target < dns_base || target >= dns_end {
        raise @bin.ParseError::InvalidHeader(
          offset=pos,
          reason="DNS compression pointer out of bounds: \{ptr}",
        )
      }
      pos = target
    } else if (len_byte & 0xC0) != 0 {
      raise @bin.ParseError::InvalidHeader(
        offset=pos,
        reason="invalid DNS label prefix bits: \{len_byte}",
      )
    } else {
      let label_start = pos + 1
      let label_end = label_start + len_byte
      if label_end > dns_end {
        raise @bin.ParseError::UnexpectedEof(
          offset=label_start,
          needed=len_byte,
          remaining=dns_end - label_start,
        )
      }
      labels.push(@bin.bytes_to_ascii_lossy(data, label_start, len_byte))
      pos = label_end
      if labels.length() > 128 {
        raise @bin.ParseError::LimitExceeded(
          reason="DNS name exceeds maximum label count",
        )
      }
    }
  }
  if labels.length() == 0 {
    return (".", return_pos)
  }
  let sb = StringBuilder()
  for i = 0; i < labels.length(); i = i + 1 {
    if i > 0 {
      sb.write_char('.')
    }
    sb.write_string(labels[i])
  }
  (sb.to_string(), return_pos)
}

///|
fn parse_rdata(
  data : Bytes,
  dns_base : Int32,
  dns_end : Int32,
  rdata_off : Int32,
  rdlen : Int32,
  rtype : UInt32,
) -> String raise @bin.ParseError {
  if rdata_off + rdlen > dns_end {
    raise @bin.ParseError::UnexpectedEof(
      offset=rdata_off,
      needed=rdlen,
      remaining=dns_end - rdata_off,
    )
  }
  match rtype {
    1U =>
      if rdlen == 4 {
        let ip = (data[rdata_off].to_uint() << 24) |
          (data[rdata_off + 1].to_uint() << 16) |
          (data[rdata_off + 2].to_uint() << 8) |
          data[rdata_off + 3].to_uint()
        @bin.format_ipv4(ip)
      } else {
        "invalid-A(\{rdlen}B)"
      }
    28U =>
      if rdlen == 16 {
        @bin.format_ipv6(data, rdata_off)
      } else {
        "invalid-AAAA(\{rdlen}B)"
      }
    2U | 5U | 12U => {
      let (target, _) = read_dns_name(data, dns_base, dns_end, rdata_off)
      target
    }
    6U => {
      // RFC 1035 §3.3.13 SOA: MNAME, RNAME, SERIAL(4), REFRESH(4), RETRY(4), EXPIRE(4), MINIMUM(4)
      let (mname, p1) = read_dns_name(data, dns_base, dns_end, rdata_off)
      let (rname, p2) = read_dns_name(data, dns_base, dns_end, p1)
      if p2 + 4 <= rdata_off + rdlen {
        let serial = (data[p2].to_uint() << 24) |
          (data[p2 + 1].to_uint() << 16) |
          (data[p2 + 2].to_uint() << 8) |
          data[p2 + 3].to_uint()
        "\{mname} \{rname} serial=\{serial}"
      } else {
        "\{mname} \{rname}"
      }
    }
    256U =>
      // RFC 7553 URI: Priority(2) + Weight(2) + Target(remaining)
      if rdlen >= 4 {
        let prio = (data[rdata_off].to_uint() << 8) |
          data[rdata_off + 1].to_uint()
        let weight = (data[rdata_off + 2].to_uint() << 8) |
          data[rdata_off + 3].to_uint()
        let target = @bin.bytes_to_ascii_lossy(data, rdata_off + 4, rdlen - 4)
        "\{prio} \{weight} \"\{target}\""
      } else {
        "invalid-URI"
      }
    257U =>
      // RFC 8659 CAA: Flags(1) + TagLen(1) + Tag + Value
      if rdlen >= 2 {
        let flags = data[rdata_off].to_int()
        let tlen = data[rdata_off + 1].to_int()
        if 2 + tlen <= rdlen {
          let tag = @bin.bytes_to_ascii_lossy(data, rdata_off + 2, tlen)
          let val = @bin.bytes_to_ascii_lossy(
            data,
            rdata_off + 2 + tlen,
            rdlen - 2 - tlen,
          )
          "\{flags} \{tag} \"\{val}\""
        } else {
          "invalid-CAA"
        }
      } else {
        "invalid-CAA"
      }
    15U =>
      if rdlen >= 3 {
        let pref = (data[rdata_off].to_uint() << 8) |
          data[rdata_off + 1].to_uint()
        let (exch, _) = read_dns_name(data, dns_base, dns_end, rdata_off + 2)
        "pref=\{pref} \{exch}"
      } else {
        "invalid-MX"
      }
    16U => {
      let sb = StringBuilder()
      let mut p = rdata_off
      let end = rdata_off + rdlen
      while p < end {
        let slen = data[p].to_int()
        p += 1
        let take = if p + slen <= end { slen } else { end - p }
        sb.write_string(@bin.bytes_to_ascii_lossy(data, p, take))
        p += take
      }
      sb.to_string()
    }
    33U =>
      if rdlen >= 7 {
        let prio = (data[rdata_off].to_uint() << 8) |
          data[rdata_off + 1].to_uint()
        let weight = (data[rdata_off + 2].to_uint() << 8) |
          data[rdata_off + 3].to_uint()
        let port = (data[rdata_off + 4].to_uint() << 8) |
          data[rdata_off + 5].to_uint()
        let (target, _) = read_dns_name(data, dns_base, dns_end, rdata_off + 6)
        "\{prio} \{weight} \{port} \{target}"
      } else {
        "invalid-SRV"
      }
    _ => "(\{rdlen} bytes)"
  }
}

///|
fn parse_rr_section(
  data : Bytes,
  dns_base : Int32,
  dns_end : Int32,
  start_pos : Int32,
  count : Int32,
) -> (Array[DnsRecord], Int32) raise @bin.ParseError {
  let out : Array[DnsRecord] = []
  let mut pos = start_pos
  for _i = 0; _i < count; _i = _i + 1 {
    if pos >= dns_end {
      break
    }
    let (name, after_name) = read_dns_name(data, dns_base, dns_end, pos)
    if after_name + 10 > dns_end {
      raise @bin.ParseError::UnexpectedEof(
        offset=after_name,
        needed=10,
        remaining=dns_end - after_name,
      )
    }
    let rtype = (data[after_name].to_uint() << 8) |
      data[after_name + 1].to_uint()
    let rclass = (data[after_name + 2].to_uint() << 8) |
      data[after_name + 3].to_uint()
    let ttl = (data[after_name + 4].to_uint() << 24) |
      (data[after_name + 5].to_uint() << 16) |
      (data[after_name + 6].to_uint() << 8) |
      data[after_name + 7].to_uint()
    let rdlen = ((data[after_name + 8].to_uint() << 8) |
    data[after_name + 9].to_uint()).reinterpret_as_int()
    let rdata_off = after_name + 10
    let rdata_summary = parse_rdata(
      data, dns_base, dns_end, rdata_off, rdlen, rtype,
    )
    out.push({ name, rtype, rclass, ttl, rdata_summary, })
    pos = rdata_off + rdlen
  }
  (out, pos)
}

///|
/// Parse an RFC 1035 DNS message starting at `offset` within `data`.
pub fn parse_dns(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> DnsMessage raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(12)
  let tx_id = r.read_u16_be()
  let flags = r.read_u16_be().reinterpret_as_int()
  let qdcount = r.read_u16_be().reinterpret_as_int()
  let ancount = r.read_u16_be().reinterpret_as_int()
  let nscount = r.read_u16_be().reinterpret_as_int()
  let arcount = r.read_u16_be().reinterpret_as_int()

  let dns_end = offset + len
  let mut pos = offset + 12
  let questions : Array[DnsQuestion] = []
  for _i = 0; _i < qdcount; _i = _i + 1 {
    let (name, after_name) = read_dns_name(data, offset, dns_end, pos)
    if after_name + 4 > dns_end {
      raise @bin.ParseError::UnexpectedEof(
        offset=after_name,
        needed=4,
        remaining=dns_end - after_name,
      )
    }
    let qtype = (data[after_name].to_uint() << 8) |
      data[after_name + 1].to_uint()
    let qclass = (data[after_name + 2].to_uint() << 8) |
      data[after_name + 3].to_uint()
    questions.push({ name, qtype, qclass, })
    pos = after_name + 4
  }

  let (answers, pos1) = parse_rr_section(data, offset, dns_end, pos, ancount)
  let (authorities, pos2) = parse_rr_section(
    data, offset, dns_end, pos1, nscount,
  )
  let (additionals, _) = parse_rr_section(data, offset, dns_end, pos2, arcount)

  {
    tx_id,
    is_response: (flags & 0x8000) != 0,
    opcode: (flags >> 11) & 0x0F,
    authoritative: (flags & 0x0400) != 0,
    truncated: (flags & 0x0200) != 0,
    recursion_desired: (flags & 0x0100) != 0,
    recursion_available: (flags & 0x0080) != 0,
    rcode: flags & 0x000F,
    questions,
    answers,
    authorities,
    additionals,
    offset,
    length: len,
  }
}

///|
fn write_dns_name(w : @bin.ByteWriter, domain : String) -> Unit {
  let label = StringBuilder()
  let flush = fn() {
    let s = label.to_string()
    if s.length() > 0 {
      w.write_u8(s.length())
      w.write_ascii(s)
      label.reset()
    }
  }
  for c in domain {
    if c == '.' {
      flush()
    } else {
      label.write_char(c)
    }
  }
  flush()
  w.write_u8(0)
}

///|
/// Build an RFC 1035 DNS standard query message.
pub fn build_dns_query(
  tx_id : UInt32,
  domain : String,
  qtype : UInt32,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=64)
  w.write_u16_be(tx_id)
  w.write_u16_be(0x0100U) // RD=1
  w.write_u16_be(1U) // QDCOUNT=1
  w.write_u16_be(0U)
  w.write_u16_be(0U)
  w.write_u16_be(0U)
  write_dns_name(w, domain)
  w.write_u16_be(qtype)
  w.write_u16_be(1U) // IN
  w.to_bytes()
}

///|
/// Build an RFC 1035 DNS response (supports NOERROR with compressed A answer, or NXDOMAIN).
pub fn build_dns_response_a(
  tx_id : UInt32,
  domain : String,
  rcode : Int32,
  answer_ip : UInt32?,
  ttl~ : UInt32 = 300U,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=96)
  w.write_u16_be(tx_id)
  let flags = (0x8180 | (rcode & 0x0F)).reinterpret_as_uint()
  w.write_u16_be(flags)
  w.write_u16_be(1U)
  w.write_u16_be(if answer_ip is Some(_) { 1U } else { 0U })
  w.write_u16_be(0U)
  w.write_u16_be(0U)
  write_dns_name(w, domain)
  w.write_u16_be(1U) // A
  w.write_u16_be(1U) // IN
  match answer_ip {
    Some(ip) => {
      // Compression pointer to offset 12 (0xC00C)
      w.write_u16_be(0xC00CU)
      w.write_u16_be(1U) // A
      w.write_u16_be(1U) // IN
      w.write_u32_be(ttl)
      w.write_u16_be(4U)
      w.write_u32_be(ip)
    }
    None => ()
  }
  w.to_bytes()
}
