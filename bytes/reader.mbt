///|
/// Errors raised while parsing binary network captures and protocol frames.
#derive(Eq, Debug)
pub(all) suberror ParseError {
  UnexpectedEof(offset~ : Int32, needed~ : Int32, remaining~ : Int32)
  InvalidHeader(offset~ : Int32, reason~ : String)
  UnsupportedFormat(reason~ : String)
  LimitExceeded(reason~ : String)
}

///|
pub impl Show for ParseError with fn output(self, logger) {
  match self {
    UnexpectedEof(offset~, needed~, remaining~) =>
      logger.write_string(
        "UnexpectedEof(offset=\{offset}, needed=\{needed}, remaining=\{remaining})",
      )
    InvalidHeader(offset~, reason~) =>
      logger.write_string("InvalidHeader(offset=\{offset}, reason=\{reason})")
    UnsupportedFormat(reason~) =>
      logger.write_string("UnsupportedFormat(\{reason})")
    LimitExceeded(reason~) => logger.write_string("LimitExceeded(\{reason})")
  }
}

///|
/// Bounds-checked zero-copy cursor over an immutable `Bytes` buffer.
pub struct ByteReader {
  data : Bytes
  base : Int32
  mut pos : Int32
  end : Int32
}

///|
pub fn ByteReader::new(data : Bytes) -> ByteReader {
  { data, base: 0, pos: 0, end: data.length(), }
}

///|
pub fn ByteReader::from_range(
  data : Bytes,
  start : Int32,
  len : Int32,
) -> ByteReader raise ParseError {
  if start < 0 || len < 0 || start + len > data.length() {
    raise UnexpectedEof(
      offset=start,
      needed=len,
      remaining=data.length() - start,
    )
  }
  { data, base: start, pos: start, end: start + len, }
}

///|
pub fn ByteReader::remaining(self : ByteReader) -> Int32 {
  self.end - self.pos
}

///|
pub fn ByteReader::offset(self : ByteReader) -> Int32 {
  self.pos
}

///|
pub fn ByteReader::relative_offset(self : ByteReader) -> Int32 {
  self.pos - self.base
}

///|
pub fn ByteReader::is_eof(self : ByteReader) -> Bool {
  self.pos >= self.end
}

///|
pub fn ByteReader::ensure(
  self : ByteReader,
  n : Int32,
) -> Unit raise ParseError {
  if n < 0 || self.remaining() < n {
    raise UnexpectedEof(offset=self.pos, needed=n, remaining=self.remaining())
  }
}

///|
pub fn ByteReader::skip(self : ByteReader, n : Int32) -> Unit raise ParseError {
  self.ensure(n)
  self.pos += n
}

///|
pub fn ByteReader::seek_abs(
  self : ByteReader,
  abs_pos : Int32,
) -> Unit raise ParseError {
  if abs_pos < self.base || abs_pos > self.end {
    raise InvalidHeader(offset=abs_pos, reason="seek out of bounds")
  }
  self.pos = abs_pos
}

///|
pub fn ByteReader::peek_u8(self : ByteReader) -> Byte raise ParseError {
  self.ensure(1)
  self.data[self.pos]
}

///|
pub fn ByteReader::read_u8(self : ByteReader) -> Byte raise ParseError {
  self.ensure(1)
  let b = self.data[self.pos]
  self.pos += 1
  b
}

///|
pub fn ByteReader::read_u8_int(self : ByteReader) -> Int32 raise ParseError {
  self.read_u8().to_int()
}

///|
pub fn ByteReader::read_u16_be(self : ByteReader) -> UInt32 raise ParseError {
  self.ensure(2)
  let b0 = self.data[self.pos].to_uint()
  let b1 = self.data[self.pos + 1].to_uint()
  self.pos += 2
  (b0 << 8) | b1
}

///|
pub fn ByteReader::read_u16_le(self : ByteReader) -> UInt32 raise ParseError {
  self.ensure(2)
  let b0 = self.data[self.pos].to_uint()
  let b1 = self.data[self.pos + 1].to_uint()
  self.pos += 2
  b0 | (b1 << 8)
}

///|
pub fn ByteReader::read_u16(
  self : ByteReader,
  little_endian : Bool,
) -> UInt32 raise ParseError {
  if little_endian {
    self.read_u16_le()
  } else {
    self.read_u16_be()
  }
}

