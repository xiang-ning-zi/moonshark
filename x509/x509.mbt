///|
/// Parsed RFC 5280 X.509 v1/v2/v3 Public Key Certificate.
#derive(Eq, Debug)
pub(all) struct X509Certificate {
  version : Int32
  serial_hex : String
  signature_algorithm : String
  issuer_dn : String
  issuer_cn : String?
  subject_dn : String
  subject_cn : String?
  not_before : String
  not_after : String
  not_after_year : Int32
  san_dns_names : Array[String]
  is_ca : Bool
  public_key_algorithm : String
  public_key_bits : Int32
  is_self_signed : Bool
  sha256_fingerprint : String
  der_length : Int32
  signature_alg : String
  weak_signature : Bool
  key_usage : Array[String]
  ext_key_usage : Array[String]
}

///|
pub fn X509Certificate::summary(self : X509Certificate) -> String {
  let subj = self.subject_cn.unwrap_or(self.subject_dn)
  let iss = self.issuer_cn.unwrap_or(self.issuer_dn)
  let self_tag = if self.is_self_signed { " [SELF-SIGNED]" } else { "" }
  let ca_tag = if self.is_ca { " [CA]" } else { "" }
  let weak_tag = if self.weak_signature { " [WEAK-SIG]" } else { "" }
  let key_tag = if self.public_key_bits > 0 {
    ", \{self.public_key_algorithm} \{self.public_key_bits}b"
  } else {
    ""
  }
  "X.509v\{self.version} CN=\{subj} (Issuer=\{iss}, ValidUntil=\{self.not_after}\{key_tag})\{ca_tag}\{self_tag}\{weak_tag}"
}

///|
/// Map signature algorithm OIDs (including SHA-512, weak SHA-1/MD5/MD2, ECDSA, EdDSA)
/// to canonical RFC 5280 / PKIX algorithm names.
pub fn signature_oid_name(oid : String) -> String {
  match oid {
    "1.2.840.113549.1.1.2" => "md2WithRSAEncryption"
    "1.2.840.113549.1.1.4" => "md5WithRSAEncryption"
    "1.2.840.113549.1.1.5" => "sha1WithRSAEncryption"
    "1.2.840.113549.1.1.10" => "rsassaPss"
    "1.2.840.113549.1.1.11" => "sha256WithRSAEncryption"
    "1.2.840.113549.1.1.12" => "sha384WithRSAEncryption"
    "1.2.840.113549.1.1.13" => "sha512WithRSAEncryption"
    "1.2.840.113549.1.1.14" => "sha224WithRSAEncryption"
    "1.2.840.10045.4.1" => "ecdsa-with-SHA1"
    "1.2.840.10045.4.3.1" => "ecdsa-with-SHA224"
    "1.2.840.10045.4.3.2" => "ecdsa-with-SHA256"
    "1.2.840.10045.4.3.3" => "ecdsa-with-SHA384"
    "1.2.840.10045.4.3.4" => "ecdsa-with-SHA512"
    "1.2.840.10040.4.3" => "dsa-with-sha1"
    "1.3.14.3.2.29" => "sha1WithRSASignature"
    "1.3.101.112" => "Ed25519"
    "1.3.101.113" => "Ed448"
    other => oid_name(other)
  }
}

///|
/// Return `true` if the signature OID represents a cryptographically weak legacy digest
/// (MD2, MD5, or SHA-1).
pub fn is_weak_signature_oid(oid : String) -> Bool {
  match oid {
    "1.2.840.113549.1.1.2" => true
    "1.2.840.113549.1.1.4" => true
    "1.2.840.113549.1.1.5" => true
    "1.3.14.3.2.29" => true
    "1.2.840.10045.4.1" => true
    "1.2.840.10040.4.3" => true
    _ => false
  }
}

///|
fn parse_2digits(data : Bytes, off : Int32) -> Int32 {
  let d0 = data[off].to_int() - 48
  let d1 = data[off + 1].to_int() - 48
  if d0 >= 0 && d0 <= 9 && d1 >= 0 && d1 <= 9 {
    d0 * 10 + d1
  } else {
    0
  }
}

