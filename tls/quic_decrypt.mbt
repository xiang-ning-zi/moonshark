///|
/// Pure MoonBit RFC 9001 QUIC v1 / v2 Initial Packet Decryption & Encryption:
/// - HKDF-SHA256 Initial Key Derivation (RFC 9001 §5.2 & RFC 9369 v2)
/// - AES-128-ECB Header Protection Removal (RFC 9001 §5.4.1)
/// - AES-128-GCM Authenticated Payload Decryption (NIST SP 800-38D)
/// - RFC 9000 §19.6 CRYPTO Frame Extraction -> Inner TLS 1.3 ClientHello (SNI / ALPN / JA3 / JA4)

///|
/// Decrypted RFC 9001 QUIC Initial packet metadata and inner TLS 1.3 handshake dissection.
#derive(Eq, Debug)
pub(all) struct QuicInitialDecrypted {
  direction : String
  packet_number : UInt64
  payload_len : Int32
  crypto_len : Int32
  crypto_bytes : Bytes
  inner_tls : TlsRecord?
}

///|
fn read_quic_varint(data : Bytes, pos : Int32, end : Int32) -> (UInt64, Int32)? {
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
fn write_quic_varint(w : @bin.ByteWriter, val : UInt64) -> Unit {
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
fn quic_initial_keys(
  version : UInt32,
  dcid : Bytes,
  dir_label : String,
) -> (Bytes, Bytes, Bytes) {
  let is_v2 = version == 0x6b3343cfU
  let salt = if is_v2 {
    // RFC 9369 QUIC v2 initial salt
    b"\x0d\xed\xe3\xde\xf7\x00\xa6\xdb\x81\x93\x81\xbe\x6e\x26\x9d\xcb\xf9\xbd\x2e\xd9"
  } else {
    // RFC 9001 QUIC v1 initial salt
    b"\x38\x76\x2c\xf7\xf5\x59\x34\xb3\x4d\x17\x9a\xe6\xa4\xc8\x0c\xad\xcc\xbb\x7f\x0a"
  }
  let init_sec = @bin.hkdf_extract_sha256(salt, dcid)
  let dir_sec = @bin.hkdf_expand_label(init_sec, dir_label, b"", 32)
  let k_lbl = if is_v2 { "quicv2 key" } else { "quic key" }
  let iv_lbl = if is_v2 { "quicv2 iv" } else { "quic iv" }
  let hp_lbl = if is_v2 { "quicv2 hp" } else { "quic hp" }
  let key = @bin.hkdf_expand_label(dir_sec, k_lbl, b"", 16)
  let iv = @bin.hkdf_expand_label(dir_sec, iv_lbl, b"", 12)
  let hp = @bin.hkdf_expand_label(dir_sec, hp_lbl, b"", 16)
  (key, iv, hp)
}

///|
fn xor_iv_pn(iv12 : Bytes, pn : UInt64) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=12)
  for i = 0; i < 4; i = i + 1 {
    w.write_byte(iv12[i])
  }
  for i = 0; i < 8; i = i + 1 {
    let shift = (7 - i) * 8
    let pnb = ((pn >> shift) & 0xFFUL).to_int()
    w.write_u8(iv12[4 + i].to_int() ^ pnb)
  }
  w.to_bytes()
}

///|
fn extract_crypto_frame_tls(plain : Bytes) -> (Int32, Bytes, TlsRecord?) {
  let n = plain.length()
  let mut pos = 0
  while pos < n {
    let ftype = plain[pos].to_int()
    if ftype == 0x00 || ftype == 0x01 {
      // PADDING or PING
      pos += 1
      continue
    }
    if ftype == 0x06 {
      // CRYPTO frame: offset(varint) + length(varint) + crypto_data
      match read_quic_varint(plain, pos + 1, n) {
        Some((_off, p1)) =>
          match read_quic_varint(plain, p1, n) {
            Some((clen_u, p2)) => {
              let clen = clen_u.to_int()
              if clen > 0 && p2 + clen <= n {
                let raw_c = @bin.ByteWriter::new(capacity=clen)
                // Wrap raw TLS 1.3 handshake bytes in a 5-byte TLS Handshake record header
                let wrap = @bin.ByteWriter::new(capacity=5 + clen)
                wrap.write_u8(22) // Handshake
                wrap.write_u16_be(0x0303U)
                wrap.write_u16_be(clen.reinterpret_as_uint())
                for k = 0; k < clen; k = k + 1 {
                  let b = plain[p2 + k]
                  raw_c.write_byte(b)
                  wrap.write_byte(b)
                }
                let wb = wrap.to_bytes()
                let cb = raw_c.to_bytes()
                let tls_res : Result[TlsRecord, @bin.ParseError] = Ok(
                  parse_tls_record(wb, 0, wb.length()),
                ) catch {
                  e => Err(e)
                }
                match tls_res {
                  Ok(rec) => return (clen, cb, Some(rec))
                  Err(_) => return (clen, cb, None)
                }
              }
              return (0, b"", None)
            }
            None => break
          }
        None => break
      }
    }
    break
  }
  (0, b"", None)
}

