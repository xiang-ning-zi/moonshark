///|
/// Pure MoonBit RFC 8439 ChaCha20 Stream Cipher, Poly1305 One-Time Authenticator,
/// and ChaCha20-Poly1305 AEAD (`TLS_CHACHA20_POLY1305_SHA256`, 0x1303).
/// Zero FFI — portable constant-time 26-bit limb Poly1305 across native/wasm-gc/wasm/js.

///|
fn load_u32_le(data : Bytes, off : Int32) -> UInt32 {
  let b0 = if off < data.length() { data[off].to_uint() } else { 0U }
  let b1 = if off + 1 < data.length() { data[off + 1].to_uint() } else { 0U }
  let b2 = if off + 2 < data.length() { data[off + 2].to_uint() } else { 0U }
  let b3 = if off + 3 < data.length() { data[off + 3].to_uint() } else { 0U }
  b0 | (b1 << 8) | (b2 << 16) | (b3 << 24)
}

///|
fn load_u32_le_arr(arr : FixedArray[Int32], off : Int32) -> UInt64 {
  arr[off].to_uint64() |
  (arr[off + 1].to_uint64() << 8) |
  (arr[off + 2].to_uint64() << 16) |
  (arr[off + 3].to_uint64() << 24)
}

///|
fn chacha20_qr(
  s : FixedArray[UInt32],
  a : Int32,
  b : Int32,
  c : Int32,
  d : Int32,
) -> Unit {
  s[a] = s[a] + s[b]
  s[d] = rotl32(s[d] ^ s[a], 16)
  s[c] = s[c] + s[d]
  s[b] = rotl32(s[b] ^ s[c], 12)
  s[a] = s[a] + s[b]
  s[d] = rotl32(s[d] ^ s[a], 8)
  s[c] = s[c] + s[d]
  s[b] = rotl32(s[b] ^ s[c], 7)
}

///|
/// RFC 8439 §2.3 ChaCha20 64-byte keystream block for 32-byte key, 32-bit counter, 12-byte nonce.
pub fn chacha20_block(
  key32 : Bytes,
  counter : UInt32,
  nonce12 : Bytes,
) -> Bytes {
  let init : FixedArray[UInt32] = FixedArray::make(16, 0U)
  init[0] = 0x61707865U // "expa"
  init[1] = 0x3320646eU // "nd 3"
  init[2] = 0x79622d32U // "2-by"
  init[3] = 0x6b206574U // "te k"
  for i = 0; i < 8; i = i + 1 {
    init[4 + i] = load_u32_le(key32, i * 4)
  }
  init[12] = counter
  init[13] = load_u32_le(nonce12, 0)
  init[14] = load_u32_le(nonce12, 4)
  init[15] = load_u32_le(nonce12, 8)

  let s : FixedArray[UInt32] = FixedArray::make(16, 0U)
  for i = 0; i < 16; i = i + 1 {
    s[i] = init[i]
  }
  for _r = 0; _r < 10; _r = _r + 1 {
    // Column rounds
    chacha20_qr(s, 0, 4, 8, 12)
    chacha20_qr(s, 1, 5, 9, 13)
    chacha20_qr(s, 2, 6, 10, 14)
    chacha20_qr(s, 3, 7, 11, 15)
    // Diagonal rounds
    chacha20_qr(s, 0, 5, 10, 15)
    chacha20_qr(s, 1, 6, 11, 12)
    chacha20_qr(s, 2, 7, 8, 13)
    chacha20_qr(s, 3, 4, 9, 14)
  }
  let out = ByteWriter::new(capacity=64)
  for i = 0; i < 16; i = i + 1 {
    out.write_u32_le(s[i] + init[i])
  }
  out.to_bytes()
}

///|
/// RFC 8439 §2.4 ChaCha20 XOR stream encryption / decryption.
pub fn chacha20_xor(
  key32 : Bytes,
  counter : UInt32,
  nonce12 : Bytes,
  input : Bytes,
) -> Bytes {
  let out = ByteWriter::new(capacity=input.length())
  let mut ctr = counter
  let mut off = 0
  let n = input.length()
  while off < n {
    let ks = chacha20_block(key32, ctr, nonce12)
    let rem = n - off
    let take = if rem < 64 { rem } else { 64 }
    for i = 0; i < take; i = i + 1 {
      out.write_u8(input[off + i].to_int() ^ ks[i].to_int())
    }
    off += take
    ctr = ctr + 1U
  }
  out.to_bytes()
}

