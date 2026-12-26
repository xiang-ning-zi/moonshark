///|
/// Pure-MoonBit IEEE 802.3 CRC-32, RFC 1951 DEFLATE Inflate, RFC 1950 Zlib,
/// and RFC 1952 GZIP Decompressor (zero external FFI, decompression-bomb safe).

///|
fn make_crc32_table() -> FixedArray[UInt32] {
  let tbl : FixedArray[UInt32] = FixedArray::make(256, 0U)
  for i = 0; i < 256; i = i + 1 {
    let mut c = i.reinterpret_as_uint()
    for _k = 0; _k < 8; _k = _k + 1 {
      if (c & 1U) != 0U {
        c = 0xEDB88320U ^ (c >> 1)
      } else {
        c = c >> 1
      }
    }
    tbl[i] = c
  }
  tbl
}

///|
let crc32_table : FixedArray[UInt32] = make_crc32_table()

///|
fn crc32_slice(data : Bytes, start : Int32, len : Int32) -> UInt32 {
  let mut crc : UInt32 = 0xFFFFFFFFU
  let end = if start + len > data.length() {
    data.length()
  } else {
    start + len
  }
  let mut i = if start < 0 { 0 } else { start }
  while i < end {
    let idx = ((crc ^ data[i].to_uint()) & 0xFFU).reinterpret_as_int()
    crc = crc32_table[idx] ^ (crc >> 8)
    i += 1
  }
  crc.lnot()
}

///|
/// Compute standard IEEE 802.3 / RFC 1952 CRC-32 checksum over `data`.
pub fn crc32(data : Bytes) -> UInt32 {
  crc32_slice(data, 0, data.length())
}

///|
fn adler32_bytes(data : Bytes) -> UInt32 {
  let mut s1 : UInt32 = 1U
  let mut s2 : UInt32 = 0U
  for i = 0; i < data.length(); i = i + 1 {
    s1 = (s1 + data[i].to_uint()) % 65521U
    s2 = (s2 + s1) % 65521U
  }
  (s2 << 16) | s1
}

///|
/// LSB-first bit reader for RFC 1951 DEFLATE bitstreams.
priv struct DeflateBitReader {
  data : Bytes
  end : Int32
  mut byte_pos : Int32
  mut bit_buf : UInt64
  mut bit_cnt : Int32
}

///|
fn DeflateBitReader::new(
  data : Bytes,
  start : Int32,
  end : Int32,
) -> DeflateBitReader {
  { data, end, byte_pos: start, bit_buf: 0UL, bit_cnt: 0, }
}

///|
fn DeflateBitReader::read_bit(self : DeflateBitReader) -> Int32 {
  if self.bit_cnt == 0 {
    if self.byte_pos >= self.end {
      return -1
    }
    self.bit_buf = self.data[self.byte_pos].to_uint64()
    self.byte_pos += 1
    self.bit_cnt = 8
  }
  let bit = (self.bit_buf & 1UL).to_int()
  self.bit_buf = self.bit_buf >> 1
  self.bit_cnt -= 1
  bit
}

///|
fn DeflateBitReader::read_bits(self : DeflateBitReader, n : Int32) -> Int32 {
  if n == 0 {
    return 0
  }
  while self.bit_cnt < n {
    if self.byte_pos >= self.end {
      return -1
    }
    self.bit_buf = self.bit_buf |
      (self.data[self.byte_pos].to_uint64() << self.bit_cnt)
    self.byte_pos += 1
    self.bit_cnt += 8
  }
  let mask = (1UL << n) - 1UL
  let val = (self.bit_buf & mask).to_int()
  self.bit_buf = self.bit_buf >> n
  self.bit_cnt -= n
  val
}

///|
fn DeflateBitReader::align_byte(self : DeflateBitReader) -> Unit {
  let drop = self.bit_cnt % 8
  self.bit_buf = self.bit_buf >> drop
  self.bit_cnt -= drop
  let unused_bytes = self.bit_cnt / 8
  self.byte_pos -= unused_bytes
  self.bit_buf = 0UL
  self.bit_cnt = 0
}

