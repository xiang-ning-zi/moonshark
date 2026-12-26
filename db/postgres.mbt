///|
/// Parsed PostgreSQL Wire Protocol v3 Message (Frontend or Backend).
#derive(Eq, Debug)
pub(all) struct PostgresMessage {
  direction : String
  msg_type : String
  query : String?
  tag : String?
  is_error : Bool
  severity : String?
  sqlstate : String?
  error_message : String?
  offset : Int32
  length : Int32
}

///|
pub fn PostgresMessage::summary(self : PostgresMessage) -> String {
  if self.is_error {
    let sev = self.severity.unwrap_or("ERROR")
    let code = self.sqlstate.unwrap_or("?????")
    let msg = self.error_message.unwrap_or("database error")
    "PG \{sev} [\{code}]: \{msg}"
  } else {
    match self.query {
      Some(q) => {
        let preview = if q.length() > 64 {
          let sb = StringBuilder()
          let mut n = 0
          for c in q {
            if n >= 64 {
              break
            }
            sb.write_char(c)
            n += 1
          }
          sb.write_string("...")
          sb.to_string()
        } else {
          q
        }
        "PG Query: \{preview}"
      }
      None =>
        match self.tag {
          Some(t) => "PG \{self.msg_type}: \{t}"
          None => "PG \{self.msg_type}"
        }
    }
  }
}

///|
fn read_cstr(data : Bytes, start : Int32, end : Int32) -> (String, Int32) {
  let mut p = start
  while p < end && data[p] != b'\x00' {
    p += 1
  }
  let s = @bin.bytes_to_ascii_lossy(data, start, p - start)
  let next = if p < end { p + 1 } else { end }
  (s, next)
}

///|
/// Check whether TCP payload looks like a PostgreSQL Wire Protocol v3 message.
pub fn looks_like_postgres(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 5 || offset < 0 || offset + len > data.length() {
    return false
  }
  // Check StartupMessage: length(4) + protocol 0x00030000 (version 3.0)
  if len >= 8 {
    let slen = (data[offset].to_int() << 24) |
      (data[offset + 1].to_int() << 16) |
      (data[offset + 2].to_int() << 8) |
      data[offset + 3].to_int()
    let ver = (data[offset + 4].to_uint() << 24) |
      (data[offset + 5].to_uint() << 16) |
      (data[offset + 6].to_uint() << 8) |
      data[offset + 7].to_uint()
    if slen == len && ver == 0x00030000U {
      return true
    }
  }
  let tag = data[offset]
  let valid_tag = tag == b'Q' ||
    tag == b'P' ||
    tag == b'B' ||
    tag == b'E' ||
    tag == b'C' ||
    tag == b'Z' ||
    tag == b'R' ||
    tag == b'T' ||
    tag == b'D' ||
    tag == b'X'
  if !valid_tag {
    return false
  }
  let mlen = (data[offset + 1].to_int() << 24) |
    (data[offset + 2].to_int() << 16) |
    (data[offset + 3].to_int() << 8) |
    data[offset + 4].to_int()
  mlen >= 4 && 1 + mlen <= len
}

