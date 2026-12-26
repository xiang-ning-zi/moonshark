///|
/// A single parsed ASN.1 DER Tag-Length-Value (TLV) node (zero-copy byte span into source buffer).
#derive(Eq, Debug)
pub(all) struct DerElement {
  tag : Int32
  is_constructed : Bool
  header_offset : Int32
  value_offset : Int32
  value_len : Int32
  next_offset : Int32
}

///|
/// Parse one ASN.1 DER TLV element at `offset` within `[offset, end)`.
pub fn read_der_tlv(
  data : Bytes,
  offset : Int32,
  end : Int32,
) -> DerElement raise @bin.ParseError {
  if offset < 0 || offset + 2 > end || end > data.length() {
    raise @bin.ParseError::UnexpectedEof(
      offset~,
      needed=2,
      remaining=end - offset,
    )
  }
  let tag = data[offset].to_int()
  let is_constructed = (tag & 0x20) != 0
  let len0 = data[offset + 1].to_int()
  let (value_len, value_offset) = if (len0 & 0x80) == 0 {
    (len0, offset + 2)
  } else {
    let nbytes = len0 & 0x7F
    if nbytes == 0 || nbytes > 4 {
      raise @bin.ParseError::InvalidHeader(
        offset=offset + 1,
        reason="unsupported ASN.1 DER length encoding (nbytes=\{nbytes})",
      )
    }
    if offset + 2 + nbytes > end {
      raise @bin.ParseError::UnexpectedEof(
        offset=offset + 2,
        needed=nbytes,
        remaining=end - (offset + 2),
      )
    }
    let mut v = 0
    for i = 0; i < nbytes; i = i + 1 {
      v = (v << 8) | data[offset + 2 + i].to_int()
    }
    if v < 0 {
      raise @bin.ParseError::LimitExceeded(
        reason="ASN.1 DER element length overflow",
      )
    }
    (v, offset + 2 + nbytes)
  }
  let next_offset = value_offset + value_len
  if next_offset > end {
    raise @bin.ParseError::UnexpectedEof(
      offset=value_offset,
      needed=value_len,
      remaining=end - value_offset,
    )
  }
  {
    tag,
    is_constructed,
    header_offset: offset,
    value_offset,
    value_len,
    next_offset,
  }
}

///|
/// Decode all direct child TLV elements inside a constructed ASN.1 DER container.
pub fn read_der_children(
  data : Bytes,
  start : Int32,
  end : Int32,
) -> Array[DerElement] raise @bin.ParseError {
  let out : Array[DerElement] = []
  let mut pos = start
  while pos < end && out.length() < 64 {
    let elem = read_der_tlv(data, pos, end)
    out.push(elem)
    pos = elem.next_offset
  }
  out
}

///|
/// Decode a DER OBJECT IDENTIFIER value slice into dotted-decimal string (e.g. `2.5.4.3`).
pub fn decode_oid(data : Bytes, offset : Int32, len : Int32) -> String {
  if len <= 0 || offset < 0 || offset + len > data.length() {
    return ""
  }
  let first = data[offset].to_int()
  let (arc0, arc1) = if first < 40 {
    (0, first)
  } else if first < 80 {
    (1, first - 40)
  } else {
    (2, first - 80)
  }
  let sb = StringBuilder()
  sb.write_string("\{arc0}.\{arc1}")
  let mut pos = offset + 1
  let end = offset + len
  while pos < end {
    let mut val = 0UL
    let mut steps = 0
    while pos < end && steps < 9 {
      let b = data[pos].to_int()
      pos += 1
      val = (val << 7) | (b & 0x7F).to_uint64()
      steps += 1
      if (b & 0x80) == 0 {
        break
      }
    }
    sb.write_char('.')
    sb.write_string(val.to_string())
  }
  sb.to_string()
}

///|
/// Map well-known X.509 / PKIX OIDs to concise human-readable names.
pub fn oid_name(oid : String) -> String {
  match oid {
    "2.5.4.3" => "CN"
    "2.5.4.6" => "C"
    "2.5.4.7" => "L"
    "2.5.4.8" => "ST"
    "2.5.4.10" => "O"
    "2.5.4.11" => "OU"
    "2.5.29.17" => "subjectAltName"
    "2.5.29.19" => "basicConstraints"
    "1.2.840.113549.1.1.1" => "rsaEncryption"
    "1.2.840.113549.1.1.5" => "sha1WithRSAEncryption"
    "1.2.840.113549.1.1.11" => "sha256WithRSAEncryption"
    "1.2.840.113549.1.1.12" => "sha384WithRSAEncryption"
    "1.2.840.10045.4.3.2" => "ecdsa-with-SHA256"
    "1.2.840.10045.4.3.3" => "ecdsa-with-SHA384"
    "1.3.101.112" => "Ed25519"
    other => other
  }
}

///|
/// Encode a DER TLV wrapper (helper for building valid RFC 5280 DER fixtures).
pub fn encode_der_tlv(tag : Int32, body : Bytes) -> Bytes {
  let n = body.length()
  let w = @bin.ByteWriter::new(capacity=n + 6)
  w.write_u8(tag)
  if n < 128 {
    w.write_u8(n)
  } else if n < 256 {
    w.write_u8(0x81)
    w.write_u8(n)
  } else if n < 65536 {
    w.write_u8(0x82)
    w.write_u16_be(n.reinterpret_as_uint())
  } else {
    w.write_u8(0x83)
    w.write_u24_be(n.reinterpret_as_uint())
  }
  w.write_bytes(body)
  w.to_bytes()
}
