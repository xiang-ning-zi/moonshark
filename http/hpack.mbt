///|
/// RFC 7541 HPACK Header Compression for HTTP/2:
/// - Full 61-entry Appendix A Static Table
/// - Stateful Dynamic Table with FIFO eviction (RFC 7541 §4)
/// - Prefix integer codec (RFC 7541 §5.1)
/// - Full 256-symbol + EOS Appendix B Canonical Huffman encoder & decoder (RFC 7541 §5.2)

///|
fn hpack_static_entry(index : Int32) -> (String, String)? {
  match index {
    1 => Some((":authority", ""))
    2 => Some((":method", "GET"))
    3 => Some((":method", "POST"))
    4 => Some((":path", "/"))
    5 => Some((":path", "/index.html"))
    6 => Some((":scheme", "http"))
    7 => Some((":scheme", "https"))
    8 => Some((":status", "200"))
    9 => Some((":status", "204"))
    10 => Some((":status", "206"))
    11 => Some((":status", "304"))
    12 => Some((":status", "400"))
    13 => Some((":status", "404"))
    14 => Some((":status", "500"))
    15 => Some(("accept-charset", ""))
    16 => Some(("accept-encoding", "gzip, deflate"))
    17 => Some(("accept-language", ""))
    18 => Some(("accept-ranges", ""))
    19 => Some(("accept", ""))
    20 => Some(("access-control-allow-origin", ""))
    21 => Some(("age", ""))
    22 => Some(("allow", ""))
    23 => Some(("authorization", ""))
    24 => Some(("cache-control", ""))
    25 => Some(("content-disposition", ""))
    26 => Some(("content-encoding", ""))
    27 => Some(("content-language", ""))
    28 => Some(("content-length", ""))
    29 => Some(("content-location", ""))
    30 => Some(("content-range", ""))
    31 => Some(("content-type", ""))
    32 => Some(("cookie", ""))
    33 => Some(("date", ""))
    34 => Some(("etag", ""))
    35 => Some(("expect", ""))
    36 => Some(("expires", ""))
    37 => Some(("from", ""))
    38 => Some(("host", ""))
    39 => Some(("if-match", ""))
    40 => Some(("if-modified-since", ""))
    41 => Some(("if-none-match", ""))
    42 => Some(("if-range", ""))
    43 => Some(("if-unmodified-since", ""))
    44 => Some(("last-modified", ""))
    45 => Some(("link", ""))
    46 => Some(("location", ""))
    47 => Some(("max-forwards", ""))
    48 => Some(("proxy-authenticate", ""))
    49 => Some(("proxy-authorization", ""))
    50 => Some(("range", ""))
    51 => Some(("referer", ""))
    52 => Some(("refresh", ""))
    53 => Some(("retry-after", ""))
    54 => Some(("server", ""))
    55 => Some(("set-cookie", ""))
    56 => Some(("strict-transport-security", ""))
    57 => Some(("transfer-encoding", ""))
    58 => Some(("user-agent", ""))
    59 => Some(("vary", ""))
    60 => Some(("via", ""))
    61 => Some(("www-authenticate", ""))
    _ => None
  }
}

///|
/// Exact RFC 7541 Appendix B canonical Huffman bit lengths for symbols 0..255
/// (EOS symbol 256 has bit length 30, code 0x3fffffff; Kraft sum == 2^30).
let hpack_huffman_lengths : FixedArray[Int32] = [
  13, 23, 28, 28, 28, 28, 28, 28, 28, 24, 30, 28, 28, 30, 28, 28, 28, 28, 28, 28,
  28, 28, 30, 28, 28, 28, 28, 28, 28, 28, 28, 28, 6, 10, 10, 12, 13, 6, 8, 11, 10,
  10, 8, 11, 8, 6, 6, 6, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 7, 8, 15, 6, 12, 10, 13, 6,
  7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 7, 8, 13,
  19, 13, 14, 6, 15, 5, 6, 5, 6, 5, 6, 6, 6, 5, 7, 7, 6, 6, 6, 5, 6, 7, 6, 5, 5,
  6, 7, 7, 7, 7, 7, 15, 11, 14, 13, 28, 20, 22, 20, 20, 22, 22, 22, 23, 22, 23, 23,
  23, 23, 23, 24, 23, 24, 24, 22, 23, 24, 23, 23, 23, 23, 21, 22, 23, 22, 23, 23,
  24, 22, 21, 20, 22, 22, 23, 23, 21, 23, 22, 22, 24, 21, 22, 23, 23, 21, 21, 22,
  21, 23, 22, 23, 23, 20, 22, 22, 22, 23, 22, 22, 23, 26, 26, 20, 19, 22, 23, 22,
  25, 26, 26, 26, 27, 27, 26, 24, 25, 19, 21, 26, 27, 27, 26, 27, 24, 21, 21, 26,
  26, 28, 27, 27, 27, 20, 24, 20, 21, 22, 21, 21, 23, 22, 22, 25, 25, 24, 24, 26,
  23, 26, 27, 26, 26, 27, 27, 27, 27, 27, 28, 27, 27, 27, 27, 27, 26,
]

