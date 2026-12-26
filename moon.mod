name = "xiang-ning-zi/moonshark"

version = "0.7.0"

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

description = "Pure MoonBit PCAP/PCAPNG dissector, RFC 9001 AES-128-GCM QUIC v1/v2 Initial decryptor, BPF+Wireshark filter compiler, A/B capture diff & tshark-compatible CLI (-r/-Y/-w/-o/--diff/--stats/--ndjson) verified across 4 backends (native/wasm-gc/wasm/js) and 31 upstream rusticata/tcpdump fixtures."

import {
  "moonbitlang/x@0.5.10",
}