///|
/// Canonical Huffman decoding table (RFC 1951 §3.2.2, max 15-bit codes).
priv struct HuffmanTable {
  count : FixedArray[Int32]
  symbols : FixedArray[Int32]
  max_bits : Int32
}

///|
fn build_huffman(
  lengths : FixedArray[Int32],
  num_syms : Int32,
  max_bits : Int32,
) -> HuffmanTable? {
  let count : FixedArray[Int32] = FixedArray::make(16, 0)
  let mut total_nonzero = 0
  for i = 0; i < num_syms; i = i + 1 {
    let l = lengths[i]
    if l < 0 || l > max_bits {
      return None
    }
    if l > 0 {
      count[l] += 1
      total_nonzero += 1
    }
  }
  // Verify code tree is not oversubscribed
  let mut left = 1
  for bits = 1; bits <= max_bits; bits = bits + 1 {
    left = (left << 1) - count[bits]
    if left < 0 {
      return None
    }
  }
  let offs : FixedArray[Int32] = FixedArray::make(16, 0)
  for bits = 1; bits < max_bits; bits = bits + 1 {
    offs[bits + 1] = offs[bits] + count[bits]
  }
  let symbols : FixedArray[Int32] = FixedArray::make(total_nonzero, 0)
  for sym = 0; sym < num_syms; sym = sym + 1 {
    let l = lengths[sym]
    if l > 0 {
      symbols[offs[l]] = sym
      offs[l] += 1
    }
  }
  Some({ count, symbols, max_bits, })
}

///|
fn HuffmanTable::decode(self : HuffmanTable, br : DeflateBitReader) -> Int32 {
  let mut code = 0
  let mut first = 0
  let mut index = 0
  for len = 1; len <= self.max_bits; len = len + 1 {
    let bit = br.read_bit()
    if bit < 0 {
      return -1
    }
    code = code | bit
    let cnt = self.count[len]
    if code - cnt < first {
      return self.symbols[index + (code - first)]
    }
    index += cnt
    first = (first + cnt) << 1
    code = code << 1
  }
  -1
}

///|
fn make_fixed_litlen_table() -> HuffmanTable {
  let lengths : FixedArray[Int32] = FixedArray::make(288, 0)
  for i = 0; i <= 143; i = i + 1 {
    lengths[i] = 8
  }
  for i = 144; i <= 255; i = i + 1 {
    lengths[i] = 9
  }
  for i = 256; i <= 279; i = i + 1 {
    lengths[i] = 7
  }
  for i = 280; i <= 287; i = i + 1 {
    lengths[i] = 8
  }
  build_huffman(lengths, 288, 15).unwrap()
}

///|
fn make_fixed_dist_table() -> HuffmanTable {
  let lengths : FixedArray[Int32] = FixedArray::make(32, 5)
  build_huffman(lengths, 32, 15).unwrap()
}

///|
let fixed_litlen_table : HuffmanTable = make_fixed_litlen_table()

///|
let fixed_dist_table : HuffmanTable = make_fixed_dist_table()

///|
let clen_order : FixedArray[Int32] = [
  16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15,
]

///|
let len_base : FixedArray[Int32] = [
  3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67, 83,
  99, 115, 131, 163, 195, 227, 258,
]

///|
let len_extra : FixedArray[Int32] = [
  0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5,
  5, 0,
]

///|
let dist_base : FixedArray[Int32] = [
  1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513, 769,
  1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577,
]

///|
let dist_extra : FixedArray[Int32] = [
  0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11,
  12, 12, 13, 13,
]

