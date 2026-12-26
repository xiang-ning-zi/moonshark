# 🦈 MoonShark v0.10

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.10.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![4 Backends](https://img.shields.io/badge/Targets-Native%20%7C%20Wasm--GC%20%7C%20Wasm%20%7C%20JS-10b981.svg)](https://www.moonbitlang.com/)
[![Pure MoonBit Core](https://img.shields.io/badge/Core%20Library-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

**Pure MoonBit Packet Capture (PCAP / PCAPNG with IETF `TLSK` DSB) Dissector, Zero-FFI RFC 9001/9369 QUIC Handshake & 1-RTT + RFC 9114 HTTP/3 QPACK & Full RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Decryptor (`AES-128-GCM`, `AES-256-GCM-SHA384`, `ChaCha20-Poly1305` + Decrypted HTTP/2 `h2` & HTTP/3 `h3`), Zero-FFI RFC 1951/1952 Gzip/DEFLATE Auto-Decompressor, Deep X.509 Forensics, Typo-Aware Wireshark + `tcpdump` BPF Filter Compiler, Local A/B Diff Engine, `tshark`-Compatible CLI, and Zero-Upload IDE Browser Studio — Verified Across All 4 MoonBit Backends (`native`, `wasm-gc`, `wasm`, `js`) and 33 Real Fixtures.**

> **Live Zero-Upload Studio v0.10**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **GitHub Repository**: [https://github.com/xiang-ning-zi/moonshark](https://github.com/xiang-ning-zi/moonshark)
> **20 Packages** · **295/295 Tests** (`wasm-gc` / `wasm` / `js` / `--release` + `native` check) · **33 Real Fixtures (incl. Live OpenSSL 3.x AES-256-GCM & ChaCha20-Poly1305)** · **91.2% Library Coverage** · **0 Warnings**

---

## Live Studio v0.10 Showcase

| 🔓 PCAPNG DSB Auto-Decrypt + QUIC 1-RTT HTTP/3 QPACK + `curl --http3` | 🔑 TLS 1.3 Gzip Auto-Decompress + Smart JSON Pretty-Viewer & Hex |
| :---: | :---: |
| ![PCAPNG DSB Auto-Decrypt QUIC 1-RTT HTTP/3 QPACK & curl --http3](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/01-quic-decrypt-dissector.png) | ![TLS 1.3 Gzip Auto-Decompress & Smart JSON Pretty-Viewer](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/02-tls13-keylog-curl.png) |
| **📊 Interactive SVG Sequence, Host Topology & 2k Bench** | **⚖️ Local Two-File A/B Capture Regression Diff** |
| ![Visual Analytics & Topology](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/03-visual-analytics.png) | ![Local A/B Capture Diff](https://raw.githubusercontent.com/xiang-ning-zi/moonshark/main/docs/screenshots/04-ab-regression-diff.png) |

---

## Core Technical Capabilities

- **Full Zero-FFI TLS 1.3 & QUIC Cryptographic Stack (`bytes/`)**: FIPS 197 **AES-128 & AES-256**, NIST SP 800-38D **AES-128-GCM & AES-256-GCM**, RFC 8439 **ChaCha20 + Constant-Time Poly1305 AEAD**, FIPS 180-4 **SHA-256 & SHA-384**, RFC 2104 **HMAC-SHA256/384**, RFC 5869 **HKDF-SHA256/384**, RFC 1321 **MD5**, **Shannon Entropy**, and **RFC 1951/1952 DEFLATE/GZIP + CRC-32** — all verified on official NIST, IETF, and Node zlib vectors.
- **Full RFC 9001/9369 QUIC Initial, Handshake & 1-RTT Decryption + RFC 9114 HTTP/3 & RFC 9204 QPACK (`tls/`, `http/`, `flow/`)**: Decrypts QUIC v1/v2 across AES-128-GCM, AES-256-GCM, and ChaCha20-Poly1305 (**verified byte-for-byte on official IETF RFC 9001 §A.2 & §A.5**), parses RFC 9000 frames (`CRYPTO`, `STREAM`, `CONNECTION_CLOSE`, `ACK`), decodes HTTP/3 + all 99 QPACK Static Table entries, and generates **`Copy as cURL --http3`**.
- **IETF PCAPNG Decryption Secrets Block (`0x0000000A`, `TLSK`) & Live OpenSSL 3.x Interop (`pcapng/`, `tls/`, `flow/`)**: Auto-decrypts single self-contained DSB `.pcapng` files with ZERO extra keylog steps, exports Wireshark-compatible DSB captures (`--embed-secrets`), and decrypts live OpenSSL 3.x `TLS_AES_256_GCM_SHA384` AND `TLS_CHACHA20_POLY1305_SHA256` wire captures end-to-end.
- **Zero-FFI HTTP/HTTPS/HTTP3 Gzip & Deflate Auto-Decompression (`bytes/gzip.mbt`, `http/http.mbt`, `flow/`)**: Automatically inflates compressed JSON/text bodies (with 256 KiB bomb cap) into Protocol Tree, Follow TCP Stream, and `decrypted_hex`.
- **Deep X.509 Forensics (`x509/`, `flow/`)**: Decodes outer/TBS signature algorithms (Detector #24 for broken **SHA-1 / MD5** certs), `KeyUsage`, `ExtendedKeyUsage`, RSA/ECDSA/Ed25519 SPKI, `BasicConstraints`, SAN DNS, and MTU-split TLS Certificate reassembly.
- **Typo-Aware Dual Wireshark + `tcpdump` BPF Compiler (`filter/`)**, **A/B Capture Diff (`diff.mbt`)**, **Top Talkers & RTT Percentiles (`flow/stats.mbt`)**, and **25 Automated Diagnostics**.
- **33 Real Conformance Fixtures (`conformance/`)**: 31 unmodified upstream `rusticata` & `tcpdump` captures + 2 live OpenSSL 3.x TLS 1.3 captures verified across backends.

---

## Quick Start

```bash
moon add xiang-ning-zi/moonshark

# Auto-decrypt self-contained PCAPNG DSB (QUIC 1-RTT HTTP/3 + Gzip HTTPS 503 + SHA-1 X.509) with ZERO --keylog!
moon run --target wasm-gc cmd/main -- -r examples/captures/quic_http3_dsb_gzip_demo.pcapng

# Export a self-decrypting Wireshark-compatible .pcapng (--embed-secrets)
moon run --target wasm-gc cmd/main -- -r examples/captures/https_tls13_keylog_demo.pcapng --keylog examples/captures/https_tls13_keylog.log -w self_decrypting.pcapng --embed-secrets

# Classic BPF -> NDJSON, A/B Diff & full verification (295/295 tests, 91.2% lib coverage)
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)).