///|
pub fn ByteReader::read_u24_be(self : ByteReader) -> UInt32 raise ParseError {
  self.ensure(3)
  let b0 = self.data[self.pos].to_uint()
  let b1 = self.data[self.pos + 1].to_uint()
  let b2 = self.data[self.pos + 2].to_uint()
  self.pos += 3
  (b0 << 16) | (b1 << 8) | b2
}

///|
pub fn ByteReader::read_u32_be(self : ByteReader) -> UInt32 raise ParseError {
  self.ensure(4)
  let b0 = self.data[self.pos].to_uint()
  let b1 = self.data[self.pos + 1].to_uint()
  let b2 = self.data[self.pos + 2].to_uint()
  let b3 = self.data[self.pos + 3].to_uint()
  self.pos += 4
  (b0 << 24) | (b1 << 16) | (b2 << 8) | b3
}

///|
pub fn ByteReader::read_u32_le(self : ByteReader) -> UInt32 raise ParseError {
  self.ensure(4)
  let b0 = self.data[self.pos].to_uint()
  let b1 = self.data[self.pos + 1].to_uint()
  let b2 = self.data[self.pos + 2].to_uint()
  let b3 = self.data[self.pos + 3].to_uint()
  self.pos += 4
  b0 | (b1 << 8) | (b2 << 16) | (b3 << 24)
}

///|
pub fn ByteReader::read_u32(
  self : ByteReader,
  little_endian : Bool,
) -> UInt32 raise ParseError {
  if little_endian {
    self.read_u32_le()
  } else {
    self.read_u32_be()
  }
}

///|
pub fn ByteReader::read_u64_be(self : ByteReader) -> UInt64 raise ParseError {
  let hi = self.read_u32_be().to_uint64()
  let lo = self.read_u32_be().to_uint64()
  (hi << 32) | lo
}

///|
pub fn ByteReader::read_u64_le(self : ByteReader) -> UInt64 raise ParseError {
  let lo = self.read_u32_le().to_uint64()
  let hi = self.read_u32_le().to_uint64()
  (hi << 32) | lo
}

///|
pub fn ByteReader::read_bytes(
  self : ByteReader,
  n : Int32,
) -> Bytes raise ParseError {
  self.ensure(n)
  let buf = @buffer.Buffer::Buffer(capacity=n)
  for i = 0; i < n; i = i + 1 {
    buf.write_byte(self.data[self.pos + i])
  }
  self.pos += n
  buf.to_bytes()
}

///|
pub fn ByteReader::read_remaining(self : ByteReader) -> Bytes {
  let n = self.remaining()
  let buf = @buffer.Buffer::Buffer(capacity=n)
  for i = 0; i < n; i = i + 1 {
    buf.write_byte(self.data[self.pos + i])
  }
  self.pos = self.end
  buf.to_bytes()
}

///|
pub fn ByteReader::sub_reader(
  self : ByteReader,
  n : Int32,
) -> ByteReader raise ParseError {
  self.ensure(n)
  let sub : ByteReader = {
    data: self.data,
    base: self.pos,
    pos: self.pos,
    end: self.pos + n,
  }
  self.pos += n
  sub
}

///|
/// Decode ASCII/Latin-1 bytes safely into a displayable string.
pub fn bytes_to_ascii_lossy(data : Bytes, start : Int32, len : Int32) -> String {
  let sb = StringBuilder()
  let end = if start + len > data.length() {
    data.length()
  } else {
    start + len
  }
  for i = start; i < end; i = i + 1 {
    let b = data[i].to_int()
    if b >= 0x20 && b <= 0x7E {
      sb.write_char(b.unsafe_to_char())
    } else if b == 0x09 || b == 0x0A || b == 0x0D {
      sb.write_char(b.unsafe_to_char())
    } else {
      sb.write_char('.')
    }
  }
  sb.to_string()
}

///|
/// Decode raw ASCII bytes (0x00..0x7F) directly without replacing control chars.
pub fn bytes_to_raw_ascii(data : Bytes, start : Int32, len : Int32) -> String {
  let sb = StringBuilder()
  let end = if start + len > data.length() {
    data.length()
  } else {
    start + len
  }
  for i = start; i < end; i = i + 1 {
    let b = data[i].to_int()
    if b >= 0 && b <= 0x7F {
      sb.write_char(b.unsafe_to_char())
    } else {
      sb.write_char('?')
    }
  }
  sb.to_string()
}