///|
/// RFC 8439 §2.5 Poly1305 16-byte MAC using constant-time 5x26-bit limbs in UInt64.
pub fn poly1305_mac(otk32 : Bytes, msg : Bytes) -> Bytes {
  let key_arr : FixedArray[Int32] = FixedArray::make(32, 0)
  for i = 0; i < 32; i = i + 1 {
    key_arr[i] = if i < otk32.length() { otk32[i].to_int() } else { 0 }
  }
  // Load & clamp r into five 26-bit limbs
  let r0 = load_u32_le_arr(key_arr, 0) & 0x3ffffffUL
  let r1 = (load_u32_le_arr(key_arr, 3) >> 2) & 0x3ffff03UL
  let r2 = (load_u32_le_arr(key_arr, 6) >> 4) & 0x3ffc0ffUL
  let r3 = (load_u32_le_arr(key_arr, 9) >> 6) & 0x3f03fffUL
  let r4 = (load_u32_le_arr(key_arr, 12) >> 8) & 0x00fffffUL

  let s1 = r1 * 5UL
  let s2 = r2 * 5UL
  let s3 = r3 * 5UL
  let s4 = r4 * 5UL

  let mut h0 : UInt64 = 0UL
  let mut h1 : UInt64 = 0UL
  let mut h2 : UInt64 = 0UL
  let mut h3 : UInt64 = 0UL
  let mut h4 : UInt64 = 0UL

  let blk : FixedArray[Int32] = FixedArray::make(16, 0)
  let mut off = 0
  let n = msg.length()
  while off < n {
    let rem = n - off
    let take = if rem < 16 { rem } else { 16 }
    for i = 0; i < 16; i = i + 1 {
      blk[i] = 0
    }
    for i = 0; i < take; i = i + 1 {
      blk[i] = msg[off + i].to_int()
    }
    let hibit : UInt64 = if take == 16 {
      1UL << 24
    } else {
      blk[take] = 1
      0UL
    }
    h0 = h0 + (load_u32_le_arr(blk, 0) & 0x3ffffffUL)
    h1 = h1 + ((load_u32_le_arr(blk, 3) >> 2) & 0x3ffffffUL)
    h2 = h2 + ((load_u32_le_arr(blk, 6) >> 4) & 0x3ffffffUL)
    h3 = h3 + ((load_u32_le_arr(blk, 9) >> 6) & 0x3ffffffUL)
    h4 = h4 + ((load_u32_le_arr(blk, 12) >> 8) | hibit)

    let d0 = h0 * r0 + h1 * s4 + h2 * s3 + h3 * s2 + h4 * s1
    let mut d1 = h0 * r1 + h1 * r0 + h2 * s4 + h3 * s3 + h4 * s2
    let mut d2 = h0 * r2 + h1 * r1 + h2 * r0 + h3 * s4 + h4 * s3
    let mut d3 = h0 * r3 + h1 * r2 + h2 * r1 + h3 * r0 + h4 * s4
    let mut d4 = h0 * r4 + h1 * r3 + h2 * r2 + h3 * r1 + h4 * r0

    let mut c = d0 >> 26
    h0 = d0 & 0x3ffffffUL
    d1 = d1 + c
    c = d1 >> 26
    h1 = d1 & 0x3ffffffUL
    d2 = d2 + c
    c = d2 >> 26
    h2 = d2 & 0x3ffffffUL
    d3 = d3 + c
    c = d3 >> 26
    h3 = d3 & 0x3ffffffUL
    d4 = d4 + c
    c = d4 >> 26
    h4 = d4 & 0x3ffffffUL
    h0 = h0 + c * 5UL
    c = h0 >> 26
    h0 = h0 & 0x3ffffffUL
    h1 = h1 + c

    off += take
  }

  // Final full carry propagation
  let mut c = h1 >> 26
  h1 = h1 & 0x3ffffffUL
  h2 = h2 + c
  c = h2 >> 26
  h2 = h2 & 0x3ffffffUL
  h3 = h3 + c
  c = h3 >> 26
  h3 = h3 & 0x3ffffffUL
  h4 = h4 + c
  c = h4 >> 26
  h4 = h4 & 0x3ffffffUL
  h0 = h0 + c * 5UL
  c = h0 >> 26
  h0 = h0 & 0x3ffffffUL
  h1 = h1 + c

  // Conditional subtraction of p = 2^130 - 5 (compute g = h + 5 - 2^130)
  let mut g0 = h0 + 5UL
  c = g0 >> 26
  g0 = g0 & 0x3ffffffUL
  let mut g1 = h1 + c
  c = g1 >> 26
  g1 = g1 & 0x3ffffffUL
  let mut g2 = h2 + c
  c = g2 >> 26
  g2 = g2 & 0x3ffffffUL
  let mut g3 = h3 + c
  c = g3 >> 26
  g3 = g3 & 0x3ffffffUL
  let g4 = h4 + c - (1UL << 26)

  // If g4 < 0 (underflowed in unsigned -> high bit set), keep h; else select g
  let mask = if g4 >> 63 != 0UL { 0UL } else { 0xFFFFFFFFFFFFFFFFUL }
  let inv = mask.lnot()
  h0 = (h0 & inv) | (g0 & mask)
  h1 = (h1 & inv) | (g1 & mask)
  h2 = (h2 & inv) | (g2 & mask)
  h3 = (h3 & inv) | (g3 & mask)
  h4 = (h4 & inv) | (g4 & mask)

  // Recombine limbs into four 32-bit LE words & add s (otk[16..32]) mod 2^128
  let w0 = (h0 | (h1 << 26)) & 0xFFFFFFFFUL
  let w1 = ((h1 >> 6) | (h2 << 20)) & 0xFFFFFFFFUL
  let w2 = ((h2 >> 12) | (h3 << 14)) & 0xFFFFFFFFUL
  let w3 = ((h3 >> 18) | (h4 << 8)) & 0xFFFFFFFFUL

  let f0 = w0 + load_u32_le_arr(key_arr, 16)
  let f1 = w1 + load_u32_le_arr(key_arr, 20) + (f0 >> 32)
  let f2 = w2 + load_u32_le_arr(key_arr, 24) + (f1 >> 32)
  let f3 = w3 + load_u32_le_arr(key_arr, 28) + (f2 >> 32)

  let out = ByteWriter::new(capacity=16)
  out.write_u32_le(f0.to_uint())
  out.write_u32_le(f1.to_uint())
  out.write_u32_le(f2.to_uint())
  out.write_u32_le(f3.to_uint())
  out.to_bytes()
}

