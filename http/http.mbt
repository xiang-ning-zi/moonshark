///|
/// Parsed HTTP/1.x Request or Response message.
#derive(Eq, Debug)
pub(all) struct HttpMessage {
  is_request : Bool
  method_name : String
  uri : String
  version : String
  status_code : Int32
  reason : String
  headers : Array[(String, String)]
  host : String?
  content_type : String?
  content_encoding : String?
  user_agent : String?
  content_length : Int32?
  is_chunked : Bool
  gzip_decompressed_info : String?
  decompressed_body : Bytes?
  body_preview : String
  offset : Int32
  length : Int32
}

///|
pub fn HttpMessage::summary(self : HttpMessage) -> String {
  if self.is_request {
    "\{self.method_name} \{self.uri} \{self.version}"
  } else {
    "\{self.version} \{self.status_code} \{self.reason}"
  }
}

///|
/// Parsed RFC 6455 WebSocket Frame (with automatic XOR unmasking).
#derive(Eq, Debug)
pub(all) struct WebSocketFrame {
  fin : Bool
  opcode : Int32
  masked : Bool
  payload_len : Int32
  payload_text : String
  offset : Int32
  length : Int32
}

///|
pub fn WebSocketFrame::opcode_name(self : WebSocketFrame) -> String {
  match self.opcode {
    0 => "Continuation"
    1 => "Text"
    2 => "Binary"
    8 => "Close"
    9 => "Ping"
    10 => "Pong"
    other => "Opcode(\{other})"
  }
}

///|
fn ascii_starts_with(
  data : Bytes,
  offset : Int32,
  len : Int32,
  prefix : String,
) -> Bool {
  if len < prefix.length() {
    return false
  }
  let mut i = 0
  for c in prefix {
    if data[offset + i].to_int() != c.to_int() {
      return false
    }
    i += 1
  }
  true
}

///|
/// Quick check whether a TCP payload begins with an HTTP/1.x request or response line.
pub fn looks_like_http(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 12 || offset < 0 || offset + len > data.length() {
    return false
  }
  ascii_starts_with(data, offset, len, "HTTP/1.") ||
  ascii_starts_with(data, offset, len, "GET ") ||
  ascii_starts_with(data, offset, len, "POST ") ||
  ascii_starts_with(data, offset, len, "PUT ") ||
  ascii_starts_with(data, offset, len, "DELETE ") ||
  ascii_starts_with(data, offset, len, "PATCH ") ||
  ascii_starts_with(data, offset, len, "HEAD ") ||
  ascii_starts_with(data, offset, len, "OPTIONS ")
}

///|
fn find_crlf(data : Bytes, start : Int32, end : Int32) -> Int32 {
  let mut i = start
  while i + 1 < end {
    if data[i] == b'\r' && data[i + 1] == b'\n' {
      return i
    }
    i += 1
  }
  -1
}

///|
fn trim_ascii(s : String) -> String {
  let chars : Array[Char] = []
  for c in s {
    chars.push(c)
  }
  let mut lo = 0
  let mut hi = chars.length()
  while lo < hi && (chars[lo] == ' ' || chars[lo] == '\t') {
    lo += 1
  }
  while hi > lo && (chars[hi - 1] == ' ' || chars[hi - 1] == '\t') {
    hi -= 1
  }
  let sb = StringBuilder()
  for i = lo; i < hi; i = i + 1 {
    sb.write_char(chars[i])
  }
  sb.to_string()
}