///|
fn try_decrypt_quic_initial_dir(
  data : Bytes,
  offset : Int32,
  pkt_end : Int32,
  version : UInt32,
  dcid : Bytes,
  pn_offset : Int32,
  dir_label : String,
) -> QuicInitialDecrypted? {
  // Sample 16 bytes at pn_offset + 4 for AES-128-ECB header protection
  let sample_off = pn_offset + 4
  if sample_off + 16 > pkt_end {
    return None
  }
  let (key, iv, hp) = quic_initial_keys(version, dcid, dir_label)
  let sw = @bin.ByteWriter::new(capacity=16)
  for i = 0; i < 16; i = i + 1 {
    sw.write_byte(data[sample_off + i])
  }
  let mask = @bin.aes128_encrypt_block(hp, sw.to_bytes())
  let first_unmasked = data[offset].to_int() ^ (mask[0].to_int() & 0x0F)
  let pn_len = (first_unmasked & 0x03) + 1
  if pn_offset + pn_len + 16 > pkt_end {
    return None
  }

  // Reconstruct unmasked Packet Number & AAD header bytes
  let aad_len = pn_offset - offset + pn_len
  let aad_w = @bin.ByteWriter::new(capacity=aad_len)
  aad_w.write_u8(first_unmasked)
  for p = offset + 1; p < pn_offset; p = p + 1 {
    aad_w.write_byte(data[p])
  }
  let mut pn : UInt64 = 0UL
  for i = 0; i < pn_len; i = i + 1 {
    let b = data[pn_offset + i].to_int() ^ mask[1 + i].to_int()
    aad_w.write_u8(b)
    pn = (pn << 8) | b.to_uint64()
  }
  let aad = aad_w.to_bytes()
  let ct_off = pn_offset + pn_len
  let ct_len = pkt_end - ct_off - 16
  if ct_len < 0 {
    return None
  }
  let ct_w = @bin.ByteWriter::new(capacity=ct_len)
  for i = 0; i < ct_len; i = i + 1 {
    ct_w.write_byte(data[ct_off + i])
  }
  let tag_w = @bin.ByteWriter::new(capacity=16)
  for i = 0; i < 16; i = i + 1 {
    tag_w.write_byte(data[pkt_end - 16 + i])
  }

  let nonce = xor_iv_pn(iv, pn)
  match
    @bin.aes128_gcm_decrypt(key, nonce, aad, ct_w.to_bytes(), tag_w.to_bytes()) {
    None => None
    Some(plain) => {
      let (crypto_len, crypto_bytes, inner_tls) = extract_crypto_frame_tls(
        plain,
      )
      Some({
        direction: dir_label,
        packet_number: pn,
        payload_len: plain.length(),
        crypto_len,
        crypto_bytes,
        inner_tls,
      })
    }
  }
}

