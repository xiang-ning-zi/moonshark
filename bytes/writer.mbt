///|
/// Ergonomic binary writer for constructing PCAP/PCAPNG captures and RFC test frames.
pub struct ByteWriter {
  buf : @buffer.Buffer
}

///|
pub fn ByteWriter::new(capacity~ : Int32 = 256) -> ByteWriter {
  { buf: @buffer.Buffer::Buffer(capacity~), }
}

///|
pub fn ByteWriter::len(self : ByteWriter) -> Int32 {
  self.buf.length()
}

///|
pub fn ByteWriter::write_u8(self : ByteWriter, v : Int32) -> Unit {
  self.buf.write_byte((v & 0xFF).to_byte())
}

///|
pub fn ByteWriter::write_byte(self : ByteWriter, b : Byte) -> Unit {
  self.buf.write_byte(b)
}

///|
pub fn ByteWriter::write_u16_be(self : ByteWriter, v : UInt32) -> Unit {
  self.buf.write_byte(((v >> 8) & 0xFFU).to_byte())
  self.buf.write_byte((v & 0xFFU).to_byte())
}

///|
pub fn ByteWriter::write_u16_le(self : ByteWriter, v : UInt32) -> Unit {
  self.buf.write_byte((v & 0xFFU).to_byte())
  self.buf.write_byte(((v >> 8) & 0xFFU).to_byte())
}

///|
pub fn ByteWriter::write_u24_be(self : ByteWriter, v : UInt32) -> Unit {
  self.buf.write_byte(((v >> 16) & 0xFFU).to_byte())
  self.buf.write_byte(((v >> 8) & 0xFFU).to_byte())
  self.buf.write_byte((v & 0xFFU).to_byte())
}

///|
pub fn ByteWriter::write_u32_be(self : ByteWriter, v : UInt32) -> Unit {
  self.buf.write_byte(((v >> 24) & 0xFFU).to_byte())
  self.buf.write_byte(((v >> 16) & 0xFFU).to_byte())
  self.buf.write_byte(((v >> 8) & 0xFFU).to_byte())
  self.buf.write_byte((v & 0xFFU).to_byte())
}

///|
pub fn ByteWriter::write_u32_le(self : ByteWriter, v : UInt32) -> Unit {
  self.buf.write_byte((v & 0xFFU).to_byte())
  self.buf.write_byte(((v >> 8) & 0xFFU).to_byte())
  self.buf.write_byte(((v >> 16) & 0xFFU).to_byte())
  self.buf.write_byte(((v >> 24) & 0xFFU).to_byte())
}

///|
pub fn ByteWriter::write_u64_be(self : ByteWriter, v : UInt64) -> Unit {
  self.write_u32_be(((v >> 32) & 0xFFFFFFFFUL).to_uint())
  self.write_u32_be((v & 0xFFFFFFFFUL).to_uint())
}

///|
pub fn ByteWriter::write_u64_le(self : ByteWriter, v : UInt64) -> Unit {
  self.write_u32_le((v & 0xFFFFFFFFUL).to_uint())
  self.write_u32_le(((v >> 32) & 0xFFFFFFFFUL).to_uint())
}

///|
pub fn ByteWriter::write_bytes(self : ByteWriter, data : Bytes) -> Unit {
  for i = 0; i < data.length(); i = i + 1 {
    self.buf.write_byte(data[i])
  }
}

///|
pub fn ByteWriter::write_ascii(self : ByteWriter, s : String) -> Unit {
  for c in s {
    let code = c.to_int()
    self.buf.write_byte((code & 0xFF).to_byte())
  }
}

///|
pub fn ByteWriter::write_zeros(self : ByteWriter, count : Int32) -> Unit {
  for _i = 0; _i < count; _i = _i + 1 {
    self.buf.write_byte(b'\x00')
  }
}

///|
pub fn ByteWriter::to_bytes(self : ByteWriter) -> Bytes {
  self.buf.to_bytes()
}

///|
/// Convert a single nibble (0..15) to lowercase hex char.
fn hex_nibble(n : Int32) -> Char {
  let d = n & 0x0F
  if d < 10 {
    (48 + d).unsafe_to_char()
  } else {
    (87 + d).unsafe_to_char()
  }
}

///|
/// Format a byte as two lowercase hex digits (e.g. "0a").
pub fn hex_byte(b : Byte) -> String {
  let v = b.to_int()
  let sb = StringBuilder()
  sb.write_char(hex_nibble(v >> 4))
  sb.write_char(hex_nibble(v & 0x0F))
  sb.to_string()
}

///|
/// Convert bytes to lowercase hex string.
pub fn to_hex(data : Bytes) -> String {
  let sb = StringBuilder()
  for i = 0; i < data.length(); i = i + 1 {
    let v = data[i].to_int()
    sb.write_char(hex_nibble(v >> 4))
    sb.write_char(hex_nibble(v & 0x0F))
  }
  sb.to_string()
}

///|
fn parse_hex_char(c : Char) -> Int32? {
  let code = c.to_int()
  if code >= 48 && code <= 57 {
    Some(code - 48)
  } else if code >= 97 && code <= 102 {
    Some(code - 87)
  } else if code >= 65 && code <= 70 {
    Some(code - 55)
  } else {
    None
  }
}

