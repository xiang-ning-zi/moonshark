name = "xiang-ning-zi/moonshark"

version = "0.4.0"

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
  "ssh",
  "security",
  "wasm",
]

preferred_target = "wasm-gc"

description = "Pure MoonBit zero-FFI PCAP/PCAPNG dissector (L2-L7, Redis, PostgreSQL, MySQL, MQTT, gRPC/Protobuf, SSH, DHCP, HTTP/2, TLS JA3/JA4 & Alerts, QUIC), Follow-TCP stream reassembler, 20 threat-intel diagnostics with health grading, 70+ field CIDR/set filter DSL, filtered PCAPNG/Markdown/CSV/Mermaid exporters, CLI, and zero-upload Studio."

import {
  "moonbitlang/x@0.5.10",
}
