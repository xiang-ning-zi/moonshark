name = "xiang-ning-zi/moonshark"

version = "0.9.0"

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

description = "Pure MoonBit PCAP/PCAPNG dissector, zero-FFI RFC 9001/9369 QUIC v1/v2 & full RFC 8446 TLS 1.3 SSLKEYLOGFILE decryptor (AES-128/256-GCM-SHA384 + ChaCha20-Poly1305 + HTTP/2 h2), RFC 793 TCP reassembly, Copy-as-cURL, BPF+Wireshark filter compiler, A/B diff & tshark-compatible CLI across 4 backends."

import {
  "moonbitlang/x@0.5.10",
}