///|
priv struct HuffmanTables {
  codes : FixedArray[UInt32]
  left : Array[Int32]
  right : Array[Int32]
  sym : Array[Int32]
}

///|
fn build_huffman_tables() -> HuffmanTables {
  let codes : FixedArray[UInt32] = FixedArray::make(257, 0U)
  let left : Array[Int32] = [-1]
  let right : Array[Int32] = [-1]
  let sym : Array[Int32] = [-1]

  // Generate canonical codes by iterating bit lengths 5..30, symbols 0..256 in order
  let mut cur : UInt32 = 0U
  let mut prev_len = 0
  for blen = 5; blen <= 30; blen = blen + 1 {
    for s = 0; s <= 256; s = s + 1 {
      let slen = if s == 256 { 30 } else { hpack_huffman_lengths[s] }
      if slen == blen {
        if prev_len > 0 {
          cur = (cur + 1U) << (blen - prev_len)
        }
        codes[s] = cur
        prev_len = blen
        // Insert into flat binary decode trie
        let mut node = 0
        for b = blen - 1; b >= 0; b = b - 1 {
          let bit = ((cur >> b) & 1U).reinterpret_as_int()
          let next_node = if bit == 0 { left[node] } else { right[node] }
          if next_node < 0 {
            let new_idx = left.length()
            left.push(-1)
            right.push(-1)
            sym.push(-1)
            if bit == 0 {
              left[node] = new_idx
            } else {
              right[node] = new_idx
            }
            node = new_idx
          } else {
            node = next_node
          }
        }
        sym[node] = s
      }
    }
  }
  { codes, left, right, sym, }
}

///|
let huffman_tables : HuffmanTables = build_huffman_tables()

///|
/// Encode a byte/ASCII string using the RFC 7541 Appendix B canonical Huffman table
/// with trailing 1-bit EOS padding to the next octet boundary.
pub fn hpack_huffman_encode(s : String) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=s.length())
  let mut acc : UInt64 = 0UL
  let mut bits = 0
  for c in s {
    let b = c.to_int() & 0xFF
    let clen = hpack_huffman_lengths[b]
    let code = huffman_tables.codes[b].to_uint64()
    acc = (acc << clen) | code
    bits += clen
    while bits >= 8 {
      bits -= 8
      let out_b = ((acc >> bits) & 0xFFUL).to_int()
      w.write_u8(out_b)
    }
  }
  if bits > 0 {
    let pad_bits = 8 - bits
    let pad_mask = (1UL << pad_bits) - 1UL
    let out_b = (((acc << pad_bits) | pad_mask) & 0xFFUL).to_int()
    w.write_u8(out_b)
  }
  w.to_bytes()
}

