///|
/// Pure-MoonBit natural logarithm via range reduction + atanh series (zero FFI).
fn ln_approx(x : Double) -> Double {
  if x <= 0.0 {
    return 0.0
  }
  let ln2 = 0.6931471805599453
  let mut v = x
  let mut k = 0
  while v > 1.4142135623730951 {
    v = v * 0.5
    k += 1
  }
  while v < 0.7071067811865476 {
    v = v * 2.0
    k -= 1
  }
  let y = (v - 1.0) / (v + 1.0)
  let y2 = y * y
  let mut term = y
  let mut sum = y
  for n = 1; n <= 9; n = n + 1 {
    term = term * y2
    sum = sum + term / (2 * n + 1).to_double()
  }
  2.0 * sum + k.to_double() * ln2
}

///|
/// Compute base-2 Shannon entropy H(X) in bits/byte over an ASCII/UTF-8 string.
/// Used to detect high-entropy DGA domains and DNS exfiltration tunneling payloads.
pub fn shannon_entropy_string(s : String) -> Double {
  let counts : Array[Int32] = Array::make(256, 0)
  let mut total = 0
  for c in s {
    let code = c.to_int() & 0xFF
    counts[code] = counts[code] + 1
    total += 1
  }
  if total <= 1 {
    return 0.0
  }
  let inv_ln2 = 1.4426950408889634
  let total_f = total.to_double()
  let mut h = 0.0
  for i = 0; i < 256; i = i + 1 {
    if counts[i] > 0 {
      let p = counts[i].to_double() / total_f
      h = h - p * (ln_approx(p) * inv_ln2)
    }
  }
  h
}

///|
/// Compute base-2 Shannon entropy H(X) in bits/byte over a byte slice.
pub fn shannon_entropy_bytes(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> Double {
  if len <= 1 || offset < 0 || offset + len > data.length() {
    return 0.0
  }
  let counts : Array[Int32] = Array::make(256, 0)
  for i = 0; i < len; i = i + 1 {
    let b = data[offset + i].to_int()
    counts[b] = counts[b] + 1
  }
  let inv_ln2 = 1.4426950408889634
  let total_f = len.to_double()
  let mut h = 0.0
  for i = 0; i < 256; i = i + 1 {
    if counts[i] > 0 {
      let p = counts[i].to_double() / total_f
      h = h - p * (ln_approx(p) * inv_ln2)
    }
  }
  h
}
