name = "xiang-ning-zi/moonshark"

version = "0.10.0"

readme = "README.mbt.md"

repository = "https://github.com/xiang-ning-zi/moonshark"

license = "Apache-2.0"

keywords = [
  "pcap",
  "pcapng",
  "wireshark",
  "network",
  "protocol",
  "dissector",
  "quic",
  "http3",
  "qpack",
  "gzip",
  "dsb",
  "aes-gcm",
  "chacha20",
  "tls",
  "keylog",
  "x509",
  "hpack",
  "ja3",
  "ja4",
  "http2",
  "grpc",
  "vxlan",
  "bpf",
  "security",
  "wasm",
]

preferred_target = "wasm-gc"

description = "Pure MoonBit PCAP/PCAPNG (DSB TLSK) dissector, zero-FFI RFC 9001/9369 QUIC 1-RTT + RFC 9114 HTTP/3 QPACK, RFC 8446 TLS 1.3 SSLKEYLOGFILE decryptor (AES-128/256-GCM + ChaCha20-Poly1305), RFC 1951/1952 Gzip/DEFLATE, X.509 forensics, BPF+Wireshark filter compiler, A/B diff & CLI across 4 backends."

import {
  "moonbitlang/x@0.5.10",
}
