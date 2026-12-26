///|
test "bytes entropy: mathematical Shannon entropy reference values (0, 1, 2, 4 bits/char)" {
  assert_eq(@bytes.shannon_entropy_string(""), 0.0)
  assert_eq(@bytes.shannon_entropy_string("x"), 0.0)
  assert_eq(@bytes.shannon_entropy_string("zzzzzzzzzz"), 0.0)

  let h1 = @bytes.shannon_entropy_string("01010101")
  assert_true(h1 > 0.99 && h1 < 1.01)

  let h2 = @bytes.shannon_entropy_string("ABCDABCDABCD")
  assert_true(h2 > 1.99 && h2 < 2.01)

  let h4 = @bytes.shannon_entropy_string("0123456789abcdef")
  assert_true(h4 > 3.99 && h4 < 4.01)
}

///|
test "bytes entropy: shannon_entropy_bytes boundary safety" {
  assert_eq(@bytes.shannon_entropy_bytes(b"", 0, 0), 0.0)
  assert_eq(@bytes.shannon_entropy_bytes(b"\x01", 0, 1), 0.0)
  assert_eq(@bytes.shannon_entropy_bytes(b"\x01\x02", -1, 2), 0.0)
  assert_eq(@bytes.shannon_entropy_bytes(b"\x01\x02", 0, 99), 0.0)
  let h = @bytes.shannon_entropy_bytes(b"\xaa\xbb\xaa\xbb", 0, 4)
  assert_true(h > 0.99 && h < 1.01)
}
