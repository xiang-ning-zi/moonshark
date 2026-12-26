# 🦈 MoonShark v0.7

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.7.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![4 Backends](https://img.shields.io/badge/Targets-Native%20%7C%20Wasm--GC%20%7C%20Wasm%20%7C%20JS-10b981.svg)](https://www.moonbitlang.com/)
[![Pure MoonBit Core](https://img.shields.io/badge/Core%20Library-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

**Pure MoonBit Packet Capture (PCAP / PCAPNG) Dissector, RFC 9001 AES-128-GCM QUIC v1/v2 Initial Decryptor, Dual Wireshark + `tcpdump` BPF Filter Compiler, A/B Capture Regression Diff Engine, `tshark`-Compatible Disk-I/O CLI, and Zero-Upload Browser Studio — Compiled Across All 4 MoonBit Backends (`native`, `wasm-gc`, `wasm`, `js`) and Verified Against 31 Unmodified Upstream `rusticata` & `tcpdump` Conformance Fixtures.**

> **Live Zero-Upload Studio v0.7**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **GitHub Repository**: [https://github.com/xiang-ning-zi/moonshark](https://github.com/xiang-ning-zi/moonshark)
> **MoonBit Hackathon 2026–2027** | **20 Packages** | **251/251 Tests** (`native` / `wasm-gc` / `wasm` / `js`) | **31 Upstream Fixtures** | **92.4% Library Coverage** | **34,452 pkts/sec** | **0 Warnings**

---

## Live Studio v0.7 Showcase

| 🔓 Pure-MoonBit RFC 9001 QUIC v1 Decryption + Hex Sync | 📊 Interactive SVG Sequence, Host Topology & Top Talkers |
| :---: | :---: |
| ![RFC 9001 QUIC v1 Decryption](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/01-quic-decrypt-dissector.png) | ![Visual Analytics & Topology](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/02-visual-analytics.png) |
| **🔀 Red/Blue Follow TCP Stream (Redis / PostgreSQL)** | **⚖️ A/B Packet Capture Regression Diff Engine** |
| ![Follow TCP Stream](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/03-follow-tcp-stream.png) | ![A/B Capture Diff](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/04-ab-regression-diff.png) |

---

## Core Technical Capabilities

- **Zero-FFI Pure-MoonBit Cryptography (`bytes/`)**: FIPS 197 **AES-128**, NIST SP 800-38D **AES-128-GCM**, RFC 2104 **HMAC-SHA256**, RFC 5869 **HKDF-SHA256**, FIPS 180-4 **SHA-256**, RFC 1321 **MD5**, and **Shannon Entropy**.
- **RFC 9001 QUIC v1/v2 Initial Decryption (`tls/quic_decrypt.mbt`)**: Removes AES-128-ECB Header Protection, decrypts & authenticates payloads with AES-128-GCM, and extracts hidden HTTP/3 TLS 1.3 `ClientHello` SNI/ALPN/JA3/JA4 — **verified byte-for-byte on official IETF RFC 9001 Appendix A.2**.
- **Coalesced TLS + Production X.509 v3 (`x509/`, `tls/`)**: Parses multi-record TLS segments, RSA/ECDSA/Ed25519 SPKI key bits, `BasicConstraints` (`is_ca`), SAN DNS, self-signed/expired/weak-TLS audits (verified on real `IGC_A.der`, `v1.der`, `ed25519.der`).
- **Coalesced HTTP/2 + Cross-Packet Stateful RFC 7541 HPACK (`http/`, `flow/`)**: Full 61-entry Static Table, per-flow FIFO Dynamic Table, and 256-symbol Appendix B Canonical Huffman codec (verified on RFC 7541 §C.4).
- **IPv4 Fragment & HTTP/1.1 Chunked Reassembly, VXLAN, DNS (SOA/URI/CAA), Databases & IoT**: Full L2–L7 stack including Redis, PostgreSQL, MySQL, MQTT, and schemaless gRPC/Protobuf.
- **Dual Wireshark + `tcpdump` BPF Filter Compiler (`filter/`)**, **A/B Capture Diff (`diff.mbt`)**, **Top Talkers & RTT Percentiles (`flow/stats.mbt`)**, and **23 Automated Threat & PKI Diagnostics**.
- **31 Unmodified Upstream Conformance Fixtures (`conformance/`)**: Verified across `native`, `wasm-gc`, `wasm`, and `js` against `rusticata/pcap-parser`, `rusticata/x509-parser`, `rusticata/tls-parser`, and `the-tcpdump-group/tcpdump`.

---

## Quick Start

```bash
moon add xiang-ning-zi/moonshark

# Real disk-I/O CLI (-r read, -Y Wireshark/BPF filter, -w slice PCAPNG, --diff, --stats, --ndjson)
moon run --target wasm-gc cmd/main -- -r examples/captures/quic_v1_http3_decrypted.pcapng -Y "quic.decrypted == true"
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap
moon run --target wasm-gc cmd/main -- --sample incident_http_502 --stats

# Full 4-backend verification (251 tests incl. 31 real upstream fixtures)
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)).