///|
fn format_asn1_time(data : Bytes, elem : DerElement) -> (String, Int32) {
  let off = elem.value_offset
  let len = elem.value_len
  if elem.tag == 0x17 && len >= 12 {
    // UTCTime: YYMMDDHHMMSSZ (RFC 5280: >=50 => 19xx, <50 => 20xx)
    let yy = parse_2digits(data, off)
    let year = if yy >= 50 { 1900 + yy } else { 2000 + yy }
    let mo = @bin.bytes_to_ascii_lossy(data, off + 2, 2)
    let dy = @bin.bytes_to_ascii_lossy(data, off + 4, 2)
    let hh = @bin.bytes_to_ascii_lossy(data, off + 6, 2)
    let mm = @bin.bytes_to_ascii_lossy(data, off + 8, 2)
    let ss = @bin.bytes_to_ascii_lossy(data, off + 10, 2)
    ("\{year}-\{mo}-\{dy}T\{hh}:\{mm}:\{ss}Z", year)
  } else if elem.tag == 0x18 && len >= 14 {
    // GeneralizedTime: YYYYMMDDHHMMSSZ
    let year = parse_2digits(data, off) * 100 + parse_2digits(data, off + 2)
    let mo = @bin.bytes_to_ascii_lossy(data, off + 4, 2)
    let dy = @bin.bytes_to_ascii_lossy(data, off + 6, 2)
    let hh = @bin.bytes_to_ascii_lossy(data, off + 8, 2)
    let mm = @bin.bytes_to_ascii_lossy(data, off + 10, 2)
    let ss = @bin.bytes_to_ascii_lossy(data, off + 12, 2)
    ("\{year}-\{mo}-\{dy}T\{hh}:\{mm}:\{ss}Z", year)
  } else {
    (@bin.bytes_to_ascii_lossy(data, off, len), 0)
  }
}

///|
fn parse_x509_name(
  data : Bytes,
  seq : DerElement,
) -> (String, String?) raise @bin.ParseError {
  let rdns = read_der_children(
    data,
    seq.value_offset,
    seq.value_offset + seq.value_len,
  )
  let sb = StringBuilder()
  let mut cn : String? = None
  let mut first = true
  for rdn in rdns {
    if rdn.tag != 0x31 {
      continue
    }
    let atvs = read_der_children(
      data,
      rdn.value_offset,
      rdn.value_offset + rdn.value_len,
    )
    for atv in atvs {
      if atv.tag != 0x30 {
        continue
      }
      let pair = read_der_children(
        data,
        atv.value_offset,
        atv.value_offset + atv.value_len,
      )
      if pair.length() >= 2 && pair[0].tag == 0x06 {
        let oid = decode_oid(data, pair[0].value_offset, pair[0].value_len)
        let k = oid_name(oid)
        let v = @bin.bytes_to_ascii_lossy(
          data,
          pair[1].value_offset,
          pair[1].value_len,
        )
        if k == "CN" {
          cn = Some(v)
        }
        if !first {
          sb.write_string(", ")
        }
        first = false
        sb.write_string("\{k}=\{v}")
      }
    }
  }
  (sb.to_string(), cn)
}

///|
fn parse_san_extension(
  data : Bytes,
  extn_value : DerElement,
  out : Array[String],
) -> Unit {
  let inner_res : Result[DerElement, @bin.ParseError] = Ok(
    read_der_tlv(
      data,
      extn_value.value_offset,
      extn_value.value_offset + extn_value.value_len,
    ),
  ) catch {
    e => Err(e)
  }
  match inner_res {
    Ok(seq) =>
      if seq.tag == 0x30 {
        let names_res : Result[Array[DerElement], @bin.ParseError] = Ok(
          read_der_children(
            data,
            seq.value_offset,
            seq.value_offset + seq.value_len,
          ),
        ) catch {
          e => Err(e)
        }
        match names_res {
          Ok(names) =>
            for gn in names {
              // GeneralName [2] IMPLICIT IA5String (dNSName) => tag 0x82
              if gn.tag == 0x82 && gn.value_len > 0 {
                out.push(
                  @bin.bytes_to_ascii_lossy(data, gn.value_offset, gn.value_len),
                )
              }
            }
          Err(_) => ()
        }
      }
    Err(_) => ()
  }
}