///|
fn decode_huffman_block(
  br : DeflateBitReader,
  litlen : HuffmanTable,
  dist : HuffmanTable,
  out : Array[Byte],
  max_output : Int32,
) -> Bool {
  while true {
    let sym = litlen.decode(br)
    if sym < 0 {
      return false
    }
    if sym < 256 {
      if out.length() >= max_output {
        return false
      }
      out.push(sym.to_byte())
    } else if sym == 256 {
      return true
    } else if sym <= 285 {
      let lidx = sym - 257
      let extra_l = len_extra[lidx]
      let add_l = br.read_bits(extra_l)
      if add_l < 0 {
        return false
      }
      let copy_len = len_base[lidx] + add_l
      let dsym = dist.decode(br)
      if dsym < 0 || dsym >= 30 {
        return false
      }
      let extra_d = dist_extra[dsym]
      let add_d = br.read_bits(extra_d)
      if add_d < 0 {
        return false
      }
      let copy_dist = dist_base[dsym] + add_d
      if copy_dist <= 0 || copy_dist > out.length() {
        return false
      }
      if out.length() + copy_len > max_output {
        return false
      }
      // Byte-by-byte copy supports overlapping LZ77 RLE back-references (dist < length)
      for _k = 0; _k < copy_len; _k = _k + 1 {
        let src_idx = out.length() - copy_dist
        out.push(out[src_idx])
      }
    } else {
      // Symbols 286, 287 are illegal in compressed data
      return false
    }
  }
  false
}

///|
fn decode_dynamic_tables(
  br : DeflateBitReader,
) -> (HuffmanTable, HuffmanTable)? {
  let hlit = br.read_bits(5)
  let hdist = br.read_bits(5)
  let hclen = br.read_bits(4)
  if hlit < 0 || hdist < 0 || hclen < 0 {
    return None
  }
  let num_litlen = hlit + 257
  let num_dist = hdist + 1
  let num_clen = hclen + 4
  if num_litlen > 286 || num_dist > 32 {
    return None
  }
  let clen_lengths : FixedArray[Int32] = FixedArray::make(19, 0)
  for i = 0; i < num_clen; i = i + 1 {
    let v = br.read_bits(3)
    if v < 0 {
      return None
    }
    clen_lengths[clen_order[i]] = v
  }
  let clen_huff = match build_huffman(clen_lengths, 19, 7) {
    Some(h) => h
    None => return None
  }
  let total = num_litlen + num_dist
  let all_lengths : FixedArray[Int32] = FixedArray::make(total, 0)
  let mut idx = 0
  while idx < total {
    let sym = clen_huff.decode(br)
    if sym < 0 {
      return None
    }
    if sym < 16 {
      all_lengths[idx] = sym
      idx += 1
    } else if sym == 16 {
      if idx == 0 {
        return None
      }
      let extra = br.read_bits(2)
      if extra < 0 {
        return None
      }
      let rep = 3 + extra
      if idx + rep > total {
        return None
      }
      let prev = all_lengths[idx - 1]
      for _k = 0; _k < rep; _k = _k + 1 {
        all_lengths[idx] = prev
        idx += 1
      }
    } else if sym == 17 {
      let extra = br.read_bits(3)
      if extra < 0 {
        return None
      }
      let rep = 3 + extra
      if idx + rep > total {
        return None
      }
      for _k = 0; _k < rep; _k = _k + 1 {
        all_lengths[idx] = 0
        idx += 1
      }
    } else if sym == 18 {
      let extra = br.read_bits(7)
      if extra < 0 {
        return None
      }
      let rep = 11 + extra
      if idx + rep > total {
        return None
      }
      for _k = 0; _k < rep; _k = _k + 1 {
        all_lengths[idx] = 0
        idx += 1
      }
    } else {
      return None
    }
  }
  // End-of-block symbol (256) must have a non-zero code length
  if all_lengths[256] == 0 {
    return None
  }
  let litlen_lengths : FixedArray[Int32] = FixedArray::make(num_litlen, 0)
  for i = 0; i < num_litlen; i = i + 1 {
    litlen_lengths[i] = all_lengths[i]
  }
  let dist_lengths : FixedArray[Int32] = FixedArray::make(num_dist, 0)
  for i = 0; i < num_dist; i = i + 1 {
    dist_lengths[i] = all_lengths[num_litlen + i]
  }
  let litlen_huff = match build_huffman(litlen_lengths, num_litlen, 15) {
    Some(h) => h
    None => return None
  }
  let dist_huff = match build_huffman(dist_lengths, num_dist, 15) {
    Some(h) => h
    None => return None
  }
  Some((litlen_huff, dist_huff))
}

