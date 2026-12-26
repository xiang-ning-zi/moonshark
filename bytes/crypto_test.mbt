///|
test "RFC 4231 HMAC-SHA256 & RFC 5869 HKDF-SHA256 official test vectors" {
  // RFC 4231 Test Case 2: key="Jefe", data="what do ya want for nothing?"
  let mac = @bytes.hmac_sha256(b"Jefe", b"what do ya want for nothing?")
  assert_eq(
    @bytes.to_hex(mac),
    "5bdcc146bf60754e6a042426089575c75a003f089d2739839dec58b964ec3843",
  )

  // RFC 5869 Appendix A.1 Test Case 1
  let ikm = @bytes.from_hex("0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b")
  let salt = @bytes.from_hex("000102030405060708090a0b0c")
  let info = @bytes.from_hex("f0f1f2f3f4f5f6f7f8f9")
  let prk = @bytes.hkdf_extract_sha256(salt, ikm)
  assert_eq(
    @bytes.to_hex(prk),
    "077709362c2e32df0ddc3f0dc47bba6390b6c73bb50f9c3122ec844ad7c2b3e5",
  )
  let okm = @bytes.hkdf_expand_sha256(prk, info, 42)
  assert_eq(
    @bytes.to_hex(okm),
    "3cb25f25faacd57a90434f64d0362f2a2d2d0a90cf1a5a4c5db02d56ecc4c5bf34007208d5b887185865",
  )

  // RFC 9001 Appendix A.1 official QUIC v1 Initial key derivation (DCID = 8394c8f03e515708)
  let quic_v1_salt = @bytes.from_hex("38762cf7f55934b34d179ae6a4c80cadccbb7f0a")
  let dcid = @bytes.from_hex("8394c8f03e515708")
  let init_sec = @bytes.hkdf_extract_sha256(quic_v1_salt, dcid)
  assert_eq(
    @bytes.to_hex(init_sec),
    "7db5df06e7a69e432496adedb00851923595221596ae2ae9fb8115c1e9ed0a44",
  )
  let client_in = @bytes.hkdf_expand_label(init_sec, "client in", b"", 32)
  assert_eq(
    @bytes.to_hex(client_in),
    "c00cf151ca5be075ed0ebfb5c80323c42d6b7db67881289af4008f1f6c357aea",
  )
  let key = @bytes.hkdf_expand_label(client_in, "quic key", b"", 16)
  let iv = @bytes.hkdf_expand_label(client_in, "quic iv", b"", 12)
  let hp = @bytes.hkdf_expand_label(client_in, "quic hp", b"", 16)
  assert_eq(@bytes.to_hex(key), "1f369613dd76d5467730efcbe3b1a22d")
  assert_eq(@bytes.to_hex(iv), "fa044b2f42a3fd3b46fb255c")
  assert_eq(@bytes.to_hex(hp), "9f50449e04a0e810283a1e9933adedd2")
}

///|
test "FIPS 197 AES-128 & NIST SP 800-38D AES-128-GCM official test vectors" {
  // FIPS 197 Appendix C.1 AES-128
  let k0 = @bytes.from_hex("000102030405060708090a0b0c0d0e0f")
  let p0 = @bytes.from_hex("00112233445566778899aabbccddeeff")
  assert_eq(
    @bytes.to_hex(@bytes.aes128_encrypt_block(k0, p0)),
    "69c4e0d86a7b0430d8cdb78070b4c55a",
  )

  // NIST SP 800-38D Test Case 2 (16B zero key, 12B zero IV, 16B zero PT, empty AAD)
  let zkey = Bytes::make(16, b'\x00')
  let ziv = Bytes::make(12, b'\x00')
  let zpt = Bytes::make(16, b'\x00')
  let (ct2, tag2) = @bytes.aes128_gcm_encrypt(zkey, ziv, b"", zpt)
  assert_eq(@bytes.to_hex(ct2), "0388dace60b6a392f328c2b971b2fe78")
  assert_eq(@bytes.to_hex(tag2), "ab6e47d42cec13bdf53a67b21257bddf")
  assert_eq(@bytes.aes128_gcm_decrypt(zkey, ziv, b"", ct2, tag2), Some(zpt))

  // NIST SP 800-38D Test Case 4 (60B PT + 20B AAD)
  let k4 = @bytes.from_hex("feffe9928665731c6d6a8f9467308308")
  let iv4 = @bytes.from_hex("cafebabefacedbaddecaf888")
  let aad4 = @bytes.from_hex("feedfacedeadbeeffeedfacedeadbeefabaddad2")
  let pt4 = @bytes.from_hex(
    "d9313225f88406e5a55909c5aff5269a86a7a9531534f7da2e4c303d8a318a721c3c0c95956809532fcf0e2449a6b525b16aedf5aa0de657ba637b39",
  )
  let (ct4, tag4) = @bytes.aes128_gcm_encrypt(k4, iv4, aad4, pt4)
  assert_eq(
    @bytes.to_hex(ct4),
    "42831ec2217774244b7221b784d0d49ce3aa212f2c02a4e035c17e2329aca12e21d514b25466931c7d8f6a5aac84aa051ba30b396a0aac973d58e091",
  )
  assert_eq(@bytes.to_hex(tag4), "5bc94fbc3221a5db94fae95ae7121a47")
  assert_eq(@bytes.aes128_gcm_decrypt(k4, iv4, aad4, ct4, tag4), Some(pt4))

  // Tampered tag MUST be rejected cleanly
  let bad_tag = @bytes.from_hex("5bc94fbc3221a5db94fae95ae7121a48")
  assert_eq(@bytes.aes128_gcm_decrypt(k4, iv4, aad4, ct4, bad_tag), None)
}
