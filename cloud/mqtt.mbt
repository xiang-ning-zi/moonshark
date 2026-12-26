///|
/// Parsed MQTT v3.1.1 / v5.0 IoT Control Packet.
#derive(Eq, Debug)
pub(all) struct MqttPacket {
  packet_type : Int32
  packet_type_name : String
  qos : Int32
  retain : Bool
  client_id : String?
  username : String?
  has_cleartext_password : Bool
  topic : String?
  payload_preview : String?
  connack_code : Int32?
  connack_reason : String?
  offset : Int32
  length : Int32
}

///|
pub fn mqtt_type_name(t : Int32) -> String {
  match t {
    1 => "CONNECT"
    2 => "CONNACK"
    3 => "PUBLISH"
    4 => "PUBACK"
    8 => "SUBSCRIBE"
    9 => "SUBACK"
    10 => "UNSUBSCRIBE"
    12 => "PINGREQ"
    13 => "PINGRESP"
    14 => "DISCONNECT"
    other => "TYPE(\{other})"
  }
}

///|
pub fn mqtt_connack_reason(code : Int32) -> String {
  match code {
    0 => "Connection Accepted"
    1 => "Unacceptable Protocol Version"
    2 => "Identifier Rejected"
    3 => "Server Unavailable"
    4 => "Bad Username or Password"
    5 => "Not Authorized"
    other => "Code(\{other})"
  }
}

///|
pub fn MqttPacket::summary(self : MqttPacket) -> String {
  match self.packet_type {
    1 => {
      let cid = self.client_id.unwrap_or("-")
      let sec = if self.has_cleartext_password {
        " [CLEARTEXT PWD]"
      } else {
        ""
      }
      "MQTT CONNECT client=\{cid}\{sec}"
    }
    2 => {
      let r = self.connack_reason.unwrap_or("OK")
      "MQTT CONNACK (\{r})"
    }
    3 => {
      let tp = self.topic.unwrap_or("-")
      match self.payload_preview {
        Some(p) => "MQTT PUBLISH \{tp} (QoS \{self.qos}): \{p}"
        None => "MQTT PUBLISH \{tp} (QoS \{self.qos})"
      }
    }
    8 => {
      let tp = self.topic.unwrap_or("-")
      "MQTT SUBSCRIBE \{tp}"
    }
    _ => "MQTT \{self.packet_type_name}"
  }
}

///|
fn decode_mqtt_varint(
  data : Bytes,
  start : Int32,
  end : Int32,
) -> (Int32, Int32)? {
  let mut mult = 1
  let mut value = 0
  let mut pos = start
  for _i = 0; _i < 4; _i = _i + 1 {
    if pos >= end {
      return None
    }
    let b = data[pos].to_int()
    pos += 1
    value = value + (b & 0x7F) * mult
    if (b & 0x80) == 0 {
      return Some((value, pos))
    }
    mult = mult * 128
  }
  None
}

///|
fn read_mqtt_str(data : Bytes, pos : Int32, end : Int32) -> (String, Int32)? {
  if pos + 2 > end {
    return None
  }
  let slen = (data[pos].to_int() << 8) | data[pos + 1].to_int()
  if pos + 2 + slen > end {
    return None
  }
  let s = @bin.bytes_to_ascii_lossy(data, pos + 2, slen)
  Some((s, pos + 2 + slen))
}

///|
/// Check whether TCP payload has valid MQTT control packet framing.
pub fn looks_like_mqtt(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 2 || offset < 0 || offset + len > data.length() {
    return false
  }
  let ptype = (data[offset].to_int() >> 4) & 0x0F
  if ptype < 1 || ptype > 14 {
    return false
  }
  match decode_mqtt_varint(data, offset + 1, offset + len) {
    None => false
    Some((rem_len, body_start)) => body_start + rem_len <= offset + len
  }
}