///|
/// Decode an RFC 7541 Appendix B Huffman-encoded byte slice into raw bytes / ASCII string.
/// Strictly validates that EOS is never decoded and trailing padding is <= 7 all-1 bits.
pub fn hpack_huffman_decode(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> String raise @bin.ParseError {
  if offset < 0 || len < 0 || offset + len > data.length() {
    raise @bin.ParseError::UnexpectedEof(
      offset~,
      needed=len,
      remaining=if offset < data.length() { data.length() - offset } else { 0 },
    )
  }
  let out = @bin.ByteWriter::new(capacity=len * 2)
  let mut node = 0
  let mut pending_bits = 0
  let mut pending_all_ones = true
  for i = 0; i < len; i = i + 1 {
    let byte_val = data[offset + i].to_int()
    for shift = 7; shift >= 0; shift = shift - 1 {
      let bit = (byte_val >> shift) & 1
      if bit == 0 {
        pending_all_ones = false
      }
      pending_bits += 1
      let next_node = if bit == 0 {
        huffman_tables.left[node]
      } else {
        huffman_tables.right[node]
      }
      if next_node < 0 {
        raise @bin.ParseError::InvalidHeader(
          offset=offset + i,
          reason="invalid HPACK Huffman bit sequence",
        )
      }
      node = next_node
      let s = huffman_tables.sym[node]
      if s >= 0 {
        if s == 256 {
          raise @bin.ParseError::InvalidHeader(
            offset=offset + i,
            reason="HPACK Huffman stream contains explicit EOS symbol",
          )
        }
        out.write_u8(s)
        node = 0
        pending_bits = 0
        pending_all_ones = true
      }
    }
  }
  // RFC 7541 §5.2: trailing padding must be strictly < 8 bits and all 1s
  if pending_bits > 7 || (pending_bits > 0 && !pending_all_ones) {
    raise @bin.ParseError::InvalidHeader(
      offset=offset + len,
      reason="invalid HPACK Huffman trailing padding",
    )
  }
  let decoded = out.to_bytes()
  @bin.bytes_to_ascii_lossy(decoded, 0, decoded.length())
}

///|
fn decode_hpack_int(
  r : @bin.ByteReader,
  first_byte : Int32,
  prefix_bits : Int32,
) -> Int32 raise @bin.ParseError {
  let mask = (1 << prefix_bits) - 1
  let mut val = first_byte & mask
  if val < mask {
    return val
  }
  let mut shift = 0
  while true {
    if r.remaining() < 1 {
      raise @bin.ParseError::UnexpectedEof(
        offset=r.offset(),
        needed=1,
        remaining=0,
      )
    }
    let b = r.read_u8_int()
    if shift >= 28 {
      raise @bin.ParseError::InvalidHeader(
        offset=r.offset(),
        reason="HPACK integer overflow",
      )
    }
    val = val + ((b & 0x7F) << shift)
    if (b & 0x80) == 0 {
      break
    }
    shift += 7
  }
  val
}

///|
fn encode_hpack_int(
  w : @bin.ByteWriter,
  prefix_high : Int32,
  prefix_bits : Int32,
  value : Int32,
) -> Unit {
  let mask = (1 << prefix_bits) - 1
  if value < mask {
    w.write_u8(prefix_high | value)
  } else {
    w.write_u8(prefix_high | mask)
    let mut rem = value - mask
    while rem >= 128 {
      w.write_u8((rem & 0x7F) | 0x80)
      rem = rem >> 7
    }
    w.write_u8(rem)
  }
}

///|
fn decode_hpack_string(
  data : Bytes,
  r : @bin.ByteReader,
) -> String raise @bin.ParseError {
  if r.remaining() < 1 {
    raise @bin.ParseError::UnexpectedEof(
      offset=r.offset(),
      needed=1,
      remaining=0,
    )
  }
  let b0 = r.read_u8_int()
  let huffman = (b0 & 0x80) != 0
  let slen = decode_hpack_int(r, b0, 7)
  if slen < 0 || slen > r.remaining() {
    raise @bin.ParseError::UnexpectedEof(
      offset=r.offset(),
      needed=slen,
      remaining=r.remaining(),
    )
  }
  let soff = r.offset()
  r.skip(slen)
  if huffman {
    hpack_huffman_decode(data, soff, slen)
  } else {
    @bin.bytes_to_ascii_lossy(data, soff, slen)
  }
}

///|
fn encode_hpack_string(
  w : @bin.ByteWriter,
  s : String,
  use_huffman : Bool,
) -> Unit {
  if use_huffman {
    let encoded = hpack_huffman_encode(s)
    if encoded.length() < s.length() {
      encode_hpack_int(w, 0x80, 7, encoded.length())
      w.write_bytes(encoded)
      return
    }
  }
  encode_hpack_int(w, 0x00, 7, s.length())
  w.write_ascii(s)
}

///|
/// Stateful RFC 7541 HPACK Decoder maintaining a bounded FIFO Dynamic Table across frames.
pub struct HpackDecoder {
  mut dynamic_table : Array[(String, String)]
  mut dynamic_size : Int32
  mut max_table_size : Int32
}

///|
pub fn HpackDecoder::new(max_table_size~ : Int32 = 4096) -> HpackDecoder {
  { dynamic_table: [], dynamic_size: 0, max_table_size, }
}

///|
pub fn HpackDecoder::dynamic_table_len(self : HpackDecoder) -> Int32 {
  self.dynamic_table.length()
}

///|
pub fn HpackDecoder::dynamic_table_bytes(self : HpackDecoder) -> Int32 {
  self.dynamic_size
}

///|
fn HpackDecoder::evict_to_fit(self : HpackDecoder, limit : Int32) -> Unit {
  while self.dynamic_size > limit && self.dynamic_table.length() > 0 {
    match self.dynamic_table.pop() {
      Some((k, v)) => self.dynamic_size -= k.length() + v.length() + 32
      None => break
    }
  }
}

///|
fn HpackDecoder::insert_dynamic(
  self : HpackDecoder,
  name : String,
  value : String,
) -> Unit {
  let entry_size = name.length() + value.length() + 32
  if entry_size > self.max_table_size {
    self.dynamic_table = []
    self.dynamic_size = 0
    return
  }
  self.evict_to_fit(self.max_table_size - entry_size)
  // Prepend newest entry at index 0 (RFC 7541 §2.3.2)
  let next : Array[(String, String)] = [(name, value)]
  for kv in self.dynamic_table {
    next.push(kv)
  }
  self.dynamic_table = next
  self.dynamic_size += entry_size
}

///|
fn HpackDecoder::lookup(
  self : HpackDecoder,
  index : Int32,
  err_offset : Int32,
) -> (String, String) raise @bin.ParseError {
  if index <= 0 {
    raise @bin.ParseError::InvalidHeader(
      offset=err_offset,
      reason="HPACK index 0 is invalid",
    )
  }
  if index <= 61 {
    match hpack_static_entry(index) {
      Some(kv) => return kv
      None => ()
    }
  }
  let dyn_idx = index - 62
  if dyn_idx >= 0 && dyn_idx < self.dynamic_table.length() {
    return self.dynamic_table[dyn_idx]
  }
  raise @bin.ParseError::InvalidHeader(
    offset=err_offset,
    reason="HPACK index \{index} out of static+dynamic table bounds",
  )
}

///|
/// Decode an RFC 7541 HPACK header block fragment, updating this decoder's Dynamic Table.
pub fn HpackDecoder::decode_block(
  self : HpackDecoder,
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Array[(String, String)] raise @bin.ParseError {
  if offset < 0 || len < 0 || offset + len > data.length() {
    raise @bin.ParseError::UnexpectedEof(
      offset~,
      needed=len,
      remaining=if offset < data.length() { data.length() - offset } else { 0 },
    )
  }
  let r = @bin.ByteReader::from_range(data, offset, len)
  let out : Array[(String, String)] = []
  while r.remaining() > 0 && out.length() < 128 {
    let pos = r.offset()
    let b0 = r.read_u8_int()
    if (b0 & 0x80) != 0 {
      // §6.1 Indexed Header Field (1xxxxxxx)
      let idx = decode_hpack_int(r, b0, 7)
      let (k, v) = self.lookup(idx, pos)
      out.push((k, v))
    } else if (b0 & 0xC0) == 0x40 {
      // §6.2.1 Literal Header Field with Incremental Indexing (01xxxxxx)
      let idx = decode_hpack_int(r, b0, 6)
      let name = if idx == 0 {
        decode_hpack_string(data, r)
      } else {
        self.lookup(idx, pos).0
      }
      let value = decode_hpack_string(data, r)
      self.insert_dynamic(name, value)
      out.push((name, value))
    } else if (b0 & 0xE0) == 0x20 {
      // §6.3 Dynamic Table Size Update (001xxxxx)
      let new_max = decode_hpack_int(r, b0, 5)
      self.max_table_size = new_max
      self.evict_to_fit(new_max)
    } else {
      // §6.2.2 Without Indexing (0000xxxx) or §6.2.3 Never Indexed (0001xxxx)
      let idx = decode_hpack_int(r, b0, 4)
      let name = if idx == 0 {
        decode_hpack_string(data, r)
      } else {
        self.lookup(idx, pos).0
      }
      let value = decode_hpack_string(data, r)
      out.push((name, value))
    }
  }
  out
}

///|
/// Stateless convenience wrapper to decode a standalone HPACK header block fragment.
pub fn decode_hpack_block(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Array[(String, String)] raise @bin.ParseError {
  let dec = HpackDecoder::new()
  dec.decode_block(data, offset, len)
}

///|
/// Encode a list of HTTP/2 headers into an RFC 7541 HPACK header block
/// using static-table indexed entries and optional Appendix B Huffman compression.
pub fn encode_hpack_headers(
  headers : Array[(String, String)],
  use_huffman~ : Bool = true,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=128)
  for kv in headers {
    let (k, v) = kv
    let mut exact_idx = 0
    let mut name_idx = 0
    for i = 1; i <= 61; i = i + 1 {
      match hpack_static_entry(i) {
        Some((sk, sv)) =>
          if sk == k {
            if name_idx == 0 {
              name_idx = i
            }
            if sv == v {
              exact_idx = i
              break
            }
          }
        None => ()
      }
    }
    if exact_idx > 0 {
      encode_hpack_int(w, 0x80, 7, exact_idx)
    } else if name_idx > 0 {
      encode_hpack_int(w, 0x40, 6, name_idx)
      encode_hpack_string(w, v, use_huffman)
    } else {
      w.write_u8(0x40)
      encode_hpack_string(w, k, use_huffman)
      encode_hpack_string(w, v, use_huffman)
    }
  }
  w.to_bytes()
}
