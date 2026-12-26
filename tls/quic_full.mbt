///|
/// Pure MoonBit RFC 9001 / RFC 9369 QUIC Handshake & 1-RTT Short Header Decryption
/// and RFC 9000 Frame Dissector across ALL THREE TLS 1.3 cipher suites with zero FFI:
/// - `0x1301` `TLS_AES_128_GCM_SHA256` (HKDF-SHA256 + AES-128-ECB HP + AES-128-GCM)
/// - `0x1302` `TLS_AES_256_GCM_SHA384` (HKDF-SHA384 + AES-256-ECB HP + AES-256-GCM)
/// - `0x1303` `TLS_CHACHA20_POLY1305_SHA256` (HKDF-SHA256 + RFC 9001 §5.4.4 ChaCha20 HP + ChaCha20-Poly1305)

///|
/// Derived RFC 9001 / RFC 9369 QUIC packet protection and header protection keys.
#derive(Eq, Debug)
pub(all) struct QuicPacketKeys {
  cipher_suite : UInt32
  key : Bytes
  iv : Bytes
  hp : Bytes
}

///|
/// Parsed RFC 9000 §19 QUIC frame extracted from a decrypted packet payload.
#derive(Eq, Debug)
pub(all) enum QuicFrame {
  Padding(Int32)
  Ping
  Ack(
    largest_acked~ : UInt64,
    ack_delay~ : UInt64,
    first_ack_range~ : UInt64,
    range_count~ : UInt64,
    has_ecn~ : Bool,
  )
  Crypto(offset~ : UInt64, data~ : Bytes)
  NewToken(Bytes)
  Stream(stream_id~ : UInt64, offset~ : UInt64, fin~ : Bool, data~ : Bytes)
  MaxData(UInt64)
  ConnectionClose(
    is_app~ : Bool,
    error_code~ : UInt64,
    frame_type~ : UInt64?,
    reason~ : String,
  )
  HandshakeDone
  Other(frame_type~ : UInt64, payload_len~ : Int32)
}