///|
/// Parse an MQTT v3.1.1 / v5.0 Control Packet.
pub fn parse_mqtt(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> MqttPacket raise @bin.ParseError {
  if !looks_like_mqtt(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload is not a valid MQTT control packet",
    )
  }
  let b0 = data[offset].to_int()
  let packet_type = (b0 >> 4) & 0x0F
  let qos = (b0 >> 1) & 0x03
  let retain = (b0 & 0x01) != 0
  let (rem_len, body_start) = decode_mqtt_varint(data, offset + 1, offset + len).unwrap()
  let body_end = body_start + rem_len

  let mut client_id : String? = None
  let mut username : String? = None
  let mut has_cleartext_password = false
  let mut topic : String? = None
  let mut payload_preview : String? = None
  let mut connack_code : Int32? = None
  let mut connack_reason : String? = None

  match packet_type {
    1 =>
      // CONNECT: proto_name(str) + proto_level(1) + flags(1) + keepalive(2) + client_id(str) [+ user/pass]
      match read_mqtt_str(data, body_start, body_end) {
        Some((_, p1)) =>
          if p1 + 4 <= body_end {
            let flags = data[p1 + 1].to_int()
            let has_user = (flags & 0x80) != 0
            let has_pass = (flags & 0x40) != 0
            let mut pos = p1 + 4
            match read_mqtt_str(data, pos, body_end) {
              Some((cid, p2)) => {
                client_id = Some(cid)
                pos = p2
              }
              None => ()
            }
            if has_user {
              match read_mqtt_str(data, pos, body_end) {
                Some((u, p3)) => {
                  username = Some(u)
                  pos = p3
                }
                None => ()
              }
            }
            if has_pass {
              has_cleartext_password = true
            }
          }
        None => ()
      }
    2 =>
      // CONNACK: ack_flags(1) + return_code(1)
      if body_start + 2 <= body_end {
        let rc = data[body_start + 1].to_int()
        connack_code = Some(rc)
        connack_reason = Some(mqtt_connack_reason(rc))
      }
    3 =>
      // PUBLISH: topic(str) [+ packet_id(2) if qos > 0] + payload
      match read_mqtt_str(data, body_start, body_end) {
        Some((tp, p1)) => {
          topic = Some(tp)
          let pstart = if qos > 0 && p1 + 2 <= body_end { p1 + 2 } else { p1 }
          let plen = body_end - pstart
          if plen > 0 {
            let take = if plen > 64 { 64 } else { plen }
            payload_preview = Some(
              @bin.bytes_to_ascii_lossy(data, pstart, take),
            )
          }
        }
        None => ()
      }
    8 =>
      // SUBSCRIBE: packet_id(2) + first topic filter(str)
      if body_start + 2 < body_end {
        match read_mqtt_str(data, body_start + 2, body_end) {
          Some((tp, _)) => topic = Some(tp)
          None => ()
        }
      }
    _ => ()
  }

  {
    packet_type,
    packet_type_name: mqtt_type_name(packet_type),
    qos,
    retain,
    client_id,
    username,
    has_cleartext_password,
    topic,
    payload_preview,
    connack_code,
    connack_reason,
    offset,
    length: len,
  }
}

///|
fn write_mqtt_varint(w : @bin.ByteWriter, len : Int32) -> Unit {
  let mut x = len
  while true {
    let mut byte = x % 128
    x = x / 128
    if x > 0 {
      byte = byte | 0x80
    }
    w.write_u8(byte)
    if x == 0 {
      break
    }
  }
}

///|
fn write_mqtt_str(w : @bin.ByteWriter, s : String) -> Unit {
  w.write_u16_be(s.length().reinterpret_as_uint())
  w.write_ascii(s)
}

///|
pub fn build_mqtt_connect(
  client_id : String,
  username~ : String? = None,
  password~ : String? = None,
) -> Bytes {
  let body = @bin.ByteWriter::new(capacity=64)
  write_mqtt_str(body, "MQTT")
  body.write_u8(4) // v3.1.1
  let mut flags = 0x02 // clean session
  if username is Some(_) {
    flags = flags | 0x80
  }
  if password is Some(_) {
    flags = flags | 0x40
  }
  body.write_u8(flags)
  body.write_u16_be(60U) // keepalive
  write_mqtt_str(body, client_id)
  match username {
    Some(u) => write_mqtt_str(body, u)
    None => ()
  }
  match password {
    Some(p) => write_mqtt_str(body, p)
    None => ()
  }
  let bb = body.to_bytes()
  let out = @bin.ByteWriter::new(capacity=4 + bb.length())
  out.write_u8(0x10) // CONNECT
  write_mqtt_varint(out, bb.length())
  out.write_bytes(bb)
  out.to_bytes()
}

///|
pub fn build_mqtt_connack(return_code : Int32) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=4)
  w.write_u8(0x20)
  w.write_u8(2)
  w.write_u8(0)
  w.write_u8(return_code)
  w.to_bytes()
}

///|
pub fn build_mqtt_publish(
  topic : String,
  payload : String,
  qos~ : Int32 = 0,
) -> Bytes {
  let body = @bin.ByteWriter::new(
    capacity=topic.length() + payload.length() + 8,
  )
  write_mqtt_str(body, topic)
  if qos > 0 {
    body.write_u16_be(1U)
  }
  body.write_ascii(payload)
  let bb = body.to_bytes()
  let out = @bin.ByteWriter::new(capacity=4 + bb.length())
  out.write_u8(0x30 | ((qos & 0x03) << 1))
  write_mqtt_varint(out, bb.length())
  out.write_bytes(bb)
  out.to_bytes()
}
