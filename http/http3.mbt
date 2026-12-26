///|
/// Pure MoonBit RFC 9114 HTTP/3 Frame Dissector & RFC 9204 QPACK Static Table Codec.
/// Zero FFI — reuses MoonShark's RFC 7541 Appendix B canonical Huffman decoder/encoder
/// and prefix-integer codec from `http/hpack.mbt`.

///|
/// Parsed RFC 9114 HTTP/3 Frame.
#derive(Eq, Debug)
pub(all) enum Http3Frame {
  Data(Bytes)
  Headers(Array[(String, String)])
  Settings(Array[(UInt64, UInt64)])
  GoAway(UInt64)
  MaxPushId(UInt64)
  CancelPush(UInt64)
  Unknown(frame_type~ : UInt64, payload_len~ : Int32)
}

///|
fn h3_u64_hex(v : UInt64) -> String {
  if v == 0UL {
    return "0"
  }
  let rev : Array[Char] = []
  let mut cur = v
  while cur > 0UL {
    let nib = (cur & 0x0FUL).to_int()
    rev.push(
      if nib < 10 {
        (48 + nib).unsafe_to_char()
      } else {
        (87 + nib).unsafe_to_char()
      },
    )
    cur = cur >> 4
  }
  let sb = StringBuilder()
  for i = rev.length() - 1; i >= 0; i = i - 1 {
    sb.write_char(rev[i])
  }
  sb.to_string()
}

///|
pub fn Http3Frame::name(self : Http3Frame) -> String {
  match self {
    Data(_) => "DATA"
    Headers(_) => "HEADERS"
    Settings(_) => "SETTINGS"
    GoAway(_) => "GOAWAY"
    MaxPushId(_) => "MAX_PUSH_ID"
    CancelPush(_) => "CANCEL_PUSH"
    Unknown(frame_type~, ..) => "FRAME(0x\{h3_u64_hex(frame_type)})"
  }
}

///|
/// Human-readable name for RFC 9114 / RFC 9204 HTTP/3 SETTINGS identifiers.
pub fn http3_setting_name(id : UInt64) -> String {
  match id {
    0x01UL => "QPACK_MAX_TABLE_CAPACITY"
    0x06UL => "MAX_FIELD_SECTION_SIZE"
    0x07UL => "QPACK_BLOCKED_STREAMS"
    0x08UL => "ENABLE_CONNECT_PROTOCOL"
    0x33UL => "H3_DATAGRAM"
    other => "SETTING(0x\{h3_u64_hex(other)})"
  }
}

///|
/// Parsed RFC 9114 HTTP/3 Stream message aggregating HEADERS, DATA, SETTINGS, GOAWAY, and MAX_PUSH_ID.
#derive(Eq, Debug)
pub(all) struct Http3Message {
  is_request : Bool
  method_name : String
  scheme : String
  authority : String
  path : String
  status : String
  headers : Array[(String, String)]
  body : Bytes
  body_preview : String
  settings : Array[(UInt64, UInt64)]
  goaway_id : UInt64?
  max_push_id : UInt64?
  frames : Array[Http3Frame]
}

///|
pub fn Http3Message::summary(self : Http3Message) -> String {
  if self.is_request && self.method_name.length() > 0 {
    let auth_part = if self.authority.length() > 0 {
      " (\{self.authority})"
    } else {
      ""
    }
    "HTTP/3 \{self.method_name} \{self.path}\{auth_part}"
  } else if self.status.length() > 0 {
    "HTTP/3 \{self.status}"
  } else if self.goaway_id is Some(gid) {
    "HTTP/3 GOAWAY id=\{gid}"
  } else if self.settings.length() > 0 {
    "HTTP/3 SETTINGS (\{self.settings.length()} params)"
  } else if self.max_push_id is Some(pid) {
    "HTTP/3 MAX_PUSH_ID id=\{pid}"
  } else {
    "HTTP/3 (\{self.frames.length()} frames)"
  }
}

