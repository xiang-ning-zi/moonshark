///|
/// Pure MoonBit RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Parser & Record Decryptor:
/// Parses NSS / Chrome / Firefox / curl SSLKEYLOGFILE entries
/// (`CLIENT_TRAFFIC_SECRET_0`, `SERVER_TRAFFIC_SECRET_0`, handshake secrets)
/// and decrypts TLS 1.3 Application Data (0x17) records using zero-FFI
/// HKDF-Expand-Label (RFC 8446 §7.3) + AES-128-GCM (NIST SP 800-38D).

///|
/// Key material parsed from an NSS `SSLKEYLOGFILE` indexed by lowercase 64-hex `client_random`.
#derive(Eq, Debug)
pub(all) struct TlsKeyLog {
  client_traffic_secrets : Map[String, Bytes]
  server_traffic_secrets : Map[String, Bytes]
  client_handshake_secrets : Map[String, Bytes]
  server_handshake_secrets : Map[String, Bytes]
}

///|
pub fn TlsKeyLog::empty() -> TlsKeyLog {
  {
    client_traffic_secrets: Map([]),
    server_traffic_secrets: Map([]),
    client_handshake_secrets: Map([]),
    server_handshake_secrets: Map([]),
  }
}

///|
pub fn TlsKeyLog::is_empty(self : TlsKeyLog) -> Bool {
  self.client_traffic_secrets.length() == 0 &&
  self.server_traffic_secrets.length() == 0 &&
  self.client_handshake_secrets.length() == 0 &&
  self.server_handshake_secrets.length() == 0
}

