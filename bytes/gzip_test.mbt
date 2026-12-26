///|
test "gzip: IEEE 802.3 CRC-32 standard vectors" {
  assert_eq(@bytes.crc32(b""), 0x00000000U)
  assert_eq(@bytes.crc32(b"123456789"), 0xCBF43926U)
  assert_eq(@bytes.crc32(b"MoonShark"), 0x8042788BU)
}

///|
test "gzip: RFC 1951 raw DEFLATE stored (BTYPE=00) and fixed Huffman (BTYPE=01) from Node zlib" {
  // Node: zlib.deflateRawSync(Buffer.from('Hello MoonShark RFC 1951 stored block!'), { level: 0 })
  let stored = @bytes.from_hex(
    "012600d9ff48656c6c6f204d6f6f6e536861726b2052464320313935312073746f72656420626c6f636b21",
  )
  assert_eq(
    @bytes.inflate_raw(stored),
    Some(b"Hello MoonShark RFC 1951 stored block!"),
  )

  // Corrupt NLEN in stored block must be rejected
  let bad_nlen = @bytes.from_hex("010400ffff41424344")
  assert_eq(@bytes.inflate_raw(bad_nlen), None)

  // Reserved BTYPE=11 must be rejected
  assert_eq(@bytes.inflate_raw(b"\x07\x00"), None)

  // Node: zlib.deflateRawSync(Buffer.from('aaaaaaabbbbbbbccccccc'), { strategy: Z_FIXED })
  // Exercises BTYPE=01 fixed Huffman + overlapping LZ77 RLE back-references (dist=1, len=6)
  let fixed = @bytes.from_hex("4b4c0483240848860000")
  assert_eq(@bytes.inflate_raw(fixed), Some(b"aaaaaaabbbbbbbccccccc"))
}

///|
test "gzip: RFC 1952 dynamic Huffman JSON payload, empty gzip, all header flags, and concat members" {
  // Real Node zlib.gzipSync JSON payload (571B -> 223B, BTYPE=10 dynamic Huffman)
  let gz_json = @bytes.from_hex(
    "1f8b080000000000000addd0bb6a03311085e17739b5e448bbb6097a82942edc" +
    "85145a69bc11595da2910db6d9770f26d86cd2a44f3bf07f1ce60aa67a0a8e60" +
    "10734efc6eeb87243f12044e5439e40403b5d26aa520506a6ed9e509062ffbfd" +
    "eea98740681419e6f58ae061b440b2f1e67d1e8393218516ec04016eb61d1906" +
    "9e5c3d97461e02c3b911c3e84ea9597c03dd4f40d7d6fea8d7cfdb7bdc3fe236" +
    "b1eee57809e5579d63a9c4bc0436babb03eb07509c2d69949e8725407120ef97" +
    "71b7d9ce6f02950ad9dbace5232f54b33c1c82fc7727cc5f6904421a3b020000",
  )
  let dec_json = @bytes.gunzip(gz_json).unwrap()
  assert_eq(dec_json.length(), 571)
  let txt = @bytes.bytes_to_raw_ascii(dec_json, 0, dec_json.length())
  assert_true(txt.contains("\"service\":\"moonshark-edge\""))
  assert_true(txt.contains("\"protocol\":\"HTTP/3\""))
  assert_true(txt.contains("\"name\":\"pcapng-dsb\""))
  assert_true(txt.contains("moonshark-zero-ffi-moonshark-zero-ffi-"))

  // Empty GZIP member
  let gz_empty = @bytes.from_hex("1f8b080000000000000a03000000000000000000")
  assert_eq(@bytes.gunzip(gz_empty), Some(b""))

  // GZIP with FEXTRA + FNAME + FCOMMENT + FHCRC (verified against Node zlib.gunzipSync)
  let gz_flags = @bytes.from_hex(
    "1f8b081e0000000000ff06004d530200aabb636170747572652e6a736f6e004d" +
    "6f6f6e536861726b2044534220746573740014acf3cdcfcf0bce482cca56708f" +
    "f20c5070f373f475d57673f6f7f575f50bd176738d080972d476f3700e725628" +
    "492d2e512848acccc94f4c510400c4ab0e5538000000",
  )
  assert_eq(
    @bytes.gunzip(gz_flags),
    Some(b"MoonShark GZIP FNAME+FCOMMENT+FEXTRA+FHCRC test payload!"),
  )

  // Flip 1 byte in FHCRC -> must be rejected
  let w_bad_hcrc = @bytes.ByteWriter::new(capacity=gz_flags.length())
  for i = 0; i < gz_flags.length(); i = i + 1 {
    let b = gz_flags[i].to_int()
    w_bad_hcrc.write_u8(if i == 50 { b ^ 0x01 } else { b })
  }
  assert_eq(@bytes.gunzip(w_bad_hcrc.to_bytes()), None)

  // Concatenated 2-member GZIP stream
  let gz_concat = @bytes.from_hex(
    "1f8b080000000000000a0b482c2ad135b4f2cdcfcf0bce482ccab606003672ba" +
    "02110000001f8b080000000000000a0b482c2ad135b28a4a2dca7773f3540400" +
    "ccf237c80f000000",
  )
  assert_eq(@bytes.gunzip(gz_concat), Some(b"Part-1:MoonShark;Part-2:ZeroFFI!"))
}