///|
fn poly1305_aead_input(aad : Bytes, ct : Bytes) -> Bytes {
  let pad_a = (16 - aad.length() % 16) % 16
  let pad_c = (16 - ct.length() % 16) % 16
  let w = ByteWriter::new(
    capacity=aad.length() + pad_a + ct.length() + pad_c + 16,
  )
  w.write_bytes(aad)
  if pad_a > 0 {
    w.write_zeros(pad_a)
  }
  w.write_bytes(ct)
  if pad_c > 0 {
    w.write_zeros(pad_c)
  }
  w.write_u64_le(aad.length().to_uint64())
  w.write_u64_le(ct.length().to_uint64())
  w.to_bytes()
}

///|
/// RFC 8439 §2.8 AEAD_CHACHA20_POLY1305 authenticated encryption -> `(ciphertext, tag16)`.
pub fn chacha20_poly1305_encrypt(
  key32 : Bytes,
  nonce12 : Bytes,
  aad : Bytes,
  plaintext : Bytes,
) -> (Bytes, Bytes) {
  let otk_block = chacha20_block(key32, 0U, nonce12)
  let ct = chacha20_xor(key32, 1U, nonce12, plaintext)
  let mac_data = poly1305_aead_input(aad, ct)
  let tag = poly1305_mac(otk_block, mac_data)
  (ct, tag)
}

///|
/// RFC 8439 §2.8 AEAD_CHACHA20_POLY1305 authenticated decryption with constant-time tag verification.
pub fn chacha20_poly1305_decrypt(
  key32 : Bytes,
  nonce12 : Bytes,
  aad : Bytes,
  ciphertext : Bytes,
  tag16 : Bytes,
) -> Bytes? {
  if key32.length() != 32 || nonce12.length() != 12 || tag16.length() != 16 {
    return None
  }
  let otk_block = chacha20_block(key32, 0U, nonce12)
  let mac_data = poly1305_aead_input(aad, ciphertext)
  let expected = poly1305_mac(otk_block, mac_data)
  let mut diff = 0
  for i = 0; i < 16; i = i + 1 {
    diff = diff | (expected[i].to_int() ^ tag16[i].to_int())
  }
  if diff != 0 {
    return None
  }
  Some(chacha20_xor(key32, 1U, nonce12, ciphertext))
}
