///|
/// Parsed TLS Record & Handshake information (RFC 5246 / RFC 8446) with JA3 fingerprinting.
#derive(Eq, Debug)
pub(all) struct TlsRecord {
  content_type : Int32
  record_version : UInt32
  record_length : Int32
  handshake_type : Int32?
  handshake_version : UInt32?
  effective_version : String
  sni : String?
  alpn : Array[String]
  cipher_suites : Array[UInt32]
  selected_cipher : UInt32?
  extensions : Array[UInt32]
  supported_groups : Array[UInt32]
  ec_point_formats : Array[Int32]
  ja3_string : String?
  ja3_hash : String?
  ja4_fingerprint : String?
  alert_level : String?
  alert_description : String?
  certs : Array[@x509.X509Certificate]
  client_random_hex : String?
  record_count : Int32
  is_weak_tls : Bool
  offset : Int32
  length : Int32
}

///|
/// Parsed RFC 9000 QUIC Long Header (Initial / 0-RTT / Handshake / Retry).
#derive(Eq, Debug)
pub(all) struct QuicLongHeader {
  packet_type : String
  version : UInt32
  version_name : String
  dcid_hex : String
  scid_hex : String
  token_len : Int32
  decrypted : QuicInitialDecrypted?
  offset : Int32
  length : Int32
}

///|
pub fn QuicLongHeader::summary(self : QuicLongHeader) -> String {
  match self.decrypted {
    Some(dec) =>
      match dec.inner_tls {
        Some(tl) => {
          let sni_s = match tl.sni {
            Some(s) => " SNI=\{s}"
            None => ""
          }
          let alpn_s = if tl.alpn.length() > 0 {
            " ALPN=\{tl.alpn[0]}"
          } else {
            ""
          }
          "\{self.version_name} \{self.packet_type} [DECRYPTED pn=\{dec.packet_number}]\{sni_s}\{alpn_s}"
        }
        None =>
          "\{self.version_name} \{self.packet_type} [DECRYPTED pn=\{dec.packet_number}] DCID=\{self.dcid_hex}"
      }
    None => "\{self.version_name} \{self.packet_type} DCID=\{self.dcid_hex}"
  }
}

///|
pub fn tls_version_name(v : UInt32) -> String {
  match v {
    0x0300U => "SSL 3.0"
    0x0301U => "TLS 1.0"
    0x0302U => "TLS 1.1"
    0x0303U => "TLS 1.2"
    0x0304U => "TLS 1.3"
    other => "0x\{other}"
  }
}

///|
pub fn cipher_suite_name(id : UInt32) -> String {
  match id {
    0x1301U => "TLS_AES_128_GCM_SHA256"
    0x1302U => "TLS_AES_256_GCM_SHA384"
    0x1303U => "TLS_CHACHA20_POLY1305_SHA256"
    0xC02FU => "TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"
    0xC030U => "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384"
    0xC02BU => "TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256"
    0xC02CU => "TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384"
    0xCCA8U => "TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256"
    0xCCA9U => "TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256"
    0x002FU => "TLS_RSA_WITH_AES_128_CBC_SHA"
    0x009CU => "TLS_RSA_WITH_AES_128_GCM_SHA256"
    0x0004U => "TLS_RSA_WITH_RC4_128_MD5"
    0x0005U => "TLS_RSA_WITH_RC4_128_SHA"
    0x000AU => "TLS_RSA_WITH_3DES_EDE_CBC_SHA"
    other => "0x\{other}"
  }
}

///|
/// Return true if a cipher suite uses deprecated/broken primitives (NULL, EXPORT, RC4, 3DES, MD5).
pub fn is_weak_cipher(id : UInt32) -> Bool {
  id == 0x0000U ||
  id == 0x0001U ||
  id == 0x0002U ||
  id == 0x0003U ||
  id == 0x0004U ||
  id == 0x0005U ||
  id == 0x000AU ||
  id == 0x0013U ||
  id == 0x0016U
}

///|
/// RFC 8701 GREASE values have pattern 0x?a?a where high byte == low byte.
pub fn is_grease(v : UInt32) -> Bool {
  (v & 0x0F0FU) == 0x0A0AU && ((v >> 8) & 0xFFU) == (v & 0xFFU)
}