///|
fn quic_u64_hex(v : UInt64) -> String {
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
pub fn QuicFrame::summary(self : QuicFrame) -> String {
  match self {
    Padding(n) => "PADDING(\{n}B)"
    Ping => "PING"
    Ack(largest_acked~, has_ecn~, ..) =>
      if has_ecn {
        "ACK_ECN(largest=\{largest_acked})"
      } else {
        "ACK(largest=\{largest_acked})"
      }
    Crypto(offset~, data~) => "CRYPTO(off=\{offset}, len=\{data.length()})"
    NewToken(tok) => "NEW_TOKEN(\{tok.length()}B)"
    Stream(stream_id~, offset~, fin~, data~) => {
      let fin_s = if fin { ", FIN" } else { "" }
      "STREAM(id=\{stream_id}, off=\{offset}, len=\{data.length()}\{fin_s})"
    }
    MaxData(limit) => "MAX_DATA(\{limit})"
    ConnectionClose(is_app~, error_code~, reason~, ..) => {
      let kind = if is_app { "APP" } else { "TRANSPORT" }
      if reason.length() > 0 {
        "CONNECTION_CLOSE(\{kind}, err=\{error_code}, \"\{reason}\")"
      } else {
        "CONNECTION_CLOSE(\{kind}, err=\{error_code})"
      }
    }
    HandshakeDone => "HANDSHAKE_DONE"
    Other(frame_type~, payload_len~) =>
      "FRAME(0x\{quic_u64_hex(frame_type)}, \{payload_len}B)"
  }
}

///|
/// Decrypted RFC 9001 QUIC Handshake Long Header or 1-RTT Short Header packet.
#derive(Eq, Debug)
pub(all) struct QuicDecryptedPacket {
  packet_type : String
  version : UInt32
  dcid_hex : String
  scid_hex : String
  packet_number : UInt64
  key_phase : Bool
  spin_bit : Bool
  cipher_name : String
  packet_bytes : Int32
  plaintext : Bytes
  frames : Array[QuicFrame]
}

///|
pub fn QuicDecryptedPacket::summary(self : QuicDecryptedPacket) -> String {
  let sb = StringBuilder()
  sb.write_string(
    "QUIC \{self.packet_type} [DECRYPTED pn=\{self.packet_number} \{self.cipher_name}]",
  )
  let mut shown = 0
  for f in self.frames {
    if f is Padding(_) {
      continue
    }
    if shown == 0 {
      sb.write_string(" ")
    } else if shown < 4 {
      sb.write_string(", ")
    } else {
      break
    }
    sb.write_string(f.summary())
    shown += 1
  }
  sb.to_string()
}

///|
/// Concatenate all CRYPTO frame bytes present in this decrypted QUIC packet.
pub fn QuicDecryptedPacket::crypto_data(self : QuicDecryptedPacket) -> Bytes {
  let w = @bin.ByteWriter::new()
  for f in self.frames {
    match f {
      Crypto(data~, ..) => w.write_bytes(data)
      _ => ()
    }
  }
  w.to_bytes()
}

///|
/// Extract all RFC 9000 STREAM frames as `(stream_id, offset, fin, data)` tuples.
pub fn QuicDecryptedPacket::stream_frames(
  self : QuicDecryptedPacket,
) -> Array[(UInt64, UInt64, Bool, Bytes)] {
  let out : Array[(UInt64, UInt64, Bool, Bytes)] = []
  for f in self.frames {
    match f {
      Stream(stream_id~, offset~, fin~, data~) =>
        out.push((stream_id, offset, fin, data))
      _ => ()
    }
  }
  out
}

///|
/// RFC 9001 §5.1 & RFC 9369 §5.1: Derive `(key, iv, hp)` from a QUIC traffic secret
/// using `quic key`/`quic iv`/`quic hp` (v1) or `quicv2 key`/`quicv2 iv`/`quicv2 hp` (v2).
pub fn derive_quic_keys(
  secret : Bytes,
  cipher_suite~ : UInt32 = 0x1301U,
  is_v2~ : Bool = false,
) -> QuicPacketKeys {
  let k_lbl = if is_v2 { "quicv2 key" } else { "quic key" }
  let iv_lbl = if is_v2 { "quicv2 iv" } else { "quic iv" }
  let hp_lbl = if is_v2 { "quicv2 hp" } else { "quic hp" }
  let eff_suite = if cipher_suite == 0x1302U ||
    (cipher_suite != 0x1303U && secret.length() == 48) {
    0x1302U
  } else if cipher_suite == 0x1303U {
    0x1303U
  } else {
    0x1301U
  }
  if eff_suite == 0x1302U {
    let key = @bin.hkdf_expand_label_sha384(secret, k_lbl, b"", 32)
    let iv = @bin.hkdf_expand_label_sha384(secret, iv_lbl, b"", 12)
    let hp = @bin.hkdf_expand_label_sha384(secret, hp_lbl, b"", 32)
    { cipher_suite: eff_suite, key, iv, hp, }
  } else if eff_suite == 0x1303U {
    let key = @bin.hkdf_expand_label(secret, k_lbl, b"", 32)
    let iv = @bin.hkdf_expand_label(secret, iv_lbl, b"", 12)
    let hp = @bin.hkdf_expand_label(secret, hp_lbl, b"", 32)
    { cipher_suite: eff_suite, key, iv, hp, }
  } else {
    let key = @bin.hkdf_expand_label(secret, k_lbl, b"", 16)
    let iv = @bin.hkdf_expand_label(secret, iv_lbl, b"", 12)
    let hp = @bin.hkdf_expand_label(secret, hp_lbl, b"", 16)
    { cipher_suite: eff_suite, key, iv, hp, }
  }
}

///|
/// RFC 9001 §5.4.3 (AES-ECB) & §5.4.4 (ChaCha20) 5-byte QUIC Header Protection mask.
pub fn quic_hp_mask(keys : QuicPacketKeys, sample16 : Bytes) -> Bytes {
  if keys.cipher_suite == 0x1303U {
    // RFC 9001 §5.4.4: counter = LE32(sample[0..4]), nonce = sample[4..16]
    let counter = sample16[0].to_uint() |
      (sample16[1].to_uint() << 8) |
      (sample16[2].to_uint() << 16) |
      (sample16[3].to_uint() << 24)
    let nw = @bin.ByteWriter::new(capacity=12)
    for i = 0; i < 12; i = i + 1 {
      nw.write_byte(sample16[4 + i])
    }
    @bin.chacha20_xor(keys.hp, counter, nw.to_bytes(), b"\x00\x00\x00\x00\x00")
  } else {
    let blk = if keys.cipher_suite == 0x1302U {
      @bin.aes256_encrypt_block(keys.hp, sample16)
    } else {
      @bin.aes128_encrypt_block(keys.hp, sample16)
    }
    let mw = @bin.ByteWriter::new(capacity=5)
    for i = 0; i < 5; i = i + 1 {
      mw.write_byte(blk[i])
    }
    mw.to_bytes()
  }
}

///|
/// RFC 9000 Appendix A.3: Reconstruct full 62-bit packet number from truncated wire bits.
pub fn decode_quic_packet_number(
  largest_pn : UInt64,
  truncated_pn : UInt64,
  pn_nbits : Int32,
) -> UInt64 {
  let expected_pn = largest_pn + 1UL
  let pn_win = 1UL << pn_nbits
  let pn_hwin = pn_win >> 1
  let pn_mask = pn_win - 1UL
  let candidate_pn = (expected_pn & pn_mask.lnot()) | (truncated_pn & pn_mask)
  let max_pn = 1UL << 62
  if candidate_pn + pn_hwin <= expected_pn && candidate_pn < max_pn - pn_win {
    candidate_pn + pn_win
  } else if candidate_pn > expected_pn + pn_hwin && candidate_pn >= pn_win {
    candidate_pn - pn_win
  } else {
    candidate_pn
  }
}

///|
/// Check whether UDP payload matches an RFC 9000 §17.3.1 1-RTT Short Header packet
/// (Header Form = 0, Fixed Bit = 1, and enough bytes for DCID + 4B sample offset + 16B sample).
pub fn looks_like_quic_short(
  data : Bytes,
  offset : Int32,
  len : Int32,
  dcid_len~ : Int32 = 8,
) -> Bool {
  if dcid_len < 0 ||
    dcid_len > 20 ||
    offset < 0 ||
    len < 1 + dcid_len + 20 ||
    offset + len > data.length() {
    return false
  }
  let first = data[offset].to_int()
  (first & 0x80) == 0 && (first & 0x40) != 0
}

///|
fn slice_bytes(data : Bytes, start : Int32, count : Int32) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=count)
  for i = 0; i < count; i = i + 1 {
    w.write_byte(data[start + i])
  }
  w.to_bytes()
}