///|
fn array_to_bytes(arr : Array[Byte]) -> Bytes {
  let buf = @buffer.Buffer::Buffer(capacity=arr.length())
  for i = 0; i < arr.length(); i = i + 1 {
    buf.write_byte(arr[i])
  }
  buf.to_bytes()
}

///|
/// Core RFC 1951 inflate over `data[start..end)` returning `(decompressed, next_byte_offset)`.
fn inflate_raw_slice(
  data : Bytes,
  start : Int32,
  end : Int32,
  max_output : Int32,
) -> (Bytes, Int32)? {
  if max_output < 0 || start < 0 || end < start || end > data.length() {
    return None
  }
  let br = DeflateBitReader::new(data, start, end)
  let init_cap = if max_output < 256 { max_output } else { 256 }
  let out : Array[Byte] = Array(capacity=init_cap)
  let mut bfinal = 0
  while bfinal == 0 {
    let bf = br.read_bit()
    let btype = br.read_bits(2)
    if bf < 0 || btype < 0 {
      return None
    }
    bfinal = bf
    if btype == 0 {
      // Stored uncompressed block (RFC 1951 §3.2.4)
      br.align_byte()
      if br.byte_pos + 4 > br.end {
        return None
      }
      let len = data[br.byte_pos].to_uint() |
        (data[br.byte_pos + 1].to_uint() << 8)
      let nlen = data[br.byte_pos + 2].to_uint() |
        (data[br.byte_pos + 3].to_uint() << 8)
      br.byte_pos += 4
      if (len ^ nlen) != 0xFFFFU {
        return None
      }
      let len_i = len.reinterpret_as_int()
      if br.byte_pos + len_i > br.end {
        return None
      }
      if out.length() + len_i > max_output {
        return None
      }
      for i = 0; i < len_i; i = i + 1 {
        out.push(data[br.byte_pos + i])
      }
      br.byte_pos += len_i
    } else if btype == 1 {
      // Fixed Huffman block (RFC 1951 §3.2.6)
      if !decode_huffman_block(
          br, fixed_litlen_table, fixed_dist_table, out, max_output,
        ) {
        return None
      }
    } else if btype == 2 {
      // Dynamic Huffman block (RFC 1951 §3.2.7)
      match decode_dynamic_tables(br) {
        Some((litlen_huff, dist_huff)) =>
          if !decode_huffman_block(br, litlen_huff, dist_huff, out, max_output) {
            return None
          }
        None => return None
      }
    } else {
      // btype == 3 is reserved / invalid
      return None
    }
  }
  br.align_byte()
  Some((array_to_bytes(out), br.byte_pos))
}

///|
/// Decompress a raw RFC 1951 DEFLATE stream (stored, fixed Huffman, and dynamic Huffman).
/// Enforces a strict `max_output` byte cap (default 256 KiB) to neutralize decompression bombs.
pub fn inflate_raw(data : Bytes, max_output~ : Int32 = 262144) -> Bytes? {
  match inflate_raw_slice(data, 0, data.length(), max_output) {
    Some((out, _)) => Some(out)
    None => None
  }
}

///|
/// Decompress an RFC 1950 Zlib-wrapped DEFLATE stream (used by HTTP `Content-Encoding: deflate`)
/// with header FCHECK and Adler-32 trailer verification.
pub fn inflate_zlib(data : Bytes, max_output~ : Int32 = 262144) -> Bytes? {
  if data.length() < 6 || max_output < 0 {
    return None
  }
  let cmf = data[0].to_int()
  let flg = data[1].to_int()
  if (cmf & 0x0F) != 8 || cmf >> 4 > 7 {
    return None
  }
  if ((cmf << 8) | flg) % 31 != 0 {
    return None
  }
  // Preset dictionary (FDICT = 0x20) is unsupported in HTTP deflate
  if (flg & 0x20) != 0 {
    return None
  }
  match inflate_raw_slice(data, 2, data.length() - 4, max_output) {
    None => None
    Some((out, end_pos)) => {
      if end_pos + 4 > data.length() {
        return None
      }
      let expected = (data[end_pos].to_uint() << 24) |
        (data[end_pos + 1].to_uint() << 16) |
        (data[end_pos + 2].to_uint() << 8) |
        data[end_pos + 3].to_uint()
      if adler32_bytes(out) != expected {
        return None
      }
      Some(out)
    }
  }
}