///|
/// Complete 99-entry RFC 9204 Appendix A QPACK Static Table (0-indexed: 0..98).
pub fn qpack_static_entry(index : Int32) -> (String, String)? {
  match index {
    0 => Some((":authority", ""))
    1 => Some((":path", "/"))
    2 => Some(("age", "0"))
    3 => Some(("content-disposition", ""))
    4 => Some(("content-length", "0"))
    5 => Some(("cookie", ""))
    6 => Some(("date", ""))
    7 => Some(("etag", ""))
    8 => Some(("if-modified-since", ""))
    9 => Some(("if-none-match", ""))
    10 => Some(("last-modified", ""))
    11 => Some(("link", ""))
    12 => Some(("location", ""))
    13 => Some(("referer", ""))
    14 => Some(("set-cookie", ""))
    15 => Some((":method", "CONNECT"))
    16 => Some((":method", "DELETE"))
    17 => Some((":method", "GET"))
    18 => Some((":method", "HEAD"))
    19 => Some((":method", "OPTIONS"))
    20 => Some((":method", "POST"))
    21 => Some((":method", "PUT"))
    22 => Some((":scheme", "http"))
    23 => Some((":scheme", "https"))
    24 => Some((":status", "103"))
    25 => Some((":status", "200"))
    26 => Some((":status", "304"))
    27 => Some((":status", "404"))
    28 => Some((":status", "503"))
    29 => Some(("accept", "*/*"))
    30 => Some(("accept", "application/dns-message"))
    31 => Some(("accept-encoding", "gzip, deflate, br"))
    32 => Some(("accept-ranges", "bytes"))
    33 => Some(("access-control-allow-headers", "cache-control"))
    34 => Some(("access-control-allow-headers", "content-type"))
    35 => Some(("access-control-allow-origin", "*"))
    36 => Some(("cache-control", "max-age=0"))
    37 => Some(("cache-control", "max-age=2592000"))
    38 => Some(("cache-control", "max-age=604800"))
    39 => Some(("cache-control", "no-cache"))
    40 => Some(("cache-control", "no-store"))
    41 => Some(("cache-control", "public, max-age=31536000"))
    42 => Some(("content-encoding", "br"))
    43 => Some(("content-encoding", "gzip"))
    44 => Some(("content-type", "application/dns-message"))
    45 => Some(("content-type", "application/javascript"))
    46 => Some(("content-type", "application/json"))
    47 => Some(("content-type", "application/x-www-form-urlencoded"))
    48 => Some(("content-type", "image/gif"))
    49 => Some(("content-type", "image/jpeg"))
    50 => Some(("content-type", "image/png"))
    51 => Some(("content-type", "text/css"))
    52 => Some(("content-type", "text/html; charset=utf-8"))
    53 => Some(("content-type", "text/plain"))
    54 => Some(("content-type", "text/plain;charset=utf-8"))
    55 => Some(("range", "bytes=0-"))
    56 => Some(("strict-transport-security", "max-age=31536000"))
    57 =>
      Some(("strict-transport-security", "max-age=31536000; includesubdomains"))
    58 =>
      Some(
        (
          "strict-transport-security", "max-age=31536000; includesubdomains; preload",
        ),
      )
    59 => Some(("vary", "accept-encoding"))
    60 => Some(("vary", "origin"))
    61 => Some(("x-content-type-options", "nosniff"))
    62 => Some(("x-xss-protection", "1; mode=block"))
    63 => Some((":status", "100"))
    64 => Some((":status", "204"))
    65 => Some((":status", "206"))
    66 => Some((":status", "302"))
    67 => Some((":status", "400"))
    68 => Some((":status", "403"))
    69 => Some((":status", "421"))
    70 => Some((":status", "425"))
    71 => Some((":status", "500"))
    72 => Some(("accept-language", ""))
    73 => Some(("access-control-allow-credentials", "FALSE"))
    74 => Some(("access-control-allow-credentials", "TRUE"))
    75 => Some(("access-control-allow-headers", "*"))
    76 => Some(("access-control-allow-methods", "get"))
    77 => Some(("access-control-allow-methods", "get, post, options"))
    78 => Some(("access-control-allow-methods", "options"))
    79 => Some(("access-control-expose-headers", "content-length"))
    80 => Some(("access-control-request-headers", "content-type"))
    81 => Some(("access-control-request-method", "get"))
    82 => Some(("access-control-request-method", "post"))
    83 => Some(("alt-svc", "clear"))
    84 => Some(("authorization", ""))
    85 =>
      Some(
        (
          "content-security-policy", "script-src 'none'; object-src 'none'; base-uri 'none'",
        ),
      )
    86 => Some(("early-data", "1"))
    87 => Some(("expect-ct", ""))
    88 => Some(("forwarded", ""))
    89 => Some(("if-range", ""))
    90 => Some(("origin", ""))
    91 => Some(("purpose", "prefetch"))
    92 => Some(("server", ""))
    93 => Some(("timing-allow-origin", "*"))
    94 => Some(("upgrade-insecure-requests", "1"))
    95 => Some(("user-agent", ""))
    96 => Some(("x-forwarded-for", ""))
    97 => Some(("x-frame-options", "deny"))
    98 => Some(("x-frame-options", "sameorigin"))
    _ => None
  }
}

