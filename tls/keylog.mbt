///|
/// Pure MoonBit RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Parser & Multi-Cipher Record Decryptor:
/// Parses NSS / Chrome / Firefox / curl SSLKEYLOGFILE entries
/// (`CLIENT_TRAFFIC_SECRET_0`, `SERVER_TRAFFIC_SECRET_0`, handshake secrets)
/// and decrypts single or coalesced TLS 1.3 Application Data (0x17) records across
/// ALL THREE RFC 8446 cipher suites with zero FFI:
/// - `0x1301` `TLS_AES_128_GCM_SHA256` (32B secret -> HKDF-SHA256 + AES-128-GCM)
/// - `0x1302` `TLS_AES_256_GCM_SHA384` (48B secret -> HKDF-SHA384 + AES-256-GCM)
/// - `0x1303` `TLS_CHACHA20_POLY1305_SHA256` (32B secret -> HKDF-SHA256 + ChaCha20-Poly1305)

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
/// Accepts both 32-byte (SHA-256) and 48-byte (SHA-384) TLS 1.3 traffic/handshake secrets.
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
        if crand.length() == 64 && (sec.length() == 32 || sec.length() == 48) {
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
/// RFC 8446 §7.3: Derive TLS 1.3 traffic `(key, iv12)` for `0x1301` (AES-128-GCM-SHA256),
/// `0x1302` (AES-256-GCM-SHA384), or `0x1303` (ChaCha20-Poly1305-SHA256).
pub fn derive_tls13_traffic_keys(
  secret : Bytes,
  cipher_suite~ : UInt32 = 0x1301U,
) -> (Bytes, Bytes) {
  if cipher_suite == 0x1302U || secret.length() == 48 {
    let key = @bin.hkdf_expand_label_sha384(secret, "key", b"", 32)
    let iv = @bin.hkdf_expand_label_sha384(secret, "iv", b"", 12)
    (key, iv)
  } else if cipher_suite == 0x1303U {
    let key = @bin.hkdf_expand_label(secret, "key", b"", 32)
    let iv = @bin.hkdf_expand_label(secret, "iv", b"", 12)
    (key, iv)
  } else {
    let key = @bin.hkdf_expand_label(secret, "key", b"", 16)
    let iv = @bin.hkdf_expand_label(secret, "iv", b"", 12)
    (key, iv)
  }
}

///|
/// Decrypted RFC 8446 TLS 1.3 inner record (`inner_content_type`: 23=AppData, 22=Handshake, 21=Alert).
#derive(Eq, Debug)
pub(all) struct DecryptedTls13Record {
  inner_content_type : Int32
  seq_num : UInt64
  cipher_name : String
  record_bytes : Int32
  plaintext : Bytes
}

///|
fn try_decrypt_tls13_suite(
  aad : Bytes,
  ct : Bytes,
  tag : Bytes,
  secret : Bytes,
  seq_num : UInt64,
  suite : UInt32,
  rec_total : Int32,
) -> DecryptedTls13Record? {
  let (key, iv) = derive_tls13_traffic_keys(secret, cipher_suite=suite)
  let nonce = xor_iv_pn(iv, seq_num)
  let plain_opt : Bytes? = if suite == 0x1302U {
    @bin.aes256_gcm_decrypt(key, nonce, aad, ct, tag)
  } else if suite == 0x1303U {
    @bin.chacha20_poly1305_decrypt(key, nonce, aad, ct, tag)
  } else {
    @bin.aes128_gcm_decrypt(key, nonce, aad, ct, tag)
  }
  match plain_opt {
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
        cipher_name: cipher_suite_name(suite),
        record_bytes: rec_total,
        plaintext: pt_w.to_bytes(),
      })
    }
  }
}