///|
pub fn looks_like_tls(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 5 || offset < 0 || offset + len > data.length() {
    return false
  }
  let ct = data[offset].to_int()
  let maj = data[offset + 1].to_int()
  let min = data[offset + 2].to_int()
  (ct >= 20 && ct <= 23) && maj == 3 && min >= 0 && min <= 4
}

///|
fn join_u16_filtered(vals : Array[UInt32]) -> String {
  let sb = StringBuilder()
  let mut first = true
  for v in vals {
    if is_grease(v) {
      continue
    }
    if !first {
      sb.write_char('-')
    }
    first = false
    sb.write_string(v.to_string())
  }
  sb.to_string()
}

///|
fn join_ints(vals : Array[Int32]) -> String {
  let sb = StringBuilder()
  for i = 0; i < vals.length(); i = i + 1 {
    if i > 0 {
      sb.write_char('-')
    }
    sb.write_string(vals[i].to_string())
  }
  sb.to_string()
}

///|
pub fn TlsRecord::summary(self : TlsRecord) -> String {
  match self.handshake_type {
    Some(1) => {
      let sni_part = match self.sni {
        Some(host) => " SNI=\{host}"
        None => ""
      }
      let ja3_part = match self.ja3_hash {
        Some(h) => " JA3=\{h}"
        None => ""
      }
      "\{self.effective_version} ClientHello\{sni_part}\{ja3_part}"
    }
    Some(2) => {
      let c_part = match self.selected_cipher {
        Some(c) => " \{cipher_suite_name(c)}"
        None => ""
      }
      let cert_part = if self.certs.length() > 0 {
        " + Certificate(\{self.certs[0].subject_cn.unwrap_or(self.certs[0].subject_dn)})"
      } else {
        ""
      }
      "\{self.effective_version} ServerHello\{c_part}\{cert_part}"
    }
    Some(11) =>
      if self.certs.length() > 0 {
        let extra = if self.certs.length() > 1 {
          " (+\{self.certs.length() - 1} chain)"
        } else {
          ""
        }
        "\{self.effective_version} Certificate: \{self.certs[0].summary()}\{extra}"
      } else {
        "\{self.effective_version} Certificate"
      }
    Some(14) => "\{self.effective_version} ServerHelloDone"
    Some(16) => "\{self.effective_version} ClientKeyExchange"
    Some(20) => "\{self.effective_version} Finished"
    Some(other) => "\{self.effective_version} Handshake(\{other})"
    None =>
      match self.content_type {
        20 => "\{self.effective_version} ChangeCipherSpec"
        21 =>
          match (self.alert_level, self.alert_description) {
            (Some(lvl), Some(desc)) =>
              "\{self.effective_version} Alert (\{lvl}: \{desc})"
            _ => "\{self.effective_version} Alert"
          }
        23 =>
          "\{self.effective_version} Application Data (\{self.record_length}B)"
        _ => "\{self.effective_version} Record(\{self.content_type})"
      }
  }
}

///|
pub fn tls_alert_description_name(code : Int32) -> String {
  match code {
    0 => "close_notify"
    10 => "unexpected_message"
    20 => "bad_record_mac"
    40 => "handshake_failure"
    42 => "bad_certificate"
    43 => "unsupported_certificate"
    44 => "certificate_revoked"
    45 => "certificate_expired"
    46 => "certificate_unknown"
    47 => "illegal_parameter"
    48 => "unknown_ca"
    49 => "access_denied"
    50 => "decode_error"
    70 => "protocol_version"
    71 => "insufficient_security"
    80 => "internal_error"
    112 => "unrecognized_name"
    other => "alert_\{other}"
  }
}

///|
fn two_digits(n : Int32) -> String {
  let clamped = if n > 99 { 99 } else if n < 0 { 0 } else { n }
  if clamped < 10 {
    "0\{clamped}"
  } else {
    clamped.to_string()
  }
}

///|
fn hex4(v : UInt32) -> String {
  let hi = ((v >> 8) & 0xFFU).to_byte()
  let lo = (v & 0xFFU).to_byte()
  "\{@bin.hex_byte(hi)}\{@bin.hex_byte(lo)}"
}

