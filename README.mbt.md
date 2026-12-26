# 🦈 MoonShark v0.9

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.9.1-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![4 Backends](https://img.shields.io/badge/Targets-Native%20%7C%20Wasm--GC%20%7C%20Wasm%20%7C%20JS-10b981.svg)](https://www.moonbitlang.com/)
[![Pure MoonBit Core](https://img.shields.io/badge/Core%20Library-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

**Pure MoonBit Packet Capture (PCAP / PCAPNG) Dissector, Zero-FFI RFC 9001/9369 QUIC v1/v2 & Full RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Decryptor (`AES-128-GCM`, `AES-256-GCM-SHA384`, `ChaCha20-Poly1305` + Decrypted HTTP/2 `h2` HPACK), RFC 793 Overlap-Aware TCP Reassembler, Dual Wireshark + `tcpdump` BPF Filter Compiler, Local A/B Diff Engine, `tshark`-Compatible CLI, and Zero-Upload IDE Browser Studio — Verified Across All 4 MoonBit Backends (`native`, `wasm-gc`, `wasm`, `js`) and 31 Unmodified Upstream `rusticata` & `tcpdump` Fixtures.**

> **Live Zero-Upload Studio v0.9**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **GitHub Repository**: [https://github.com/xiang-ning-zi/moonshark](https://github.com/xiang-ning-zi/moonshark)
> **20 Packages** · **270/270 Tests** (`native` / `wasm-gc` / `wasm` / `js`) · **32 Real Fixtures (incl. Live OpenSSL 3.x TLS 1.3)** · **93.5% Library Coverage** · **0 Warnings**

---

## Live Studio v0.9 Showcase

| 🔓 RFC 9001 QUIC Decryption + IDE Split-Pane | 🔑 Multi-Cipher TLS 1.3 Keylog Decrypt (HTTP/2 `h2`) + cURL |
| :---: | :---: |
| ![RFC 9001 QUIC Decryption](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/01-quic-decrypt-dissector.png) | ![TLS 1.3 AES-256-GCM HTTP/2 Keylog Decrypt & Copy as cURL](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/02-tls13-keylog-curl.png) |
| **📊 Interactive SVG Sequence, Host Topology & 2k Bench** | **⚖️ Local Two-File A/B Capture Regression Diff** |
| ![Visual Analytics & Topology](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/03-visual-analytics.png) | ![Local A/B Capture Diff](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/04-ab-regression-diff.png) |

---

## Core Technical Capabilities

- **Full Zero-FFI TLS 1.3 Cryptographic Stack (`bytes/`)**: FIPS 197 **AES-128 & AES-256**, NIST SP 800-38D **AES-128-GCM & AES-256-GCM**, RFC 8439 **ChaCha20 + Constant-Time Poly1305 AEAD**, FIPS 180-4 **SHA-256 & SHA-384**, RFC 2104 **HMAC-SHA256/384**, RFC 5869 **HKDF-SHA256/384**, RFC 1321 **MD5**, and **Shannon Entropy** — all verified on official NIST & IETF vectors.
- **RFC 9001 / RFC 9369 QUIC v1 & v2 Initial Decryption (`tls/quic_decrypt.mbt`)**: Removes AES-128-ECB Header Protection, decrypts AES-128-GCM payloads, and recovers hidden HTTP/3 TLS 1.3 `SNI` / `ALPN` / `JA3` / `JA4` — **verified byte-for-byte on official IETF RFC 9001 Appendix A.2**.
- **Multi-Cipher, Multi-Record RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Engine (`tls/keylog.mbt`, `flow/`)**: Supports `0x1301` (`AES-128-GCM-SHA256`), `0x1302` (`AES-256-GCM-SHA384`), and `0x1303` (`ChaCha20-Poly1305-SHA256`), walks coalesced records (`NewSessionTicket` + AppData + Encrypted Fatal Alerts), and feeds decrypted plaintext into HTTP/1.1 OR stateful HTTP/2 (`h2`) HPACK + **`Copy as cURL` / `curl --http2`**.
- **RFC 793 Overlap-Deduplicated TCP Reassembly + Production X.509 v3 (`x509/`, `tls/`, `flow/`)**: Sequence-sorted partial-retransmit deduplication, MTU-split TLS Certificate reassembly, RSA/ECDSA/Ed25519 SPKI, `BasicConstraints` (`is_ca`), GeneralizedTime/UTCTime, and weak-TLS audits (verified on `IGC_A.der`, `v1.der`, `ed25519.der`).
- **Coalesced HTTP/2 + Cross-Packet Stateful RFC 7541 HPACK (`http/`, `flow/`)**: 61-entry Static Table, per-flow FIFO Dynamic Table, and 256-symbol Appendix B Canonical Huffman codec (verified on RFC 7541 §C.4).
- **IPv4 Fragment Reassembly, IPv6 Extension Headers, PCAPNG `if_tsresol` & SPB, VXLAN, DNS (SOA/URI/CAA), Databases & IoT**: Full L2–L7 stack including Redis, PostgreSQL, MySQL, MQTT, and schemaless gRPC/Protobuf.
- **Dual Wireshark + `tcpdump` BPF Filter Compiler (`filter/`)**, **A/B Capture Diff (`diff.mbt`)**, **Top Talkers & RTT Percentiles (`flow/stats.mbt`)**, and **23 Automated Diagnostics**.
- **31 Unmodified Upstream Conformance Fixtures (`conformance/`)**: Verified across `native`, `wasm-gc`, `wasm`, and `js` against `rusticata/pcap-parser`, `rusticata/x509-parser`, `rusticata/tls-parser`, and `the-tcpdump-group/tcpdump`.

---

## Quick Start

```bash
moon add xiang-ning-zi/moonshark

# Decrypt multi-cipher TLS 1.3 (HTTP/1.1 + HTTP/2 h2 + Encrypted Fatal Alert) live from local disk
moon run --target wasm-gc cmd/main -- -r examples/captures/https_tls13_keylog_demo.pcapng --keylog examples/captures/https_tls13_keylog.log -Y "http || http2"

# Decrypt QUIC v1, classic BPF -> NDJSON, A/B Diff & RTT/Top Talkers stats
moon run --target wasm-gc cmd/main -- -r examples/captures/quic_v1_http3_decrypted.pcapng -Y "quic.decrypted == true"
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap

# Full 4-backend verification (269 tests, 93.5% lib coverage, 0 warnings)
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)).