///|
fn parse_spki(data : Bytes, spki_elem : DerElement) -> (String, Int32) {
  if spki_elem.tag != 0x30 {
    return ("unknown", 0)
  }
  let parts_res : Result[Array[DerElement], @bin.ParseError] = Ok(
    read_der_children(
      data,
      spki_elem.value_offset,
      spki_elem.value_offset + spki_elem.value_len,
    ),
  ) catch {
    e => Err(e)
  }
  match parts_res {
    Err(_) => ("unknown", 0)
    Ok(parts) => {
      if parts.length() < 2 || parts[0].tag != 0x30 {
        return ("unknown", 0)
      }
      let alg_res : Result[Array[DerElement], @bin.ParseError] = Ok(
        read_der_children(
          data,
          parts[0].value_offset,
          parts[0].value_offset + parts[0].value_len,
        ),
      ) catch {
        e => Err(e)
      }
      match alg_res {
        Err(_) => ("unknown", 0)
        Ok(algs) => {
          if algs.length() == 0 || algs[0].tag != 0x06 {
            return ("unknown", 0)
          }
          let oid = decode_oid(data, algs[0].value_offset, algs[0].value_len)
          match oid {
            "1.2.840.113549.1.1.1" => {
              // RSA: BIT STRING wraps RSAPublicKey SEQUENCE { modulus INTEGER, exp INTEGER }
              let mut bits = 0
              if parts[1].tag == 0x03 && parts[1].value_len > 4 {
                let inner_off = parts[1].value_offset + 1
                let inner_end = parts[1].value_offset + parts[1].value_len
                let rsa_res : Result[DerElement, @bin.ParseError] = Ok(
                  read_der_tlv(data, inner_off, inner_end),
                ) catch {
                  e => Err(e)
                }
                match rsa_res {
                  Ok(seq) =>
                    if seq.tag == 0x30 {
                      let rc_res : Result[Array[DerElement], @bin.ParseError] = Ok(
                        read_der_children(
                          data,
                          seq.value_offset,
                          seq.value_offset + seq.value_len,
                        ),
                      ) catch {
                        e => Err(e)
                      }
                      match rc_res {
                        Ok(rc) =>
                          if rc.length() >= 1 && rc[0].tag == 0x02 {
                            // Strip leading 0x00 sign-padding byte if present
                            let mut mlen = rc[0].value_len
                            if mlen > 0 && data[rc[0].value_offset] == b'\x00' {
                              mlen -= 1
                            }
                            bits = mlen * 8
                          }
                        Err(_) => ()
                      }
                    }
                  Err(_) => ()
                }
              }
              ("RSA", bits)
            }
            "1.2.840.10045.2.1" => {
              // ECDSA: second element in AlgorithmIdentifier is namedCurve OID
              let mut curve = "ECDSA"
              let mut bits = 256
              if algs.length() >= 2 && algs[1].tag == 0x06 {
                let coid = decode_oid(
                  data,
                  algs[1].value_offset,
                  algs[1].value_len,
                )
                match coid {
                  "1.2.840.10045.3.1.7" => {
                    curve = "ECDSA-P256"
                    bits = 256
                  }
                  "1.3.132.0.34" => {
                    curve = "ECDSA-P384"
                    bits = 384
                  }
                  "1.3.132.0.35" => {
                    curve = "ECDSA-P521"
                    bits = 521
                  }
                  _ => ()
                }
              }
              (curve, bits)
            }
            "1.3.101.112" => ("Ed25519", 256)
            "1.3.101.113" => ("Ed448", 456)
            other => (oid_name(other), 0)
          }
        }
      }
    }
  }
}

///|
fn parse_basic_constraints_ca(data : Bytes, extn_value : DerElement) -> Bool {
  let seq_res : Result[DerElement, @bin.ParseError] = Ok(
    read_der_tlv(
      data,
      extn_value.value_offset,
      extn_value.value_offset + extn_value.value_len,
    ),
  ) catch {
    e => Err(e)
  }
  match seq_res {
    Ok(seq) =>
      if seq.tag == 0x30 {
        let ch_res : Result[Array[DerElement], @bin.ParseError] = Ok(
          read_der_children(
            data,
            seq.value_offset,
            seq.value_offset + seq.value_len,
          ),
        ) catch {
          e => Err(e)
        }
        match ch_res {
          Ok(ch) =>
            ch.length() >= 1 &&
            ch[0].tag == 0x01 &&
            ch[0].value_len >= 1 &&
            data[ch[0].value_offset] != b'\x00'
          Err(_) => false
        }
      } else {
        false
      }
    Err(_) => false
  }
}