///|
fn read_u16_le_at(data : Bytes, pos : Int32) -> UInt32 {
  data[pos].to_uint() | (data[pos + 1].to_uint() << 8)
}

///|
fn read_u32_le_at(data : Bytes, pos : Int32) -> UInt32 {
  data[pos].to_uint() |
  (data[pos + 1].to_uint() << 8) |
  (data[pos + 2].to_uint() << 16) |
  (data[pos + 3].to_uint() << 24)
}

///|
/// Decompress an RFC 1952 GZIP stream (single or concatenated members), validating
/// magic bytes, optional FEXTRA/FNAME/FCOMMENT/FHCRC headers, IEEE 802.3 CRC-32,
/// and ISIZE trailer. Enforces `max_output` cap (default 256 KiB) against zip bombs.
pub fn gunzip(data : Bytes, max_output~ : Int32 = 262144) -> Bytes? {
  let n = data.length()
  if n < 18 || max_output < 0 {
    return None
  }
  let mut pos = 0
  let combined = @buffer.Buffer::Buffer(capacity=if n < 256 { 256 } else { n })
  let mut total_len = 0
  while pos < n {
    if n - pos < 18 {
      return None
    }
    let member_start = pos
    if data[pos] != b'\x1f' ||
      data[pos + 1] != b'\x8b' ||
      data[pos + 2] != b'\x08' {
      return None
    }
    let flg = data[pos + 3].to_int()
    // Reserved flag bits (5..7) must be zero per RFC 1952 §2.3.1
    if (flg & 0xE0) != 0 {
      return None
    }
    pos += 10
    // FEXTRA (bit 2)
    if (flg & 0x04) != 0 {
      if pos + 2 > n - 8 {
        return None
      }
      let xlen = read_u16_le_at(data, pos).reinterpret_as_int()
      pos += 2
      if pos + xlen > n - 8 {
        return None
      }
      pos += xlen
    }
    // FNAME (bit 3): zero-terminated original filename
    if (flg & 0x08) != 0 {
      while pos < n - 8 && data[pos] != b'\x00' {
        pos += 1
      }
      if pos >= n - 8 || data[pos] != b'\x00' {
        return None
      }
      pos += 1
    }
    // FCOMMENT (bit 4): zero-terminated file comment
    if (flg & 0x10) != 0 {
      while pos < n - 8 && data[pos] != b'\x00' {
        pos += 1
      }
      if pos >= n - 8 || data[pos] != b'\x00' {
        return None
      }
      pos += 1
    }
    // FHCRC (bit 1): CRC16 of gzip header bytes up to (excluding) CRC16
    if (flg & 0x02) != 0 {
      if pos + 2 > n - 8 {
        return None
      }
      let expected_hcrc = read_u16_le_at(data, pos)
      let actual_hcrc = crc32_slice(data, member_start, pos - member_start) &
        0xFFFFU
      if actual_hcrc != expected_hcrc {
        return None
      }
      pos += 2
    }
    let budget = max_output - total_len
    match inflate_raw_slice(data, pos, n - 8, budget) {
      None => return None
      Some((member_out, deflate_end)) => {
        if deflate_end + 8 > n {
          return None
        }
        let expected_crc = read_u32_le_at(data, deflate_end)
        let expected_isize = read_u32_le_at(data, deflate_end + 4)
        if crc32(member_out) != expected_crc {
          return None
        }
        if member_out.length().reinterpret_as_uint() != expected_isize {
          return None
        }
        for i = 0; i < member_out.length(); i = i + 1 {
          combined.write_byte(member_out[i])
        }
        total_len += member_out.length()
        pos = deflate_end + 8
      }
    }
  }
  Some(combined.to_bytes())
}
