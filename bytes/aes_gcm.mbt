///|
/// Pure MoonBit FIPS 197 AES-128 & NIST SP 800-38D AES-128-GCM Authenticated Encryption.
/// Zero FFI — powers RFC 9001 QUIC v1/v2 Initial Header Protection & AEAD Decryption
/// identically across native, wasm-gc, wasm, and js backends.

///|
let aes_sbox : FixedArray[Int32] = [
  0x63, 0x7c, 0x77, 0x7b, 0xf2, 0x6b, 0x6f, 0xc5, 0x30, 0x01, 0x67, 0x2b, 0xfe, 0xd7,
  0xab, 0x76, 0xca, 0x82, 0xc9, 0x7d, 0xfa, 0x59, 0x47, 0xf0, 0xad, 0xd4, 0xa2, 0xaf,
  0x9c, 0xa4, 0x72, 0xc0, 0xb7, 0xfd, 0x93, 0x26, 0x36, 0x3f, 0xf7, 0xcc, 0x34, 0xa5,
  0xe5, 0xf1, 0x71, 0xd8, 0x31, 0x15, 0x04, 0xc7, 0x23, 0xc3, 0x18, 0x96, 0x05, 0x9a,
  0x07, 0x12, 0x80, 0xe2, 0xeb, 0x27, 0xb2, 0x75, 0x09, 0x83, 0x2c, 0x1a, 0x1b, 0x6e,
  0x5a, 0xa0, 0x52, 0x3b, 0xd6, 0xb3, 0x29, 0xe3, 0x2f, 0x84, 0x53, 0xd1, 0x00, 0xed,
  0x20, 0xfc, 0xb1, 0x5b, 0x6a, 0xcb, 0xbe, 0x39, 0x4a, 0x4c, 0x58, 0xcf, 0xd0, 0xef,
  0xaa, 0xfb, 0x43, 0x4d, 0x33, 0x85, 0x45, 0xf9, 0x02, 0x7f, 0x50, 0x3c, 0x9f, 0xa8,
  0x51, 0xa3, 0x40, 0x8f, 0x92, 0x9d, 0x38, 0xf5, 0xbc, 0xb6, 0xda, 0x21, 0x10, 0xff,
  0xf3, 0xd2, 0xcd, 0x0c, 0x13, 0xec, 0x5f, 0x97, 0x44, 0x17, 0xc4, 0xa7, 0x7e, 0x3d,
  0x64, 0x5d, 0x19, 0x73, 0x60, 0x81, 0x4f, 0xdc, 0x22, 0x2a, 0x90, 0x88, 0x46, 0xee,
  0xb8, 0x14, 0xde, 0x5e, 0x0b, 0xdb, 0xe0, 0x32, 0x3a, 0x0a, 0x49, 0x06, 0x24, 0x5c,
  0xc2, 0xd3, 0xac, 0x62, 0x91, 0x95, 0xe4, 0x79, 0xe7, 0xc8, 0x37, 0x6d, 0x8d, 0xd5,
  0x4e, 0xa9, 0x6c, 0x56, 0xf4, 0xea, 0x65, 0x7a, 0xae, 0x08, 0xba, 0x78, 0x25, 0x2e,
  0x1c, 0xa6, 0xb4, 0xc6, 0xe8, 0xdd, 0x74, 0x1f, 0x4b, 0xbd, 0x8b, 0x8a, 0x70, 0x3e,
  0xb5, 0x66, 0x48, 0x03, 0xf6, 0x0e, 0x61, 0x35, 0x57, 0xb9, 0x86, 0xc1, 0x1d, 0x9e,
  0xe1, 0xf8, 0x98, 0x11, 0x69, 0xd9, 0x8e, 0x94, 0x9b, 0x1e, 0x87, 0xe9, 0xce, 0x55,
  0x28, 0xdf, 0x8c, 0xa1, 0x89, 0x0d, 0xbf, 0xe6, 0x42, 0x68, 0x41, 0x99, 0x2d, 0x0f,
  0xb0, 0x54, 0xbb, 0x16,
]