///|
/// Parse all RFC 9000 §19 frames from a decrypted QUIC plaintext payload.
/// Supports PADDING (0x00), PING (0x01), ACK (0x02..0x03), CRYPTO (0x06),
/// NEW_TOKEN (0x07), STREAM (0x08..0x0f), MAX_DATA (0x10),
/// CONNECTION_CLOSE (0x1c..0x1d), HANDSHAKE_DONE (0x1e), and skips common control frames safely.
pub fn parse_quic_frames(plain : Bytes) -> Array[QuicFrame] {
  let out : Array[QuicFrame] = []
  let n = plain.length()
  let mut pos = 0
  while pos < n && out.length() < 512 {
    if plain[pos] == b'\x00' {
      let start = pos
      while pos < n && plain[pos] == b'\x00' {
        pos += 1
      }
      out.push(Padding(pos - start))
      continue
    }
    let (ftype, p1) = match read_quic_varint(plain, pos, n) {
      Some(pair) => pair
      None => break
    }
    pos = p1
    if ftype == 0x01UL {
      out.push(Ping)
    } else if ftype == 0x02UL || ftype == 0x03UL {
      let has_ecn = ftype == 0x03UL
      let (largest_acked, p2) = match read_quic_varint(plain, pos, n) {
        Some(pair) => pair
        None => break
      }
      let (ack_delay, p3) = match read_quic_varint(plain, p2, n) {
        Some(pair) => pair
        None => break
      }
      let (range_count, p4) = match read_quic_varint(plain, p3, n) {
        Some(pair) => pair
        None => break
      }
      let (first_ack_range, p5) = match read_quic_varint(plain, p4, n) {
        Some(pair) => pair
        None => break
      }
      let mut cur = p5
      let mut ok = true
      let mut ri : UInt64 = 0UL
      while ri < range_count && ri < 256UL {
        match read_quic_varint(plain, cur, n) {
          Some((_, gp)) =>
            match read_quic_varint(plain, gp, n) {
              Some((_, rp)) => cur = rp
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
        ri += 1UL
      }
      if !ok || range_count > 256UL {
        break
      }
      if has_ecn {
        for _k = 0; _k < 3; _k = _k + 1 {
          match read_quic_varint(plain, cur, n) {
            Some((_, ep)) => cur = ep
            None => {
              ok = false
              break
            }
          }
        }
        if !ok {
          break
        }
      }
      pos = cur
      out.push(
        Ack(
          largest_acked~,
          ack_delay~,
          first_ack_range~,
          range_count~,
          has_ecn~,
        ),
      )
    } else if ftype == 0x04UL {
      // RESET_STREAM: stream_id(i), error_code(i), final_size(i)
      let fstart = pos
      match read_quic_varint(plain, pos, n) {
        Some((_, p2)) =>
          match read_quic_varint(plain, p2, n) {
            Some((_, p3)) =>
              match read_quic_varint(plain, p3, n) {
                Some((_, p4)) => {
                  pos = p4
                  out.push(Other(frame_type=ftype, payload_len=p4 - fstart))
                }
                None => break
              }
            None => break
          }
        None => break
      }
    } else if ftype == 0x05UL {
      // STOP_SENDING: stream_id(i), error_code(i)
      let fstart = pos
      match read_quic_varint(plain, pos, n) {
        Some((_, p2)) =>
          match read_quic_varint(plain, p2, n) {
            Some((_, p3)) => {
              pos = p3
              out.push(Other(frame_type=ftype, payload_len=p3 - fstart))
            }
            None => break
          }
        None => break
      }
    } else if ftype == 0x06UL {
      // CRYPTO: offset(i), length(i), data
      let (off, p2) = match read_quic_varint(plain, pos, n) {
        Some(pair) => pair
        None => break
      }
      let (clen_u, p3) = match read_quic_varint(plain, p2, n) {
        Some(pair) => pair
        None => break
      }
      let rem_u = (n - p3).to_uint64()
      if clen_u > rem_u {
        break
      }
      let clen = clen_u.to_int()
      let cdata = slice_bytes(plain, p3, clen)
      pos = p3 + clen
      out.push(Crypto(offset=off, data=cdata))
    } else if ftype == 0x07UL {
      // NEW_TOKEN: token_len(i), token
      let (tlen_u, p2) = match read_quic_varint(plain, pos, n) {
        Some(pair) => pair
        None => break
      }
      let rem_u = (n - p2).to_uint64()
      if tlen_u > rem_u {
        break
      }
      let tlen = tlen_u.to_int()
      let tok = slice_bytes(plain, p2, tlen)
      pos = p2 + tlen
      out.push(NewToken(tok))
    } else if ftype >= 0x08UL && ftype <= 0x0fUL {
      // STREAM (0x08..0x0f): OFF=0x04, LEN=0x02, FIN=0x01
      let has_off = (ftype & 0x04UL) != 0UL
      let has_len = (ftype & 0x02UL) != 0UL
      let fin = (ftype & 0x01UL) != 0UL
      let (stream_id, p2) = match read_quic_varint(plain, pos, n) {
        Some(pair) => pair
        None => break
      }
      let mut cur = p2
      let mut stream_off : UInt64 = 0UL
      if has_off {
        match read_quic_varint(plain, cur, n) {
          Some((o, p3)) => {
            stream_off = o
            cur = p3
          }
          None => break
        }
      }
      let data_len = if has_len {
        match read_quic_varint(plain, cur, n) {
          Some((len_u, p4)) => {
            let rem_u = (n - p4).to_uint64()
            if len_u > rem_u {
              break
            }
            cur = p4
            len_u.to_int()
          }
          None => break
        }
      } else {
        n - cur
      }
      let sdata = slice_bytes(plain, cur, data_len)
      pos = cur + data_len
      out.push(Stream(stream_id~, offset=stream_off, fin~, data=sdata))
    } else if ftype == 0x10UL {
      // MAX_DATA: max_data(i)
      match read_quic_varint(plain, pos, n) {
        Some((limit, p2)) => {
          pos = p2
          out.push(MaxData(limit))
        }
        None => break
      }
    } else if ftype == 0x11UL || ftype == 0x15UL {
      // MAX_STREAM_DATA / STREAM_DATA_BLOCKED: two varints
      let fstart = pos
      match read_quic_varint(plain, pos, n) {
        Some((_, p2)) =>
          match read_quic_varint(plain, p2, n) {
            Some((_, p3)) => {
              pos = p3
              out.push(Other(frame_type=ftype, payload_len=p3 - fstart))
            }
            None => break
          }
        None => break
      }
    } else if ftype == 0x12UL ||
      ftype == 0x13UL ||
      ftype == 0x14UL ||
      ftype == 0x16UL ||
      ftype == 0x17UL ||
      ftype == 0x19UL {
      // Single-varint transport frames
      let fstart = pos
      match read_quic_varint(plain, pos, n) {
        Some((_, p2)) => {
          pos = p2
          out.push(Other(frame_type=ftype, payload_len=p2 - fstart))
        }
        None => break
      }
    } else if ftype == 0x18UL {
      // NEW_CONNECTION_ID: seq(i), retire(i), cid_len(1B), cid, reset_token(16B)
      let fstart = pos
      match read_quic_varint(plain, pos, n) {
        Some((_, p2)) =>
          match read_quic_varint(plain, p2, n) {
            Some((_, p3)) => {
              if p3 >= n {
                break
              }
              let clen = plain[p3].to_int()
              let next_p = p3 + 1 + clen + 16
              if next_p > n {
                break
              }
              pos = next_p
              out.push(Other(frame_type=ftype, payload_len=next_p - fstart))
            }
            None => break
          }
        None => break
      }
    } else if ftype == 0x1aUL || ftype == 0x1bUL {
      // PATH_CHALLENGE / PATH_RESPONSE: 8 bytes
      if pos + 8 > n {
        break
      }
      pos += 8
      out.push(Other(frame_type=ftype, payload_len=8))
    } else if ftype == 0x1cUL || ftype == 0x1dUL {
      // CONNECTION_CLOSE: 0x1c has Frame Type varint; 0x1d (application) omits it
      let is_app = ftype == 0x1dUL
      let (error_code, p2) = match read_quic_varint(plain, pos, n) {
        Some(pair) => pair
        None => break
      }
      let mut cur = p2
      let mut close_ft : UInt64? = None
      if !is_app {
        match read_quic_varint(plain, cur, n) {
          Some((ft, p3)) => {
            close_ft = Some(ft)
            cur = p3
          }
          None => break
        }
      }
      let (rlen_u, p4) = match read_quic_varint(plain, cur, n) {
        Some(pair) => pair
        None => break
      }
      let rem_u = (n - p4).to_uint64()
      if rlen_u > rem_u {
        break
      }
      let rlen = rlen_u.to_int()
      let reason = if rlen > 0 {
        @bin.bytes_to_ascii_lossy(plain, p4, rlen)
      } else {
        ""
      }
      pos = p4 + rlen
      out.push(
        ConnectionClose(is_app~, error_code~, frame_type=close_ft, reason~),
      )
    } else if ftype == 0x1eUL {
      out.push(HandshakeDone)
    } else {
      // Unknown/extension frame without self-delimiting length: stop cleanly
      out.push(Other(frame_type=ftype, payload_len=n - pos))
      break
    }
  }
  out
}

///|
/// Build an RFC 9000 §19.8 STREAM frame (`0x08..0x0f`).
pub fn build_quic_stream_frame(
  stream_id : UInt64,
  offset : UInt64,
  fin : Bool,
  data : Bytes,
  include_length~ : Bool = true,
) -> Bytes {
  let mut ftype = 0x08
  if offset > 0UL {
    ftype = ftype | 0x04
  }
  if include_length {
    ftype = ftype | 0x02
  }
  if fin {
    ftype = ftype | 0x01
  }
  let w = @bin.ByteWriter::new(capacity=24 + data.length())
  w.write_u8(ftype)
  write_quic_varint(w, stream_id)
  if offset > 0UL {
    write_quic_varint(w, offset)
  }
  if include_length {
    write_quic_varint(w, data.length().to_uint64())
  }
  w.write_bytes(data)
  w.to_bytes()
}

///|
/// Build an RFC 9000 §19.6 CRYPTO frame (`0x06`).
pub fn build_quic_crypto_frame(offset : UInt64, data : Bytes) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=16 + data.length())
  w.write_u8(0x06)
  write_quic_varint(w, offset)
  write_quic_varint(w, data.length().to_uint64())
  w.write_bytes(data)
  w.to_bytes()
}

