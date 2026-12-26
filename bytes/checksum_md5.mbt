///|
/// Compute RFC 1071 16-bit one's complement Internet Checksum over a slice of `Bytes`.
pub fn internet_checksum(data : Bytes, start : Int32, len : Int32) -> UInt32 {
  let mut sum : UInt32 = 0U
  let end = start + len
  let mut i = start
  while i + 1 < end {
    let word = (data[i].to_uint() << 8) | data[i + 1].to_uint()
    sum += word
    i += 2
  }
  if i < end {
    sum += data[i].to_uint() << 8
  }
  fold_checksum(sum)
}

///|
/// Compute RFC 1071 checksum combining an IPv4 pseudo-header and a L4 segment (TCP/UDP).
pub fn ipv4_pseudo_checksum(
  src_ip : UInt32,
  dst_ip : UInt32,
  proto : UInt32,
  segment : Bytes,
  start : Int32,
  len : Int32,
) -> UInt32 {
  let mut sum : UInt32 = 0U
  sum += (src_ip >> 16) & 0xFFFFU
  sum += src_ip & 0xFFFFU
  sum += (dst_ip >> 16) & 0xFFFFU
  sum += dst_ip & 0xFFFFU
  sum += proto & 0xFFU
  sum += len.reinterpret_as_uint() & 0xFFFFU
  let end = start + len
  let mut i = start
  while i + 1 < end {
    let word = (segment[i].to_uint() << 8) | segment[i + 1].to_uint()
    sum += word
    i += 2
  }
  if i < end {
    sum += segment[i].to_uint() << 8
  }
  fold_checksum(sum)
}

///|
/// Compute RFC 1071 checksum combining an IPv6 pseudo-header and a L4 segment.
pub fn ipv6_pseudo_checksum(
  src_ip : Bytes,
  dst_ip : Bytes,
  next_header : UInt32,
  segment : Bytes,
  start : Int32,
  len : Int32,
) -> UInt32 {
  let mut sum : UInt32 = 0U
  for i = 0; i < 16; i = i + 2 {
    sum += (src_ip[i].to_uint() << 8) | src_ip[i + 1].to_uint()
    sum += (dst_ip[i].to_uint() << 8) | dst_ip[i + 1].to_uint()
  }
  let ulen = len.reinterpret_as_uint()
  sum += (ulen >> 16) & 0xFFFFU
  sum += ulen & 0xFFFFU
  sum += next_header & 0xFFU
  let end = start + len
  let mut i = start
  while i + 1 < end {
    let word = (segment[i].to_uint() << 8) | segment[i + 1].to_uint()
    sum += word
    i += 2
  }
  if i < end {
    sum += segment[i].to_uint() << 8
  }
  fold_checksum(sum)
}

///|
fn fold_checksum(initial : UInt32) -> UInt32 {
  let mut sum = initial
  while sum >> 16 != 0U {
    sum = (sum & 0xFFFFU) + (sum >> 16)
  }
  sum.lnot() & 0xFFFFU
}

///|
fn rotl32(x : UInt32, s : Int32) -> UInt32 {
  (x << s) | (x >> (32 - s))
}

///|
let md5_s : FixedArray[Int32] = [
  7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 5, 9, 14, 20, 5, 9,
  14, 20, 5, 9, 14, 20, 5, 9, 14, 20, 4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23,
  4, 11, 16, 23, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21,
]