///|
fn parse_key_usage_extension(
  data : Bytes,
  extn_value : DerElement,
  out : Array[String],
) -> Unit {
  let bs_res : Result[DerElement, @bin.ParseError] = Ok(
    read_der_tlv(
      data,
      extn_value.value_offset,
      extn_value.value_offset + extn_value.value_len,
    ),
  ) catch {
    e => Err(e)
  }
  match bs_res {
    Ok(bs) =>
      if bs.tag == 0x03 && bs.value_len >= 2 {
        let unused = data[bs.value_offset].to_int()
        if unused < 0 || unused > 7 {
          return
        }
        let total_bits = (bs.value_len - 1) * 8 - unused
        let names : FixedArray[String] = [
          "digitalSignature", "nonRepudiation", "keyEncipherment", "dataEncipherment",
          "keyAgreement", "keyCertSign", "cRLSign", "encipherOnly", "decipherOnly",
        ]
        for bit_idx = 0
            bit_idx < 9 && bit_idx < total_bits
            bit_idx = bit_idx + 1 {
          let byte_val = data[bs.value_offset + 1 + bit_idx / 8].to_int()
          let mask = 1 << (7 - bit_idx % 8)
          if (byte_val & mask) != 0 {
            out.push(names[bit_idx])
          }
        }
      }
    Err(_) => ()
  }
}

///|
fn eku_oid_name(oid : String) -> String {
  match oid {
    "1.3.6.1.5.5.7.3.1" => "serverAuth"
    "1.3.6.1.5.5.7.3.2" => "clientAuth"
    "1.3.6.1.5.5.7.3.3" => "codeSigning"
    "1.3.6.1.5.5.7.3.4" => "emailProtection"
    "1.3.6.1.5.5.7.3.8" => "timeStamping"
    "1.3.6.1.5.5.7.3.9" => "OCSPSigning"
    "2.5.29.37.0" => "anyExtendedKeyUsage"
    other => other
  }
}

///|
fn parse_eku_extension(
  data : Bytes,
  extn_value : DerElement,
  out : Array[String],
) -> Unit {
  let seq_res : Result[DerElement, @bin.ParseError] = Ok(
    read_der_tlv(
      data,
      extn_value.value_offset,
      extn_value.value_offset + extn_value.value_len,
    ),
  ) catch {
    e => Err(e)
  }
  match seq_res {
    Ok(seq) =>
      if seq.tag == 0x30 {
        let oids_res : Result[Array[DerElement], @bin.ParseError] = Ok(
          read_der_children(
            data,
            seq.value_offset,
            seq.value_offset + seq.value_len,
          ),
        ) catch {
          e => Err(e)
        }
        match oids_res {
          Ok(oids) =>
            for item in oids {
              if item.tag == 0x06 && item.value_len > 0 {
                let oid = decode_oid(data, item.value_offset, item.value_len)
                out.push(eku_oid_name(oid))
              }
            }
          Err(_) => ()
        }
      }
    Err(_) => ()
  }
}

///|
fn parse_alg_id_oid(data : Bytes, seq : DerElement) -> String? {
  if seq.tag != 0x30 {
    return None
  }
  let sc_res : Result[Array[DerElement], @bin.ParseError] = Ok(
    read_der_children(data, seq.value_offset, seq.value_offset + seq.value_len),
  ) catch {
    e => Err(e)
  }
  match sc_res {
    Ok(sc) =>
      if sc.length() >= 1 && sc[0].tag == 0x06 {
        Some(decode_oid(data, sc[0].value_offset, sc[0].value_len))
      } else {
        None
      }
    Err(_) => None
  }
}

