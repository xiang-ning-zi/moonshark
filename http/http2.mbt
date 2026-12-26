///|
/// Parsed RFC 9113 HTTP/2 Binary Frame (with preface & GOAWAY/RST_STREAM error decoding).
#derive(Eq, Debug)
pub(all) struct Http2Frame {
  has_preface : Bool
  frame_type : Int32
  frame_type_name : String
  flags : Int32
  stream_id : UInt32
  payload_len : Int32
  error_code : UInt32?
  error_name : String?
  headers : Array[(String, String)]
  offset : Int32
  length : Int32
}

///|
pub fn http2_frame_type_name(t : Int32) -> String {
  match t {
    0 => "DATA"
    1 => "HEADERS"
    2 => "PRIORITY"
    3 => "RST_STREAM"
    4 => "SETTINGS"
    5 => "PUSH_PROMISE"
    6 => "PING"
    7 => "GOAWAY"
    8 => "WINDOW_UPDATE"
    9 => "CONTINUATION"
    other => "TYPE(\{other})"
  }
}

///|
pub fn http2_error_name(code : UInt32) -> String {
  match code {
    0U => "NO_ERROR"
    1U => "PROTOCOL_ERROR"
    2U => "INTERNAL_ERROR"
    3U => "FLOW_CONTROL_ERROR"
    4U => "SETTINGS_TIMEOUT"
    5U => "STREAM_CLOSED"
    6U => "FRAME_SIZE_ERROR"
    7U => "REFUSED_STREAM"
    8U => "CANCEL"
    11U => "ENHANCE_YOUR_CALM"
    other => "ERR(0x\{other})"
  }
}

///|
pub fn Http2Frame::summary(self : Http2Frame) -> String {
  let pref = if self.has_preface { "Magic + " } else { "" }
  match self.error_name {
    Some(en) =>
      "HTTP/2 \{pref}\{self.frame_type_name} stream=\{self.stream_id} \{en}"
    None =>
      if self.frame_type == 1 && self.headers.length() > 0 {
        let mut meth = ""
        let mut path = ""
        let mut status = ""
        for kv in self.headers {
          if kv.0 == ":method" {
            meth = kv.1
          } else if kv.0 == ":path" {
            path = kv.1
          } else if kv.0 == ":status" {
            status = kv.1
          }
        }
        if meth.length() > 0 {
          "HTTP/2 \{pref}HEADERS stream=\{self.stream_id} \{meth} \{path}"
        } else if status.length() > 0 {
          "HTTP/2 \{pref}HEADERS stream=\{self.stream_id} status=\{status}"
        } else {
          "HTTP/2 \{pref}HEADERS stream=\{self.stream_id} (\{self.headers.length()} headers)"
        }
      } else {
        "HTTP/2 \{pref}\{self.frame_type_name} stream=\{self.stream_id} len=\{self.payload_len}"
      }
  }
}