///|
fn read_h3_varint(data : Bytes, pos : Int32, end : Int32) -> (UInt64, Int32)? {
  if pos < 0 || pos >= end {
    return None
  }
  let b0 = data[pos].to_int()
  let prefix = (b0 >> 6) & 0x03
  let nbytes = 1 << prefix
  if pos + nbytes > end {
    return None
  }
  let mut val : UInt64 = (b0 & 0x3F).to_uint64()
  for i = 1; i < nbytes; i = i + 1 {
    val = (val << 8) | data[pos + i].to_int().to_uint64()
  }
  Some((val, pos + nbytes))
}

///|
fn write_h3_varint(w : @bin.ByteWriter, val : UInt64) -> Unit {
  if val < 64UL {
    w.write_u8(val.to_int())
  } else if val < 16384UL {
    w.write_u16_be((0x4000UL | val).to_uint())
  } else if val < 1073741824UL {
    w.write_u32_be((0x80000000UL | val).to_uint())
  } else {
    w.write_u64_be(0xC000000000000000UL | val)
  }
}

///|
/// Decode an RFC 9204 §4.5 QPACK Encoded Field Section (prefix + static-table & literal field lines,
/// supporting both raw ASCII and RFC 7541 Appendix B Huffman-encoded strings).
pub fn decode_qpack_field_section(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Array[(String, String)] raise @bin.ParseError {
  if offset < 0 || len < 2 || offset + len > data.length() {
    raise @bin.ParseError::UnexpectedEof(
      offset~,
      needed=if len < 2 { 2 } else { len },
      remaining=if offset < data.length() { data.length() - offset } else { 0 },
    )
  }
  let r = @bin.ByteReader::from_range(data, offset, len)
  // §4.5.1 Encoded Field Section Prefix: Required Insert Count (8+) + S(1) + Delta Base (7+)
  let b0 = r.read_u8_int()
  let req_insert_count = decode_hpack_int(r, b0, 8)
  if r.remaining() < 1 {
    raise @bin.ParseError::UnexpectedEof(
      offset=r.offset(),
      needed=1,
      remaining=0,
    )
  }
  let b1 = r.read_u8_int()
  let _delta_base = decode_hpack_int(r, b1, 7)

  let out : Array[(String, String)] = []
  while r.remaining() > 0 && out.length() < 256 {
    let pos = r.offset()
    let fb = r.read_u8_int()
    if (fb & 0x80) != 0 {
      // §4.5.2 Indexed Field Line: 1 | T | Index (6+)
      let is_static = (fb & 0x40) != 0
      let idx = decode_hpack_int(r, fb, 6)
      if is_static {
        match qpack_static_entry(idx) {
          Some(kv) => out.push(kv)
          None =>
            raise @bin.ParseError::InvalidHeader(
              offset=pos,
              reason="QPACK static index \{idx} out of range (0..98)",
            )
        }
      } else if req_insert_count == 0 {
        raise @bin.ParseError::InvalidHeader(
          offset=pos,
          reason="QPACK dynamic reference with Required Insert Count = 0",
        )
      } else {
        out.push(("<qpack-dyn:\{idx}>", ""))
      }
    } else if (fb & 0xC0) == 0x40 {
      // §4.5.4 Literal Field Line With Name Reference: 0 | 1 | N | T | Name Index (4+)
      let is_static = (fb & 0x10) != 0
      let idx = decode_hpack_int(r, fb, 4)
      let val = decode_hpack_string(data, r)
      if is_static {
        match qpack_static_entry(idx) {
          Some((name, _)) => out.push((name, val))
          None =>
            raise @bin.ParseError::InvalidHeader(
              offset=pos,
              reason="QPACK static name index \{idx} out of range (0..98)",
            )
        }
      } else if req_insert_count == 0 {
        raise @bin.ParseError::InvalidHeader(
          offset=pos,
          reason="QPACK dynamic name reference with Required Insert Count = 0",
        )
      } else {
        out.push(("<qpack-dyn:\{idx}>", val))
      }
    } else if (fb & 0xE0) == 0x20 {
      // §4.5.6 Literal Field Line With Literal Name: 0 | 0 | 1 | N | H | Name Len (3+)
      let name_huff = (fb & 0x08) != 0
      let name_len = decode_hpack_int(r, fb, 3)
      if name_len < 0 || name_len > r.remaining() {
        raise @bin.ParseError::UnexpectedEof(
          offset=r.offset(),
          needed=name_len,
          remaining=r.remaining(),
        )
      }
      let noff = r.offset()
      r.skip(name_len)
      let name = if name_huff {
        hpack_huffman_decode(data, noff, name_len)
      } else {
        @bin.bytes_to_ascii_lossy(data, noff, name_len)
      }
      let val = decode_hpack_string(data, r)
      out.push((name, val))
    } else if (fb & 0xF0) == 0x10 {
      // §4.5.3 Indexed Field Line With Post-Base Index: 0 | 0 | 0 | 1 | Index (4+)
      let idx = decode_hpack_int(r, fb, 4)
      if req_insert_count == 0 {
        raise @bin.ParseError::InvalidHeader(
          offset=pos,
          reason="QPACK post-base index with Required Insert Count = 0",
        )
      }
      out.push(("<qpack-post:\{idx}>", ""))
    } else {
      // §4.5.5 Literal Field Line With Post-Base Name Reference: 0 | 0 | 0 | 0 | N | Index (3+)
      let idx = decode_hpack_int(r, fb, 3)
      let val = decode_hpack_string(data, r)
      if req_insert_count == 0 {
        raise @bin.ParseError::InvalidHeader(
          offset=pos,
          reason="QPACK post-base name ref with Required Insert Count = 0",
        )
      }
      out.push(("<qpack-post:\{idx}>", val))
    }
  }
  out
}

///|
/// Encode HTTP/3 headers into an RFC 9204 QPACK Field Section using the 99-entry static table
/// and optional RFC 7541 Appendix B Huffman compression (Required Insert Count = 0).
pub fn encode_qpack_headers(
  headers : Array[(String, String)],
  use_huffman~ : Bool = true,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=128)
  // Encoded Field Section Prefix: Required Insert Count = 0, Delta Base = 0
  w.write_u8(0)
  w.write_u8(0)
  for kv in headers {
    let (k, v) = kv
    let mut exact_idx = -1
    let mut name_idx = -1
    for i = 0; i <= 98; i = i + 1 {
      match qpack_static_entry(i) {
        Some((sk, sv)) =>
          if sk == k {
            if name_idx < 0 {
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
    if exact_idx >= 0 {
      // §4.5.2 Indexed Field Line (static T=1 -> 0xC0, 6-bit prefix)
      encode_hpack_int(w, 0xC0, 6, exact_idx)
    } else if name_idx >= 0 {
      // §4.5.4 Literal Field Line With Name Reference (static T=1 -> 0x50, 4-bit prefix)
      encode_hpack_int(w, 0x50, 4, name_idx)
      encode_hpack_string(w, v, use_huffman)
    } else {
      // §4.5.6 Literal Field Line With Literal Name (001 N H len(3+))
      if use_huffman {
        let enc_name = hpack_huffman_encode(k)
        if enc_name.length() < k.length() {
          encode_hpack_int(w, 0x28, 3, enc_name.length())
          w.write_bytes(enc_name)
        } else {
          encode_hpack_int(w, 0x20, 3, k.length())
          w.write_ascii(k)
        }
      } else {
        encode_hpack_int(w, 0x20, 3, k.length())
        w.write_ascii(k)
      }
      encode_hpack_string(w, v, use_huffman)
    }
  }
  w.to_bytes()
}

///|
/// Build a single RFC 9114 HTTP/3 frame (`type(varint) || length(varint) || payload`).
pub fn build_http3_frame(frame_type : UInt64, payload : Bytes) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=16 + payload.length())
  write_h3_varint(w, frame_type)
  write_h3_varint(w, payload.length().to_uint64())
  w.write_bytes(payload)
  w.to_bytes()
}

///|
/// Build an RFC 9114 §7.2.4 HTTP/3 SETTINGS frame (`0x04`) from `(id, value)` pairs.
pub fn build_http3_settings(settings : Array[(UInt64, UInt64)]) -> Bytes {
  let pw = @bin.ByteWriter::new(capacity=settings.length() * 8)
  for kv in settings {
    write_h3_varint(pw, kv.0)
    write_h3_varint(pw, kv.1)
  }
  build_http3_frame(0x04UL, pw.to_bytes())
}

///|
/// Build an RFC 9114 §7.2.6 HTTP/3 GOAWAY frame (`0x07`).
pub fn build_http3_goaway(id : UInt64) -> Bytes {
  let pw = @bin.ByteWriter::new(capacity=8)
  write_h3_varint(pw, id)
  build_http3_frame(0x07UL, pw.to_bytes())
}

///|
/// Build an RFC 9114 §7.2.7 HTTP/3 MAX_PUSH_ID frame (`0x0d`).
pub fn build_http3_max_push_id(push_id : UInt64) -> Bytes {
  let pw = @bin.ByteWriter::new(capacity=8)
  write_h3_varint(pw, push_id)
  build_http3_frame(0x0dUL, pw.to_bytes())
}

///|
/// Convenience builder for an RFC 9114 HTTP/3 request stream (`HEADERS` + optional `DATA`).
pub fn build_http3_request(
  method_name : String,
  authority : String,
  path : String,
  headers~ : Array[(String, String)] = [],
  body~ : Bytes = b"",
  scheme~ : String = "https",
  use_huffman~ : Bool = true,
) -> Bytes {
  let all_hdrs : Array[(String, String)] = [
    (":method", method_name),
    (":scheme", scheme),
    (":authority", authority),
    (":path", path),
  ]
  for kv in headers {
    all_hdrs.push(kv)
  }
  let qpack = encode_qpack_headers(all_hdrs, use_huffman~)
  let hf = build_http3_frame(0x01UL, qpack)
  if body.length() == 0 {
    return hf
  }
  let df = build_http3_frame(0x00UL, body)
  let w = @bin.ByteWriter::new(capacity=hf.length() + df.length())
  w.write_bytes(hf)
  w.write_bytes(df)
  w.to_bytes()
}

///|
/// Convenience builder for an RFC 9114 HTTP/3 response stream (`HEADERS` + optional `DATA`).
pub fn build_http3_response(
  status : String,
  headers~ : Array[(String, String)] = [],
  body~ : Bytes = b"",
  use_huffman~ : Bool = true,
) -> Bytes {
  let all_hdrs : Array[(String, String)] = [(":status", status)]
  for kv in headers {
    all_hdrs.push(kv)
  }
  let qpack = encode_qpack_headers(all_hdrs, use_huffman~)
  let hf = build_http3_frame(0x01UL, qpack)
  if body.length() == 0 {
    return hf
  }
  let df = build_http3_frame(0x00UL, body)
  let w = @bin.ByteWriter::new(capacity=hf.length() + df.length())
  w.write_bytes(hf)
  w.write_bytes(df)
  w.to_bytes()
}

///|
/// Parse a sequence of RFC 9114 HTTP/3 frames (`DATA`, `HEADERS`, `SETTINGS`, `GOAWAY`, `MAX_PUSH_ID`, `CANCEL_PUSH`).
pub fn parse_http3_frames(
  data : Bytes,
  offset~ : Int32 = 0,
  len~ : Int32 = -1,
) -> Array[Http3Frame] {
  let eff_len = if len < 0 { data.length() - offset } else { len }
  if offset < 0 || eff_len <= 0 || offset + eff_len > data.length() {
    return []
  }
  let end = offset + eff_len
  let mut pos = offset
  let out : Array[Http3Frame] = []
  while pos < end && out.length() < 128 {
    let (ftype, p1) = match read_h3_varint(data, pos, end) {
      Some(pair) => pair
      None => break
    }
    let (flen_u, p2) = match read_h3_varint(data, p1, end) {
      Some(pair) => pair
      None => break
    }
    let rem_u = (end - p2).to_uint64()
    if flen_u > rem_u {
      break
    }
    let flen = flen_u.to_int()
    let f_end = p2 + flen
    if ftype == 0x00UL {
      // DATA
      let bw = @bin.ByteWriter::new(capacity=flen)
      for i = 0; i < flen; i = i + 1 {
        bw.write_byte(data[p2 + i])
      }
      out.push(Data(bw.to_bytes()))
    } else if ftype == 0x01UL {
      // HEADERS (QPACK Field Section)
      let hres : Result[Array[(String, String)], @bin.ParseError] = Ok(
        decode_qpack_field_section(data, p2, flen),
      ) catch {
        e => Err(e)
      }
      match hres {
        Ok(hs) => out.push(Headers(hs))
        Err(_) => break
      }
    } else if ftype == 0x03UL {
      // CANCEL_PUSH
      match read_h3_varint(data, p2, f_end) {
        Some((pid, p3)) =>
          if p3 == f_end {
            out.push(CancelPush(pid))
          } else {
            break
          }
        None => break
      }
    } else if ftype == 0x04UL {
      // SETTINGS: sequence of (id_varint, val_varint)
      let params : Array[(UInt64, UInt64)] = []
      let mut sp = p2
      let mut ok = true
      while sp < f_end && params.length() < 64 {
        match read_h3_varint(data, sp, f_end) {
          Some((sid, s1)) =>
            match read_h3_varint(data, s1, f_end) {
              Some((sval, s2)) => {
                params.push((sid, sval))
                sp = s2
              }
              None => {
                ok = false
                break
              }
            }
          None => {
            ok = false
            break
          }
        }
      }
      if !ok || sp != f_end {
        break
      }
      out.push(Settings(params))
    } else if ftype == 0x07UL {
      // GOAWAY: stream_id_or_push_id(varint)
      match read_h3_varint(data, p2, f_end) {
        Some((gid, p3)) =>
          if p3 == f_end {
            out.push(GoAway(gid))
          } else {
            break
          }
        None => break
      }
    } else if ftype == 0x0dUL {
      // MAX_PUSH_ID: push_id(varint)
      match read_h3_varint(data, p2, f_end) {
        Some((pid, p3)) =>
          if p3 == f_end {
            out.push(MaxPushId(pid))
          } else {
            break
          }
        None => break
      }
    } else {
      out.push(Unknown(frame_type=ftype, payload_len=flen))
    }
    pos = f_end
  }
  out
}

///|
/// Parse an RFC 9114 HTTP/3 QUIC stream payload into a high-level `Http3Message`
/// containing decoded QPACK headers, reassembled DATA body, SETTINGS, GOAWAY, and MAX_PUSH_ID.
/// Returns `None` if `data` is empty, truncated, or contains no recognized HTTP/3 frames.
pub fn parse_http3_stream(data : Bytes) -> Http3Message? {
  if data.length() == 0 {
    return None
  }
  let end = data.length()
  let mut pos = 0
  let frames : Array[Http3Frame] = []
  let mut known_count = 0
  while pos < end && frames.length() < 128 {
    let (_ftype, p1) = match read_h3_varint(data, pos, end) {
      Some(pair) => pair
      None => return None
    }
    let (flen_u, p2) = match read_h3_varint(data, p1, end) {
      Some(pair) => pair
      None => return None
    }
    if flen_u > (end - p2).to_uint64() {
      return None
    }
    let flen = flen_u.to_int()
    let f_end = p2 + flen
    let sub = parse_http3_frames(data, offset=pos, len=f_end - pos)
    if sub.length() != 1 {
      return None
    }
    let f = sub[0]
    match f {
      Unknown(_) => ()
      _ => known_count += 1
    }
    frames.push(f)
    pos = f_end
  }
  if frames.length() == 0 || known_count == 0 || pos != end {
    return None
  }
  let headers : Array[(String, String)] = []
  let body_w = @bin.ByteWriter::new()
  let settings : Array[(UInt64, UInt64)] = []
  let mut goaway_id : UInt64? = None
  let mut max_push_id : UInt64? = None
  for f in frames {
    match f {
      Headers(hs) =>
        for kv in hs {
          headers.push(kv)
        }
      Data(chunk) => body_w.write_bytes(chunk)
      Settings(ps) =>
        for kv in ps {
          settings.push(kv)
        }
      GoAway(id) => goaway_id = Some(id)
      MaxPushId(id) => max_push_id = Some(id)
      CancelPush(_) | Unknown(_) => ()
    }
  }
  let mut method_name = ""
  let mut scheme = ""
  let mut authority = ""
  let mut path = ""
  let mut status = ""
  for kv in headers {
    if kv.0 == ":method" {
      method_name = kv.1
    } else if kv.0 == ":scheme" {
      scheme = kv.1
    } else if kv.0 == ":authority" {
      authority = kv.1
    } else if kv.0 == ":path" {
      path = kv.1
    } else if kv.0 == ":status" {
      status = kv.1
    }
  }
  let is_request = method_name.length() > 0
  let body = body_w.to_bytes()
  let prev_len = if body.length() > 256 { 256 } else { body.length() }
  let body_preview = if prev_len > 0 {
    @bin.bytes_to_ascii_lossy(body, 0, prev_len)
  } else {
    ""
  }
  Some({
    is_request,
    method_name,
    scheme,
    authority,
    path,
    status,
    headers,
    body,
    body_preview,
    settings,
    goaway_id,
    max_push_id,
    frames,
  })
}

///|
fn is_safe_http_token(s : String) -> Bool {
  if s.length() == 0 {
    return false
  }
  for c in s {
    let code = c.to_int()
    let ok = (code >= 65 && code <= 90) ||
      (code >= 97 && code <= 122) ||
      (code >= 48 && code <= 57) ||
      c == '-'
    if !ok {
      return false
    }
  }
  true
}

///|
fn shell_escape_h3(s : String) -> String {
  let sb = StringBuilder()
  for c in s {
    let code = c.to_int()
    if c == '\'' {
      sb.write_string("'\\''")
    } else if code >= 0x20 && code != 0x7F {
      sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
/// Generate a shell-safe `curl --http3 ...` command reproducing a decoded HTTP/3 request.
/// Returns `""` for non-request messages (e.g., responses or SETTINGS-only control streams).
pub fn Http3Message::to_curl(
  self : Http3Message,
  host_fallback~ : String = "localhost",
) -> String {
  if !self.is_request || self.method_name.length() == 0 {
    return ""
  }
  let eff_scheme = if self.scheme.length() > 0 { self.scheme } else { "https" }
  let eff_host = if self.authority.length() > 0 {
    self.authority
  } else {
    host_fallback
  }
  let eff_path = if self.path.length() > 0 { self.path } else { "/" }
  let sb = StringBuilder()
  sb.write_string("curl --http3 -X ")
  if is_safe_http_token(self.method_name) {
    sb.write_string(self.method_name)
  } else {
    sb.write_char('\'')
    sb.write_string(shell_escape_h3(self.method_name))
    sb.write_char('\'')
  }
  sb.write_string(
    " '\{shell_escape_h3(eff_scheme)}://\{shell_escape_h3(eff_host)}\{shell_escape_h3(eff_path)}'",
  )
  for kv in self.headers {
    if kv.0.has_prefix(":") {
      continue
    }
    let lk = to_lower_ascii(kv.0)
    if lk == "content-length" {
      continue
    }
    sb.write_string(" -H '\{shell_escape_h3(kv.0)}: \{shell_escape_h3(kv.1)}'")
  }
  if self.body.length() > 0 {
    let body_text = @bin.bytes_to_ascii_lossy(self.body, 0, self.body.length())
    sb.write_string(" --data-raw '\{shell_escape_h3(body_text)}'")
  }
  sb.to_string()
}
