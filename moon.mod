name = "xiang-ning-zi/moonshark"

version = "0.6.0"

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
  "vxlan",
  "dhcp",
  "redis",
  "postgres",
  "mysql",
  "mqtt",
  "security",
  "wasm",
]

preferred_target = "wasm-gc"

description = "Pure MoonBit PCAP/PCAPNG dissector, A/B capture diff & tshark-compatible CLI (-r/-Y/-w/-o/--diff/--stats) verified on 31 upstream rusticata/tcpdump fixtures: L2-L7, coalesced TLS + X.509v3 SPKI/CA, stateful RFC 7541 HPACK HTTP/2, VXLAN, IPv4 fragment & HTTP chunked reassembly, 23 threat detectors, 90+ filter DSL & zero-upload Studio."

import {
  "moonbitlang/x@0.5.10",
}