///|
/// Attempt pure-MoonBit RFC 9001 decryption of a QUIC v1/v2 Initial packet,
/// automatically trying Client Initial and Server Initial keys and dissecting the inner TLS 1.3 CRYPTO frame.
pub fn decrypt_quic_initial(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> QuicInitialDecrypted? {
  if !looks_like_quic_long(data, offset, len) {
    return None
  }
  let end = offset + len
  let first = data[offset].to_int()
  let ver = (data[offset + 1].to_uint() << 24) |
    (data[offset + 2].to_uint() << 16) |
    (data[offset + 3].to_uint() << 8) |
    data[offset + 4].to_uint()
  let ptype_bits = (first >> 4) & 0x03
  let is_initial = (ver == 0x00000001U && ptype_bits == 0) ||
    (ver == 0x6b3343cfU && ptype_bits == 1)
  if !is_initial {
    return None
  }
  let mut pos = offset + 5
  if pos >= end {
    return None
  }
  let dcid_len = data[pos].to_int()
  pos += 1
  if pos + dcid_len >= end {
    return None
  }
  let dcid_w = @bin.ByteWriter::new(capacity=dcid_len)
  for i = 0; i < dcid_len; i = i + 1 {
    dcid_w.write_byte(data[pos + i])
  }
  let dcid = dcid_w.to_bytes()
  pos += dcid_len
  let scid_len = data[pos].to_int()
  pos += 1 + scid_len
  if pos >= end {
    return None
  }
  // Token Length (varint) + Token bytes
  let pos_after_tok = match read_quic_varint(data, pos, end) {
    Some((tlen, p1)) => p1 + tlen.to_int()
    None => return None
  }
  if pos_after_tok >= end {
    return None
  }
  // Payload Length (varint) -> covers PN + ciphertext + 16B GCM tag
  let (rem_len_u, pn_offset) = match
    read_quic_varint(data, pos_after_tok, end) {
    Some(pair) => pair
    None => return None
  }
  let pkt_end = pn_offset + rem_len_u.to_int()
  if pkt_end > end || pkt_end < pn_offset + 20 {
    return None
  }
  match
    try_decrypt_quic_initial_dir(
      data, offset, pkt_end, ver, dcid, pn_offset, "client in",
    ) {
    Some(res) => Some(res)
    None =>
      try_decrypt_quic_initial_dir(
        data, offset, pkt_end, ver, dcid, pn_offset, "server in",
      )
  }
}

///|
/// Construct a genuine RFC 9001/9369 AES-128-GCM encrypted & Header-Protected QUIC v1/v2 Initial packet
/// carrying a TLS 1.3 handshake message inside a QUIC CRYPTO frame (decryptable by Wireshark & MoonShark!).
pub fn build_encrypted_quic_initial(
  dcid : Bytes,
  scid : Bytes,
  packet_number : UInt64,
  tls_client_hello_record : Bytes,
  min_udp_bytes~ : Int32 = 256,
  version~ : UInt32 = 0x00000001U,
  dir_label~ : String = "client in",
) -> Bytes {
  // Strip 5-byte TLS record header so CRYPTO frame carries raw TLS 1.3 handshake message
  let hs_off = if tls_client_hello_record.length() > 5 &&
    tls_client_hello_record[0] == b'\x16' {
    5
  } else {
    0
  }
  let hs_len = tls_client_hello_record.length() - hs_off

  // Build plaintext CRYPTO frame (type 0x06, offset 0, len hs_len, handshake bytes) + PADDING
  let plain_w = @bin.ByteWriter::new(capacity=hs_len + 64)
  plain_w.write_u8(0x06) // CRYPTO frame
  write_quic_varint(plain_w, 0UL)
  write_quic_varint(plain_w, hs_len.to_uint64())
  for i = 0; i < hs_len; i = i + 1 {
    plain_w.write_byte(tls_client_hello_record[hs_off + i])
  }
  // Ensure at least 20 bytes after pn_len=4 so header protection sample (16 bytes) always fits
  let base_hdr_len = 5 + 1 + dcid.length() + 1 + scid.length() + 1 + 2 + 4
  let target_plain = min_udp_bytes - base_hdr_len - 16
  let min_plain = if target_plain > 32 { target_plain } else { 32 }
  let cur_len = plain_w.to_bytes().length()
  if cur_len < min_plain {
    plain_w.write_zeros(min_plain - cur_len)
  }
  let plaintext = plain_w.to_bytes()

  // Unprotected header with 4-byte packet number (v1 Initial=0xC3, RFC 9369 v2 Initial=0xD3)
  let first_byte = if version == 0x6b3343cfU { 0xD3 } else { 0xC3 }
  let rem_len = (4 + plaintext.length() + 16).to_uint64()
  let hdr_w = @bin.ByteWriter::new(capacity=base_hdr_len)
  hdr_w.write_u8(first_byte)
  hdr_w.write_u32_be(version)
  hdr_w.write_u8(dcid.length())
  hdr_w.write_bytes(dcid)
  hdr_w.write_u8(scid.length())
  hdr_w.write_bytes(scid)
  hdr_w.write_u8(0) // Token length = 0
  write_quic_varint(hdr_w, rem_len)
  let pn_off = hdr_w.to_bytes().length()
  hdr_w.write_u32_be(packet_number.to_uint())
  let aad = hdr_w.to_bytes()

  // Derive RFC 9001/9369 keys, encrypt with AES-128-GCM, and apply AES-128-ECB Header Protection
  let (key, iv, hp) = quic_initial_keys(version, dcid, dir_label)
  let nonce = xor_iv_pn(iv, packet_number)
  let (ct, tag) = @bin.aes128_gcm_encrypt(key, nonce, aad, plaintext)

  let sw = @bin.ByteWriter::new(capacity=16)
  for i = 0; i < 16; i = i + 1 {
    sw.write_byte(if i < ct.length() { ct[i] } else { tag[i - ct.length()] })
  }
  let mask = @bin.aes128_encrypt_block(hp, sw.to_bytes())

  let out = @bin.ByteWriter::new(capacity=aad.length() + ct.length() + 16)
  out.write_u8(aad[0].to_int() ^ (mask[0].to_int() & 0x0F))
  for i = 1; i < pn_off; i = i + 1 {
    out.write_byte(aad[i])
  }
  for i = 0; i < 4; i = i + 1 {
    out.write_u8(aad[pn_off + i].to_int() ^ mask[1 + i].to_int())
  }
  out.write_bytes(ct)
  out.write_bytes(tag)
  out.to_bytes()
}
