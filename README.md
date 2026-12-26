# 🦈 MoonShark v0.9

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.9.1-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![4 Backends](https://img.shields.io/badge/Targets-Native%20%7C%20Wasm--GC%20%7C%20Wasm%20%7C%20JS-10b981.svg)](https://www.moonbitlang.com/)
[![Pure MoonBit Core](https://img.shields.io/badge/Core%20Library-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

**Pure MoonBit Packet Capture (PCAP / PCAPNG) Dissector, Zero-FFI RFC 9001/9369 QUIC v1/v2 & Full RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Decryptor (`AES-128-GCM`, `AES-256-GCM-SHA384`, `ChaCha20-Poly1305` + Decrypted HTTP/2 `h2` HPACK), RFC 793 Overlap-Aware TCP Reassembler, Dual Wireshark + `tcpdump` BPF Filter Compiler, Local A/B Diff Engine, `tshark`-Compatible CLI, and Zero-Upload IDE Browser Studio — Verified Across All 4 MoonBit Backends (`native`, `wasm-gc`, `wasm`, `js`) and 31 Unmodified Upstream `rusticata` & `tcpdump` Fixtures.**

> **Live Zero-Upload Studio v0.9**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **Official Package (`mooncakes.io`)**: [https://mooncakes.io/docs/xiang-ning-zi/moonshark](https://mooncakes.io/docs/xiang-ning-zi/moonshark) (`moon add xiang-ning-zi/moonshark`)
> **2-Minute Live Demo & Judge Q&A**: [docs/DEMO_GUIDE.md](docs/DEMO_GUIDE.md) · **Architecture**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) · **Changelog**: [CHANGELOG.md](CHANGELOG.md)
> **20 Packages** · **270/270 Tests** (`native` / `wasm-gc` / `wasm` / `js`) · **32 Real Fixtures (incl. Live OpenSSL 3.x TLS 1.3)** · **93.5% Library Coverage** · **0 Warnings**

---

## Live Studio v0.9 Showcase / 零上传 IDE 工作台实景预览

> **Zero bytes leave your browser** — drop any sensitive `.pcap` / `.pcapng` + `SSLKEYLOGFILE` directly into [MoonShark Studio v0.9](https://xiang-ning-zi.github.io/moonshark/).

| 🔓 Pure-MoonBit RFC 9001 QUIC Decryption + IDE Split-Pane | 🔑 Multi-Cipher TLS 1.3 Keylog Decrypt (HTTP/2 `h2`) + cURL |
| :---: | :---: |
| ![RFC 9001 QUIC v1 Decryption IDE Workbench](docs/screenshots/01-quic-decrypt-dissector.png) | ![Multi-Cipher TLS 1.3 AES-256-GCM HTTP/2 Decryption & Copy as cURL](docs/screenshots/02-tls13-keylog-curl.png) |
| **📊 Interactive SVG Sequence, Host Topology & 2k-pkt Bench** | **⚖️ Local Two-File A/B Packet Capture Regression Diff** |
| ![Visual Analytics, Topology Graph & 2k-pkt Benchmark](docs/screenshots/03-visual-analytics.png) | ![Local Two-File A/B Capture Regression Diff](docs/screenshots/04-ab-regression-diff.png) |

---

## Why MoonShark? / 定位对比与工程护城河

| Capability | **MoonShark v0.9 (Pure MoonBit)** | Desktop Wireshark / `tshark` | Cloud PCAP Analyzers | Python Scapy |
| :--- | :--- | :--- | :--- | :--- |
| **Zero-Upload Browser IDE** | **Yes (`100vh` local ESM, 0 network calls, Dark/Light)** | No (desktop Qt/C install) | No (uploads sensitive captures) | No |
| **Zero Native C / OpenSSL FFI** | **Yes (pure MoonBit AES-128/256-GCM, ChaCha20, SHA-384, DER, HPACK)** | No (`libpcap`, `libgcrypt`, GLib) | Server-side native binaries | Depends on C libs |
| **Single-Codebase Targets** | **4 (`native`, `wasm-gc` 331 KiB, `wasm`, `js`)** | Native C only | Server only | Python runtime |
| **QUIC v1/v2 + Full TLS 1.3 Keylog** | **Built-in RFC 9001/9369 QUIC + ALL 3 TLS 1.3 Suites + HTTP/2 `h2`** | Built-in (`libgcrypt`) | Limited | External plugins |
| **A/B Diff + Copy as cURL + 23 Diagnostics** | **Built-in (CLI + Studio + JSON/NDJSON/MD/CSV/Mermaid)** | Manual scripts / plugins | Paid tiers | DIY scripting |

### Core Technical Moats

1. **100% Complete Zero-FFI RFC 8446 TLS 1.3 & RFC 9001/9369 QUIC Cryptographic Stack (`bytes/`, `tls/`, `flow/`)**:
   - **All 3 RFC 8446 TLS 1.3 Cipher Suites in Pure MoonBit**: `TLS_AES_128_GCM_SHA256` (`0x1301`), `TLS_AES_256_GCM_SHA384` (`0x1302`, FIPS 197 AES-256 + FIPS 180-4 SHA-384 + HKDF-SHA384), and `TLS_CHACHA20_POLY1305_SHA256` (`0x1303`, RFC 8439 ChaCha20 + constant-time 5×26-bit limb Poly1305) — **every primitive verified byte-for-byte against official NIST & IETF test vectors** (FIPS 197 §C.1/C.3, SP 800-38D TC 2/4/16, FIPS 180-4, RFC 4231, RFC 5869, RFC 8439 §2.5.2/2.8.2).
   - **RFC 9001 / RFC 9369 QUIC v1 & v2 Initial Decryption**: Strips AES-128-ECB Header Protection, decrypts & authenticates payloads, and extracts hidden HTTP/3 TLS 1.3 `SNI` / `ALPN` / `JA3` / `JA4` — **verified byte-for-byte on the official 1,200-byte IETF RFC 9001 Appendix A.2 vector** (`DCID=8394c8f03e515708`, `PN=2`, `SNI=example.com`).
   - **Multi-Record Coalesced `SSLKEYLOGFILE` Engine (Verified on Live OpenSSL 3.x)**: Parses Chrome/Firefox/`curl`/OpenSSL 32B & 48B keylogs (`CLIENT/SERVER_HANDSHAKE_TRAFFIC_SECRET` + `TRAFFIC_SECRET_0`), walks coalesced real wire TLS segments (`ServerHello + CCS + EncryptedHandshake` & `CCS + Finished + AppData + Alerts`), **decrypts real TLS 1.3 encrypted X.509 certificate chains (RFC 8446 §4.4.2)** alongside HTTP/1.1 & stateful HTTP/2 (`h2`) HPACK, exposes **`Wire` vs `🔓 Decrypted Plaintext` Hex + ASCII views**, preserves decryption across all 4 exports (`.pcapng`, Markdown, CSV, Mermaid), and generates shell-safe **`Copy as cURL` / `curl --http2`** commands.
2. **Stateful Real-World Protocol & Stream Dissection (20 Decoupled Packages)**:
   - **RFC 793 Overlap-Deduplicated TCP Reassembly + MTU-Split TLS Certificates (`flow/`, `x509/`, `tls/`)**: RFC 1982 sequence sorting with partial-retransmit prefix deduplication; reassembles MTU-split TLS Certificate chains; decodes RSA exact bit length, ECDSA P-256/P-384, Ed25519, `BasicConstraints` (`is_ca`), GeneralizedTime/UTCTime, SAN DNS, and weak-TLS audits (verified on French Gov Root CA `IGC_A.der`, `v1.der`, `ed25519.der`).
   - **Coalesced HTTP/2 + Cross-Packet Stateful RFC 7541 HPACK (`http/`, `flow/`)**: Full 61-entry Static Table, per-flow Dynamic Table, and 256-symbol Appendix B Canonical Huffman tree (Kraft sum $= 2^{30}$, verified on RFC 7541 §C.4).
   - **RFC 791 IPv4 Fragment Reassembly** (Teardrop overlap/hole detection), **IPv6 Extension Header Chains**, **PCAPNG `if_tsresol` (decimal + binary $2^{-n}$) & SPB**, **HTTP/1.1 Chunked Body**, **RFC 7348 VXLAN**, **DNS (A/AAAA/CNAME/MX/TXT/SRV/SOA/URI/CAA)**, **Redis / PostgreSQL / MySQL / MQTT / Schemaless gRPC-Protobuf**.
3. **31 Unmodified Upstream Conformance Fixtures + 270 Adversarial Fuzz Iterations**:
   - Continuously verified in CI across `native`, `wasm-gc`, `wasm`, and `js` against **`rusticata/pcap-parser`**, **`rusticata/x509-parser`**, **`rusticata/tls-parser`**, and **`the-tcpdump-group/tcpdump`** — including real CVE/ASAN/heap-overflow & DNS compression-loop DoS captures.
4. **Dual Wireshark + Classic `tcpdump` BPF Filter Compiler + A/B Regression Diff**:
   - Compiles both Wireshark filters (`quic.decrypted && http2.status >= 500`) and classic BPF (`src net 10.12.0.0/16 and tcp dst port 80`) into a single typed AST; supports **A/B Capture Diff (`--diff` & local two-file Studio Diff)**, **Top Talkers & RTT Percentiles (`--stats`)**, **Streaming Iterator (`for_each_packet`)**, and **6 export formats** (`.pcapng`, JSON, NDJSON, Markdown, CSV, Mermaid).
5. **True 4-Backend Engineering (`native` + `wasm-gc` + `wasm` + `js`)**:
   - All 18 core library packages and `web_api` (`docs/moonshark_engine.js`) depend **exclusively on `moonbitlang/core`** (0 `node:fs` imports), while `cmd/main` uses `moonbitlang/x/fs` for real disk I/O.

---

## Independent Third-Party Conformance Suite / 31 份第三方真实黄金样本

All **31 unmodified upstream fixtures** ([`conformance/third_party/ATTRIBUTION.md`](conformance/third_party/ATTRIBUTION.md)) run on every CI build:

| Upstream Source (License) | Real Fixtures Verified | Verified Assertions |
| :--- | :--- | :--- |
| **`rusticata/pcap-parser`** (Apache-2.0 / MIT) | `test001-{be,le}.pcapng`, `test010-le.pcapng`, `test016-{be,le}.pcapng`, `test017-{be,le}.pcapng`, `ntp.pcap` | Exact **Big-Endian vs Little-Endian PCAPNG parity** across packet counts, bytes, protocols, endpoints, and info; NTP UDP/123 |
| **`rusticata/x509-parser` & `tls-parser`** (Apache-2.0 / MIT) | `IGC_A.der` (French Gov Root CA), `v1.der`, `ed25519.der`, `client_hello_dhe.bin` | Real X.509 v3 **RSA-2048 CA** (`CN=IGC/A`, `is_ca=true`), X.509 v1, **Ed25519-256**, and wire TLS ClientHello JA3/JA4 |
| **`the-tcpdump-group/tcpdump`** (BSD-3-Clause) | `802.1ad_QinQ.pcap`, `ipv4_tcp_http_xml.pcap`, `tcp_rst_data.pcap`, `LINKTYPE_RAW_ipv4.pcap`, `vxlan.pcap`, `dhcp-mud.pcap`, `dhcp-option-108.pcapng`, `dns-badcookie.pcap`, `dns-uri.pcap`, `icmpv6-ns-nonce.pcap`, `icmpv6-RFC2894-RR.pcap`, `bgp-enhanced-route-refresh.pcapng` | Stacked QinQ VLAN, HTTP/1.1 200 OK, TCP RST, Raw IPv4 LinkType 101, **VXLAN VNI + inner IPv4**, DHCP (`MacBookPro`), **DNS SOA & URI**, ICMPv6, BGP |
| **`tcpdump` Hostile / CVE / ASAN Suite** (BSD-3-Clause) | `dns-zlip-1.pcap`, `arp-too-long-tha.pcap`, `ipv6-bad-version.pcap`, `kday1.pcap`, `heapoverflow-tcp_print.pcap`, `ipv4_invalid_hdr_length.pcap`, `ip6_frag_asan.pcap` | **Zero panics, zero infinite loops**, graceful partial dissection, valid RFC 8259 JSON & PCAPNG round-trip |
| **Live OpenSSL 3.x TLS 1.3 Interop** (Apache-2.0) | `openssl_tls13_real.pcapng` + `.keylog` (`TLS_AES_256_GCM_SHA384`) | Decrypts real OpenSSL coalesced `ServerHello+CCS+EncryptedExtensions+RSA-2048 X.509 Cert+Finished`, `CCS+Finished+HTTP POST`, `NewSessionTicket+200 OK+close_notify` with **zero OpenSSL FFI** |

---

## Quick Start / 快速上手

```bash
# 1. Install library from mooncakes.io
moon add xiang-ning-zi/moonshark

# 2. Decrypt multi-cipher TLS 1.3 (AES-128-GCM HTTP/1.1 + AES-256-GCM-SHA384 HTTP/2 h2 + Fatal Alert) from local disk
moon run --target wasm-gc cmd/main -- -r examples/captures/https_tls13_keylog_demo.pcapng --keylog examples/captures/https_tls13_keylog.log -Y "http || http2"

# 3. Decrypt RFC 9001 QUIC v1 capture or slice real third-party captures to fresh .pcapng
moon run --target wasm-gc cmd/main -- -r examples/captures/quic_v1_http3_decrypted.pcapng -Y "quic.decrypted == true"
moon run --target wasm-gc cmd/main -- -r conformance/third_party/rusticata_test001-be.pcapng -Y "dhcp" -w sliced.pcapng --markdown -o report.md

# 4. Classic tcpdump BPF -> NDJSON SIEM stream, A/B Diff & RTT/Top Talkers stats
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap
moon run --target wasm-gc cmd/main -- --sample incident_http_502 --stats

# 5. Native machine-code binary & full 4-backend verification (269/269 tests, 93.5% lib coverage)
moon build --target native --release
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## Measured Footprint, Coverage & Throughput / 实测指标

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release CLI (`cmd/main`, 20 pkgs + full TLS 1.3 crypto + 15 captures)** | **331.2 KiB** (`339,184 bytes`) |
| **Browser ESM Bundle (`docs/moonshark_engine.js`)** | **0 `node:fs` / `require` imports** — 100% zero-upload client-side |
| **Live Browser Studio Benchmark (2,000-pkt single PCAPNG)** | **14,420 – 25,974 pkts/sec** (`77.0 – 138.7 ms` live in headless Chromium, `231.3 KiB`) |
| **5,000-Packet Single-Capture Stress Benchmark** | **Native CI (`ubuntu-latest`)**: `5,000/5,000` pkts (`592.1 KiB`) verified · **JS ESM `--release`**: **20,960 pkts/sec** (`238.6 ms` for `578.2 KiB`) |
| **Automated Test Suite** | **270 / 270 tests passing** identically across `native`, `wasm-gc`, `wasm`, `js`, and `--release` (incl. **31 upstream `rusticata`/`tcpdump` fixtures + live OpenSSL 3.x TLS 1.3 interop**, official NIST/IETF crypto vectors, and **270 fuzz iterations**) |
| **Code Coverage (`moon coverage analyze`)** | **93.5% library coverage** (`8,301 / 8,875`; `bytes/sha384` 100%, `bytes/aes_gcm` 96.1%, `bytes/chacha20_poly1305` 96.0%, `pcapng` 95.9%) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** (`moon check --deny-warn` & `--target native`) |

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)). Third-party fixture attributions are documented in [conformance/third_party/ATTRIBUTION.md](conformance/third_party/ATTRIBUTION.md).