///|
/// Parse an RFC 5280 DER-encoded X.509 certificate starting at `offset` (`len` bytes).
pub fn parse_x509_der(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> X509Certificate raise @bin.ParseError {
  if len < 32 || offset < 0 || offset + len > data.length() {
    raise @bin.ParseError::UnexpectedEof(
      offset~,
      needed=32,
      remaining=if len < 0 { 0 } else { len },
    )
  }
  let root = read_der_tlv(data, offset, offset + len)
  if root.tag != 0x30 {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="X.509 certificate must start with ASN.1 SEQUENCE (0x30)",
    )
  }
  let top = read_der_children(
    data,
    root.value_offset,
    root.value_offset + root.value_len,
  )
  if top.length() < 2 || top[0].tag != 0x30 {
    raise @bin.ParseError::InvalidHeader(
      offset=root.value_offset,
      reason="X.509 certificate missing TBSCertificate SEQUENCE",
    )
  }
  let tbs = read_der_children(
    data,
    top[0].value_offset,
    top[0].value_offset + top[0].value_len,
  )
  let mut idx = 0
  let mut version = 1
  if idx < tbs.length() && tbs[idx].tag == 0xA0 {
    // Explicit [0] version INTEGER (0=v1, 1=v2, 2=v3)
    let v_elem = read_der_tlv(
      data,
      tbs[idx].value_offset,
      tbs[idx].value_offset + tbs[idx].value_len,
    )
    if v_elem.tag == 0x02 && v_elem.value_len >= 1 {
      version = data[v_elem.value_offset].to_int() + 1
    }
    idx += 1
  }
  if idx + 5 > tbs.length() {
    raise @bin.ParseError::InvalidHeader(
      offset=top[0].value_offset,
      reason="incomplete TBSCertificate fields",
    )
  }

  // Serial Number (INTEGER)
  let ser_elem = tbs[idx]
  idx += 1
  let ser_sb = StringBuilder()
  for i = 0; i < ser_elem.value_len; i = i + 1 {
    ser_sb.write_string(@bin.hex_byte(data[ser_elem.value_offset + i]))
  }
  let serial_hex = ser_sb.to_string()

  // Signature AlgorithmIdentifier SEQUENCE (decode both TBS & outer Certificate.signatureAlgorithm)
  let sig_seq = tbs[idx]
  idx += 1
  let tbs_sig_oid = parse_alg_id_oid(data, sig_seq)
  let outer_sig_oid = if top.length() >= 2 {
    parse_alg_id_oid(data, top[1])
  } else {
    None
  }
  let effective_sig_oid = match outer_sig_oid {
    Some(o) => Some(o)
    None => tbs_sig_oid
  }
  let signature_algorithm = match effective_sig_oid {
    Some(o) => signature_oid_name(o)
    None => "unknown"
  }
  let weak_signature = (match tbs_sig_oid {
      Some(o) => is_weak_signature_oid(o)
      None => false
    }) ||
    (match outer_sig_oid {
      Some(o) => is_weak_signature_oid(o)
      None => false
    })

  // Issuer Name
  let (issuer_dn, issuer_cn) = parse_x509_name(data, tbs[idx])
  idx += 1

  // Validity SEQUENCE { notBefore, notAfter }
  let val_elem = tbs[idx]
  idx += 1
  let mut not_before = ""
  let mut not_after = ""
  let mut not_after_year = 0
  if val_elem.tag == 0x30 {
    let vc = read_der_children(
      data,
      val_elem.value_offset,
      val_elem.value_offset + val_elem.value_len,
    )
    if vc.length() >= 2 {
      not_before = format_asn1_time(data, vc[0]).0
      let (na, yr) = format_asn1_time(data, vc[1])
      not_after = na
      not_after_year = yr
    }
  }

  // Subject Name
  let (subject_dn, subject_cn) = parse_x509_name(data, tbs[idx])
  idx += 1

  // SubjectPublicKeyInfo
  let mut public_key_algorithm = "unknown"
  let mut public_key_bits = 0
  if idx < tbs.length() && tbs[idx].tag == 0x30 {
    let (alg, bits) = parse_spki(data, tbs[idx])
    public_key_algorithm = alg
    public_key_bits = bits
    idx += 1
  }

  // Optional Extensions [3] (tag 0xA3)
  let san_dns_names : Array[String] = []
  let key_usage : Array[String] = []
  let ext_key_usage : Array[String] = []
  let mut is_ca = false
  while idx < tbs.length() {
    if tbs[idx].tag == 0xA3 {
      let ext_seq_res : Result[DerElement, @bin.ParseError] = Ok(
        read_der_tlv(
          data,
          tbs[idx].value_offset,
          tbs[idx].value_offset + tbs[idx].value_len,
        ),
      ) catch {
        e => Err(e)
      }
      match ext_seq_res {
        Ok(ext_seq) =>
          if ext_seq.tag == 0x30 {
            let exts = read_der_children(
              data,
              ext_seq.value_offset,
              ext_seq.value_offset + ext_seq.value_len,
            )
            for ext in exts {
              if ext.tag != 0x30 {
                continue
              }
              let parts = read_der_children(
                data,
                ext.value_offset,
                ext.value_offset + ext.value_len,
              )
              if parts.length() >= 2 && parts[0].tag == 0x06 {
                let oid = decode_oid(
                  data,
                  parts[0].value_offset,
                  parts[0].value_len,
                )
                let oct = parts[parts.length() - 1]
                if oid == "2.5.29.15" && oct.tag == 0x04 {
                  parse_key_usage_extension(data, oct, key_usage)
                } else if oid == "2.5.29.17" && oct.tag == 0x04 {
                  parse_san_extension(data, oct, san_dns_names)
                } else if oid == "2.5.29.19" && oct.tag == 0x04 {
                  is_ca = parse_basic_constraints_ca(data, oct)
                } else if oid == "2.5.29.37" && oct.tag == 0x04 {
                  parse_eku_extension(data, oct, ext_key_usage)
                }
              }
            }
          }
        Err(_) => ()
      }
    }
    idx += 1
  }

  // Compute exact SHA-256 certificate thumbprint over raw DER slice
  let cert_len = root.next_offset - offset
  let cert_w = @bin.ByteWriter::new(capacity=cert_len)
  for k = 0; k < cert_len; k = k + 1 {
    cert_w.write_byte(data[offset + k])
  }
  let sha256_fingerprint = @bin.sha256_hex(cert_w.to_bytes())
  let is_self_signed = issuer_dn.length() > 0 && issuer_dn == subject_dn

  {
    version,
    serial_hex,
    signature_algorithm,
    issuer_dn,
    issuer_cn,
    subject_dn,
    subject_cn,
    not_before,
    not_after,
    not_after_year,
    san_dns_names,
    is_ca,
    public_key_algorithm,
    public_key_bits,
    is_self_signed,
    sha256_fingerprint,
    der_length: cert_len,
    signature_alg: signature_algorithm,
    weak_signature,
    key_usage,
    ext_key_usage,
  }
}