///|
fn compute_ja4(
  effective_version : String,
  sni : String?,
  ciphers : Array[UInt32],
  exts : Array[UInt32],
  alpn : Array[String],
) -> String {
  let ver_code = match effective_version {
    "TLS 1.3" => "13"
    "TLS 1.2" => "12"
    "TLS 1.1" => "11"
    "TLS 1.0" => "10"
    "SSL 3.0" => "s3"
    _ => "00"
  }
  let sni_flag = match sni {
    Some(_) => "d"
    None => "i"
  }
  let clean_ciphers : Array[UInt32] = []
  for c in ciphers {
    if !is_grease(c) {
      clean_ciphers.push(c)
    }
  }
  let clean_exts : Array[UInt32] = []
  let hash_exts : Array[UInt32] = []
  for e in exts {
    if !is_grease(e) {
      clean_exts.push(e)
      // JA4 excludes SNI (0x0000) and ALPN (0x0010) from sorted extension hash
      if e != 0x0000U && e != 0x0010U {
        hash_exts.push(e)
      }
    }
  }
  let alpn_tag = if alpn.length() > 0 && alpn[0].length() > 0 {
    let chars : Array[Char] = []
    for c in alpn[0] {
      chars.push(c)
    }
    let first = chars[0]
    let last = chars[chars.length() - 1]
    let sb = StringBuilder()
    sb.write_char(first)
    sb.write_char(last)
    sb.to_string()
  } else {
    "00"
  }
  // Sort ciphers and hash_exts ascending
  clean_ciphers.sort()
  hash_exts.sort()
  let cs_sb = StringBuilder()
  for i = 0; i < clean_ciphers.length(); i = i + 1 {
    if i > 0 {
      cs_sb.write_char(',')
    }
    cs_sb.write_string(hex4(clean_ciphers[i]))
  }
  let ex_sb = StringBuilder()
  for i = 0; i < hash_exts.length(); i = i + 1 {
    if i > 0 {
      ex_sb.write_char(',')
    }
    ex_sb.write_string(hex4(hash_exts[i]))
  }
  let cs_hash = if clean_ciphers.length() == 0 {
    "000000000000"
  } else {
    let h = @bin.sha256_ascii_hex(cs_sb.to_string())
    first_n_chars(h, 12)
  }
  let ex_hash = if hash_exts.length() == 0 {
    "000000000000"
  } else {
    let h = @bin.sha256_ascii_hex(ex_sb.to_string())
    first_n_chars(h, 12)
  }
  "t\{ver_code}\{sni_flag}\{two_digits(clean_ciphers.length())}\{two_digits(clean_exts.length())}\{alpn_tag}_\{cs_hash}_\{ex_hash}"
}

///|
fn first_n_chars(s : String, n : Int32) -> String {
  let sb = StringBuilder()
  let mut count = 0
  for c in s {
    if count >= n {
      break
    }
    sb.write_char(c)
    count += 1
  }
  sb.to_string()
}

