name = "xiang-ning-zi/moonshark"

version = "0.8.0"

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

description = "Pure MoonBit PCAP/PCAPNG dissector, RFC 9001/9369 QUIC v1/v2 & RFC 8446 TLS 1.3 SSLKEYLOGFILE decryptor (zero-FFI AES-128-GCM), MTU-split TLS reassembly, Copy-as-cURL, BPF+Wireshark filter compiler, A/B capture diff & tshark-compatible CLI verified across 4 backends and 31 upstream fixtures."

import {
  "moonbitlang/x@0.5.10",
}