///|
fn build_rdn(oid_bytes : Bytes, value : String) -> Bytes {
  let oid_tlv = encode_der_tlv(0x06, oid_bytes)
  let vw = @bin.ByteWriter::new(capacity=value.length())
  vw.write_ascii(value)
  let val_tlv = encode_der_tlv(0x0C, vw.to_bytes()) // UTF8String
  let seq_w = @bin.ByteWriter::new(capacity=oid_tlv.length() + val_tlv.length())
  seq_w.write_bytes(oid_tlv)
  seq_w.write_bytes(val_tlv)
  encode_der_tlv(0x31, encode_der_tlv(0x30, seq_w.to_bytes()))
}

///|
/// Build a standards-compliant DER-encoded X.509 v3 certificate (parseable by OpenSSL & Wireshark).
pub fn build_test_x509_cert(
  subject_cn : String,
  issuer_cn : String,
  not_before_utc : String,
  not_after_utc : String,
  san_dns : Array[String],
  org~ : String = "MoonShark PKI",
  sig_oid~ : Bytes = b"\x2a\x86\x48\x86\xf7\x0d\x01\x01\x0b",
  key_usage_byte~ : Int32 = -1,
  eku_oids~ : Array[Bytes] = [],
) -> Bytes {
  // [0] version = v3 (INTEGER 2)
  let ver = encode_der_tlv(0xA0, encode_der_tlv(0x02, b"\x02"))
  // serialNumber
  let serial = encode_der_tlv(0x02, b"\x01\x23\x45\x67\x89\xab")
  // signatureAlgorithm (default sha256WithRSAEncryption = 1.2.840.113549.1.1.11)
  let alg_w = @bin.ByteWriter::new(capacity=20)
  alg_w.write_bytes(encode_der_tlv(0x06, sig_oid))
  alg_w.write_bytes(encode_der_tlv(0x05, b""))
  let alg = encode_der_tlv(0x30, alg_w.to_bytes())

  // Issuer & Subject Names (CN = 2.5.4.3 => 55 04 03, O = 2.5.4.10 => 55 04 0a)
  let iss_w = @bin.ByteWriter::new(capacity=64)
  iss_w.write_bytes(build_rdn(b"\x55\x04\x0a", org))
  iss_w.write_bytes(build_rdn(b"\x55\x04\x03", issuer_cn))
  let issuer = encode_der_tlv(0x30, iss_w.to_bytes())

  let sub_w = @bin.ByteWriter::new(capacity=64)
  sub_w.write_bytes(build_rdn(b"\x55\x04\x0a", org))
  sub_w.write_bytes(build_rdn(b"\x55\x04\x03", subject_cn))
  let subject = encode_der_tlv(0x30, sub_w.to_bytes())

  // Validity (UTCTime 0x17)
  let nb_w = @bin.ByteWriter::new(capacity=16)
  nb_w.write_ascii(not_before_utc)
  let na_w = @bin.ByteWriter::new(capacity=16)
  na_w.write_ascii(not_after_utc)
  let val_w = @bin.ByteWriter::new(capacity=40)
  val_w.write_bytes(encode_der_tlv(0x17, nb_w.to_bytes()))
  val_w.write_bytes(encode_der_tlv(0x17, na_w.to_bytes()))
  let validity = encode_der_tlv(0x30, val_w.to_bytes())

  // Minimal SubjectPublicKeyInfo
  let spki = encode_der_tlv(0x30, encode_der_tlv(0x03, b"\x00\x01\x02\x03\x04"))

  // [3] Extensions
  let tbs_w = @bin.ByteWriter::new(capacity=256)
  tbs_w.write_bytes(ver)
  tbs_w.write_bytes(serial)
  tbs_w.write_bytes(alg)
  tbs_w.write_bytes(issuer)
  tbs_w.write_bytes(validity)
  tbs_w.write_bytes(subject)
  tbs_w.write_bytes(spki)

  let exts_w = @bin.ByteWriter::new(capacity=128)
  if san_dns.length() > 0 {
    let gn_w = @bin.ByteWriter::new(capacity=64)
    for d in san_dns {
      let dw = @bin.ByteWriter::new(capacity=d.length())
      dw.write_ascii(d)
      gn_w.write_bytes(encode_der_tlv(0x82, dw.to_bytes()))
    }
    let san_oct = encode_der_tlv(0x04, encode_der_tlv(0x30, gn_w.to_bytes()))
    let ext_w = @bin.ByteWriter::new(capacity=san_oct.length() + 16)
    ext_w.write_bytes(encode_der_tlv(0x06, b"\x55\x1d\x11"))
    ext_w.write_bytes(san_oct)
    exts_w.write_bytes(encode_der_tlv(0x30, ext_w.to_bytes()))
  }
  if key_usage_byte >= 0 {
    let ku_bs_w = @bin.ByteWriter::new(capacity=2)
    ku_bs_w.write_u8(0)
    ku_bs_w.write_u8(key_usage_byte & 0xFF)
    let ku_oct = encode_der_tlv(0x04, encode_der_tlv(0x03, ku_bs_w.to_bytes()))
    let ext_w = @bin.ByteWriter::new(capacity=ku_oct.length() + 16)
    ext_w.write_bytes(encode_der_tlv(0x06, b"\x55\x1d\x0f"))
    ext_w.write_bytes(ku_oct)
    exts_w.write_bytes(encode_der_tlv(0x30, ext_w.to_bytes()))
  }
  if eku_oids.length() > 0 {
    let eku_seq_w = @bin.ByteWriter::new(capacity=64)
    for oid_b in eku_oids {
      eku_seq_w.write_bytes(encode_der_tlv(0x06, oid_b))
    }
    let eku_oct = encode_der_tlv(
      0x04,
      encode_der_tlv(0x30, eku_seq_w.to_bytes()),
    )
    let ext_w = @bin.ByteWriter::new(capacity=eku_oct.length() + 16)
    ext_w.write_bytes(encode_der_tlv(0x06, b"\x55\x1d\x25"))
    ext_w.write_bytes(eku_oct)
    exts_w.write_bytes(encode_der_tlv(0x30, ext_w.to_bytes()))
  }
  if exts_w.len() > 0 {
    tbs_w.write_bytes(
      encode_der_tlv(0xA3, encode_der_tlv(0x30, exts_w.to_bytes())),
    )
  }

  let tbs = encode_der_tlv(0x30, tbs_w.to_bytes())
  let sig = encode_der_tlv(0x03, b"\x00\xde\xad\xbe\xef")
  let cert_w = @bin.ByteWriter::new(capacity=tbs.length() + alg.length() + 16)
  cert_w.write_bytes(tbs)
  cert_w.write_bytes(alg)
  cert_w.write_bytes(sig)
  encode_der_tlv(0x30, cert_w.to_bytes())
}
