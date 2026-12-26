///|
/// A single schemaless decoded Protobuf wire field inside a gRPC message.
#derive(Eq, Debug)
pub(all) struct ProtoField {
  field_number : Int32
  wire_type : Int32
  value_summary : String
}

///|
/// Parsed gRPC Length-Prefixed Message with schemaless Protobuf wire field extraction.
#derive(Eq, Debug)
pub(all) struct GrpcMessage {
  compressed : Bool
  message_length : Int32
  fields : Array[ProtoField]
  offset : Int32
  length : Int32
}

///|
pub fn GrpcMessage::summary(self : GrpcMessage) -> String {
  let sb = StringBuilder()
  sb.write_string("gRPC/Protobuf (\{self.message_length}B")
  if self.compressed {
    sb.write_string(", gzip")
  }
  sb.write_string(")")
  if self.fields.length() > 0 {
    sb.write_string(" { ")
    let limit = if self.fields.length() > 4 { 4 } else { self.fields.length() }
    for i = 0; i < limit; i = i + 1 {
      if i > 0 {
        sb.write_string(", ")
      }
      sb.write_string(
        "#\{self.fields[i].field_number}=\{self.fields[i].value_summary}",
      )
    }
    sb.write_string(" }")
  }
  sb.to_string()
}

///|
fn read_pb_varint(data : Bytes, start : Int32, end : Int32) -> (UInt64, Int32)? {
  let mut result = 0UL
  let mut shift = 0
  let mut pos = start
  while pos < end && shift < 64 {
    let b = data[pos].to_int()
    pos += 1
    result = result | ((b & 0x7F).to_uint64() << shift)
    if (b & 0x80) == 0 {
      return Some((result, pos))
    }
    shift += 7
  }
  None
}

///|
fn is_printable_ascii(data : Bytes, start : Int32, len : Int32) -> Bool {
  if len == 0 {
    return false
  }
  for i = 0; i < len; i = i + 1 {
    let b = data[start + i].to_int()
    if b < 0x20 || b > 0x7E {
      return false
    }
  }
  true
}

///|
/// Check whether an HTTP/2 DATA payload carries a gRPC length-prefixed Protobuf message.
pub fn looks_like_grpc_payload(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Bool {
  if len < 6 || offset < 0 || offset + len > data.length() {
    return false
  }
  let comp = data[offset].to_int()
  if comp != 0 && comp != 1 {
    return false
  }
  let mlen = (data[offset + 1].to_int() << 24) |
    (data[offset + 2].to_int() << 16) |
    (data[offset + 3].to_int() << 8) |
    data[offset + 4].to_int()
  mlen > 0 && 5 + mlen <= len
}

///|
/// Parse a gRPC length-prefixed frame and schemaless-decode its Protobuf wire fields.
pub fn parse_grpc_message(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> GrpcMessage raise @bin.ParseError {
  if !looks_like_grpc_payload(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload is not a valid gRPC length-prefixed message",
    )
  }
  let compressed = data[offset].to_int() == 1
  let message_length = (data[offset + 1].to_int() << 24) |
    (data[offset + 2].to_int() << 16) |
    (data[offset + 3].to_int() << 8) |
    data[offset + 4].to_int()
  let fields : Array[ProtoField] = []
  if !compressed {
    let mut pos = offset + 5
    let end = offset + 5 + message_length
    while pos < end && fields.length() < 32 {
      match read_pb_varint(data, pos, end) {
        None => break
        Some((tag, p1)) => {
          let field_number = (tag >> 3).to_int()
          let wire_type = (tag & 0x07UL).to_int()
          if field_number <= 0 {
            break
          }
          pos = p1
          match wire_type {
            0 =>
              match read_pb_varint(data, pos, end) {
                None => break
                Some((v, p2)) => {
                  fields.push({
                    field_number,
                    wire_type,
                    value_summary: v.to_string(),
                  })
                  pos = p2
                }
              }
            1 =>
              if pos + 8 <= end {
                fields.push({
                  field_number,
                  wire_type,
                  value_summary: "fixed64",
                })
                pos += 8
              } else {
                break
              }
            2 =>
              match read_pb_varint(data, pos, end) {
                None => break
                Some((blen64, p2)) => {
                  let blen = blen64.to_int()
                  if blen < 0 || p2 + blen > end {
                    break
                  }
                  let summary = if is_printable_ascii(data, p2, blen) {
                    let take = if blen > 48 { 48 } else { blen }
                    "\"\{@bin.bytes_to_ascii_lossy(data, p2, take)}\""
                  } else {
                    "bytes(\{blen}B)"
                  }
                  fields.push({
                    field_number,
                    wire_type,
                    value_summary: summary,
                  })
                  pos = p2 + blen
                }
              }
            5 =>
              if pos + 4 <= end {
                fields.push({
                  field_number,
                  wire_type,
                  value_summary: "fixed32",
                })
                pos += 4
              } else {
                break
              }
            _ => break
          }
        }
      }
    }
  }
  { compressed, message_length, fields, offset, length: len, }
}

///|
fn write_pb_varint(w : @bin.ByteWriter, v : UInt64) -> Unit {
  let mut x = v
  while true {
    let mut b = (x & 0x7FUL).to_int()
    x = x >> 7
    if x != 0UL {
      b = b | 0x80
    }
    w.write_u8(b)
    if x == 0UL {
      break
    }
  }
}

///|
/// Build a gRPC length-prefixed Protobuf message from `(field_num, str_val)` and `(field_num, uint_val)` pairs.
pub fn build_grpc_protobuf(
  str_fields : Array[(Int32, String)],
  int_fields : Array[(Int32, UInt64)],
) -> Bytes {
  let body = @bin.ByteWriter::new(capacity=64)
  for pair in str_fields {
    let tag = (pair.0.to_uint64() << 3) | 2UL
    write_pb_varint(body, tag)
    write_pb_varint(body, pair.1.length().to_uint64())
    body.write_ascii(pair.1)
  }
  for pair in int_fields {
    let tag = (pair.0.to_uint64() << 3) | 0UL
    write_pb_varint(body, tag)
    write_pb_varint(body, pair.1)
  }
  let bb = body.to_bytes()
  let out = @bin.ByteWriter::new(capacity=5 + bb.length())
  out.write_u8(0) // uncompressed
  out.write_u32_be(bb.length().reinterpret_as_uint())
  out.write_bytes(bb)
  out.to_bytes()
}