///|
/// Parse a PostgreSQL Wire Protocol v3 message (Startup, Query, CommandComplete, ErrorResponse, etc.).
pub fn parse_postgres(
  data : Bytes,
  offset : Int32,
  len : Int32,
  is_server_port~ : Bool = false,
) -> PostgresMessage raise @bin.ParseError {
  if !looks_like_postgres(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload is not a valid PostgreSQL v3 message",
    )
  }
  // StartupMessage check
  if len >= 8 {
    let slen = (data[offset].to_int() << 24) |
      (data[offset + 1].to_int() << 16) |
      (data[offset + 2].to_int() << 8) |
      data[offset + 3].to_int()
    let ver = (data[offset + 4].to_uint() << 24) |
      (data[offset + 5].to_uint() << 16) |
      (data[offset + 6].to_uint() << 8) |
      data[offset + 7].to_uint()
    if slen == len && ver == 0x00030000U {
      let mut pos = offset + 8
      let end = offset + len
      let mut user_tag : String? = None
      while pos < end && data[pos] != b'\x00' {
        let (k, p1) = read_cstr(data, pos, end)
        let (v, p2) = read_cstr(data, p1, end)
        if k == "user" {
          user_tag = Some("user=\{v}")
        }
        pos = p2
      }
      return {
        direction: "Frontend",
        msg_type: "Startup",
        query: None,
        tag: user_tag,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    }
  }

  let r = @bin.ByteReader::from_range(data, offset, len)
  let tag_b = r.read_u8()
  let mlen = r.read_u32_be().reinterpret_as_int()
  let body_start = r.offset()
  let body_len = mlen - 4
  let body_end = if body_start + body_len <= offset + len {
    body_start + body_len
  } else {
    offset + len
  }

  match tag_b {
    b'Q' => {
      let (sql, _) = read_cstr(data, body_start, body_end)
      {
        direction: "Frontend",
        msg_type: "Query",
        query: Some(sql),
        tag: None,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    }
    b'C' => {
      let (cmd_tag, _) = read_cstr(data, body_start, body_end)
      {
        direction: "Backend",
        msg_type: "CommandComplete",
        query: None,
        tag: Some(cmd_tag),
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    }
    b'E' =>
      if is_server_port ||
        (
          body_start < body_end &&
          (
            data[body_start] == b'S' ||
            data[body_start] == b'V' ||
            data[body_start] == b'C' ||
            data[body_start] == b'M'
          )
        ) {
        // Backend ErrorResponse: sequence of (field_code:1B, cstring) terminated by 0x00
        let mut pos = body_start
        let mut severity : String? = None
        let mut sqlstate : String? = None
        let mut error_message : String? = None
        while pos < body_end && data[pos] != b'\x00' {
          let code = data[pos]
          let (val, next_pos) = read_cstr(data, pos + 1, body_end)
          match code {
            b'S' | b'V' => if severity is None { severity = Some(val) }
            b'C' => sqlstate = Some(val)
            b'M' => error_message = Some(val)
            _ => ()
          }
          pos = next_pos
        }
        {
          direction: "Backend",
          msg_type: "ErrorResponse",
          query: None,
          tag: None,
          is_error: true,
          severity,
          sqlstate,
          error_message,
          offset,
          length: len,
        }
      } else {
        {
          direction: "Frontend",
          msg_type: "Execute",
          query: None,
          tag: None,
          is_error: false,
          severity: None,
          sqlstate: None,
          error_message: None,
          offset,
          length: len,
        }
      }
    b'P' =>
      {
        direction: "Frontend",
        msg_type: "Parse",
        query: None,
        tag: None,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    b'B' =>
      {
        direction: "Frontend",
        msg_type: "Bind",
        query: None,
        tag: None,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    b'Z' => {
      let status = if body_start < body_end {
        match data[body_start] {
          b'I' => "Idle"
          b'T' => "InTransaction"
          b'E' => "FailedTransaction"
          _ => "Ready"
        }
      } else {
        "Ready"
      }
      {
        direction: "Backend",
        msg_type: "ReadyForQuery",
        query: None,
        tag: Some(status),
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    }
    b'R' =>
      {
        direction: "Backend",
        msg_type: "Authentication",
        query: None,
        tag: None,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    b'T' =>
      {
        direction: "Backend",
        msg_type: "RowDescription",
        query: None,
        tag: None,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    b'D' =>
      {
        direction: "Backend",
        msg_type: "DataRow",
        query: None,
        tag: None,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    _ =>
      {
        direction: "Frontend",
        msg_type: "Terminate",
        query: None,
        tag: None,
        is_error: false,
        severity: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
  }
}

///|
/// Build a PostgreSQL v3 Simple Query ('Q') wire frame.
pub fn build_pg_query(sql : String) -> Bytes {
  let mlen = (4 + sql.length() + 1).reinterpret_as_uint()
  let w = @bin.ByteWriter::new(capacity=6 + sql.length())
  w.write_u8(b'Q'.to_int())
  w.write_u32_be(mlen)
  w.write_ascii(sql)
  w.write_u8(0)
  w.to_bytes()
}

///|
/// Build a PostgreSQL v3 CommandComplete ('C') wire frame.
pub fn build_pg_command_complete(tag : String) -> Bytes {
  let mlen = (4 + tag.length() + 1).reinterpret_as_uint()
  let w = @bin.ByteWriter::new(capacity=6 + tag.length())
  w.write_u8(b'C'.to_int())
  w.write_u32_be(mlen)
  w.write_ascii(tag)
  w.write_u8(0)
  w.to_bytes()
}

///|
/// Build a PostgreSQL v3 Backend ErrorResponse ('E') frame with Severity, SQLSTATE, and Message.
pub fn build_pg_error(
  severity : String,
  sqlstate : String,
  message : String,
) -> Bytes {
  let body = @bin.ByteWriter::new(
    capacity=16 + severity.length() + sqlstate.length() + message.length(),
  )
  body.write_u8(b'S'.to_int())
  body.write_ascii(severity)
  body.write_u8(0)
  body.write_u8(b'C'.to_int())
  body.write_ascii(sqlstate)
  body.write_u8(0)
  body.write_u8(b'M'.to_int())
  body.write_ascii(message)
  body.write_u8(0)
  body.write_u8(0) // terminator
  let bb = body.to_bytes()

  let w = @bin.ByteWriter::new(capacity=5 + bb.length())
  w.write_u8(b'E'.to_int())
  w.write_u32_be((4 + bb.length()).reinterpret_as_uint())
  w.write_bytes(bb)
  w.to_bytes()
}
