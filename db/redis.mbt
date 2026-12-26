///|
/// Parsed Redis RESP2/RESP3 Command or Reply.
#derive(Eq, Debug)
pub(all) struct RedisMessage {
  is_command : Bool
  resp_type : String
  command : String?
  key : String?
  args_count : Int32
  is_error : Bool
  error_message : String?
  summary_text : String
  offset : Int32
  length : Int32
}

///|
pub fn RedisMessage::summary(self : RedisMessage) -> String {
  if self.is_error {
    let msg = self.error_message.unwrap_or("ERR")
    "Redis ERROR: \{msg}"
  } else if self.is_command {
    let cmd = self.command.unwrap_or("CMD")
    match self.key {
      Some(k) => "Redis \{cmd} \{k} (\{self.args_count} args)"
      None => "Redis \{cmd} (\{self.args_count} args)"
    }
  } else {
    "Redis \{self.resp_type}: \{self.summary_text}"
  }
}

///|
fn find_crlf(data : Bytes, start : Int32, end : Int32) -> Int32? {
  let mut i = start
  while i + 1 < end {
    if data[i] == b'\r' && data[i + 1] == b'\n' {
      return Some(i)
    }
    i += 1
  }
  None
}

///|
fn parse_ascii_int(data : Bytes, start : Int32, end : Int32) -> Int32? {
  if start >= end {
    return None
  }
  let mut i = start
  let mut neg = false
  if data[i] == b'-' {
    neg = true
    i += 1
  }
  if i >= end {
    return None
  }
  let mut val = 0
  while i < end {
    let b = data[i].to_int()
    if b < 48 || b > 57 {
      return None
    }
    val = val * 10 + (b - 48)
    i += 1
  }
  Some(if neg { -val } else { val })
}

///|
fn to_upper_ascii(s : String) -> String {
  let sb = StringBuilder()
  for c in s {
    let code = c.to_int()
    if code >= 97 && code <= 122 {
      sb.write_char((code - 32).unsafe_to_char())
    } else {
      sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
/// Check whether TCP payload looks like a Redis RESP2/RESP3 message.
pub fn looks_like_redis(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 4 || offset < 0 || offset + len > data.length() {
    return false
  }
  let end = offset + len
  let first = data[offset]
  if first != b'*' &&
    first != b'+' &&
    first != b'-' &&
    first != b':' &&
    first != b'$' {
    return false
  }
  match find_crlf(data, offset + 1, end) {
    None => false
    Some(eol) =>
      if first == b'*' || first == b':' || first == b'$' {
        parse_ascii_int(data, offset + 1, eol) is Some(_)
      } else {
        // Simple string '+' or error '-' must have at least 1 printable char before CRLF
        eol > offset + 1
      }
  }
}

///|
/// Parse a Redis RESP2/RESP3 request or reply frame.
pub fn parse_redis(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> RedisMessage raise @bin.ParseError {
  if !looks_like_redis(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload is not a valid Redis RESP frame",
    )
  }
  let end = offset + len
  let first = data[offset]
  let eol = find_crlf(data, offset + 1, end).unwrap()
  match first {
    b'+' => {
      let txt = @bin.bytes_to_ascii_lossy(data, offset + 1, eol - offset - 1)
      {
        is_command: false,
        resp_type: "SimpleString",
        command: None,
        key: None,
        args_count: 0,
        is_error: false,
        error_message: None,
        summary_text: txt,
        offset,
        length: len,
      }
    }
    b'-' => {
      let msg = @bin.bytes_to_ascii_lossy(data, offset + 1, eol - offset - 1)
      {
        is_command: false,
        resp_type: "Error",
        command: None,
        key: None,
        args_count: 0,
        is_error: true,
        error_message: Some(msg),
        summary_text: msg,
        offset,
        length: len,
      }
    }
    b':' => {
      let num_s = @bin.bytes_to_ascii_lossy(data, offset + 1, eol - offset - 1)
      {
        is_command: false,
        resp_type: "Integer",
        command: None,
        key: None,
        args_count: 0,
        is_error: false,
        error_message: None,
        summary_text: num_s,
        offset,
        length: len,
      }
    }
    b'$' => {
      let blen = parse_ascii_int(data, offset + 1, eol).unwrap_or(-1)
      let txt = if blen < 0 {
        "(nil)"
      } else {
        let bstart = eol + 2
        let avail = if bstart + blen <= end { blen } else { end - bstart }
        let preview_len = if avail > 64 {
          64
        } else if avail < 0 {
          0
        } else {
          avail
        }
        "\"\{@bin.bytes_to_ascii_lossy(data, bstart, preview_len)}\""
      }
      {
        is_command: false,
        resp_type: "BulkString",
        command: None,
        key: None,
        args_count: 0,
        is_error: false,
        error_message: None,
        summary_text: txt,
        offset,
        length: len,
      }
    }
    _ => {
      // Array '*' — typically a client command like *2\r\n$3\r\nGET\r\n$8\r\nuser:101\r\n
      let count = parse_ascii_int(data, offset + 1, eol).unwrap_or(0)
      let items : Array[String] = []
      let mut pos = eol + 2
      let limit = if count > 16 { 16 } else if count < 0 { 0 } else { count }
      for _i = 0; _i < limit; _i = _i + 1 {
        if pos >= end {
          break
        }
        if data[pos] == b'$' {
          match find_crlf(data, pos + 1, end) {
            None => break
            Some(len_eol) => {
              let blen = parse_ascii_int(data, pos + 1, len_eol).unwrap_or(-1)
              pos = len_eol + 2
              if blen < 0 {
                items.push("(nil)")
              } else if pos + blen <= end {
                let take = if blen > 64 { 64 } else { blen }
                items.push(@bin.bytes_to_ascii_lossy(data, pos, take))
                pos = pos + blen + 2
              } else {
                break
              }
            }
          }
        } else {
          break
        }
      }
      if items.length() > 0 {
        let cmd = to_upper_ascii(items[0])
        let key = if items.length() >= 2 { Some(items[1]) } else { None }
        let sb = StringBuilder()
        for j = 0; j < items.length(); j = j + 1 {
          if j > 0 {
            sb.write_char(' ')
          }
          sb.write_string(items[j])
        }
        {
          is_command: true,
          resp_type: "Array",
          command: Some(cmd),
          key,
          args_count: count,
          is_error: false,
          error_message: None,
          summary_text: sb.to_string(),
          offset,
          length: len,
        }
      } else {
        {
          is_command: false,
          resp_type: "Array",
          command: None,
          key: None,
          args_count: count,
          is_error: false,
          error_message: None,
          summary_text: "Array(\{count})",
          offset,
          length: len,
        }
      }
    }
  }
}

///|
/// Build a valid Redis RESP2 Array command (e.g. `["GET", "session:42"]`).
pub fn build_redis_command(args : Array[String]) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=64)
  w.write_ascii("*\{args.length()}\r\n")
  for a in args {
    w.write_ascii("$\{a.length()}\r\n")
    w.write_ascii(a)
    w.write_ascii("\r\n")
  }
  w.to_bytes()
}

///|
/// Build a Redis RESP2 SimpleString ('+'), Error ('-'), Integer (':'), or BulkString ('$').
pub fn build_redis_reply(prefix : Char, content : String) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=content.length() + 16)
  if prefix == '$' {
    w.write_ascii("$\{content.length()}\r\n")
    w.write_ascii(content)
    w.write_ascii("\r\n")
  } else {
    w.write_u8(prefix.to_int())
    w.write_ascii(content)
    w.write_ascii("\r\n")
  }
  w.to_bytes()
}
