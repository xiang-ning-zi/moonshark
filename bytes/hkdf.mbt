///|
/// Pure MoonBit RFC 2104 HMAC-SHA256, RFC 5869 HKDF-SHA256,
/// and RFC 8446 / RFC 9001 TLS 1.3 / QUIC `HKDF-Expand-Label`.

///|
/// Compute RFC 2104 HMAC-SHA256 (32-byte MAC) with zero external dependencies.
pub fn hmac_sha256(key : Bytes, data : Bytes) -> Bytes {
  let k_norm : Bytes = if key.length() > 64 { sha256_bytes(key) } else { key }
  let ipad = ByteWriter::new(capacity=64 + data.length())
  let opad = ByteWriter::new(capacity=96)
  for i = 0; i < 64; i = i + 1 {
    let kb = if i < k_norm.length() { k_norm[i].to_int() } else { 0 }
    ipad.write_u8(kb ^ 0x36)
    opad.write_u8(kb ^ 0x5C)
  }
  ipad.write_bytes(data)
  let inner = sha256_bytes(ipad.to_bytes())
  opad.write_bytes(inner)
  sha256_bytes(opad.to_bytes())
}

///|
/// RFC 5869 §2.2 HKDF-Extract using SHA-256.
pub fn hkdf_extract_sha256(salt : Bytes, ikm : Bytes) -> Bytes {
  let eff_salt = if salt.length() == 0 {
    Bytes::make(32, b'\x00')
  } else {
    salt
  }
  hmac_sha256(eff_salt, ikm)
}

///|
/// RFC 5869 §2.3 HKDF-Expand using SHA-256 (supports up to 255 * 32 bytes).
pub fn hkdf_expand_sha256(prk : Bytes, info : Bytes, length : Int32) -> Bytes {
  let out = ByteWriter::new(capacity=length)
  let mut prev = b""
  let mut counter = 1
  let mut written = 0
  while written < length && counter <= 255 {
    let blk = ByteWriter::new(capacity=prev.length() + info.length() + 1)
    blk.write_bytes(prev)
    blk.write_bytes(info)
    blk.write_u8(counter)
    prev = hmac_sha256(prk, blk.to_bytes())
    let need = length - written
    let take = if need < prev.length() { need } else { prev.length() }
    for i = 0; i < take; i = i + 1 {
      out.write_byte(prev[i])
    }
    written += take
    counter += 1
  }
  out.to_bytes()
}

///|
/// RFC 8446 §7.1 / RFC 9001 §5.1 `HKDF-Expand-Label(Secret, Label, Context, Length)`.
pub fn hkdf_expand_label(
  secret : Bytes,
  label : String,
  context : Bytes,
  length : Int32,
) -> Bytes {
  let full_label = "tls13 \{label}"
  let info = ByteWriter::new(
    capacity=4 + full_label.length() + context.length(),
  )
  info.write_u16_be(length.reinterpret_as_uint())
  info.write_u8(full_label.length())
  info.write_ascii(full_label)
  info.write_u8(context.length())
  info.write_bytes(context)
  hkdf_expand_sha256(secret, info.to_bytes(), length)
}

///|
/// Compute RFC 2104 HMAC-SHA384 (48-byte MAC, 128-byte block size) with zero external dependencies.
pub fn hmac_sha384(key : Bytes, data : Bytes) -> Bytes {
  let k_norm : Bytes = if key.length() > 128 { sha384_bytes(key) } else { key }
  let ipad = ByteWriter::new(capacity=128 + data.length())
  let opad = ByteWriter::new(capacity=176)
  for i = 0; i < 128; i = i + 1 {
    let kb = if i < k_norm.length() { k_norm[i].to_int() } else { 0 }
    ipad.write_u8(kb ^ 0x36)
    opad.write_u8(kb ^ 0x5C)
  }
  ipad.write_bytes(data)
  let inner = sha384_bytes(ipad.to_bytes())
  opad.write_bytes(inner)
  sha384_bytes(opad.to_bytes())
}

///|
/// RFC 5869 §2.2 HKDF-Extract using SHA-384.
pub fn hkdf_extract_sha384(salt : Bytes, ikm : Bytes) -> Bytes {
  let eff_salt = if salt.length() == 0 {
    Bytes::make(48, b'\x00')
  } else {
    salt
  }
  hmac_sha384(eff_salt, ikm)
}

///|
/// RFC 5869 §2.3 HKDF-Expand using SHA-384 (supports up to 255 * 48 bytes).
pub fn hkdf_expand_sha384(prk : Bytes, info : Bytes, length : Int32) -> Bytes {
  let out = ByteWriter::new(capacity=length)
  let mut prev = b""
  let mut counter = 1
  let mut written = 0
  while written < length && counter <= 255 {
    let blk = ByteWriter::new(capacity=prev.length() + info.length() + 1)
    blk.write_bytes(prev)
    blk.write_bytes(info)
    blk.write_u8(counter)
    prev = hmac_sha384(prk, blk.to_bytes())
    let need = length - written
    let take = if need < prev.length() { need } else { prev.length() }
    for i = 0; i < take; i = i + 1 {
      out.write_byte(prev[i])
    }
    written += take
    counter += 1
  }
  out.to_bytes()
}

///|
/// RFC 8446 §7.1 `HKDF-Expand-Label` using SHA-384 (for `TLS_AES_256_GCM_SHA384`).
pub fn hkdf_expand_label_sha384(
  secret : Bytes,
  label : String,
  context : Bytes,
  length : Int32,
) -> Bytes {
  let full_label = "tls13 \{label}"
  let info = ByteWriter::new(
    capacity=4 + full_label.length() + context.length(),
  )
  info.write_u16_be(length.reinterpret_as_uint())
  info.write_u8(full_label.length())
  info.write_ascii(full_label)
  info.write_u8(context.length())
  info.write_bytes(context)
  hkdf_expand_sha384(secret, info.to_bytes(), length)
}