///|
let aes_rcon : FixedArray[Int32] = [
  0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1b, 0x36,
]

///|
fn xtime(a : Int32) -> Int32 {
  let hi = a & 0x80
  let s = (a << 1) & 0xFF
  if hi != 0 {
    s ^ 0x1b
  } else {
    s
  }
}

///|
fn aes128_expand_key(key : Bytes) -> FixedArray[Int32] {
  let rk : FixedArray[Int32] = FixedArray::make(176, 0)
  for i = 0; i < 16; i = i + 1 {
    rk[i] = if i < key.length() { key[i].to_int() } else { 0 }
  }
  let mut bytes_gen = 16
  let mut rcon_idx = 0
  while bytes_gen < 176 {
    let mut t0 = rk[bytes_gen - 4]
    let mut t1 = rk[bytes_gen - 3]
    let mut t2 = rk[bytes_gen - 2]
    let mut t3 = rk[bytes_gen - 1]
    if bytes_gen % 16 == 0 {
      let tmp = t0
      t0 = aes_sbox[t1] ^ aes_rcon[rcon_idx]
      t1 = aes_sbox[t2]
      t2 = aes_sbox[t3]
      t3 = aes_sbox[tmp]
      rcon_idx += 1
    }
    rk[bytes_gen] = rk[bytes_gen - 16] ^ t0
    rk[bytes_gen + 1] = rk[bytes_gen - 15] ^ t1
    rk[bytes_gen + 2] = rk[bytes_gen - 14] ^ t2
    rk[bytes_gen + 3] = rk[bytes_gen - 13] ^ t3
    bytes_gen += 4
  }
  rk
}

///|
fn aes256_expand_key(key : Bytes) -> FixedArray[Int32] {
  let rk : FixedArray[Int32] = FixedArray::make(240, 0)
  for i = 0; i < 32; i = i + 1 {
    rk[i] = if i < key.length() { key[i].to_int() } else { 0 }
  }
  let mut bytes_gen = 32
  let mut rcon_idx = 0
  while bytes_gen < 240 {
    let mut t0 = rk[bytes_gen - 4]
    let mut t1 = rk[bytes_gen - 3]
    let mut t2 = rk[bytes_gen - 2]
    let mut t3 = rk[bytes_gen - 1]
    let rem = bytes_gen % 32
    if rem == 0 {
      let tmp = t0
      t0 = aes_sbox[t1] ^ aes_rcon[rcon_idx]
      t1 = aes_sbox[t2]
      t2 = aes_sbox[t3]
      t3 = aes_sbox[tmp]
      rcon_idx += 1
    } else if rem == 16 {
      t0 = aes_sbox[t0]
      t1 = aes_sbox[t1]
      t2 = aes_sbox[t2]
      t3 = aes_sbox[t3]
    }
    rk[bytes_gen] = rk[bytes_gen - 32] ^ t0
    rk[bytes_gen + 1] = rk[bytes_gen - 31] ^ t1
    rk[bytes_gen + 2] = rk[bytes_gen - 30] ^ t2
    rk[bytes_gen + 3] = rk[bytes_gen - 29] ^ t3
    bytes_gen += 4
  }
  rk
}