///|
/// Parse a TLS Record (deeply dissecting ClientHello/ServerHello, SNI, ALPN, and JA3).
pub fn parse_tls_record(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> TlsRecord raise @bin.ParseError {
  if !looks_like_tls(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload is not a valid TLS record",
    )
  }
  let r = @bin.ByteReader::from_range(data, offset, len)
  let content_type = r.read_u8_int()
  let record_version = r.read_u16_be()
  let record_length = r.read_u16_be().reinterpret_as_int()
  let mut effective_version = tls_version_name(record_version)

  let mut handshake_type : Int32? = None
  let mut handshake_version : UInt32? = None
  let mut sni : String? = None
  let alpn : Array[String] = []
  let cipher_suites : Array[UInt32] = []
  let mut selected_cipher : UInt32? = None
  let extensions : Array[UInt32] = []
  let supported_groups : Array[UInt32] = []
  let ec_point_formats : Array[Int32] = []
  let mut ja3_string : String? = None
  let mut ja3_hash : String? = None
  let mut ja4_fingerprint : String? = None
  let mut alert_level : String? = None
  let mut alert_description : String? = None
  let certs : Array[@x509.X509Certificate] = []
  let mut client_random_hex : String? = None
  let mut record_count = 0

  // Process the primary TLS record plus any coalesced back-to-back TLS records
  // in the same TCP segment (e.g., ServerHello + Certificate + ServerHelloDone).
  let mut cur_ct = content_type
  let mut cur_rec_len = record_length
  let mut loop_guard = 0
  while loop_guard < 16 {
    record_count += 1
    loop_guard += 1
    let rec_avail = if cur_rec_len < r.remaining() {
      cur_rec_len
    } else {
      r.remaining()
    }
    let rec_body = r.sub_reader(rec_avail)

    if cur_ct == 21 && rec_body.remaining() >= 2 {
      let lvl = rec_body.read_u8_int()
      let desc = rec_body.read_u8_int()
      if alert_level is None {
        alert_level = Some(
          if lvl == 2 {
            "Fatal"
          } else if lvl == 1 {
            "Warning"
          } else {
            "Level(\{lvl})"
          },
        )
        alert_description = Some(tls_alert_description_name(desc))
      }
    } else if cur_ct == 22 {
      // RFC 5246 §6.2.1: a single Handshake record may pack multiple handshake messages
      let mut hs_guard = 0
      while rec_body.remaining() >= 4 && hs_guard < 8 {
        hs_guard += 1
        let hs_type = rec_body.read_u8_int()
        let hs_len = rec_body.read_u24_be().reinterpret_as_int()
        if handshake_type is None {
          handshake_type = Some(hs_type)
        }
        let hs_avail = if hs_len < rec_body.remaining() {
          hs_len
        } else {
          rec_body.remaining()
        }
        let hs = rec_body.sub_reader(hs_avail)

        if hs_type == 1 && hs.remaining() >= 38 {
          // ClientHello
          let client_ver = hs.read_u16_be()
          handshake_version = Some(client_ver)
          effective_version = tls_version_name(client_ver)
          let crand = hs.read_bytes(32)
          client_random_hex = Some(@bin.to_hex(crand))
          let sid_len = hs.read_u8_int()
          if hs.remaining() >= sid_len {
            hs.skip(sid_len)
          }
          if hs.remaining() >= 2 {
            let cs_len = hs.read_u16_be().reinterpret_as_int()
            let cs_count = cs_len / 2
            for _i = 0; _i < cs_count; _i = _i + 1 {
              if hs.remaining() < 2 {
                break
              }
              cipher_suites.push(hs.read_u16_be())
            }
          }
          if hs.remaining() >= 1 {
            let comp_len = hs.read_u8_int()
            if hs.remaining() >= comp_len {
              hs.skip(comp_len)
            }
          }
          if hs.remaining() >= 2 {
            let ext_total = hs.read_u16_be().reinterpret_as_int()
            let ext_avail = if ext_total < hs.remaining() {
              ext_total
            } else {
              hs.remaining()
            }
            let exts = hs.sub_reader(ext_avail)
            while exts.remaining() >= 4 {
              let ext_type = exts.read_u16_be()
              let ext_len = exts.read_u16_be().reinterpret_as_int()
              extensions.push(ext_type)
              if exts.remaining() < ext_len {
                break
              }
              let body = exts.sub_reader(ext_len)
              match ext_type {
                0x0000U =>
                  // SNI extension
                  if body.remaining() >= 5 {
                    let _list_len = body.read_u16_be()
                    let name_type = body.read_u8_int()
                    let name_len = body.read_u16_be().reinterpret_as_int()
                    if name_type == 0 && body.remaining() >= name_len {
                      let off = body.offset()
                      sni = Some(@bin.bytes_to_ascii_lossy(data, off, name_len))
                    }
                  }
                0x000AU =>
                  // supported_groups (elliptic curves)
                  if body.remaining() >= 2 {
                    let g_len = body.read_u16_be().reinterpret_as_int()
                    let g_cnt = g_len / 2
                    for _i = 0; _i < g_cnt; _i = _i + 1 {
                      if body.remaining() < 2 {
                        break
                      }
                      supported_groups.push(body.read_u16_be())
                    }
                  }
                0x000BU =>
                  // ec_point_formats
                  if body.remaining() >= 1 {
                    let f_len = body.read_u8_int()
                    for _i = 0; _i < f_len; _i = _i + 1 {
                      if body.remaining() < 1 {
                        break
                      }
                      ec_point_formats.push(body.read_u8_int())
                    }
                  }
                0x0010U =>
                  // ALPN
                  if body.remaining() >= 2 {
                    let _alpn_len = body.read_u16_be()
                    while body.remaining() >= 1 {
                      let plen = body.read_u8_int()
                      if body.remaining() < plen {
                        break
                      }
                      let off = body.offset()
                      alpn.push(@bin.bytes_to_ascii_lossy(data, off, plen))
                      body.skip(plen)
                    }
                  }
                0x002BU =>
                  // supported_versions (TLS 1.3 detection)
                  if body.remaining() >= 1 {
                    let v_len = body.read_u8_int()
                    let v_cnt = v_len / 2
                    for _i = 0; _i < v_cnt; _i = _i + 1 {
                      if body.remaining() < 2 {
                        break
                      }
                      let v = body.read_u16_be()
                      if v == 0x0304U {
                        effective_version = "TLS 1.3"
                      }
                    }
                  }
                _ => ()
              }
            }
          }
          // Compute JA3 string & MD5 hash + JA4 fingerprint
          let j_str = "\{client_ver},\{join_u16_filtered(cipher_suites)},\{join_u16_filtered(extensions)},\{join_u16_filtered(supported_groups)},\{join_ints(ec_point_formats)}"
          ja3_string = Some(j_str)
          ja3_hash = Some(@bin.md5_ascii_hex(j_str))
          ja4_fingerprint = Some(
            compute_ja4(effective_version, sni, cipher_suites, extensions, alpn),
          )
        } else if hs_type == 2 && hs.remaining() >= 38 {
          // ServerHello
          let srv_ver = hs.read_u16_be()
          handshake_version = Some(srv_ver)
          effective_version = tls_version_name(srv_ver)
          hs.skip(32)
          let sid_len = hs.read_u8_int()
          if hs.remaining() >= sid_len {
            hs.skip(sid_len)
          }
          if hs.remaining() >= 2 {
            selected_cipher = Some(hs.read_u16_be())
          }
          if hs.remaining() >= 1 {
            hs.skip(1) // compression method
          }
          if hs.remaining() >= 2 {
            let ext_total = hs.read_u16_be().reinterpret_as_int()
            let ext_avail = if ext_total < hs.remaining() {
              ext_total
            } else {
              hs.remaining()
            }
            let exts = hs.sub_reader(ext_avail)
            while exts.remaining() >= 4 {
              let ext_type = exts.read_u16_be()
              let ext_len = exts.read_u16_be().reinterpret_as_int()
              extensions.push(ext_type)
              if exts.remaining() < ext_len {
                break
              }
              let body = exts.sub_reader(ext_len)
              if ext_type == 0x002BU && body.remaining() >= 2 {
                let v = body.read_u16_be()
                if v == 0x0304U {
                  effective_version = "TLS 1.3"
                }
              }
            }
          }
        } else if hs_type == 11 && hs.remaining() >= 3 {
          // TLS Certificate handshake message (RFC 5246 §7.4.2)
          let total_len = hs.read_u24_be().reinterpret_as_int()
          let list_avail = if total_len < hs.remaining() {
            total_len
          } else {
            hs.remaining()
          }
          let list_r = hs.sub_reader(list_avail)
          while list_r.remaining() >= 3 && certs.length() < 8 {
            let clen = list_r.read_u24_be().reinterpret_as_int()
            if clen <= 0 || clen > list_r.remaining() {
              break
            }
            let coff = list_r.offset()
            list_r.skip(clen)
            let cert_res : Result[@x509.X509Certificate, @bin.ParseError] = Ok(
              @x509.parse_x509_der(data, coff, clen),
            ) catch {
              e => Err(e)
            }
            match cert_res {
              Ok(c) => certs.push(c)
              Err(_) => ()
            }
          }
        }
      }
    }

    // Check if another valid TLS record immediately follows in the same TCP segment
    if r.remaining() >= 5 && looks_like_tls(data, r.offset(), r.remaining()) {
      cur_ct = r.read_u8_int()
      let _next_ver = r.read_u16_be()
      cur_rec_len = r.read_u16_be().reinterpret_as_int()
    } else {
      break
    }
  }

  // Flag deprecated protocol versions (SSL 3.0 / TLS 1.0 / TLS 1.1) or broken selected ciphers
  let weak_ver = effective_version == "SSL 3.0" ||
    effective_version == "TLS 1.0" ||
    effective_version == "TLS 1.1"
  let weak_cipher = match selected_cipher {
    Some(c) => is_weak_cipher(c)
    None => false
  }
  let is_weak_tls = weak_ver || weak_cipher

  {
    content_type,
    record_version,
    record_length,
    handshake_type,
    handshake_version,
    effective_version,
    sni,
    alpn,
    cipher_suites,
    selected_cipher,
    extensions,
    supported_groups,
    ec_point_formats,
    ja3_string,
    ja3_hash,
    ja4_fingerprint,
    alert_level,
    alert_description,
    certs,
    client_random_hex,
    record_count,
    is_weak_tls,
    offset,
    length: len,
  }
}