///|
test "gzip: long-distance (>4096B) LZ77 back-reference & RFC 1950 zlib stream" {
  // Real Node zlib.gzipSync of 4596-byte payload with >4500B back-reference distance
  let gz_long = @bytes.from_hex(
    "1f8b080000000000000a9598b70eacca96869f08096f424ce3bd8704e1bd770d" +
    "9a871ff5dee75e9d092722ab82aaef370b8db6958f9dd0aa29d20908c1088ae1" +
    "0449259a61e88e48db4a62d2916ad05ce2b8b4edfe8f7f628162af8348e571dd" +
    "7499dd9e9795b58a76d552332ea39c5e68fb116414cd73d906f27eebe2699bd0" +
    "8652402670a259348220bcba1e31da9c7511a09fb3c797e215658461a18bc0f2" +
    "8900d62f97e3984cfeeacf09c6056a31658f7f85197c72a032b6d35f5bec6313" +
    "304eef365fd1df338c5a884cbfe397322de7f552b7b4968d2f4fcf62016c5033" +
    "fa40bb27963bb3230b202124c6ba15c43ff802f5145fe5834e81e51b973a08c8" +
    "c18c52c9cdd9ac356278ce9527bb997817ca03cb639453a2185c79c8567462df" +
    "e30a0407bedc9e472390e8bef506cf1e44eaea0b772745feb3bf902ca01d10ff" +
    "9e2a0cf96e215b019b2a58f8882942fb4d187faa76360745452829ab65af0e08" +
    "6e2fd858dfbe38b863df01ce66d11536cda0a5bdb2e612d37523dd8ac23c4eee" +
    "fa5acd3688ee61774486edd200e1af0a5da720432be81b9c0b2f3763ce15ddbc" +
    "fcd31bf3509c17b2769d4381f76cbf37fc7ab931d90d36aad5ea70e556a315e9" +
    "81224ead68e8886391f9c3a1ba16e723f993b0012f693e409e006a08cbf279b3" +
    "e25a9ac035174c19f4fa6a582ed5bdeb33bf4a0681f23926bba515e2608852c6" +
    "1156163e9b5c2f0f3a0a92791819ba2a734ba8c811626daf0800c61b9f749cf8" +
    "aced05ae7ec9eb9a7b0ab8e8f966f6afdcd65b0d444468c1aa1e519d7e763d26" +
    "6f5ffd7306e5c3559ddf7d71f40a1117b03ed389e85255e31db5639608f690be" +
    "4eddc65dea471b03aa87241d06373bccbb50b0a7fca40569a154998887c29b8c" +
    "e4e34adca376e306917aaac91f0510ad476e6f9ce1ddb99d490884f5abf8cab9" +
    "7ca87560d4f0befacd0a286de449cfd0f5daa4895d8bd2e9026d4f7f21f39c7d" +
    "a3022390295c413725d9d71d99e41b4fd431a6fc075018133fc9be0b39ccd415" +
    "9b0215b0f5bc0fd92fb385d55d633fd88b46321c765422a7f60d56fba6e8754c" +
    "a306c8a38cfcee155c6d3ca04cd262eda3fe7ef8b6a821d028dd96b7718c1100" +
    "6a1b182a821716598d95e6773e28b94953095b54f2ab5c35d28a03a21c518e5d" +
    "fd291ddef192b9d0367a4e3dbcb2e83738ce1fa78e6e53f85acc33ada9f44650" +
    "351eb361d4f987b979af7552b24a11592bc9b655cf0f5160831d2efe3c85f094" +
    "1be262c7d5c4519fba7ad7af9835c12987e73295e47f10527303bbba40fbc030" +
    "79c4c8a0178d36bb34ab4f18be928d1196e043cedb4890f903a380ef2aeff9ee" +
    "8f0b2f26cdefe2c33bde084630594df4807f651fdbbca43b94a4d9138eaa1c7d" +
    "87083a2b1abfa10c2de1258f3ee3ebd212a976f688364ccccdfd3e721a0c4888" +
    "8eccede7ca5e412d9fef651cd9490189c40e24127363b4f71a4639370ec51149" +
    "66085b2eef354516ab4a3b4fab603b418d467cd9aad66010a2f3e94523328f1e" +
    "65470ecec4e7d13a15004fc47d3c73f196cccd7d23268a6d878f189ea95d1738" +
    "4d70abca58611749973f442153cd0b233de7856cda92f1b386502431dfff73db" +
    "92281c4429b49e161fc456ab3e808932e49f037faddc4318aa2abf493bcee44f" +
    "5b517d6de0458fcc0160281976eb9e04470e61d58c8c425d636364bb4e05f494" +
    "ba1816bd7e7586ff5279f8a1acc16c86e63e41094914b0a5999bb78e63c2ba4f" +
    "11a369dc4c396f24d59c14e2a248363ffc41665499cc53aa3290757c79576e9b" +
    "97366543a13cc432a14027ae0ee4aa3ce56d62e8c9c27160d27f1c907a303737" +
    "e94dc1d56f4a6171cb18a4f9c8f9edb28fa001b6ad2ed9f6ba820742fde479d1" +
    "a2edec9b5e23736c6336113a8066f879dedfb57aeef6eeb8a456d8bf07e6c76f" +
    "9049cf5fbb346ac6baa1bdce3649bb954ab74fa1af4354c40e8afd6af727a61b" +
    "3ece4b06edd120a8342474bde8cf9e6286fc055cc83e9db2c84dcc0b86636643" +
    "0ebedd45c2ea8c1cbdb6cc96611f879c83e96da8bd63ae91513124b6ea85e01b" +
    "0c647e632b62b1d46dc66b2d817e3ebf68677360ed609ffc88d2929f3ff46c86" +
    "0affac7ab7aec10933aa80924f1165231518cd568571e85b482254fdd2ea4905" +
    "8c844ce281f2b13c5121d515527a5ac01a4555e3f48b9d87d9ed560e3cd73024" +
    "750f89cb367ab75a5eaca06d99e941ad30c0271a2548cf4f0301269d7919b6c8" +
    "555084eaae492e6534a3c1a0869827abad67cb1ac38413104cfb19a2f82a40bb" +
    "ee05aa2a58ae55e6b5f4b197c5e6a3f21d86a754ad071ee85abd171a64d976e3" +
    "0e324a7aa1675b9bab2428bd99236d08acba4687bccd25b91d82adb8bdfa1244" +
    "0b052a8017624f83e3d2944a78e484160a7c234d6460049d82958cda80ab989a" +
    "e63edd931aa63988e72fef70210034c758d055f54e70814ca76ccbe27b372133" +
    "3600b86e2ad886e008095576f511ee4069de221426441c7f4bdf2aeedb218e83" +
    "c5e5606820564cdeb61ee9f6743e8df05b92b7db567677dad15cdfde953489e1" +
    "4a9e0b04e7ca20e7b66826744536e9a32b200aa4d4d6bc637a6224e5ab7813be" +
    "0fd8c0520b31f04f986b85b88aa906626e85405e1c48ee1ec278dda4505b0f55" +
    "ce8e67c57ee038eb79878161939418c08ab046de2c8ae16e043f2f05475daae6" +
    "357b47d542eadad3b9ff32c261b95b90a5046de10a76d985104a50b3bd262be7" +
    "a7358b912093c5ba180730649883c125305e2031a0a3b5fb9f36cf22d360511d" +
    "8d22aeb4b56d8a02dfa17d0fc955f533f1bb72df244068697fadd2c1473157bd" +
    "d7d8ceea3193d940458dfab51cb212dd893022707bbc028adb760784a86af53c" +
    "ad85fa7c316da64beaefb7987d513286af7423ced656cda13f53b57d5c964bbf" +
    "2076d1037525742f276325c36a2ce07621ff4d7924c20dc9445e10065c27fc72" +
    "4e4e6d6d894ca516c1cfd974a74174ef2964d55de591adaf08e0b2f9220838a8" +
    "2ee719d0d8be7f1107a18d0ac2b561376b0f78bbcf97f91b91051c8903394407" +
    "08ae03783814ac5aec4210527b3eec66727c318e064627d9d27ef14f237bd055" +
    "1b88fba511fd943fc056f672a570f02c41f7f489313833daea0b0fba73515624" +
    "5df8e7ec1059654ad3a149bc6434afafd724f4166feec9cf6b477374632e0595" +
    "259c7e7ef1cc710c2d3a2f631533a6bd95436a41081c8ef3d98867fb097a3cda" +
    "0db160f57cb80a3dcf5045b5318566f8c1e36ac77b6e3962c1d51757304a9db0" +
    "e4e5ce895e4a4d3fc19467926fcfc8fea54ec9c5bee538555f62317ffd37a911" +
    "7e8d25c3f1f83eb097c296665f0a0dffa72710460215850de906bd38b516fe5b" +
    "f82c51c61f2777a4f4aa72fc568e2d708a9dbb94b52870afdb829fecd6f15a9b" +
    "1aea41da0abaeff19ed2601ca4c2c2c36c0bfe92154bac71ed17174962568bc8" +
    "fa4f71e06c229bc194ba4416fddb0d919f5f3edea910d54937e8b33b1b0d7963" +
    "d30aa1bc22763184a83e77ab2bd830c22dc4bcbe0f3b8165728471833b62aa9f" +
    "3048d2b6f2e0e2918675abe71405f56299e0768660838ff85a5f15a6abea73c7" +
    "4018bf604bda25a9b512476ecda164f67eb5a74897648f033ed786bf33f7beff" +
    "943a36cf1ce4c21e3bf66dc32a50b26d315d4bda485700bd8286eb904196dae1" +
    "b6565f970fad895ad548a051dc129e8e21b2c1b9dc25ff30aff156c3f7fc8b1b" +
    "2d8d171c7be0bc3a3b98f50400f0bb588d324517753b312a2da77f5713d13f90" +
    "82aa5370b83cff94a8a15f708b1a2241386903b81fac76b894aae117846caefc" +
    "de54b99380dc87b849ee4daee831ab8939ec3fa59939006ebd905377b107e85e" +
    "e885d69e489f97a2298a0d1c28d08f1c8257b8ecccdc96376522ae4e4e2fe888" +
    "de4721f756559b2326978666cb34f4578588b680fe39b8c3beae6b9a862362ae" +
    "2f221545d23ce4f0ad19fc58f876f365a4c7231cba0befdb5ad8a032e8b4b18e" +
    "644742e8931ebd76288dacb7e6bd68a6c8949689c27394db178d5566cbc863bb" +
    "de1ec35c49957d799788d698f0874443f256d609a5413ef9f4b2d66d38cc190e" +
    "9b646ee9e04a875320a2de3f906add44fec2326e089e5f9995400fab614ed6a4" +
    "2157e2bfb17931c7b67cf714540df3a0494bedf9228e96fd387a42e9c6d99f99" +
    "efc18a8f1a88dc9fbec14a19b7502487f9ff8d1dc9dd3f70591cb331bf666822" +
    "6f4840af386b8af7c29fa0f4486fbeb0ab092cafd990c1efabbcca94caeec1f3" +
    "2f8f8c688f9090277997799b337a8b419577c7e604455e738dbbf993f8859e54" +
    "165657b1380be0c7a9782a203a5213e14807d47d91f2ece81f57f38268f81995" +
    "891bcb31c977c67aea96f773fae17df3348775ef35c11c7b0afb77d1b8373182" +
    "b5b6a92ed1712f7d189edf3e9ef149058108031854320f61f38df913f74647fd" +
    "79c9cd1ac81e6e5d984c7b6d5a5f5309e2dc2ef71bcf25c5c81d99143270cec2" +
    "eacfecabe7fef7e91865a2d60dfd679edea8e3c56122b59db7aa562c9bea633c" +
    "200213d74ff4b168315c9ca3621d56b91cafde134b961c27d44730e92a4a6a30" +
    "6ca16949697e9a98e8aa871949658daf9570c71d85057c3c90e20d07dcf2c08a" +
    "dc762340c916b6532b17150dfc52a8fbc8c8b73e6af98c927fcf033eb8d96506" +
    "bc016a3410fc5f0ac42c640fcaf90d6655a6e6976c1318d4832772a210b80073" +
    "0fbcc53f97feb809532b904f5b251bdf70a787b1f6fffc87f3bf5132b1dbf411" +
    "0000",
  )
  let dec_long = @bytes.gunzip(gz_long).unwrap()
  assert_eq(dec_long.length(), 4596)
  assert_eq(
    @bytes.sha256_hex(dec_long),
    "783d2d026e862e3803225e288bcbfa619aecd6c35165a822cc527a3c64c1cc6f",
  )

  // RFC 1950 zlib stream from Node zlib.deflateSync
  let z_comp = @bytes.from_hex(
    "789c0b72735630b4343550a8cac94c52282e294a4dcc5548cb2f52f008090950" +
    "70cecf2b49cd2bd175cd4bce4fc9cc4bb75248494dcb492c495554081a3a1a01" +
    "58d14b35",
  )
  let z_dec = @bytes.inflate_zlib(z_comp).unwrap()
  assert_eq(z_dec.length(), 228)
  assert_true(
    @bytes.bytes_to_raw_ascii(z_dec, 0, z_dec.length()).contains(
      "RFC 1950 zlib stream",
    ),
  )
  // Corrupt Adler-32 trailer rejected
  let z_bad = @bytes.ByteWriter::new(capacity=z_comp.length())
  for i = 0; i < z_comp.length() - 1; i = i + 1 {
    z_bad.write_byte(z_comp[i])
  }
  z_bad.write_u8(z_comp[z_comp.length() - 1].to_int() ^ 0xFF)
  assert_eq(@bytes.inflate_zlib(z_bad.to_bytes()), None)
}