///|
/// Check whether payload starts with the RFC 9113 HTTP/2 client connection preface.
pub fn starts_with_http2_preface(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Bool {
  if len < 24 || offset < 0 || offset + len > data.length() {
    return false
  }
  ascii_starts_with(data, offset, len, "PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n")
}

///|
/// Check whether a TCP payload is either an HTTP/2 connection preface or a valid HTTP/2 binary frame
/// (strict validation on frame type, payload length match, and reserved stream bit).
pub fn looks_like_http2(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if starts_with_http2_preface(data, offset, len) {
    return true
  }
  if len < 9 || offset < 0 || offset + len > data.length() {
    return false
  }
  let flen = (data[offset].to_int() << 16) |
    (data[offset + 1].to_int() << 8) |
    data[offset + 2].to_int()
  let ftype = data[offset + 3].to_int()
  let r_bit = (data[offset + 5].to_int() & 0x80) != 0
  if r_bit || ftype < 0 || ftype > 9 {
    return false
  }
  // Exact frame length fit (for standalone or coalesced frames)
  if 9 + flen > len {
    return false
  }
  // Avoid false positives on random binary payloads: require clean frame-type invariants
  match ftype {
    4 =>
      flen % 6 == 0 &&
      data[offset + 5].to_int() == 0 &&
      data[offset + 6].to_int() == 0 &&
      data[offset + 7].to_int() == 0 &&
      data[offset + 8].to_int() == 0
    6 => flen == 8
    7 => flen >= 8
    3 => flen == 4
    8 => flen == 4
    _ => 9 + flen == len
  }
}

///|
/// Parse an RFC 9113 HTTP/2 connection preface + first frame (or standalone frame).
pub fn parse_http2_frame(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Http2Frame raise @bin.ParseError {
  let has_preface = starts_with_http2_preface(data, offset, len)
  let frame_off = if has_preface { offset + 24 } else { offset }
  let frame_avail = if has_preface { len - 24 } else { len }
  if frame_avail < 9 {
    if has_preface {
      return {
        has_preface: true,
        frame_type: -1,
        frame_type_name: "PREFACE",
        flags: 0,
        stream_id: 0U,
        payload_len: 0,
        error_code: None,
        error_name: None,
        headers: [],
        offset,
        length: len,
      }
    }
    raise @bin.ParseError::UnexpectedEof(
      offset=frame_off,
      needed=9,
      remaining=frame_avail,
    )
  }
  let r = @bin.ByteReader::from_range(data, frame_off, frame_avail)
  let payload_len = r.read_u24_be().reinterpret_as_int()
  let frame_type = r.read_u8_int()
  let flags = r.read_u8_int()
  let stream_id = r.read_u32_be() & 0x7FFFFFFFU

  let mut error_code : UInt32? = None
  let mut error_name : String? = None
  let mut headers : Array[(String, String)] = []
  if frame_type == 1 && payload_len > 0 {
    // HEADERS frame (RFC 9113 §6.2): optional PADDED (0x08) & PRIORITY (0x20)
    let avail = if payload_len < r.remaining() {
      payload_len
    } else {
      r.remaining()
    }
    let hr = r.sub_reader(avail)
    let mut pad_len = 0
    if (flags & 0x08) != 0 && hr.remaining() >= 1 {
      pad_len = hr.read_u8_int()
    }
    if (flags & 0x20) != 0 && hr.remaining() >= 5 {
      hr.skip(5)
    }
    let hblock_len = hr.remaining() - pad_len
    if hblock_len > 0 {
      let hres : Result[Array[(String, String)], @bin.ParseError] = Ok(
        decode_hpack_block(data, hr.offset(), hblock_len),
      ) catch {
        e => Err(e)
      }
      match hres {
        Ok(hs) => headers = hs
        Err(_) => ()
      }
    }
  } else if frame_type == 3 && r.remaining() >= 4 {
    // RST_STREAM
    let ec = r.read_u32_be()
    error_code = Some(ec)
    error_name = Some(http2_error_name(ec))
  } else if frame_type == 7 && r.remaining() >= 8 {
    // GOAWAY: last_stream_id(4) + error_code(4)
    r.skip(4)
    let ec = r.read_u32_be()
    error_code = Some(ec)
    error_name = Some(http2_error_name(ec))
  }
  {
    has_preface,
    frame_type,
    frame_type_name: http2_frame_type_name(frame_type),
    flags,
    stream_id,
    payload_len,
    error_code,
    error_name,
    headers,
    offset,
    length: len,
  }
}

///|
/// Build an RFC 9113 HTTP/2 binary frame (optionally prefixed with connection magic).
pub fn build_http2_frame(
  frame_type : Int32,
  flags : Int32,
  stream_id : UInt32,
  payload : Bytes,
  with_preface~ : Bool = false,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=32 + payload.length())
  if with_preface {
    w.write_ascii("PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n")
  }
  w.write_u24_be(payload.length().reinterpret_as_uint())
  w.write_u8(frame_type)
  w.write_u8(flags)
  w.write_u32_be(stream_id & 0x7FFFFFFFU)
  w.write_bytes(payload)
  w.to_bytes()
}