///|
fn quic_aead_decrypt(
  keys : QuicPacketKeys,
  nonce : Bytes,
  aad : Bytes,
  ct : Bytes,
  tag : Bytes,
) -> Bytes? {
  if keys.cipher_suite == 0x1302U {
    @bin.aes256_gcm_decrypt(keys.key, nonce, aad, ct, tag)
  } else if keys.cipher_suite == 0x1303U {
    @bin.chacha20_poly1305_decrypt(keys.key, nonce, aad, ct, tag)
  } else {
    @bin.aes128_gcm_decrypt(keys.key, nonce, aad, ct, tag)
  }
}

///|
fn quic_aead_encrypt(
  keys : QuicPacketKeys,
  nonce : Bytes,
  aad : Bytes,
  plain : Bytes,
) -> (Bytes, Bytes) {
  if keys.cipher_suite == 0x1302U {
    @bin.aes256_gcm_encrypt(keys.key, nonce, aad, plain)
  } else if keys.cipher_suite == 0x1303U {
    @bin.chacha20_poly1305_encrypt(keys.key, nonce, aad, plain)
  } else {
    @bin.aes128_gcm_encrypt(keys.key, nonce, aad, plain)
  }
}

///|
fn candidate_quic_suites(
  secret : Bytes,
  cipher_suite : UInt32,
) -> Array[UInt32] {
  if cipher_suite == 0x1301U ||
    cipher_suite == 0x1302U ||
    cipher_suite == 0x1303U {
    [cipher_suite]
  } else if secret.length() == 48 {
    [0x1302U]
  } else if secret.length() == 32 {
    [0x1301U, 0x1303U]
  } else {
    []
  }
}