///|
test "gzip: decompression-bomb cap, corrupt CRC/ISIZE/truncation rejection & hostile fuzzer" {
  // Real Node.js 424-byte gzip bomb that expands to 400,000 bytes of 'A'
  let bomb_w = @bytes.ByteWriter::new(capacity=424)
  bomb_w.write_bytes(
    @bytes.from_hex("1f8b080000000000020aedc13101000000c2a06ceb5fca147e4001"),
  )
  bomb_w.write_zeros(386)
  bomb_w.write_bytes(@bytes.from_hex("c0df0070ce8173801a0600"))
  let gz_bomb = bomb_w.to_bytes()
  assert_eq(gz_bomb.length(), 424)

  // Default 262,144 byte safety cap neutralizes the 400KB bomb cleanly!
  assert_eq(@bytes.gunzip(gz_bomb), None)
  // One byte under exact size still rejected
  assert_eq(@bytes.gunzip(gz_bomb, max_output=399999), None)
  // Exact 400,000 byte cap succeeds and verifies CRC32 + ISIZE
  let allowed = @bytes.gunzip(gz_bomb, max_output=400000).unwrap()
  assert_eq(allowed.length(), 400000)
  assert_eq(allowed[0], b'A')
  assert_eq(allowed[399999], b'A')

  // Corrupt CRC-32 and corrupt ISIZE in valid gzip rejected
  let good_gz = @bytes.from_hex(
    "1f8b080000000000000a0b482c2ad135b4f2cdcfcf0bce482ccab606003672ba0211000000",
  )
  assert_eq(@bytes.gunzip(good_gz), Some(b"Part-1:MoonShark;"))
  // Flip CRC byte
  let bad_crc = @bytes.ByteWriter::new(capacity=good_gz.length())
  for i = 0; i < good_gz.length(); i = i + 1 {
    let b = good_gz[i].to_int()
    bad_crc.write_u8(if i == good_gz.length() - 6 { b ^ 0x40 } else { b })
  }
  assert_eq(@bytes.gunzip(bad_crc.to_bytes()), None)
  // Flip ISIZE byte
  let bad_isize = @bytes.ByteWriter::new(capacity=good_gz.length())
  for i = 0; i < good_gz.length(); i = i + 1 {
    let b = good_gz[i].to_int()
    bad_isize.write_u8(if i == good_gz.length() - 4 { b ^ 0x01 } else { b })
  }
  assert_eq(@bytes.gunzip(bad_isize.to_bytes()), None)
  // Truncated gzip rejected
  let trunc = @bytes.ByteWriter::new(capacity=good_gz.length() - 5)
  for i = 0; i < good_gz.length() - 5; i = i + 1 {
    trunc.write_byte(good_gz[i])
  }
  assert_eq(@bytes.gunzip(trunc.to_bytes()), None)
  // Reserved flag bits rejected
  assert_eq(
    @bytes.gunzip(
      b"\x1f\x8b\x08\x20\x00\x00\x00\x00\x00\x00\x03\x00\x00\x00\x00\x00\x00\x00\x00\x00",
    ),
    None,
  )

  // Deterministic 40-iteration hostile fuzzer must never panic
  let mut state : UInt32 = 0xDEADBEEFU
  for i = 0; i < 40; i = i + 1 {
    state = state * 1664525U + 1013904223U
    let n = (state % 96U).reinterpret_as_int()
    let fw = @bytes.ByteWriter::new(capacity=n)
    for k = 0; k < n; k = k + 1 {
      state = state * 1664525U + 1013904223U
      if i >= 20 && k == 0 {
        fw.write_u8(0x1F)
      } else if i >= 20 && k == 1 {
        fw.write_u8(0x8B)
      } else if i >= 20 && k == 2 {
        fw.write_u8(0x08)
      } else if i >= 20 && k == 3 {
        fw.write_u8(0x00)
      } else {
        fw.write_u8(((state >> 16) & 0xFFU).reinterpret_as_int())
      }
    }
    let buf = fw.to_bytes()
    let _ = @bytes.inflate_raw(buf, max_output=4096)
    let _ = @bytes.gunzip(buf, max_output=4096)
  }
}
