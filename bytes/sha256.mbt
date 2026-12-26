///|
fn rotr32(x : UInt32, s : Int32) -> UInt32 {
  (x >> s) | (x << (32 - s))
}

///|
let sha256_k : FixedArray[UInt32] = [
  0x428a2f98U, 0x71374491U, 0xb5c0fbcfU, 0xe9b5dba5U, 0x3956c25bU, 0x59f111f1U, 0x923f82a4U,
  0xab1c5ed5U, 0xd807aa98U, 0x12835b01U, 0x243185beU, 0x550c7dc3U, 0x72be5d74U, 0x80deb1feU,
  0x9bdc06a7U, 0xc19bf174U, 0xe49b69c1U, 0xefbe4786U, 0x0fc19dc6U, 0x240ca1ccU, 0x2de92c6fU,
  0x4a7484aaU, 0x5cb0a9dcU, 0x76f988daU, 0x983e5152U, 0xa831c66dU, 0xb00327c8U, 0xbf597fc7U,
  0xc6e00bf3U, 0xd5a79147U, 0x06ca6351U, 0x14292967U, 0x27b70a85U, 0x2e1b2138U, 0x4d2c6dfcU,
  0x53380d13U, 0x650a7354U, 0x766a0abbU, 0x81c2c92eU, 0x92722c85U, 0xa2bfe8a1U, 0xa81a664bU,
  0xc24b8b70U, 0xc76c51a3U, 0xd192e819U, 0xd6990624U, 0xf40e3585U, 0x106aa070U, 0x19a4c116U,
  0x1e376c08U, 0x2748774cU, 0x34b0bcb5U, 0x391c0cb3U, 0x4ed8aa4aU, 0x5b9cca4fU, 0x682e6ff3U,
  0x748f82eeU, 0x78a5636fU, 0x84c87814U, 0x8cc70208U, 0x90befffaU, 0xa4506cebU, 0xbef9a3f7U,
  0xc67178f2U,
]

///|
/// Pure MoonBit FIPS 180-4 / RFC 6234 SHA-256 digest returning 32 bytes.
/// Used for modern TLS JA4 fingerprinting without external dependencies.
pub fn sha256_bytes(data : Bytes) -> Bytes {
  let msg_len = data.length()
  let bit_len = msg_len.to_uint64() * 8UL
  let rem = (msg_len + 1) % 64
  let pad_zeros = if rem <= 56 { 56 - rem } else { 120 - rem }
  let total_len = msg_len + 1 + pad_zeros + 8
  let padded = ByteWriter::new(capacity=total_len)
  padded.write_bytes(data)
  padded.write_u8(0x80)
  padded.write_zeros(pad_zeros)
  padded.write_u64_be(bit_len)
  let buf = padded.to_bytes()

  let mut h0 : UInt32 = 0x6a09e667U
  let mut h1 : UInt32 = 0xbb67ae85U
  let mut h2 : UInt32 = 0x3c6ef372U
  let mut h3 : UInt32 = 0xa54ff53aU
  let mut h4 : UInt32 = 0x510e527fU
  let mut h5 : UInt32 = 0x9b05688cU
  let mut h6 : UInt32 = 0x1f83d9abU
  let mut h7 : UInt32 = 0x5be0cd19U

  let w : FixedArray[UInt32] = FixedArray::make(64, 0U)
  let mut chunk = 0
  while chunk < total_len {
    for i = 0; i < 16; i = i + 1 {
      let off = chunk + i * 4
      w[i] = (buf[off].to_uint() << 24) |
        (buf[off + 1].to_uint() << 16) |
        (buf[off + 2].to_uint() << 8) |
        buf[off + 3].to_uint()
    }
    for i = 16; i < 64; i = i + 1 {
      let s0 = rotr32(w[i - 15], 7) ^ rotr32(w[i - 15], 18) ^ (w[i - 15] >> 3)
      let s1 = rotr32(w[i - 2], 17) ^ rotr32(w[i - 2], 19) ^ (w[i - 2] >> 10)
      w[i] = w[i - 16] + s0 + w[i - 7] + s1
    }
    let mut a = h0
    let mut b = h1
    let mut c = h2
    let mut d = h3
    let mut e = h4
    let mut f = h5
    let mut g = h6
    let mut h = h7
    for i = 0; i < 64; i = i + 1 {
      let s1 = rotr32(e, 6) ^ rotr32(e, 11) ^ rotr32(e, 25)
      let ch = (e & f) ^ (e.lnot() & g)
      let temp1 = h + s1 + ch + sha256_k[i] + w[i]
      let s0 = rotr32(a, 2) ^ rotr32(a, 13) ^ rotr32(a, 22)
      let maj = (a & b) ^ (a & c) ^ (b & c)
      let temp2 = s0 + maj
      h = g
      g = f
      f = e
      e = d + temp1
      d = c
      c = b
      b = a
      a = temp1 + temp2
    }
    h0 += a
    h1 += b
    h2 += c
    h3 += d
    h4 += e
    h5 += f
    h6 += g
    h7 += h
    chunk += 64
  }

  let out = ByteWriter::new(capacity=32)
  out.write_u32_be(h0)
  out.write_u32_be(h1)
  out.write_u32_be(h2)
  out.write_u32_be(h3)
  out.write_u32_be(h4)
  out.write_u32_be(h5)
  out.write_u32_be(h6)
  out.write_u32_be(h7)
  out.to_bytes()
}

///|
/// Compute lowercase 64-char SHA-256 hex digest over raw bytes.
pub fn sha256_hex(data : Bytes) -> String {
  to_hex(sha256_bytes(data))
}

///|
/// Compute lowercase 64-char SHA-256 hex digest over an ASCII string (used for JA4).
pub fn sha256_ascii_hex(s : String) -> String {
  let w = ByteWriter::new(capacity=s.length())
  w.write_ascii(s)
  sha256_hex(w.to_bytes())
}

///|
/// Parse an IPv4 CIDR block (e.g. "10.12.0.0/16") into `(network_u32, mask_u32)`.
pub fn parse_ipv4_cidr(s : String) -> (UInt32, UInt32)? {
  let left = StringBuilder()
  let right = StringBuilder()
  let mut slash = false
  for c in s {
    if !slash && c == '/' {
      slash = true
    } else if !slash {
      left.write_char(c)
    } else {
      right.write_char(c)
    }
  }
  if !slash {
    return None
  }
  let ip_opt = parse_ipv4(left.to_string())
  let prefix_s = right.to_string()
  if prefix_s.length() == 0 {
    return None
  }
  let mut prefix = 0
  for c in prefix_s {
    let code = c.to_int()
    if code < 48 || code > 57 {
      return None
    }
    prefix = prefix * 10 + (code - 48)
  }
  if prefix < 0 || prefix > 32 {
    return None
  }
  match ip_opt {
    Some(ip) => {
      let mask : UInt32 = if prefix == 0 {
        0U
      } else {
        0xFFFFFFFFU << (32 - prefix)
      }
      Some((ip & mask, mask))
    }
    None => None
  }
}

///|
/// Check whether an IPv4 address string falls within a CIDR subnet string.
pub fn ipv4_in_cidr(ip_str : String, cidr_str : String) -> Bool {
  match (parse_ipv4(ip_str), parse_ipv4_cidr(cidr_str)) {
    (Some(ip), Some((net, mask))) => (ip & mask) == net
    _ => false
  }
}