///|
/// Build an RFC 5246 TLS Handshake Certificate record wrapping one or more DER X.509 certificates.
pub fn build_tls_certificate(der_certs : Array[Bytes]) -> Bytes {
  let list_w = @bin.ByteWriter::new(capacity=512)
  for c in der_certs {
    list_w.write_u24_be(c.length().reinterpret_as_uint())
    list_w.write_bytes(c)
  }
  let list_bytes = list_w.to_bytes()
  let hs_body_len = 3 + list_bytes.length()
  let rec = @bin.ByteWriter::new(capacity=9 + hs_body_len)
  rec.write_u8(22) // Handshake
  rec.write_u16_be(0x0303U) // TLS 1.2
  rec.write_u16_be((4 + hs_body_len).reinterpret_as_uint())
  rec.write_u8(11) // Certificate
  rec.write_u24_be(hs_body_len.reinterpret_as_uint())
  rec.write_u24_be(list_bytes.length().reinterpret_as_uint())
  rec.write_bytes(list_bytes)
  rec.to_bytes()
}

///|
/// Build an RFC 5246/8446 TLS Alert record (level=1 Warning, level=2 Fatal).
pub fn build_tls_alert(level : Int32, description : Int32) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=7)
  w.write_u8(21) // Alert
  w.write_u16_be(0x0303U)
  w.write_u16_be(2U)
  w.write_u8(level)
  w.write_u8(description)
  w.to_bytes()
}