///|
/// Parse a hex string (ignoring spaces, colons, hyphens, and newlines) into `Bytes`.
pub fn from_hex(hex : String) -> Bytes raise ParseError {
  let nibbles : Array[Int32] = []
  let mut idx = 0
  for c in hex {
    if c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == ':' || c == '-' {
      idx += 1
      continue
    }
    match parse_hex_char(c) {
      Some(v) => nibbles.push(v)
      None =>
        raise InvalidHeader(offset=idx, reason="invalid hex character: \{c}")
    }
    idx += 1
  }
  if nibbles.length() % 2 != 0 {
    raise InvalidHeader(offset=idx, reason="odd number of hex nibbles")
  }
  let out = ByteWriter::new(capacity=nibbles.length() / 2)
  for i = 0; i < nibbles.length(); i = i + 2 {
    out.write_u8((nibbles[i] << 4) | nibbles[i + 1])
  }
  out.to_bytes()
}

///|
/// Format 6 bytes at `offset` as standard colon-separated MAC address (`aa:bb:cc:dd:ee:ff`).
pub fn format_mac(data : Bytes, offset : Int32) -> String {
  if offset < 0 || offset + 6 > data.length() {
    return "00:00:00:00:00:00"
  }
  let sb = StringBuilder()
  for i = 0; i < 6; i = i + 1 {
    if i > 0 {
      sb.write_char(':')
    }
    let v = data[offset + i].to_int()
    sb.write_char(hex_nibble(v >> 4))
    sb.write_char(hex_nibble(v & 0x0F))
  }
  sb.to_string()
}

///|
/// Format a big-endian 32-bit IPv4 address as dotted-quad string.
pub fn format_ipv4(ip : UInt32) -> String {
  let a = (ip >> 24) & 0xFFU
  let b = (ip >> 16) & 0xFFU
  let c = (ip >> 8) & 0xFFU
  let d = ip & 0xFFU
  "\{a}.\{b}.\{c}.\{d}"
}

///|
/// Parse dotted-quad IPv4 address into big-endian UInt32.
pub fn parse_ipv4(s : String) -> UInt32? {
  let parts : Array[UInt32] = []
  let mut cur : UInt32 = 0U
  let mut has_digit = false
  for c in s {
    if c == '.' {
      if !has_digit || cur > 255U {
        return None
      }
      parts.push(cur)
      cur = 0U
      has_digit = false
    } else if c >= '0' && c <= '9' {
      has_digit = true
      cur = cur * 10U + (c.to_int() - 48).reinterpret_as_uint()
      if cur > 255U {
        return None
      }
    } else {
      return None
    }
  }
  if !has_digit || cur > 255U {
    return None
  }
  parts.push(cur)
  if parts.length() != 4 {
    return None
  }
  Some((parts[0] << 24) | (parts[1] << 16) | (parts[2] << 8) | parts[3])
}

///|
/// Format 16 bytes at `offset` as RFC 5952 compressed IPv6 string.
pub fn format_ipv6(data : Bytes, offset : Int32) -> String {
  if offset < 0 || offset + 16 > data.length() {
    return "::"
  }
  let groups : Array[Int32] = []
  for i = 0; i < 8; i = i + 1 {
    let hi = data[offset + i * 2].to_int()
    let lo = data[offset + i * 2 + 1].to_int()
    groups.push((hi << 8) | lo)
  }
  // Find longest run of consecutive zero groups (length >= 2)
  let mut best_start = -1
  let mut best_len = 0
  let mut cur_start = -1
  let mut cur_len = 0
  for i = 0; i < 8; i = i + 1 {
    if groups[i] == 0 {
      if cur_start == -1 {
        cur_start = i
        cur_len = 1
      } else {
        cur_len += 1
      }
      if cur_len > best_len && cur_len >= 2 {
        best_start = cur_start
        best_len = cur_len
      }
    } else {
      cur_start = -1
      cur_len = 0
    }
  }
  let sb = StringBuilder()
  let mut i = 0
  while i < 8 {
    if i == best_start {
      sb.write_string("::")
      i += best_len
      continue
    }
    if i > 0 && !(best_start >= 0 && i == best_start + best_len) {
      sb.write_char(':')
    }
    write_hex_u16_compact(sb, groups[i])
    i += 1
  }
  sb.to_string()
}

///|
fn write_hex_u16_compact(sb : StringBuilder, v : Int32) -> Unit {
  if v == 0 {
    sb.write_char('0')
    return
  }
  let mut started = false
  for shift = 12; shift >= 0; shift = shift - 4 {
    let nib = (v >> shift) & 0x0F
    if nib != 0 || started {
      started = true
      sb.write_char(hex_nibble(nib))
    }
  }
}

///|
/// Format classic 16-byte-per-line Wireshark hex + ASCII dump.
pub fn format_hex_dump(data : Bytes, base_offset~ : Int32 = 0) -> String {
  let sb = StringBuilder()
  let n = data.length()
  for row = 0; row < n; row = row + 16 {
    let addr = base_offset + row
    for shift = 12; shift >= 0; shift = shift - 4 {
      sb.write_char(hex_nibble((addr >> shift) & 0x0F))
    }
    sb.write_string("  ")
    for col = 0; col < 16; col = col + 1 {
      if col == 8 {
        sb.write_char(' ')
      }
      if row + col < n {
        let v = data[row + col].to_int()
        sb.write_char(hex_nibble(v >> 4))
        sb.write_char(hex_nibble(v & 0x0F))
        sb.write_char(' ')
      } else {
        sb.write_string("   ")
      }
    }
    sb.write_string(" |")
    for col = 0; col < 16; col = col + 1 {
      if row + col < n {
        let v = data[row + col].to_int()
        if v >= 0x20 && v <= 0x7E {
          sb.write_char(v.unsafe_to_char())
        } else {
          sb.write_char('.')
        }
      }
    }
    sb.write_char('|')
    if row + 16 < n {
      sb.write_char('\n')
    }
  }
  sb.to_string()
}
