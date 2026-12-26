///|
/// Parsed MySQL Client/Server Wire Protocol Packet.
#derive(Eq, Debug)
pub(all) struct MysqlPacket {
  seq_id : Int32
  packet_type : String
  server_version : String?
  query : String?
  is_error : Bool
  error_code : Int32?
  sqlstate : String?
  error_message : String?
  offset : Int32
  length : Int32
}

///|
pub fn MysqlPacket::summary(self : MysqlPacket) -> String {
  if self.is_error {
    let code = self.error_code.unwrap_or(0)
    let st = self.sqlstate.unwrap_or("HY000")
    let msg = self.error_message.unwrap_or("MySQL error")
    "MySQL ERR #\{code} [\{st}]: \{msg}"
  } else {
    match self.server_version {
      Some(v) => "MySQL Greeting v\{v}"
      None =>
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
            "MySQL Query: \{preview}"
          }
          None => "MySQL \{self.packet_type}"
        }
    }
  }
}

///|
/// Check whether TCP payload has valid MySQL 4-byte packet framing (3-byte LE payload len + 1-byte seq).
pub fn looks_like_mysql(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 5 || offset < 0 || offset + len > data.length() {
    return false
  }
  let plen = data[offset].to_int() |
    (data[offset + 1].to_int() << 8) |
    (data[offset + 2].to_int() << 16)
  plen >= 1 && 4 + plen <= len
}

///|
/// Parse a MySQL Client/Server Wire Protocol packet (Greeting, COM_QUERY, OK, ERR, COM_PING, COM_QUIT).
pub fn parse_mysql(
  data : Bytes,
  offset : Int32,
  len : Int32,
  is_server_port~ : Bool = false,
) -> MysqlPacket raise @bin.ParseError {
  if !looks_like_mysql(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload does not have valid MySQL wire framing",
    )
  }
  let plen = data[offset].to_int() |
    (data[offset + 1].to_int() << 8) |
    (data[offset + 2].to_int() << 16)
  let seq_id = data[offset + 3].to_int()
  let pstart = offset + 4
  let pend = pstart + plen
  let first = data[pstart].to_int()

  if is_server_port {
    if first == 0xFF && plen >= 3 {
      // ERR_Packet: 0xFF + err_code(2 LE) + ['#' + sqlstate(5)] + message
      let err_code = data[pstart + 1].to_int() |
        (data[pstart + 2].to_int() << 8)
      let mut sqlstate : String? = None
      let mut msg_start = pstart + 3
      if msg_start + 6 <= pend && data[msg_start] == b'#' {
        sqlstate = Some(@bin.bytes_to_ascii_lossy(data, msg_start + 1, 5))
        msg_start += 6
      }
      let msg = if msg_start < pend {
        @bin.bytes_to_ascii_lossy(data, msg_start, pend - msg_start)
      } else {
        ""
      }
      return {
        seq_id,
        packet_type: "ERR",
        server_version: None,
        query: None,
        is_error: true,
        error_code: Some(err_code),
        sqlstate,
        error_message: Some(msg),
        offset,
        length: len,
      }
    } else if first == 0x0A && seq_id == 0 {
      // Protocol v10 Initial Handshake Greeting: 0x0A + null-terminated version string
      let mut nul = pstart + 1
      while nul < pend && data[nul] != b'\x00' {
        nul += 1
      }
      let ver = @bin.bytes_to_ascii_lossy(data, pstart + 1, nul - (pstart + 1))
      return {
        seq_id,
        packet_type: "Greeting",
        server_version: Some(ver),
        query: None,
        is_error: false,
        error_code: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    } else if first == 0x00 {
      return {
        seq_id,
        packet_type: "OK",
        server_version: None,
        query: None,
        is_error: false,
        error_code: None,
        sqlstate: None,
        error_message: None,
        offset,
        length: len,
      }
    }
    return {
      seq_id,
      packet_type: "ResultSet",
      server_version: None,
      query: None,
      is_error: false,
      error_code: None,
      sqlstate: None,
      error_message: None,
      offset,
      length: len,
    }
  } else {
    match first {
      0x03 => {
        let sql = if pstart + 1 < pend {
          @bin.bytes_to_ascii_lossy(data, pstart + 1, pend - (pstart + 1))
        } else {
          ""
        }
        {
          seq_id,
          packet_type: "COM_QUERY",
          server_version: None,
          query: Some(sql),
          is_error: false,
          error_code: None,
          sqlstate: None,
          error_message: None,
          offset,
          length: len,
        }
      }
      0x01 =>
        {
          seq_id,
          packet_type: "COM_QUIT",
          server_version: None,
          query: None,
          is_error: false,
          error_code: None,
          sqlstate: None,
          error_message: None,
          offset,
          length: len,
        }
      0x0E =>
        {
          seq_id,
          packet_type: "COM_PING",
          server_version: None,
          query: None,
          is_error: false,
          error_code: None,
          sqlstate: None,
          error_message: None,
          offset,
          length: len,
        }
      _ =>
        {
          seq_id,
          packet_type: "CMD(0x\{@bin.hex_byte(first.to_byte())})",
          server_version: None,
          query: None,
          is_error: false,
          error_code: None,
          sqlstate: None,
          error_message: None,
          offset,
          length: len,
        }
    }
  }
}

///|
fn write_mysql_frame(seq_id : Int32, payload : Bytes) -> Bytes {
  let n = payload.length()
  let w = @bin.ByteWriter::new(capacity=4 + n)
  w.write_u8(n & 0xFF)
  w.write_u8((n >> 8) & 0xFF)
  w.write_u8((n >> 16) & 0xFF)
  w.write_u8(seq_id & 0xFF)
  w.write_bytes(payload)
  w.to_bytes()
}

///|
pub fn build_mysql_greeting(version : String) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=version.length() + 16)
  w.write_u8(0x0A)
  w.write_ascii(version)
  w.write_u8(0)
  w.write_u32_le(1U) // connection id
  w.write_zeros(8) // auth plugin data
  write_mysql_frame(0, w.to_bytes())
}

///|
pub fn build_mysql_query(sql : String) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=sql.length() + 2)
  w.write_u8(0x03)
  w.write_ascii(sql)
  write_mysql_frame(0, w.to_bytes())
}

///|
pub fn build_mysql_ok(seq_id~ : Int32 = 1) -> Bytes {
  write_mysql_frame(seq_id, b"\x00\x00\x00\x02\x00\x00\x00")
}

///|
pub fn build_mysql_error(
  error_code : Int32,
  sqlstate : String,
  message : String,
  seq_id~ : Int32 = 1,
) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=16 + message.length())
  w.write_u8(0xFF)
  w.write_u8(error_code & 0xFF)
  w.write_u8((error_code >> 8) & 0xFF)
  w.write_u8(b'#'.to_int())
  w.write_ascii(sqlstate)
  w.write_ascii(message)
  write_mysql_frame(seq_id, w.to_bytes())
}