///|
/// Check whether UDP payload looks like an RFC 9000 QUIC Long Header packet.
pub fn looks_like_quic_long(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 7 || offset < 0 || offset + len > data.length() {
    return false
  }
  let first = data[offset].to_int()
  // Header Form = 1 (Long), Fixed Bit = 1
  if (first & 0xC0) != 0xC0 {
    return false
  }
  let ver = (data[offset + 1].to_uint() << 24) |
    (data[offset + 2].to_uint() << 16) |
    (data[offset + 3].to_uint() << 8) |
    data[offset + 4].to_uint()
  ver == 0x00000001U || ver == 0x6b3343cfU
}

///|
/// Parse an RFC 9000 QUIC Long Header (Initial / 0-RTT / Handshake / Retry).
pub fn parse_quic_long_header(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> QuicLongHeader raise @bin.ParseError {
  if !looks_like_quic_long(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload is not a valid QUIC v1/v2 long header",
    )
  }
  let r = @bin.ByteReader::from_range(data, offset, len)
  let first = r.read_u8_int()
  let version = r.read_u32_be()
  let version_name = match version {
    0x00000001U => "QUIC v1"
    0x6b3343cfU => "QUIC v2"
    _ => "QUIC(0x\{version})"
  }
  let ptype_bits = (first >> 4) & 0x03
  let packet_type = match ptype_bits {
    0 => "Initial"
    1 => "0-RTT"
    2 => "Handshake"
    _ => "Retry"
  }
  let dcid_len = r.read_u8_int()
  let dcid = r.read_bytes(dcid_len)
  let scid_len = r.read_u8_int()
  let scid = r.read_bytes(scid_len)
  let mut token_len = 0
  if ptype_bits == 0 && r.remaining() >= 1 {
    let b0 = r.read_u8_int()
    let prefix = (b0 >> 6) & 0x03
    token_len = match prefix {
      0 => b0 & 0x3F
      1 =>
        if r.remaining() >= 1 {
          ((b0 & 0x3F) << 8) | r.read_u8_int()
        } else {
          0
        }
      _ => 0
    }
  }
  let decrypted = decrypt_quic_initial(data, offset, len)
  {
    packet_type,
    version,
    version_name,
    dcid_hex: @bin.to_hex(dcid),
    scid_hex: @bin.to_hex(scid),
    token_len,
    decrypted,
    offset,
    length: len,
  }
}

