///|
/// Pure MoonBit FIPS 180-4 SHA-384 (48-byte cryptographic hash).
/// Zero FFI — powers RFC 8446 `TLS_AES_256_GCM_SHA384` HKDF-SHA384 key derivation
/// identically across native, wasm-gc, wasm, and js backends.

///|
let sha512_k : FixedArray[UInt64] = [
  0x428a2f98d728ae22UL, 0x7137449123ef65cdUL, 0xb5c0fbcfec4d3b2fUL, 0xe9b5dba58189dbbcUL,
  0x3956c25bf348b538UL, 0x59f111f1b605d019UL, 0x923f82a4af194f9bUL, 0xab1c5ed5da6d8118UL,
  0xd807aa98a3030242UL, 0x12835b0145706fbeUL, 0x243185be4ee4b28cUL, 0x550c7dc3d5ffb4e2UL,
  0x72be5d74f27b896fUL, 0x80deb1fe3b1696b1UL, 0x9bdc06a725c71235UL, 0xc19bf174cf692694UL,
  0xe49b69c19ef14ad2UL, 0xefbe4786384f25e3UL, 0x0fc19dc68b8cd5b5UL, 0x240ca1cc77ac9c65UL,
  0x2de92c6f592b0275UL, 0x4a7484aa6ea6e483UL, 0x5cb0a9dcbd41fbd4UL, 0x76f988da831153b5UL,
  0x983e5152ee66dfabUL, 0xa831c66d2db43210UL, 0xb00327c898fb213fUL, 0xbf597fc7beef0ee4UL,
  0xc6e00bf33da88fc2UL, 0xd5a79147930aa725UL, 0x06ca6351e003826fUL, 0x142929670a0e6e70UL,
  0x27b70a8546d22ffcUL, 0x2e1b21385c26c926UL, 0x4d2c6dfc5ac42aedUL, 0x53380d139d95b3dfUL,
  0x650a73548baf63deUL, 0x766a0abb3c77b2a8UL, 0x81c2c92e47edaee6UL, 0x92722c851482353bUL,
  0xa2bfe8a14cf10364UL, 0xa81a664bbc423001UL, 0xc24b8b70d0f89791UL, 0xc76c51a30654be30UL,
  0xd192e819d6ef5218UL, 0xd69906245565a910UL, 0xf40e35855771202aUL, 0x106aa07032bbd1b8UL,
  0x19a4c116b8d2d0c8UL, 0x1e376c085141ab53UL, 0x2748774cdf8eeb99UL, 0x34b0bcb5e19b48a8UL,
  0x391c0cb3c5c95a63UL, 0x4ed8aa4ae3418acbUL, 0x5b9cca4f7763e373UL, 0x682e6ff3d6b2b8a3UL,
  0x748f82ee5defb2fcUL, 0x78a5636f43172f60UL, 0x84c87814a1f0ab72UL, 0x8cc702081a6439ecUL,
  0x90befffa23631e28UL, 0xa4506cebde82bde9UL, 0xbef9a3f7b2c67915UL, 0xc67178f2e372532bUL,
  0xca273eceea26619cUL, 0xd186b8c721c0c207UL, 0xeada7dd6cde0eb1eUL, 0xf57d4f7fee6ed178UL,
  0x06f067aa72176fbaUL, 0x0a637dc5a2c898a6UL, 0x113f9804bef90daeUL, 0x1b710b35131c471bUL,
  0x28db77f523047d84UL, 0x32caab7b40c72493UL, 0x3c9ebe0a15c9bebcUL, 0x431d67c49c100d4cUL,
  0x4cc5d4becb3e42b6UL, 0x597f299cfc657e2aUL, 0x5fcb6fab3ad6faecUL, 0x6c44198c4a475817UL,
]

///|
fn rotr64(x : UInt64, n : Int32) -> UInt64 {
  (x >> n) | (x << (64 - n))
}

///|
/// Compute raw 48-byte FIPS 180-4 SHA-384 digest.
pub fn sha384_bytes(data : Bytes) -> Bytes {
  let mut h0 : UInt64 = 0xcbbb9d5dc1059ed8UL
  let mut h1 : UInt64 = 0x629a292a367cd507UL
  let mut h2 : UInt64 = 0x9159015a3070dd17UL
  let mut h3 : UInt64 = 0x152fecd8f70e5939UL
  let mut h4 : UInt64 = 0x67332667ffc00b31UL
  let mut h5 : UInt64 = 0x8eb44a8768581511UL
  let mut h6 : UInt64 = 0xdb0c2e0d64f98fa7UL
  let mut h7 : UInt64 = 0x47b5481dbefa4fa4UL

  let orig_len = data.length()
  let bit_len : UInt64 = orig_len.to_uint64() * 8UL
  // Pad to congruent 112 mod 128 bytes, then 16-byte 128-bit big-endian bit length
  let rem = (orig_len + 1) % 128
  let pad_zeros = if rem <= 112 { 112 - rem } else { 240 - rem }
  let total = orig_len + 1 + pad_zeros + 16
  let buf = ByteWriter::new(capacity=total)
  buf.write_bytes(data)
  buf.write_u8(0x80)
  buf.write_zeros(pad_zeros)
  buf.write_u64_be(0UL)
  buf.write_u64_be(bit_len)
  let padded = buf.to_bytes()

  let w : FixedArray[UInt64] = FixedArray::make(80, 0UL)
  let mut off = 0
  while off < padded.length() {
    for i = 0; i < 16; i = i + 1 {
      let b = off + i * 8
      w[i] = (padded[b].to_int().to_uint64() << 56) |
        (padded[b + 1].to_int().to_uint64() << 48) |
        (padded[b + 2].to_int().to_uint64() << 40) |
        (padded[b + 3].to_int().to_uint64() << 32) |
        (padded[b + 4].to_int().to_uint64() << 24) |
        (padded[b + 5].to_int().to_uint64() << 16) |
        (padded[b + 6].to_int().to_uint64() << 8) |
        padded[b + 7].to_int().to_uint64()
    }
    for i = 16; i < 80; i = i + 1 {
      let s0 = rotr64(w[i - 15], 1) ^ rotr64(w[i - 15], 8) ^ (w[i - 15] >> 7)
      let s1 = rotr64(w[i - 2], 19) ^ rotr64(w[i - 2], 61) ^ (w[i - 2] >> 6)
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
    for i = 0; i < 80; i = i + 1 {
      let s1 = rotr64(e, 14) ^ rotr64(e, 18) ^ rotr64(e, 41)
      let ch = (e & f) ^ (e.lnot() & g)
      let temp1 = h + s1 + ch + sha512_k[i] + w[i]
      let s0 = rotr64(a, 28) ^ rotr64(a, 34) ^ rotr64(a, 39)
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
    h0 = h0 + a
    h1 = h1 + b
    h2 = h2 + c
    h3 = h3 + d
    h4 = h4 + e
    h5 = h5 + f
    h6 = h6 + g
    h7 = h7 + h
    off += 128
  }

  let out = ByteWriter::new(capacity=48)
  out.write_u64_be(h0)
  out.write_u64_be(h1)
  out.write_u64_be(h2)
  out.write_u64_be(h3)
  out.write_u64_be(h4)
  out.write_u64_be(h5)
  out.to_bytes()
}

///|
/// Compute lowercase hex FIPS 180-4 SHA-384 digest (96 hex chars).
pub fn sha384_hex(data : Bytes) -> String {
  to_hex(sha384_bytes(data))
}