///|
fn try_decrypt_quic_handshake_suite(
  data : Bytes,
  offset : Int32,
  pkt_end : Int32,
  version : UInt32,
  dcid_hex : String,
  scid_hex : String,
  pn_offset : Int32,
  secret : Bytes,
  suite : UInt32,
  largest_pn : UInt64?,
) -> QuicDecryptedPacket? {
  let sample_off = pn_offset + 4
  if sample_off + 16 > pkt_end {
    return None
  }
  let is_v2 = version == 0x6b3343cfU
  let keys = derive_quic_keys(secret, cipher_suite=suite, is_v2~)
  let sample = slice_bytes(data, sample_off, 16)
  let mask = quic_hp_mask(keys, sample)
  let first_unmasked = data[offset].to_int() ^ (mask[0].to_int() & 0x0F)
  let pn_len = (first_unmasked & 0x03) + 1
  if pn_offset + pn_len + 16 > pkt_end {
    return None
  }

  let aad_len = pn_offset - offset + pn_len
  let aad_w = @bin.ByteWriter::new(capacity=aad_len)
  aad_w.write_u8(first_unmasked)
  for p = offset + 1; p < pn_offset; p = p + 1 {
    aad_w.write_byte(data[p])
  }
  let mut trunc_pn : UInt64 = 0UL
  for i = 0; i < pn_len; i = i + 1 {
    let b = data[pn_offset + i].to_int() ^ mask[1 + i].to_int()
    aad_w.write_u8(b)
    trunc_pn = (trunc_pn << 8) | b.to_uint64()
  }
  let pn = match largest_pn {
    Some(lpn) => decode_quic_packet_number(lpn, trunc_pn, pn_len * 8)
    None => trunc_pn
  }
  let ct_off = pn_offset + pn_len
  let ct_len = pkt_end - ct_off - 16
  if ct_len < 0 {
    return None
  }
  let ct = slice_bytes(data, ct_off, ct_len)
  let tag = slice_bytes(data, pkt_end - 16, 16)
  let nonce = xor_iv_pn(keys.iv, pn)
  match quic_aead_decrypt(keys, nonce, aad_w.to_bytes(), ct, tag) {
    None => None
    Some(plain) =>
      Some({
        packet_type: "Handshake",
        version,
        dcid_hex,
        scid_hex,
        packet_number: pn,
        key_phase: false,
        spin_bit: false,
        cipher_name: cipher_suite_name(keys.cipher_suite),
        packet_bytes: pkt_end - offset,
        plaintext: plain,
        frames: parse_quic_frames(plain),
      })
  }
}