///|
/// Decrypt a single TLS 1.3 Application Data record (`0x17 0x03 0x03 len_hi len_lo ...`)
/// across AES-128-GCM-SHA256 (`0x1301`), AES-256-GCM-SHA384 (`0x1302`), or
/// ChaCha20-Poly1305-SHA256 (`0x1303`). When `cipher_suite == 0U`, auto-detects from secret length & AEAD tag.
pub fn decrypt_tls13_record(
  data : Bytes,
  offset : Int32,
  len : Int32,
  secret : Bytes,
  seq_num : UInt64,
  cipher_suite~ : UInt32 = 0U,
) -> DecryptedTls13Record? {
  if len < 22 || offset < 0 || offset + len > data.length() {
    return None
  }
  if secret.length() != 32 && secret.length() != 48 {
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
  let aad = aad_w.to_bytes()
  let ct = ct_w.to_bytes()
  let tag = tag_w.to_bytes()
  let rec_total = 5 + rec_len

  if cipher_suite == 0x1301U ||
    cipher_suite == 0x1302U ||
    cipher_suite == 0x1303U {
    return try_decrypt_tls13_suite(
      aad, ct, tag, secret, seq_num, cipher_suite, rec_total,
    )
  }
  if secret.length() == 48 {
    return try_decrypt_tls13_suite(
      aad, ct, tag, secret, seq_num, 0x1302U, rec_total,
    )
  }
  // 32-byte secret: try AES-128-GCM-SHA256 first, then ChaCha20-Poly1305-SHA256
  match
    try_decrypt_tls13_suite(aad, ct, tag, secret, seq_num, 0x1301U, rec_total) {
    Some(r) => Some(r)
    None =>
      try_decrypt_tls13_suite(aad, ct, tag, secret, seq_num, 0x1303U, rec_total)
  }
}

///|
/// Walk and decrypt ALL back-to-back coalesced TLS 1.3 Application Data (`0x17`) records
/// within a single TCP segment (e.g., `NewSessionTicket (0x16)` + `HTTP/2 SETTINGS (0x17)` + `HEADERS (0x17)`).
/// Returns `(decrypted_records, next_seq_num)`.
pub fn decrypt_tls13_records(
  data : Bytes,
  offset : Int32,
  len : Int32,
  secret : Bytes,
  start_seq : UInt64,
  cipher_suite~ : UInt32 = 0U,
) -> (Array[DecryptedTls13Record], UInt64) {
  let out : Array[DecryptedTls13Record] = []
  let mut pos = offset
  let end = offset + len
  let mut seq = start_seq
  while pos + 22 <= end {
    match
      decrypt_tls13_record(data, pos, end - pos, secret, seq, cipher_suite~) {
      Some(rec) => {
        out.push(rec)
        pos += rec.record_bytes
        seq += 1UL
      }
      None => break
    }
  }
  (out, seq)
}

///|
/// Walk ALL outer TLS records in a coalesced real-world TCP segment (such as OpenSSL/Chrome
/// `ServerHello (0x16) + ChangeCipherSpec (0x14) + EncryptedHandshake (0x17)` or
/// `CCS (0x14) + Finished (0x17) + HTTP AppData (0x17)`), decrypting each `0x17` record
/// with whichever secret (`hs_secret` or `app_secret`) authenticates its AEAD tag.
/// Returns `(decrypted_records, next_hs_seq, next_app_seq)`.
pub fn decrypt_tls13_segment(
  data : Bytes,
  offset : Int32,
  len : Int32,
  hs_secret : Bytes?,
  start_hs_seq : UInt64,
  app_secret : Bytes?,
  start_app_seq : UInt64,
  cipher_suite~ : UInt32 = 0U,
) -> (Array[DecryptedTls13Record], UInt64, UInt64) {
  let out : Array[DecryptedTls13Record] = []
  let mut pos = offset
  let end = offset + len
  let mut hs_seq = start_hs_seq
  let mut app_seq = start_app_seq
  while pos + 5 <= end {
    let rtype = data[pos].to_int()
    let ver_hi = data[pos + 1].to_int()
    if ver_hi != 3 || (rtype != 20 && rtype != 21 && rtype != 22 && rtype != 23) {
      break
    }
    let rec_len = ((data[pos + 3].to_uint() << 8) | data[pos + 4].to_uint()).reinterpret_as_int()
    let rec_total = 5 + rec_len
    if rec_len <= 0 || pos + rec_total > end {
      break
    }
    if rtype == 23 {
      let mut decrypted = false
      // Try Handshake Traffic Secret first (handles EncryptedExtensions, Certificate, CertificateVerify, Finished)
      match hs_secret {
        Some(hs) =>
          match
            decrypt_tls13_record(
              data,
              pos,
              rec_total,
              hs,
              hs_seq,
              cipher_suite~,
            ) {
            Some(rec) => {
              out.push(rec)
              hs_seq += 1UL
              decrypted = true
            }
            None => ()
          }
        None => ()
      }
      if !decrypted {
        // Try Application Traffic Secret (handles NewSessionTicket, HTTP/1.1, HTTP/2, Encrypted Alerts)
        match app_secret {
          Some(app) =>
            match
              decrypt_tls13_record(
                data,
                pos,
                rec_total,
                app,
                app_seq,
                cipher_suite~,
              ) {
              Some(rec) => {
                out.push(rec)
                app_seq += 1UL
                decrypted = true
              }
              None => ()
            }
          None => ()
        }
      }
      if !decrypted {
        break
      }
    }
    pos += rec_total
  }
  (out, hs_seq, app_seq)
}

///|
/// Parse RFC 8446 §4.4.2 decrypted TLS 1.3 handshake messages (EncryptedExtensions,
/// Certificate, CertificateVerify, Finished) and extract all X.509 certificates.
pub fn parse_tls13_handshake_certs(
  buf : Bytes,
) -> (Array[String], Array[@x509.X509Certificate]) {
  let msg_names : Array[String] = []
  let certs : Array[@x509.X509Certificate] = []
  let n = buf.length()
  let mut pos = 0
  while pos + 4 <= n {
    let mtype = buf[pos].to_int()
    let mlen = ((buf[pos + 1].to_uint() << 16) |
    (buf[pos + 2].to_uint() << 8) |
    buf[pos + 3].to_uint()).reinterpret_as_int()
    let body_start = pos + 4
    let body_end = body_start + mlen
    if mlen < 0 || body_end > n {
      break
    }
    let mname = match mtype {
      4 => "NewSessionTicket"
      8 => "EncryptedExtensions"
      11 => "Certificate"
      13 => "CertificateRequest"
      15 => "CertificateVerify"
      20 => "Finished"
      24 => "KeyUpdate"
      _ => "Handshake(\{mtype})"
    }
    msg_names.push(mname)
    if mtype == 11 && mlen >= 4 {
      // RFC 8446 §4.4.2: 1-byte certificate_request_context len + context + 3-byte cert_list len
      let ctx_len = buf[body_start].to_int()
      let list_hdr = body_start + 1 + ctx_len
      if list_hdr + 3 <= body_end {
        let list_len = ((buf[list_hdr].to_uint() << 16) |
        (buf[list_hdr + 1].to_uint() << 8) |
        buf[list_hdr + 2].to_uint()).reinterpret_as_int()
        let mut cpos = list_hdr + 3
        let cend = if cpos + list_len <= body_end {
          cpos + list_len
        } else {
          body_end
        }
        while cpos + 3 <= cend {
          let clen = ((buf[cpos].to_uint() << 16) |
          (buf[cpos + 1].to_uint() << 8) |
          buf[cpos + 2].to_uint()).reinterpret_as_int()
          cpos += 3
          if clen <= 0 || cpos + clen > cend {
            break
          }
          let cres : Result[@x509.X509Certificate, @bin.ParseError] = Ok(
            @x509.parse_x509_der(buf, cpos, clen),
          ) catch {
            e => Err(e)
          }
          match cres {
            Ok(cert) => certs.push(cert)
            Err(_) => ()
          }
          cpos += clen
          // Per-certificate 2-byte extensions length in TLS 1.3
          if cpos + 2 <= cend {
            let ext_len = ((buf[cpos].to_uint() << 8) | buf[cpos + 1].to_uint()).reinterpret_as_int()
            cpos += 2 + ext_len
          } else {
            break
          }
        }
      }
    }
    pos = body_end
  }
  (msg_names, certs)
}

///|
/// Encrypt plaintext into an RFC 8446 TLS 1.3 Application Data record (`0x17 0x03 0x03 ...`)
/// using `0x1301` (AES-128-GCM), `0x1302` (AES-256-GCM), or `0x1303` (ChaCha20-Poly1305).
pub fn encrypt_tls13_record(
  secret : Bytes,
  seq_num : UInt64,
  inner_content_type : Int32,
  plaintext : Bytes,
  cipher_suite~ : UInt32 = 0x1301U,
) -> Bytes {
  let eff_suite = if cipher_suite == 0x1301U && secret.length() == 48 {
    0x1302U
  } else {
    cipher_suite
  }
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
  let (key, iv) = derive_tls13_traffic_keys(secret, cipher_suite=eff_suite)
  let nonce = xor_iv_pn(iv, seq_num)
  let (ct, tag) = if eff_suite == 0x1302U {
    @bin.aes256_gcm_encrypt(key, nonce, aad, inner)
  } else if eff_suite == 0x1303U {
    @bin.chacha20_poly1305_encrypt(key, nonce, aad, inner)
  } else {
    @bin.aes128_gcm_encrypt(key, nonce, aad, inner)
  }
  let out = @bin.ByteWriter::new(capacity=5 + rec_len)
  out.write_bytes(aad)
  out.write_bytes(ct)
  out.write_bytes(tag)
  out.to_bytes()
}