///|
fn to_lower_ascii(s : String) -> String {
  let sb = StringBuilder()
  for c in s {
    let code = c.to_int()
    if code >= 65 && code <= 90 {
      sb.write_char((code + 32).unsafe_to_char())
    } else {
      sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
fn parse_uint_ascii(s : String) -> Int32? {
  let t = trim_ascii(s)
  if t.length() == 0 {
    return None
  }
  let mut v = 0
  for c in t {
    let code = c.to_int()
    if code < 48 || code > 57 {
      return None
    }
    v = v * 10 + (code - 48)
  }
  Some(v)
}

///|
fn split_first_char(s : String, sep : Char) -> (String, String)? {
  let left = StringBuilder()
  let right = StringBuilder()
  let mut found = false
  for c in s {
    if !found && c == sep {
      found = true
    } else if !found {
      left.write_char(c)
    } else {
      right.write_char(c)
    }
  }
  if found {
    Some((left.to_string(), right.to_string()))
  } else {
    None
  }
}

///|
/// Parse an HTTP/1.0 or HTTP/1.1 request or response from TCP payload bytes.
pub fn parse_http(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> HttpMessage raise @bin.ParseError {
  if !looks_like_http(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload does not start with HTTP/1.x request or status line",
    )
  }
  let end = offset + len
  let first_end = find_crlf(data, offset, end)
  let line_end = if first_end >= 0 { first_end } else { end }
  let start_line = @bin.bytes_to_ascii_lossy(data, offset, line_end - offset)

  let is_request = !start_line.has_prefix("HTTP/")
  let mut method_name = ""
  let mut uri = ""
  let mut version = "HTTP/1.1"
  let mut status_code = 0
  let mut reason = ""

  if is_request {
    match split_first_char(start_line, ' ') {
      Some((m, rest)) => {
        method_name = m
        match split_first_char(rest, ' ') {
          Some((u, v)) => {
            uri = u
            version = trim_ascii(v)
          }
          None => uri = trim_ascii(rest)
        }
      }
      None => method_name = start_line
    }
  } else {
    match split_first_char(start_line, ' ') {
      Some((v, rest)) => {
        version = v
        match split_first_char(rest, ' ') {
          Some((code_s, rsn)) => {
            status_code = parse_uint_ascii(code_s).unwrap_or(0)
            reason = trim_ascii(rsn)
          }
          None => status_code = parse_uint_ascii(rest).unwrap_or(0)
        }
      }
      None => version = start_line
    }
  }

  let headers : Array[(String, String)] = []
  let mut host : String? = None
  let mut content_type : String? = None
  let mut content_encoding : String? = None
  let mut user_agent : String? = None
  let mut content_length : Int32? = None
  let mut is_chunked = false

  let mut pos = if first_end >= 0 { first_end + 2 } else { end }
  let mut body_start = end
  while pos < end {
    let crlf = find_crlf(data, pos, end)
    if crlf == pos {
      body_start = pos + 2
      break
    }
    let next_end = if crlf >= 0 { crlf } else { end }
    let line = @bin.bytes_to_ascii_lossy(data, pos, next_end - pos)
    match split_first_char(line, ':') {
      Some((k, v)) => {
        let key = trim_ascii(k)
        let val = trim_ascii(v)
        headers.push((key, val))
        match to_lower_ascii(key) {
          "host" => host = Some(val)
          "content-type" => content_type = Some(val)
          "content-encoding" => content_encoding = Some(val)
          "user-agent" => user_agent = Some(val)
          "content-length" => content_length = parse_uint_ascii(val)
          "transfer-encoding" =>
            if to_lower_ascii(val).contains("chunked") {
              is_chunked = true
            }
          _ => ()
        }
      }
      None => ()
    }
    pos = if crlf >= 0 { crlf + 2 } else { end }
  }

  let body_len = if body_start < end { end - body_start } else { 0 }
  let mut gzip_decompressed_info : String? = None
  let mut decompressed_body : Bytes? = None
  let body_preview = if body_len > 0 {
    let raw_body : Bytes = if is_chunked {
      let decoded_b = decode_chunked_body_bytes(data, body_start, body_len)
      if decoded_b.length() > 0 {
        decoded_b
      } else {
        let bw = @bin.ByteWriter::new(capacity=body_len)
        for k = 0; k < body_len; k = k + 1 {
          bw.write_byte(data[body_start + k])
        }
        bw.to_bytes()
      }
    } else {
      let bw = @bin.ByteWriter::new(capacity=body_len)
      for k = 0; k < body_len; k = k + 1 {
        bw.write_byte(data[body_start + k])
      }
      bw.to_bytes()
    }
    let enc_dec : Bytes? = match content_encoding {
      Some(ce) => {
        let lce = to_lower_ascii(ce)
        if lce.contains("gzip") {
          @bin.gunzip(raw_body)
        } else if lce.contains("deflate") {
          match @bin.inflate_zlib(raw_body) {
            Some(b) => Some(b)
            None => @bin.inflate_raw(raw_body)
          }
        } else {
          None
        }
      }
      None => None
    }
    match enc_dec {
      Some(dec_b) => {
        gzip_decompressed_info = Some(
          "\{raw_body.length()}B -> \{dec_b.length()}B",
        )
        decompressed_body = Some(dec_b)
        let preview_len = if dec_b.length() > 1024 {
          1024
        } else {
          dec_b.length()
        }
        @bin.bytes_to_ascii_lossy(dec_b, 0, preview_len)
      }
      None =>
        if is_chunked {
          let decoded = @bin.bytes_to_ascii_lossy(
            raw_body,
            0,
            if raw_body.length() > 4096 {
              4096
            } else {
              raw_body.length()
            },
          )
          if decoded.length() > 0 {
            decoded
          } else {
            let preview_len = if body_len > 256 { 256 } else { body_len }
            @bin.bytes_to_ascii_lossy(data, body_start, preview_len)
          }
        } else {
          let preview_len = if body_len > 1024 { 1024 } else { body_len }
          @bin.bytes_to_ascii_lossy(data, body_start, preview_len)
        }
    }
  } else {
    ""
  }

  {
    is_request,
    method_name,
    uri,
    version,
    status_code,
    reason,
    headers,
    host,
    content_type,
    content_encoding,
    user_agent,
    content_length,
    is_chunked,
    gzip_decompressed_info,
    decompressed_body,
    body_preview,
    offset,
    length: len,
  }
}

///|
fn parse_hex_size(s : String) -> Int32? {
  let mut val = 0
  let mut count = 0
  for c in s {
    if c == ';' || c == ' ' || c == '\t' {
      break
    }
    let code = c.to_int()
    let d = if code >= 48 && code <= 57 {
      code - 48
    } else if code >= 65 && code <= 70 {
      code - 55
    } else if code >= 97 && code <= 102 {
      code - 87
    } else {
      return None
    }
    val = (val << 4) | d
    count += 1
    if count > 7 {
      return None
    }
  }
  if count == 0 {
    None
  } else {
    Some(val)
  }
}

///|
/// Reassemble an RFC 9112 HTTP/1.1 `Transfer-Encoding: chunked` message body into raw bytes.
fn decode_chunked_body_bytes(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Bytes {
  let end = offset + len
  let mut pos = offset
  let out = @bin.ByteWriter::new(capacity=if len > 512 { 512 } else { len })
  let mut total = 0
  while pos < end && total < 65536 {
    let crlf = find_crlf(data, pos, end)
    if crlf < 0 {
      break
    }
    let size_line = @bin.bytes_to_ascii_lossy(data, pos, crlf - pos)
    let chunk_size = match parse_hex_size(trim_ascii(size_line)) {
      Some(n) => n
      None => break
    }
    pos = crlf + 2
    if chunk_size == 0 {
      break
    }
    let avail = end - pos
    let take = if chunk_size < avail { chunk_size } else { avail }
    for i = 0; i < take && total < 65536; i = i + 1 {
      out.write_byte(data[pos + i])
      total += 1
    }
    pos += take
    if pos + 1 < end && data[pos] == b'\r' && data[pos + 1] == b'\n' {
      pos += 2
    }
  }
  out.to_bytes()
}

///|
/// Reassemble an RFC 9112 HTTP/1.1 `Transfer-Encoding: chunked` message body.
pub fn decode_chunked_body(data : Bytes, offset : Int32, len : Int32) -> String {
  let res = decode_chunked_body_bytes(data, offset, len)
  let cap = if res.length() > 4096 { 4096 } else { res.length() }
  @bin.bytes_to_ascii_lossy(res, 0, cap)
}

///|
fn shell_escape_single(s : String) -> String {
  let sb = StringBuilder()
  for c in s {
    if c == '\'' {
      sb.write_string("'\\''")
    } else if c != '\r' && c != '\n' {
      sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
/// Generate a ready-to-run `curl` command reproducing an HTTP/1.x request packet.
pub fn HttpMessage::to_curl(
  self : HttpMessage,
  dst_ip : String,
  dst_port : UInt32,
  is_https~ : Bool = false,
) -> String? {
  if !self.is_request || self.method_name.length() == 0 {
    return None
  }
  let scheme = if is_https || dst_port == 443U { "https" } else { "http" }
  let is_default_port = (scheme == "http" && dst_port == 80U) ||
    (scheme == "https" && dst_port == 443U)
  let host_str = match self.host {
    Some(h) =>
      if is_default_port || h.contains(":") {
        h
      } else {
        "\{h}:\{dst_port}"
      }
    None => if is_default_port { dst_ip } else { "\{dst_ip}:\{dst_port}" }
  }
  let sb = StringBuilder()
  sb.write_string(
    "curl -X \{self.method_name} '\{scheme}://\{shell_escape_single(host_str)}\{shell_escape_single(self.uri)}'",
  )
  for kv in self.headers {
    let lk = to_lower_ascii(kv.0)
    if lk == "host" || lk == "content-length" {
      continue
    }
    sb.write_string(
      " -H '\{shell_escape_single(kv.0)}: \{shell_escape_single(kv.1)}'",
    )
  }
  if self.body_preview.length() > 0 {
    sb.write_string(" --data-raw '\{shell_escape_single(self.body_preview)}'")
  }
  Some(sb.to_string())
}

///|
/// Parse an RFC 6455 WebSocket frame and automatically unmask masked client payloads.
pub fn parse_websocket_frame(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> WebSocketFrame raise @bin.ParseError {
  let r = @bin.ByteReader::from_range(data, offset, len)
  r.ensure(2)
  let b0 = r.read_u8_int()
  let b1 = r.read_u8_int()
  let fin = (b0 & 0x80) != 0
  let opcode = b0 & 0x0F
  let masked = (b1 & 0x80) != 0
  let len7 = b1 & 0x7F
  let payload_len = if len7 < 126 {
    len7
  } else if len7 == 126 {
    r.read_u16_be().reinterpret_as_int()
  } else {
    r.read_u64_be().to_int()
  }
  let mask : FixedArray[Int32] = [0, 0, 0, 0]
  if masked {
    r.ensure(4)
    for i = 0; i < 4; i = i + 1 {
      mask[i] = r.read_u8_int()
    }
  }
  let avail = r.remaining()
  let take = if payload_len < avail { payload_len } else { avail }
  let pay_off = r.offset()
  let unmasked = @bin.ByteWriter::new(capacity=take)
  for i = 0; i < take; i = i + 1 {
    let raw_b = data[pay_off + i].to_int()
    let b = if masked { raw_b ^ mask[i % 4] } else { raw_b }
    unmasked.write_u8(b)
  }
  let payload_bytes = unmasked.to_bytes()
  let preview_len = if take > 256 { 256 } else { take }
  let payload_text = @bin.bytes_to_ascii_lossy(payload_bytes, 0, preview_len)
  { fin, opcode, masked, payload_len, payload_text, offset, length: len, }
}