///|
let md5_k : FixedArray[UInt32] = [
  0xd76aa478U, 0xe8c7b756U, 0x242070dbU, 0xc1bdceeeU, 0xf57c0fafU, 0x4787c62aU, 0xa8304613U,
  0xfd469501U, 0x698098d8U, 0x8b44f7afU, 0xffff5bb1U, 0x895cd7beU, 0x6b901122U, 0xfd987193U,
  0xa679438eU, 0x49b40821U, 0xf61e2562U, 0xc040b340U, 0x265e5a51U, 0xe9b6c7aaU, 0xd62f105dU,
  0x02441453U, 0xd8a1e681U, 0xe7d3fbc8U, 0x21e1cde6U, 0xc33707d6U, 0xf4d50d87U, 0x455a14edU,
  0xa9e3e905U, 0xfcefa3f8U, 0x676f02d9U, 0x8d2a4c8aU, 0xfffa3942U, 0x8771f681U, 0x6d9d6122U,
  0xfde5380cU, 0xa4beea44U, 0x4bdecfa9U, 0xf6bb4b60U, 0xbebfbc70U, 0x289b7ec6U, 0xeaa127faU,
  0xd4ef3085U, 0x04881d05U, 0xd9d4d039U, 0xe6db99e5U, 0x1fa27cf8U, 0xc4ac5665U, 0xf4292244U,
  0x432aff97U, 0xab9423a7U, 0xfc93a039U, 0x655b59c3U, 0x8f0ccc92U, 0xffeff47dU, 0x85845dd1U,
  0x6fa87e4fU, 0xfe2ce6e0U, 0xa3014314U, 0x4e0811a1U, 0xf7537e82U, 0xbd3af235U, 0x2ad7d2bbU,
  0xeb86d391U,
]

///|
/// Pure MoonBit RFC 1321 MD5 digest returning 16-byte digest.
/// Used for TLS JA3 fingerprinting without external dependencies.
pub fn md5_bytes(data : Bytes) -> Bytes {
  let msg_len = data.length()
  let bit_len = msg_len.to_uint64() * 8UL
  // Pad with 0x80 then zeros until length ≡ 56 (mod 64), then 64-bit LE bit length
  let rem = (msg_len + 1) % 64
  let pad_zeros = if rem <= 56 { 56 - rem } else { 120 - rem }
  let total_len = msg_len + 1 + pad_zeros + 8
  let padded = ByteWriter::new(capacity=total_len)
  padded.write_bytes(data)
  padded.write_u8(0x80)
  padded.write_zeros(pad_zeros)
  padded.write_u64_le(bit_len)
  let buf = padded.to_bytes()

  let mut a0 : UInt32 = 0x67452301U
  let mut b0 : UInt32 = 0xefcdab89U
  let mut c0 : UInt32 = 0x98badcfeU
  let mut d0 : UInt32 = 0x10325476U

  let m : FixedArray[UInt32] = FixedArray::make(16, 0U)
  let mut chunk = 0
  while chunk < total_len {
    for j = 0; j < 16; j = j + 1 {
      let off = chunk + j * 4
      m[j] = buf[off].to_uint() |
        (buf[off + 1].to_uint() << 8) |
        (buf[off + 2].to_uint() << 16) |
        (buf[off + 3].to_uint() << 24)
    }
    let mut a = a0
    let mut b = b0
    let mut c = c0
    let mut d = d0
    for i = 0; i < 64; i = i + 1 {
      let mut f : UInt32 = 0U
      let mut g : Int32 = 0
      if i < 16 {
        f = (b & c) | (b.lnot() & d)
        g = i
      } else if i < 32 {
        f = (d & b) | (d.lnot() & c)
        g = (5 * i + 1) % 16
      } else if i < 48 {
        f = b ^ c ^ d
        g = (3 * i + 5) % 16
      } else {
        f = c ^ (b | d.lnot())
        g = 7 * i % 16
      }
      f = f + a + md5_k[i] + m[g]
      a = d
      d = c
      c = b
      b = b + rotl32(f, md5_s[i])
    }
    a0 += a
    b0 += b
    c0 += c
    d0 += d
    chunk += 64
  }

  let out = ByteWriter::new(capacity=16)
  out.write_u32_le(a0)
  out.write_u32_le(b0)
  out.write_u32_le(c0)
  out.write_u32_le(d0)
  out.to_bytes()
}

///|
/// Compute lowercase 32-char MD5 hex digest over raw bytes.
pub fn md5_hex(data : Bytes) -> String {
  to_hex(md5_bytes(data))
}

///|
/// Compute lowercase 32-char MD5 hex digest over an ASCII string (used for JA3 strings).
pub fn md5_ascii_hex(s : String) -> String {
  let w = ByteWriter::new(capacity=s.length())
  w.write_ascii(s)
  md5_hex(w.to_bytes())
}