///|
fn aes_encrypt_with_rk(
  rk : FixedArray[Int32],
  rounds : Int32,
  block : FixedArray[Int32],
) -> FixedArray[Int32] {
  let s : FixedArray[Int32] = FixedArray::make(16, 0)
  for i = 0; i < 16; i = i + 1 {
    s[i] = block[i] ^ rk[i]
  }
  for round = 1; round <= rounds; round = round + 1 {
    // SubBytes
    for i = 0; i < 16; i = i + 1 {
      s[i] = aes_sbox[s[i]]
    }
    // ShiftRows (column-major state)
    let t1 = s[1]
    s[1] = s[5]
    s[5] = s[9]
    s[9] = s[13]
    s[13] = t1
    let t2 = s[2]
    let t6 = s[6]
    s[2] = s[10]
    s[6] = s[14]
    s[10] = t2
    s[14] = t6
    let t15 = s[15]
    s[15] = s[11]
    s[11] = s[7]
    s[7] = s[3]
    s[3] = t15
    // MixColumns (omitted on final round)
    if round < rounds {
      for col = 0; col < 4; col = col + 1 {
        let base = col * 4
        let a0 = s[base]
        let a1 = s[base + 1]
        let a2 = s[base + 2]
        let a3 = s[base + 3]
        let xr = a0 ^ a1 ^ a2 ^ a3
        s[base] = a0 ^ xr ^ xtime(a0 ^ a1)
        s[base + 1] = a1 ^ xr ^ xtime(a1 ^ a2)
        s[base + 2] = a2 ^ xr ^ xtime(a2 ^ a3)
        s[base + 3] = a3 ^ xr ^ xtime(a3 ^ a0)
      }
    }
    // AddRoundKey
    let roff = round * 16
    for i = 0; i < 16; i = i + 1 {
      s[i] = s[i] ^ rk[roff + i]
    }
  }
  s
}

///|
/// Encrypt a single 16-byte block with FIPS 197 AES-128 (used for QUIC Header Protection).
pub fn aes128_encrypt_block(key : Bytes, block16 : Bytes) -> Bytes {
  let rk = aes128_expand_key(key)
  let inp : FixedArray[Int32] = FixedArray::make(16, 0)
  for i = 0; i < 16; i = i + 1 {
    inp[i] = if i < block16.length() { block16[i].to_int() } else { 0 }
  }
  let res = aes_encrypt_with_rk(rk, 10, inp)
  let w = ByteWriter::new(capacity=16)
  for i = 0; i < 16; i = i + 1 {
    w.write_u8(res[i])
  }
  w.to_bytes()
}

///|
/// Encrypt a single 16-byte block with FIPS 197 AES-256 (14 rounds).
pub fn aes256_encrypt_block(key : Bytes, block16 : Bytes) -> Bytes {
  let rk = aes256_expand_key(key)
  let inp : FixedArray[Int32] = FixedArray::make(16, 0)
  for i = 0; i < 16; i = i + 1 {
    inp[i] = if i < block16.length() { block16[i].to_int() } else { 0 }
  }
  let res = aes_encrypt_with_rk(rk, 14, inp)
  let w = ByteWriter::new(capacity=16)
  for i = 0; i < 16; i = i + 1 {
    w.write_u8(res[i])
  }
  w.to_bytes()
}

///|
fn block_to_u64_pair(b : FixedArray[Int32]) -> (UInt64, UInt64) {
  let mut hi : UInt64 = 0UL
  let mut lo : UInt64 = 0UL
  for i = 0; i < 8; i = i + 1 {
    hi = (hi << 8) | b[i].to_uint64()
    lo = (lo << 8) | b[8 + i].to_uint64()
  }
  (hi, lo)
}

///|
/// NIST SP 800-38D Algorithm 1: multiplication in GF(2^128) modulo x^128 + x^7 + x^2 + x + 1.
fn ghash_mul(
  x_hi : UInt64,
  x_lo : UInt64,
  h_hi : UInt64,
  h_lo : UInt64,
) -> (UInt64, UInt64) {
  let mut z_hi : UInt64 = 0UL
  let mut z_lo : UInt64 = 0UL
  let mut v_hi = h_hi
  let mut v_lo = h_lo
  for i = 0; i < 128; i = i + 1 {
    let bit = if i < 64 {
      (x_hi >> (63 - i)) & 1UL
    } else {
      (x_lo >> (127 - i)) & 1UL
    }
    if bit != 0UL {
      z_hi = z_hi ^ v_hi
      z_lo = z_lo ^ v_lo
    }
    let lsb = v_lo & 1UL
    let carry = (v_hi & 1UL) << 63
    v_hi = v_hi >> 1
    v_lo = (v_lo >> 1) | carry
    if lsb != 0UL {
      v_hi = v_hi ^ 0xE100000000000000UL
    }
  }
  (z_hi, z_lo)
}