///|
/// Decrypt an RFC 9001/9369 QUIC Handshake Long Header packet (`v1 type=0x02`, `v2 type=0x03`)
/// using a `CLIENT_HANDSHAKE_TRAFFIC_SECRET` or `SERVER_HANDSHAKE_TRAFFIC_SECRET`.
/// When `cipher_suite == 0U`, auto-detects AES-128-GCM, AES-256-GCM-SHA384, or ChaCha20-Poly1305.
pub fn decrypt_quic_handshake(
  data : Bytes,
  offset : Int32,
  len : Int32,
  secret : Bytes,
  cipher_suite~ : UInt32 = 0U,
  largest_pn~ : UInt64? = None,
) -> QuicDecryptedPacket? {
  if !looks_like_quic_long(data, offset, len) {
    return None
  }
  let suites = candidate_quic_suites(secret, cipher_suite)
  if suites.length() == 0 {
    return None
  }
  let end = offset + len
  let first = data[offset].to_int()
  let version = (data[offset + 1].to_uint() << 24) |
    (data[offset + 2].to_uint() << 16) |
    (data[offset + 3].to_uint() << 8) |
    data[offset + 4].to_uint()
  let ptype_bits = (first >> 4) & 0x03
  let is_handshake = (version == 0x00000001U && ptype_bits == 2) ||
    (version == 0x6b3343cfU && ptype_bits == 3)
  if !is_handshake {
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
  let dcid = slice_bytes(data, pos, dcid_len)
  pos += dcid_len
  let scid_len = data[pos].to_int()
  pos += 1
  if pos + scid_len >= end {
    return None
  }
  let scid = slice_bytes(data, pos, scid_len)
  pos += scid_len
  let (rem_len_u, pn_offset) = match read_quic_varint(data, pos, end) {
    Some(pair) => pair
    None => return None
  }
  if rem_len_u < 20UL || rem_len_u > (end - pn_offset).to_uint64() {
    return None
  }
  let pkt_end = pn_offset + rem_len_u.to_int()
  let dcid_hex = @bin.to_hex(dcid)
  let scid_hex = @bin.to_hex(scid)
  for suite in suites {
    match
      try_decrypt_quic_handshake_suite(
        data, offset, pkt_end, version, dcid_hex, scid_hex, pn_offset, secret, suite,
        largest_pn,
      ) {
      Some(pkt) => return Some(pkt)
      None => ()
    }
  }
  None
}

///|
fn try_decrypt_quic_1rtt_suite(
  data : Bytes,
  offset : Int32,
  pkt_end : Int32,
  dcid_len : Int32,
  dcid_hex : String,
  secret : Bytes,
  suite : UInt32,
  is_v2 : Bool,
  largest_pn : UInt64?,
) -> QuicDecryptedPacket? {
  let pn_offset = offset + 1 + dcid_len
  let sample_off = pn_offset + 4
  if sample_off + 16 > pkt_end {
    return None
  }
  let keys = derive_quic_keys(secret, cipher_suite=suite, is_v2~)
  let sample = slice_bytes(data, sample_off, 16)
  let mask = quic_hp_mask(keys, sample)
  // RFC 9001 §5.4.1: Short Header unmasks low 5 bits (Reserved 2b + Key Phase 1b + PN Len 2b)
  let first_unmasked = data[offset].to_int() ^ (mask[0].to_int() & 0x1F)
  let spin_bit = (first_unmasked & 0x20) != 0
  let key_phase = (first_unmasked & 0x04) != 0
  let pn_len = (first_unmasked & 0x03) + 1
  if pn_offset + pn_len + 16 > pkt_end {
    return None
  }

  let aad_len = 1 + dcid_len + pn_len
  let aad_w = @bin.ByteWriter::new(capacity=aad_len)
  aad_w.write_u8(first_unmasked)
  for i = 0; i < dcid_len; i = i + 1 {
    aad_w.write_byte(data[offset + 1 + i])
  }
  let mut trunc_pn : UInt64 = 0UL
  for i = 0; i < pn_len; i = i + 1 {
    let b = data[pn_offset + i].to_int() ^ mask[1 + i].to_int()
    aad_w.write_u8(b)
    trunc_pn = (trunc_pn << 8) | b.to_uint64()
  }
  let pn = match largest_pn {
    Some(lpn) => decode_quic_packet_number(lpn, trunc_pn, pn_len * 8)
    None => trunc_pn
  }
  let ct_off = pn_offset + pn_len
  let ct_len = pkt_end - ct_off - 16
  if ct_len < 0 {
    return None
  }
  let ct = slice_bytes(data, ct_off, ct_len)
  let tag = slice_bytes(data, pkt_end - 16, 16)
  let nonce = xor_iv_pn(keys.iv, pn)
  match quic_aead_decrypt(keys, nonce, aad_w.to_bytes(), ct, tag) {
    None => None
    Some(plain) =>
      Some({
        packet_type: "1-RTT",
        version: if is_v2 {
          0x6b3343cfU
        } else {
          0x00000001U
        },
        dcid_hex,
        scid_hex: "",
        packet_number: pn,
        key_phase,
        spin_bit,
        cipher_name: cipher_suite_name(keys.cipher_suite),
        packet_bytes: pkt_end - offset,
        plaintext: plain,
        frames: parse_quic_frames(plain),
      })
  }
}

///|
/// Decrypt an RFC 9001/9369 QUIC 1-RTT Short Header packet (`(first & 0xC0) == 0x40`)
/// given known `dcid_len` and a `CLIENT_TRAFFIC_SECRET_0` / `SERVER_TRAFFIC_SECRET_0`.
/// When `cipher_suite == 0U`, auto-detects AES-128-GCM, AES-256-GCM-SHA384, or ChaCha20-Poly1305.
pub fn decrypt_quic_1rtt(
  data : Bytes,
  offset : Int32,
  len : Int32,
  dcid_len : Int32,
  secret : Bytes,
  cipher_suite~ : UInt32 = 0U,
  is_v2~ : Bool = false,
  largest_pn~ : UInt64? = None,
) -> QuicDecryptedPacket? {
  if !looks_like_quic_short(data, offset, len, dcid_len~) {
    return None
  }
  let suites = candidate_quic_suites(secret, cipher_suite)
  if suites.length() == 0 {
    return None
  }
  let dcid = slice_bytes(data, offset + 1, dcid_len)
  let dcid_hex = @bin.to_hex(dcid)
  let pkt_end = offset + len
  for suite in suites {
    match
      try_decrypt_quic_1rtt_suite(
        data, offset, pkt_end, dcid_len, dcid_hex, secret, suite, is_v2, largest_pn,
      ) {
      Some(pkt) => return Some(pkt)
      None => ()
    }
  }
  None
}

///|
/// Try decrypting a QUIC Handshake packet using `CLIENT_HANDSHAKE_TRAFFIC_SECRET` and
/// `SERVER_HANDSHAKE_TRAFFIC_SECRET` entries from an `SSLKEYLOGFILE`.
/// Returns `Some((direction_label, decrypted_packet))`.
pub fn decrypt_quic_handshake_with_keylog(
  data : Bytes,
  offset : Int32,
  len : Int32,
  keylog : TlsKeyLog,
  client_random_hex~ : String = "",
  cipher_suite~ : UInt32 = 0U,
  largest_pn~ : UInt64? = None,
) -> (String, QuicDecryptedPacket)? {
  if keylog.is_empty() {
    return None
  }
  if client_random_hex.length() > 0 {
    let cr = lower_str(client_random_hex)
    match keylog.client_handshake_secrets.get(cr) {
      Some(sec) =>
        match
          decrypt_quic_handshake(
            data,
            offset,
            len,
            sec,
            cipher_suite~,
            largest_pn~,
          ) {
          Some(p) => return Some(("client hs", p))
          None => ()
        }
      None => ()
    }
    match keylog.server_handshake_secrets.get(cr) {
      Some(sec) =>
        match
          decrypt_quic_handshake(
            data,
            offset,
            len,
            sec,
            cipher_suite~,
            largest_pn~,
          ) {
          Some(p) => return Some(("server hs", p))
          None => ()
        }
      None => ()
    }
    return None
  }
  for _, sec in keylog.client_handshake_secrets {
    match
      decrypt_quic_handshake(data, offset, len, sec, cipher_suite~, largest_pn~) {
      Some(p) => return Some(("client hs", p))
      None => ()
    }
  }
  for _, sec in keylog.server_handshake_secrets {
    match
      decrypt_quic_handshake(data, offset, len, sec, cipher_suite~, largest_pn~) {
      Some(p) => return Some(("server hs", p))
      None => ()
    }
  }
  None
}

///|
/// Try decrypting a QUIC 1-RTT Short Header packet using `CLIENT_TRAFFIC_SECRET_0` and
/// `SERVER_TRAFFIC_SECRET_0` entries from an `SSLKEYLOGFILE`.
/// Returns `Some((direction_label, decrypted_packet))`.
pub fn decrypt_quic_1rtt_with_keylog(
  data : Bytes,
  offset : Int32,
  len : Int32,
  dcid_len : Int32,
  keylog : TlsKeyLog,
  client_random_hex~ : String = "",
  cipher_suite~ : UInt32 = 0U,
  is_v2~ : Bool = false,
  largest_pn~ : UInt64? = None,
) -> (String, QuicDecryptedPacket)? {
  if keylog.is_empty() {
    return None
  }
  if client_random_hex.length() > 0 {
    let cr = lower_str(client_random_hex)
    match keylog.client_traffic_secrets.get(cr) {
      Some(sec) =>
        match
          decrypt_quic_1rtt(
            data,
            offset,
            len,
            dcid_len,
            sec,
            cipher_suite~,
            is_v2~,
            largest_pn~,
          ) {
          Some(p) => return Some(("client 1rtt", p))
          None => ()
        }
      None => ()
    }
    match keylog.server_traffic_secrets.get(cr) {
      Some(sec) =>
        match
          decrypt_quic_1rtt(
            data,
            offset,
            len,
            dcid_len,
            sec,
            cipher_suite~,
            is_v2~,
            largest_pn~,
          ) {
          Some(p) => return Some(("server 1rtt", p))
          None => ()
        }
      None => ()
    }
    return None
  }
  for _, sec in keylog.client_traffic_secrets {
    match
      decrypt_quic_1rtt(
        data,
        offset,
        len,
        dcid_len,
        sec,
        cipher_suite~,
        is_v2~,
        largest_pn~,
      ) {
      Some(p) => return Some(("client 1rtt", p))
      None => ()
    }
  }
  for _, sec in keylog.server_traffic_secrets {
    match
      decrypt_quic_1rtt(
        data,
        offset,
        len,
        dcid_len,
        sec,
        cipher_suite~,
        is_v2~,
        largest_pn~,
      ) {
      Some(p) => return Some(("server 1rtt", p))
      None => ()
    }
  }
  None
}

///|
fn clamp_pn_len(pn_len : Int32) -> Int32 {
  if pn_len < 1 {
    1
  } else if pn_len > 4 {
    4
  } else {
    pn_len
  }
}

///|
fn write_pn_be(w : @bin.ByteWriter, pn : UInt64, pn_len : Int32) -> Unit {
  for i = pn_len - 1; i >= 0; i = i - 1 {
    w.write_u8(((pn >> (i * 8)) & 0xFFUL).to_int())
  }
}

///|
fn extract_hp_sample_from_ct_tag(
  ct : Bytes,
  tag : Bytes,
  pn_len : Int32,
) -> Bytes {
  // Sample starts at pn_offset + 4, which is (4 - pn_len) bytes into ct || tag
  let start = 4 - pn_len
  let sw = @bin.ByteWriter::new(capacity=16)
  for i = 0; i < 16; i = i + 1 {
    let idx = start + i
    sw.write_byte(
      if idx < ct.length() {
        ct[idx]
      } else {
        tag[idx - ct.length()]
      },
    )
  }
  sw.to_bytes()
}

///|
/// Construct a genuine RFC 9001/9369 encrypted & Header-Protected QUIC Handshake Long Header packet
/// for AES-128-GCM (`0x1301`), AES-256-GCM-SHA384 (`0x1302`), or ChaCha20-Poly1305 (`0x1303`).
pub fn encrypt_quic_handshake_for_test(
  dcid : Bytes,
  scid : Bytes,
  packet_number : UInt64,
  secret : Bytes,
  plaintext_frames : Bytes,
  cipher_suite~ : UInt32 = 0x1301U,
  version~ : UInt32 = 0x00000001U,
  pn_len~ : Int32 = 4,
) -> Bytes {
  let eff_pn_len = clamp_pn_len(pn_len)
  // Ensure pn_len + plaintext.length() >= 4 so the 16-byte HP sample always fits in ct || tag
  let plain = if eff_pn_len + plaintext_frames.length() < 4 {
    let pw = @bin.ByteWriter::new(capacity=4)
    pw.write_bytes(plaintext_frames)
    pw.write_zeros(4 - eff_pn_len - plaintext_frames.length())
    pw.to_bytes()
  } else {
    plaintext_frames
  }
  let is_v2 = version == 0x6b3343cfU
  let type_bits = if is_v2 { 3 } else { 2 }
  let first_byte = 0xC0 | (type_bits << 4) | (eff_pn_len - 1)
  let rem_len = (eff_pn_len + plain.length() + 16).to_uint64()

  let hdr_w = @bin.ByteWriter::new(
    capacity=16 + dcid.length() + scid.length() + eff_pn_len,
  )
  hdr_w.write_u8(first_byte)
  hdr_w.write_u32_be(version)
  hdr_w.write_u8(dcid.length())
  hdr_w.write_bytes(dcid)
  hdr_w.write_u8(scid.length())
  hdr_w.write_bytes(scid)
  write_quic_varint(hdr_w, rem_len)
  let pn_off = hdr_w.len()
  write_pn_be(hdr_w, packet_number, eff_pn_len)
  let aad = hdr_w.to_bytes()

  let keys = derive_quic_keys(secret, cipher_suite~, is_v2~)
  let nonce = xor_iv_pn(keys.iv, packet_number)
  let (ct, tag) = quic_aead_encrypt(keys, nonce, aad, plain)
  let sample = extract_hp_sample_from_ct_tag(ct, tag, eff_pn_len)
  let mask = quic_hp_mask(keys, sample)

  let out = @bin.ByteWriter::new(capacity=aad.length() + ct.length() + 16)
  out.write_u8(aad[0].to_int() ^ (mask[0].to_int() & 0x0F))
  for i = 1; i < pn_off; i = i + 1 {
    out.write_byte(aad[i])
  }
  for i = 0; i < eff_pn_len; i = i + 1 {
    out.write_u8(aad[pn_off + i].to_int() ^ mask[1 + i].to_int())
  }
  out.write_bytes(ct)
  out.write_bytes(tag)
  out.to_bytes()
}

///|
/// Construct a genuine RFC 9001/9369 encrypted & Header-Protected QUIC 1-RTT Short Header packet
/// for AES-128-GCM (`0x1301`), AES-256-GCM-SHA384 (`0x1302`), or ChaCha20-Poly1305 (`0x1303`).
pub fn encrypt_quic_1rtt_for_test(
  dcid : Bytes,
  packet_number : UInt64,
  secret : Bytes,
  plaintext_frames : Bytes,
  cipher_suite~ : UInt32 = 0x1301U,
  is_v2~ : Bool = false,
  key_phase~ : Bool = false,
  spin_bit~ : Bool = false,
  pn_len~ : Int32 = 4,
) -> Bytes {
  let eff_pn_len = clamp_pn_len(pn_len)
  let plain = if eff_pn_len + plaintext_frames.length() < 4 {
    let pw = @bin.ByteWriter::new(capacity=4)
    pw.write_bytes(plaintext_frames)
    pw.write_zeros(4 - eff_pn_len - plaintext_frames.length())
    pw.to_bytes()
  } else {
    plaintext_frames
  }
  let mut first_byte = 0x40 | (eff_pn_len - 1)
  if spin_bit {
    first_byte = first_byte | 0x20
  }
  if key_phase {
    first_byte = first_byte | 0x04
  }
  let hdr_w = @bin.ByteWriter::new(capacity=1 + dcid.length() + eff_pn_len)
  hdr_w.write_u8(first_byte)
  hdr_w.write_bytes(dcid)
  let pn_off = hdr_w.len()
  write_pn_be(hdr_w, packet_number, eff_pn_len)
  let aad = hdr_w.to_bytes()

  let keys = derive_quic_keys(secret, cipher_suite~, is_v2~)
  let nonce = xor_iv_pn(keys.iv, packet_number)
  let (ct, tag) = quic_aead_encrypt(keys, nonce, aad, plain)
  let sample = extract_hp_sample_from_ct_tag(ct, tag, eff_pn_len)
  let mask = quic_hp_mask(keys, sample)

  let out = @bin.ByteWriter::new(capacity=aad.length() + ct.length() + 16)
  // Short header masks low 5 bits
  out.write_u8(aad[0].to_int() ^ (mask[0].to_int() & 0x1F))
  for i = 1; i < pn_off; i = i + 1 {
    out.write_byte(aad[i])
  }
  for i = 0; i < eff_pn_len; i = i + 1 {
    out.write_u8(aad[pn_off + i].to_int() ^ mask[1 + i].to_int())
  }
  out.write_bytes(ct)
  out.write_bytes(tag)
  out.to_bytes()
}
