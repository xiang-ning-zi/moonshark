name = "xiang-ning-zi/moonshark"

version = "0.5.0"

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
  "tls",
  "x509",
  "hpack",
  "ja3",
  "ja4",
  "http2",
  "grpc",
  "protobuf",
  "dhcp",
  "redis",
  "postgres",
  "mysql",
  "mqtt",
  "security",
  "wasm",
]

preferred_target = "wasm-gc"

description = "Pure MoonBit PCAP/PCAPNG dissector & tshark-compatible CLI (-r/-Y/-w/-o) verified on 18 real rusticata/tcpdump captures: L2-L7, ASN.1/X.509v3 cert chains, RFC 7541 HPACK Huffman HTTP/2, IPv4 fragment & HTTP chunked reassembly, Redis/Postgres/MySQL/MQTT/gRPC, TLS JA3/JA4, 22 threat detectors, 85+ filter DSL, and zero-upload Studio."

import {
  "moonbitlang/x@0.5.10",
}