///|
fn ghash_feed_bytes(
  y_hi_in : UInt64,
  y_lo_in : UInt64,
  h_hi : UInt64,
  h_lo : UInt64,
  data : Bytes,
) -> (UInt64, UInt64) {
  let mut y_hi = y_hi_in
  let mut y_lo = y_lo_in
  let mut off = 0
  let n = data.length()
  while off < n {
    let mut bhi : UInt64 = 0UL
    let mut blo : UInt64 = 0UL
    for i = 0; i < 8; i = i + 1 {
      let v1 = if off + i < n {
        data[off + i].to_int().to_uint64()
      } else {
        0UL
      }
      let v2 = if off + 8 + i < n {
        data[off + 8 + i].to_int().to_uint64()
      } else {
        0UL
      }
      bhi = (bhi << 8) | v1
      blo = (blo << 8) | v2
    }
    let next = ghash_mul(y_hi ^ bhi, y_lo ^ blo, h_hi, h_lo)
    y_hi = next.0
    y_lo = next.1
    off += 16
  }
  (y_hi, y_lo)
}

///|
fn gcm_compute_tag(
  rk : FixedArray[Int32],
  rounds : Int32,
  iv12 : Bytes,
  aad : Bytes,
  ct : Bytes,
) -> Bytes {
  let zeros : FixedArray[Int32] = FixedArray::make(16, 0)
  let h_blk = aes_encrypt_with_rk(rk, rounds, zeros)
  let (h_hi, h_lo) = block_to_u64_pair(h_blk)

  let (y1_hi, y1_lo) = ghash_feed_bytes(0UL, 0UL, h_hi, h_lo, aad)
  let (y2_hi, y2_lo) = ghash_feed_bytes(y1_hi, y1_lo, h_hi, h_lo, ct)
  // Final length block: len(AAD)*8 (64-bit BE) || len(CT)*8 (64-bit BE)
  let aad_bits = aad.length().to_uint64() * 8UL
  let ct_bits = ct.length().to_uint64() * 8UL
  let (s_hi, s_lo) = ghash_mul(y2_hi ^ aad_bits, y2_lo ^ ct_bits, h_hi, h_lo)

  // J0 = IV12 || 0x00000001
  let j0 : FixedArray[Int32] = FixedArray::make(16, 0)
  for i = 0; i < 12; i = i + 1 {
    j0[i] = if i < iv12.length() { iv12[i].to_int() } else { 0 }
  }
  j0[15] = 1
  let e_j0 = aes_encrypt_with_rk(rk, rounds, j0)
  let (e_hi, e_lo) = block_to_u64_pair(e_j0)

  let tag_hi = s_hi ^ e_hi
  let tag_lo = s_lo ^ e_lo
  let w = ByteWriter::new(capacity=16)
  w.write_u64_be(tag_hi)
  w.write_u64_be(tag_lo)
  w.to_bytes()
}