///|
/// Build an RFC 8446 TLS 1.3 ClientHello record with SNI, ALPN, Cipher Suites, Groups, and optional GREASE.
pub fn build_tls_client_hello(
  sni : String,
  alpn_protos : Array[String],
  ciphers : Array[UInt32],
  groups : Array[UInt32],
  include_grease~ : Bool = false,
  client_random~ : Bytes? = None,
) -> Bytes {
  // Build extensions
  let exts = @bin.ByteWriter::new(capacity=128)
  if include_grease {
    exts.write_u16_be(0x0A0AU)
    exts.write_u16_be(0U)
  }
  // 0x0000 SNI
  let sni_len = sni.length()
  exts.write_u16_be(0x0000U)
  exts.write_u16_be((sni_len + 5).reinterpret_as_uint())
  exts.write_u16_be((sni_len + 3).reinterpret_as_uint())
  exts.write_u8(0)
  exts.write_u16_be(sni_len.reinterpret_as_uint())
  exts.write_ascii(sni)

  // 0x000A supported_groups
  let grp_body_len = groups.length() * 2 + (if include_grease { 2 } else { 0 })
  exts.write_u16_be(0x000AU)
  exts.write_u16_be((grp_body_len + 2).reinterpret_as_uint())
  exts.write_u16_be(grp_body_len.reinterpret_as_uint())
  if include_grease {
    exts.write_u16_be(0x1A1AU)
  }
  for g in groups {
    exts.write_u16_be(g)
  }

  // 0x000B ec_point_formats = [0]
  exts.write_u16_be(0x000BU)
  exts.write_u16_be(2U)
  exts.write_u8(1)
  exts.write_u8(0)

  // 0x0010 ALPN
  if alpn_protos.length() > 0 {
    let alpn_buf = @bin.ByteWriter::new()
    for p in alpn_protos {
      alpn_buf.write_u8(p.length())
      alpn_buf.write_ascii(p)
    }
    let ab = alpn_buf.to_bytes()
    exts.write_u16_be(0x0010U)
    exts.write_u16_be((ab.length() + 2).reinterpret_as_uint())
    exts.write_u16_be(ab.length().reinterpret_as_uint())
    exts.write_bytes(ab)
  }

  // 0x002B supported_versions (TLS 1.3 + TLS 1.2)
  exts.write_u16_be(0x002BU)
  exts.write_u16_be(5U)
  exts.write_u8(4)
  exts.write_u16_be(0x0304U)
  exts.write_u16_be(0x0303U)

  let ext_bytes = exts.to_bytes()

  // ClientHello body
  let body = @bin.ByteWriter::new(capacity=128 + ext_bytes.length())
  body.write_u16_be(0x0303U) // legacy version TLS 1.2
  match client_random {
    Some(cr) =>
      if cr.length() == 32 {
        body.write_bytes(cr)
      } else {
        body.write_zeros(32)
      }
    None => body.write_zeros(32)
  }
  body.write_u8(0) // session_id len
  let cs_count = ciphers.length() + (if include_grease { 1 } else { 0 })
  body.write_u16_be((cs_count * 2).reinterpret_as_uint())
  if include_grease {
    body.write_u16_be(0x2A2AU)
  }
  for c in ciphers {
    body.write_u16_be(c)
  }
  body.write_u8(1) // compression methods len
  body.write_u8(0) // null compression
  body.write_u16_be(ext_bytes.length().reinterpret_as_uint())
  body.write_bytes(ext_bytes)
  let body_bytes = body.to_bytes()

  // TLS Record + Handshake header
  let rec = @bin.ByteWriter::new(capacity=9 + body_bytes.length())
  rec.write_u8(22) // Handshake
  rec.write_u16_be(0x0301U) // record legacy version TLS 1.0
  rec.write_u16_be((4 + body_bytes.length()).reinterpret_as_uint())
  rec.write_u8(1) // ClientHello
  rec.write_u24_be(body_bytes.length().reinterpret_as_uint())
  rec.write_bytes(body_bytes)
  rec.to_bytes()
}