///|
fn lower_str(s : String) -> String {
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
fn split_ws(line : String) -> Array[String] {
  let out : Array[String] = []
  let sb = StringBuilder()
  for c in line {
    if c == ' ' || c == '\t' || c == '\r' {
      let w = sb.to_string()
      if w.length() > 0 {
        out.push(w)
        sb.reset()
      }
    } else {
      sb.write_char(c)
    }
  }
  let last = sb.to_string()
  if last.length() > 0 {
    out.push(last)
  }
  out
}

///|
/// Parse standard NSS `SSLKEYLOGFILE` text (as produced by Chrome, Firefox, curl, OpenSSL).
pub fn parse_sslkeylog(text : String) -> TlsKeyLog {
  let kl = TlsKeyLog::empty()
  let cur = StringBuilder()
  let process_line = fn(line : String) {
    let parts = split_ws(line)
    if parts.length() < 3 || parts[0].has_prefix("#") {
      return
    }
    let label = parts[0]
    let crand = lower_str(parts[1])
    let sec_res : Result[Bytes, @bin.ParseError] = Ok(@bin.from_hex(parts[2])) catch {
      e => Err(e)
    }
    match sec_res {
      Ok(sec) =>
        if crand.length() == 64 && sec.length() == 32 {
          match label {
            "CLIENT_TRAFFIC_SECRET_0" => kl.client_traffic_secrets[crand] = sec
            "SERVER_TRAFFIC_SECRET_0" => kl.server_traffic_secrets[crand] = sec
            "CLIENT_HANDSHAKE_TRAFFIC_SECRET" =>
              kl.client_handshake_secrets[crand] = sec
            "SERVER_HANDSHAKE_TRAFFIC_SECRET" =>
              kl.server_handshake_secrets[crand] = sec
            _ => ()
          }
        }
      Err(_) => ()
    }
  }
  for c in text {
    if c == '\n' {
      process_line(cur.to_string())
      cur.reset()
    } else {
      cur.write_char(c)
    }
  }
  if cur.to_string().length() > 0 {
    process_line(cur.to_string())
  }
  kl
}

///|
/// RFC 8446 §7.3: Derive TLS 1.3 AES-128-GCM `(key16, iv12)` from a 32-byte traffic secret.
pub fn derive_tls13_traffic_keys(secret32 : Bytes) -> (Bytes, Bytes) {
  let key = @bin.hkdf_expand_label(secret32, "key", b"", 16)
  let iv = @bin.hkdf_expand_label(secret32, "iv", b"", 12)
  (key, iv)
}

///|
/// Decrypted RFC 8446 TLS 1.3 inner record (`inner_content_type`: 23=AppData, 22=Handshake, 21=Alert).
#derive(Eq, Debug)
pub(all) struct DecryptedTls13Record {
  inner_content_type : Int32
  seq_num : UInt64
  plaintext : Bytes
}

///|
/// Decrypt a single TLS 1.3 Application Data record (`0x17 0x03 0x03 len_hi len_lo ...`)
/// using RFC 8446 §5.2–5.4 AES-128-GCM with sequence number `seq_num`.
pub fn decrypt_tls13_record(
  data : Bytes,
  offset : Int32,
  len : Int32,
  secret32 : Bytes,
  seq_num : UInt64,
) -> DecryptedTls13Record? {
  if len < 22 || offset < 0 || offset + len > data.length() {
    return None
  }
  if data[offset] != b'\x17' ||
    data[offset + 1] != b'\x03' ||
    data[offset + 2] != b'\x03' {
    return None
  }
  let rec_len = ((data[offset + 3].to_uint() << 8) | data[offset + 4].to_uint()).reinterpret_as_int()
  if rec_len < 17 || 5 + rec_len > len {
    return None
  }
  let aad_w = @bin.ByteWriter::new(capacity=5)
  for i = 0; i < 5; i = i + 1 {
    aad_w.write_byte(data[offset + i])
  }
  let ct_len = rec_len - 16
  let ct_w = @bin.ByteWriter::new(capacity=ct_len)
  for i = 0; i < ct_len; i = i + 1 {
    ct_w.write_byte(data[offset + 5 + i])
  }
  let tag_w = @bin.ByteWriter::new(capacity=16)
  for i = 0; i < 16; i = i + 1 {
    tag_w.write_byte(data[offset + 5 + ct_len + i])
  }
  let (key, iv) = derive_tls13_traffic_keys(secret32)
  let nonce = xor_iv_pn(iv, seq_num)
  match
    @bin.aes128_gcm_decrypt(
      key,
      nonce,
      aad_w.to_bytes(),
      ct_w.to_bytes(),
      tag_w.to_bytes(),
    ) {
    None => None
    Some(inner) => {
      // RFC 8446 §5.4: strip trailing zero padding; last non-zero byte is inner content type
      let mut end_idx = inner.length() - 1
      while end_idx >= 0 && inner[end_idx] == b'\x00' {
        end_idx -= 1
      }
      if end_idx < 0 {
        return None
      }
      let inner_ct = inner[end_idx].to_int()
      let pt_w = @bin.ByteWriter::new(capacity=end_idx)
      for i = 0; i < end_idx; i = i + 1 {
        pt_w.write_byte(inner[i])
      }
      Some({
        inner_content_type: inner_ct,
        seq_num,
        plaintext: pt_w.to_bytes(),
      })
    }
  }
}

///|
/// Encrypt plaintext into an RFC 8446 TLS 1.3 Application Data record (`0x17 0x03 0x03 ...`)
/// using AES-128-GCM (decryptable by Wireshark with matching `SSLKEYLOGFILE` & by MoonShark!).
pub fn encrypt_tls13_record(
  secret32 : Bytes,
  seq_num : UInt64,
  inner_content_type : Int32,
  plaintext : Bytes,
) -> Bytes {
  let inner_w = @bin.ByteWriter::new(capacity=plaintext.length() + 1)
  inner_w.write_bytes(plaintext)
  inner_w.write_u8(inner_content_type)
  let inner = inner_w.to_bytes()
  let rec_len = inner.length() + 16
  let aad_w = @bin.ByteWriter::new(capacity=5)
  aad_w.write_u8(23) // Application Data
  aad_w.write_u16_be(0x0303U)
  aad_w.write_u16_be(rec_len.reinterpret_as_uint())
  let aad = aad_w.to_bytes()
  let (key, iv) = derive_tls13_traffic_keys(secret32)
  let nonce = xor_iv_pn(iv, seq_num)
  let (ct, tag) = @bin.aes128_gcm_encrypt(key, nonce, aad, inner)
  let out = @bin.ByteWriter::new(capacity=5 + rec_len)
  out.write_bytes(aad)
  out.write_bytes(ct)
  out.write_bytes(tag)
  out.to_bytes()
}