///|
fn gcm_gctr(
  rk : FixedArray[Int32],
  rounds : Int32,
  iv12 : Bytes,
  input : Bytes,
) -> Bytes {
  let n = input.length()
  let out = ByteWriter::new(capacity=n)
  let ctr : FixedArray[Int32] = FixedArray::make(16, 0)
  for i = 0; i < 12; i = i + 1 {
    ctr[i] = if i < iv12.length() { iv12[i].to_int() } else { 0 }
  }
  let mut cval : UInt32 = 2U // Counter starts at J0 + 1 = 2
  let mut off = 0
  while off < n {
    ctr[12] = ((cval >> 24) & 0xFFU).reinterpret_as_int()
    ctr[13] = ((cval >> 16) & 0xFFU).reinterpret_as_int()
    ctr[14] = ((cval >> 8) & 0xFFU).reinterpret_as_int()
    ctr[15] = (cval & 0xFFU).reinterpret_as_int()
    let ks = aes_encrypt_with_rk(rk, rounds, ctr)
    let take = if n - off < 16 { n - off } else { 16 }
    for i = 0; i < take; i = i + 1 {
      out.write_u8(input[off + i].to_int() ^ ks[i])
    }
    off += 16
    cval += 1U
  }
  out.to_bytes()
}

///|
/// NIST SP 800-38D AES-128-GCM authenticated encryption (16-byte key, 12-byte IV).
/// Returns `(ciphertext, tag16)`.
pub fn aes128_gcm_encrypt(
  key : Bytes,
  iv12 : Bytes,
  aad : Bytes,
  plaintext : Bytes,
) -> (Bytes, Bytes) {
  let rk = aes128_expand_key(key)
  let ct = gcm_gctr(rk, 10, iv12, plaintext)
  let tag = gcm_compute_tag(rk, 10, iv12, aad, ct)
  (ct, tag)
}

///|
/// NIST SP 800-38D AES-128-GCM authenticated decryption (16-byte key, 12-byte IV, 16-byte tag).
/// Returns `Some(plaintext)` only when the 128-bit GHASH authentication tag matches identically.
pub fn aes128_gcm_decrypt(
  key : Bytes,
  iv12 : Bytes,
  aad : Bytes,
  ciphertext : Bytes,
  tag16 : Bytes,
) -> Bytes? {
  if key.length() != 16 || iv12.length() != 12 || tag16.length() != 16 {
    return None
  }
  let rk = aes128_expand_key(key)
  let expected = gcm_compute_tag(rk, 10, iv12, aad, ciphertext)
  // Constant-time tag comparison
  let mut diff = 0
  for i = 0; i < 16; i = i + 1 {
    diff = diff | (expected[i].to_int() ^ tag16[i].to_int())
  }
  if diff != 0 {
    return None
  }
  Some(gcm_gctr(rk, 10, iv12, ciphertext))
}

///|
/// NIST SP 800-38D AES-256-GCM authenticated encryption (32-byte key, 12-byte IV).
/// Returns `(ciphertext, tag16)`.
pub fn aes256_gcm_encrypt(
  key : Bytes,
  iv12 : Bytes,
  aad : Bytes,
  plaintext : Bytes,
) -> (Bytes, Bytes) {
  let rk = aes256_expand_key(key)
  let ct = gcm_gctr(rk, 14, iv12, plaintext)
  let tag = gcm_compute_tag(rk, 14, iv12, aad, ct)
  (ct, tag)
}

///|
/// NIST SP 800-38D AES-256-GCM authenticated decryption (32-byte key, 12-byte IV, 16-byte tag).
/// Returns `Some(plaintext)` only when the 128-bit GHASH authentication tag matches identically.
pub fn aes256_gcm_decrypt(
  key : Bytes,
  iv12 : Bytes,
  aad : Bytes,
  ciphertext : Bytes,
  tag16 : Bytes,
) -> Bytes? {
  if key.length() != 32 || iv12.length() != 12 || tag16.length() != 16 {
    return None
  }
  let rk = aes256_expand_key(key)
  let expected = gcm_compute_tag(rk, 14, iv12, aad, ciphertext)
  let mut diff = 0
  for i = 0; i < 16; i = i + 1 {
    diff = diff | (expected[i].to_int() ^ tag16[i].to_int())
  }
  if diff != 0 {
    return None
  }
  Some(gcm_gctr(rk, 14, iv12, ciphertext))
}
