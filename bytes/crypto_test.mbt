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

///|
test "FIPS 180-4 SHA-384, RFC 4231 HMAC-SHA384 & HKDF-SHA384 official test vectors" {
  assert_eq(
    @bytes.sha384_hex(b""),
    "38b060a751ac96384cd9327eb1b1e36a21fdb71114be07434c0cc7bf63f6e1da274edebfe76f65fbd51ad2f14898b95b",
  )
  assert_eq(
    @bytes.sha384_hex(b"abc"),
    "cb00753f45a35e8bb5a03d699ac65007272c32ab0eded1631a8b605a43ff5bed8086072ba1e7cc2358baeca134c825a7",
  )
  // Multi-block (>112 byte) FIPS 180-4 SHA-384 vector
  assert_eq(
    @bytes.sha384_hex(
      b"abcdefghbcdefghicdefghijdefghijkefghijklfghijklmghijklmnhijklmnoijklmnopjklmnopqklmnopqrlmnopqrsmnopqrstnopqrstu",
    ),
    "09330c33f71147e83d192fc782cd1b4753111b173b3b05d22fa08086e3b0f712fcc7c71a557e2db966c3e9fa91746039",
  )
  // RFC 4231 Test Case 2 HMAC-SHA384
  assert_eq(
    @bytes.to_hex(@bytes.hmac_sha384(b"Jefe", b"what do ya want for nothing?")),
    "af45d2e376484031617f78d2b58a6b1b9c7ef464f5a01b47e42ec3736322445e8e2240ca5e69e2c78b3239ecfab21649",
  )
  // Long key (>128B block size) HMAC-SHA384 + HKDF-SHA384 + HKDF-Expand-Label-SHA384
  let long_key = Bytes::make(131, b'\xaa')
  assert_eq(
    @bytes.to_hex(
      @bytes.hmac_sha384(
        long_key, b"Test Using Larger Than Block-Size Key - Hash Key First",
      ),
    ),
    "4ece084485813e9088d2c63a041bc5b44f9ef1012a2b588f3cd11f05033ac4c60c2ef6ab4030fe8296248df163f44952",
  )
  let prk384 = @bytes.hkdf_extract_sha384(b"", b"ikm-material")
  assert_eq(prk384.length(), 48)
  let k32 = @bytes.hkdf_expand_label_sha384(prk384, "key", b"", 32)
  let iv12 = @bytes.hkdf_expand_label_sha384(prk384, "iv", b"", 12)
  assert_eq(k32.length(), 32)
  assert_eq(iv12.length(), 12)
}

///|
test "FIPS 197 AES-256 & NIST SP 800-38D AES-256-GCM official test vectors" {
  // FIPS 197 Appendix C.3 AES-256
  let k256 = @bytes.from_hex(
    "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
  )
  let p0 = @bytes.from_hex("00112233445566778899aabbccddeeff")
  assert_eq(
    @bytes.to_hex(@bytes.aes256_encrypt_block(k256, p0)),
    "8ea2b7ca516745bfeafc49904b496089",
  )

  // NIST SP 800-38D Test Case 16 (32B key, 12B IV, 60B PT, 20B AAD)
  let k16 = @bytes.from_hex(
    "feffe9928665731c6d6a8f9467308308feffe9928665731c6d6a8f9467308308",
  )
  let iv16 = @bytes.from_hex("cafebabefacedbaddecaf888")
  let aad16 = @bytes.from_hex("feedfacedeadbeeffeedfacedeadbeefabaddad2")
  let pt16 = @bytes.from_hex(
    "d9313225f88406e5a55909c5aff5269a86a7a9531534f7da2e4c303d8a318a721c3c0c95956809532fcf0e2449a6b525b16aedf5aa0de657ba637b39",
  )
  let (ct16, tag16) = @bytes.aes256_gcm_encrypt(k16, iv16, aad16, pt16)
  assert_eq(
    @bytes.to_hex(ct16),
    "522dc1f099567d07f47f37a32a84427d643a8cdcbfe5c0c97598a2bd2555d1aa8cb08e48590dbb3da7b08b1056828838c5f61e6393ba7a0abcc9f662",
  )
  assert_eq(@bytes.to_hex(tag16), "76fc6ece0f4e1768cddf8853bb2d551b")
  assert_eq(
    @bytes.aes256_gcm_decrypt(k16, iv16, aad16, ct16, tag16),
    Some(pt16),
  )
  // Wrong key length & tampered tag rejected
  assert_eq(
    @bytes.aes256_gcm_decrypt(b"\x00\x01", iv16, aad16, ct16, tag16),
    None,
  )
  let bad_t16 = @bytes.from_hex("76fc6ece0f4e1768cddf8853bb2d551c")
  assert_eq(@bytes.aes256_gcm_decrypt(k16, iv16, aad16, ct16, bad_t16), None)
}

///|
test "IETF RFC 8439 ChaCha20, Poly1305 & AEAD_CHACHA20_POLY1305 official test vectors" {
  // RFC 8439 §2.5.2 Poly1305 MAC vector
  let pk = @bytes.from_hex(
    "85d6be7857556d337f4452fe42d506a80103808afb0db2fd4abff6af4149f51b",
  )
  let pmsg = b"Cryptographic Forum Research Group"
  assert_eq(
    @bytes.to_hex(@bytes.poly1305_mac(pk, pmsg)),
    "a8061dc1305136c6c22b8baf0c0127a9",
  )

  // RFC 8439 §2.8.2 AEAD_CHACHA20_POLY1305 vector
  let key = @bytes.from_hex(
    "808182838485868788898a8b8c8d8e8f909192939495969798999a9b9c9d9e9f",
  )
  let nonce = @bytes.from_hex("070000004041424344454647")
  let aad = @bytes.from_hex("50515253c0c1c2c3c4c5c6c7")
  let pt = b"Ladies and Gentlemen of the class of '99: If I could offer you only one tip for the future, sunscreen would be it."
  let (ct, tag) = @bytes.chacha20_poly1305_encrypt(key, nonce, aad, pt)
  assert_eq(
    @bytes.to_hex(ct),
    "d31a8d34648e60db7b86afbc53ef7ec2a4aded51296e08fea9e2b5a736ee62d63dbea45e8ca9671282fafb69da92728b1a71de0a9e060b2905d6a5b67ecd3b3692ddbd7f2d778b8c9803aee328091b58fab324e4fad675945585808b4831d7bc3ff4def08e4b7a9de576d26586cec64b6116",
  )
  assert_eq(@bytes.to_hex(tag), "1ae10b594f09e26a7e902ecbd0600691")
  assert_eq(
    @bytes.chacha20_poly1305_decrypt(key, nonce, aad, ct, tag),
    Some(pt),
  )
  // Tampered tag & wrong length rejected
  let bad_tag = @bytes.from_hex("1ae10b594f09e26a7e902ecbd0600690")
  assert_eq(
    @bytes.chacha20_poly1305_decrypt(key, nonce, aad, ct, bad_tag),
    None,
  )
  assert_eq(
    @bytes.chacha20_poly1305_decrypt(b"\x01", nonce, aad, ct, tag),
    None,
  )
}
