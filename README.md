# 🦈 MoonShark v0.7

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.7.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![4 Backends](https://img.shields.io/badge/Targets-Native%20%7C%20Wasm--GC%20%7C%20Wasm%20%7C%20JS-10b981.svg)](https://www.moonbitlang.com/)
[![Pure MoonBit Core](https://img.shields.io/badge/Core%20Library-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

**Pure MoonBit Packet Capture (PCAP / PCAPNG) Dissector, RFC 9001 AES-128-GCM QUIC v1/v2 Initial Decryptor, Dual Wireshark + `tcpdump` BPF Filter Compiler, A/B Capture Regression Diff Engine, `tshark`-Compatible Disk-I/O CLI, and Zero-Upload Browser Studio — Compiled Across All 4 MoonBit Backends (`native`, `wasm-gc`, `wasm`, `js`) and Verified Against 31 Unmodified Upstream `rusticata` & `tcpdump` Conformance Fixtures.**

> **Live Zero-Upload Studio v0.7**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **Official Package (`mooncakes.io`)**: [https://mooncakes.io/docs/xiang-ning-zi/moonshark](https://mooncakes.io/docs/xiang-ning-zi/moonshark) (`moon add xiang-ning-zi/moonshark`)
> **2-Minute Live Demo & Judge Q&A**: [docs/DEMO_GUIDE.md](docs/DEMO_GUIDE.md) | **Architecture Spec**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | **Changelog**: [CHANGELOG.md](CHANGELOG.md)
> **MoonBit Hackathon 2026–2027** | **20 Packages** | **251/251 Tests** (`native` / `wasm-gc` / `wasm` / `js`) | **31 Upstream Fixtures** | **92.4% Library Coverage** | **34,452 pkts/sec** | **0 Warnings**

---

## Live Studio v0.7 Showcase / 零上传浏览器实景预览

> **Zero bytes leave your browser** — drag-and-drop any sensitive production `.pcap` / `.pcapng` directly into [MoonShark Studio v0.7](https://xiang-ning-zi.github.io/moonshark/).

| 🔓 Pure-MoonBit RFC 9001 QUIC v1 Decryption + Hex Sync | 📊 Interactive SVG Sequence, Host Topology & Top Talkers |
| :---: | :---: |
| ![RFC 9001 QUIC v1 Decryption & Protocol Tree](docs/screenshots/01-quic-decrypt-dissector.png) | ![Visual Analytics, Topology Graph & 2k-pkt Benchmark](docs/screenshots/02-visual-analytics.png) |
| **🔀 Wireshark-Style Red/Blue Follow TCP Stream (Redis/PG)** | **⚖️ A/B Packet Capture Regression Diff Engine** |
| ![Red/Blue Follow TCP Stream](docs/screenshots/03-follow-tcp-stream.png) | ![A/B Capture Regression Diff](docs/screenshots/04-ab-regression-diff.png) |

---

## Why MoonShark? Core Technical Moats / 项目背景与硬核护城河

Production `.pcap` / `.pcapng` captures contain **cleartext Bearer tokens, SQL queries, Redis `AUTH` keys, MQTT passwords, X.509 certificates, and encrypted HTTP/3 QUIC handshakes**—making cloud-upload analyzers a security non-starter, while desktop Wireshark depends on heavy native C libraries (`libpcap`, `libgcrypt`, GLib). Meanwhile, `mooncakes.io` previously had **zero native packet dissection, X.509 DER, HPACK, or AES-GCM/QUIC tooling**.

**MoonShark v0.7** delivers 5 deep systems capabilities from one unified MoonBit codebase:

1. **Zero-FFI Pure-MoonBit Cryptography & RFC 9001 QUIC v1/v2 Initial Decryption**:
   - Implements **FIPS 197 AES-128**, **NIST SP 800-38D AES-128-GCM** ($GF(2^{128})$ GHASH + constant-time tag verification), **RFC 2104 HMAC-SHA256**, **RFC 5869 HKDF-SHA256**, **FIPS 180-4 SHA-256**, **RFC 1321 MD5**, and **Shannon Entropy** with **zero C/OpenSSL/WebCrypto FFI**.
   - Automatically derives RFC 9001 Initial keys, strips AES-128-ECB Header Protection, decrypts & authenticates encrypted HTTP/3 QUIC Initial packets, and dissects the hidden inner TLS 1.3 `CRYPTO` `ClientHello` (extracting **SNI**, **ALPN `h3`**, **JA3**, and **FoxIO JA4**).
   - **Verified byte-for-byte against the official 1,200-byte IETF RFC 9001 Appendix A.2 Client Initial test vector** (`DCID=8394c8f03e515708`, `PN=2`, recovering `SNI=example.com` and `ALPN=alpn`).
2. **Real-World Deep Protocol & Stateful Stream Dissection (20 Decoupled Packages)**:
   - **Coalesced Multi-Record TLS + Production X.509 v3 (`x509/`, `tls/`)**: Extracts RSA exact modulus bit length, ECDSA curves, Ed25519, `BasicConstraints` (`is_ca`), SAN DNS names, self-signed/expired/weak-cipher audits — verified on real French Gov Root CA `IGC_A.der`, `v1.der`, and `ed25519.der`.
   - **Coalesced Multi-Frame HTTP/2 + Cross-Packet Stateful RFC 7541 HPACK (`http/`, `flow/`)**: Full 61-entry Static Table, per-flow FIFO Dynamic Table, and 256-symbol + EOS Appendix B Canonical Huffman tree (Kraft sum $= 2^{30}$, verified on official RFC 7541 §C.4 multi-packet flows).
   - **RFC 791 IPv4 Fragment Reassembly** (with Teardrop overlap & hole detection), **RFC 9112 HTTP/1.1 Chunked Body Reassembly**, **RFC 7348 VXLAN**, **DNS (A/AAAA/CNAME/NS/PTR/MX/TXT/SRV/SOA/URI/CAA)**, **Redis / PostgreSQL / MySQL / MQTT / Schemaless gRPC-Protobuf**.
3. **31 Independent Upstream Conformance Fixtures + 270 Adversarial Fuzz Iterations**:
   - Continuously verified in CI against **31 unmodified third-party files** from **`rusticata/pcap-parser`**, **`rusticata/x509-parser`**, **`rusticata/tls-parser`** (Apache-2.0/MIT), and **`the-tcpdump-group/tcpdump`** (BSD-3-Clause) — including real CVE / ASAN / heap-overflow / DNS pointer-loop DoS security captures.
4. **Dual Wireshark + Classic `tcpdump` BPF Filter Compiler + A/B Capture Diff + Statistical Analytics**:
   - Type either Wireshark filters (`quic.decrypted && tls.sni contains "moonbit"`) OR classic `tcpdump` BPF syntax (`src net 10.12.0.0/16 and tcp dst port 80`) — both compile cleanly to MoonShark's typed AST.
   - Built-in **A/B Capture Regression Diff (`--diff`)**, **Top Talkers & RTT Percentiles (`--stats`)**, **Streaming Iterator (`for_each_packet`)**, and **5 Export Formats** (Filtered PCAPNG `-w`, JSON, NDJSON `--ndjson`, Markdown, CSV, Mermaid).
5. **True 4-Backend Compilation (`native` + `wasm-gc` + `wasm` + `js`)**:
   - All 18 core library packages and browser ESM (`docs/moonshark_engine.js`) depend **exclusively on `moonbitlang/core`** (zero `node:fs` imports), while `cmd/main` uses official `moonbitlang/x/fs` for real disk I/O across native machine code, Wasm-GC, Wasm, and Node/JS.

---

## Independent Third-Party Conformance Verification / 31 份第三方真实样本黄金测试

All **31 unmodified upstream fixtures** under [`conformance/third_party/`](conformance/third_party/ATTRIBUTION.md) run on every CI build across **`native`, `wasm-gc`, `wasm`, and `js`**:

| Upstream Source (License) | Real Fixtures Verified | Verified Assertions |
| :--- | :--- | :--- |
| **`rusticata/pcap-parser`** (Apache-2.0 / MIT) | `test001-{be,le}.pcapng`, `test010-le.pcapng`, `test016-{be,le}.pcapng`, `test017-{be,le}.pcapng`, `ntp.pcap` | Exact **Big-Endian vs Little-Endian PCAPNG parity** across packet counts, bytes, protocols, endpoints, and info; NTP UDP/123 |
| **`rusticata/x509-parser` & `tls-parser`** (Apache-2.0 / MIT) | `IGC_A.der` (French Gov Root CA), `v1.der`, `ed25519.der`, `client_hello_dhe.bin` | Real X.509 v3 **RSA-2048 CA** (`CN=IGC/A`, `is_ca=true`), X.509 v1, **Ed25519-256** cert, and real wire TLS ClientHello JA3/JA4 |
| **`the-tcpdump-group/tcpdump`** (BSD-3-Clause) | `802.1ad_QinQ.pcap`, `ipv4_tcp_http_xml.pcap`, `tcp_rst_data.pcap`, `LINKTYPE_RAW_ipv4.pcap`, `vxlan.pcap`, `dhcp-mud.pcap`, `dhcp-option-108.pcapng`, `dns-badcookie.pcap`, `dns-uri.pcap`, `icmpv6-ns-nonce.pcap`, `icmpv6-RFC2894-RR.pcap`, `bgp-enhanced-route-refresh.pcapng` | Stacked QinQ VLAN, HTTP/1.1 200 OK, TCP RST, Raw IPv4 LinkType 101, **VXLAN VNI + inner IPv4**, DHCP hostnames (`MacBookPro`), **DNS SOA (`serial=`) & URI**, ICMPv6, BGP |
| **`tcpdump` Hostile / CVE / ASAN Suite** (BSD-3-Clause) | `dns-zlip-1.pcap`, `arp-too-long-tha.pcap`, `ipv6-bad-version.pcap`, `kday1.pcap`, `heapoverflow-tcp_print.pcap`, `ipv4_invalid_hdr_length.pcap`, `ip6_frag_asan.pcap` | **Zero panics, zero infinite loops**, bounded graceful partial dissection, valid RFC 8259 JSON & PCAPNG round-trip |

---

## Quick Start / 快速上手

### 0. Install from `mooncakes.io`

```bash
moon add xiang-ning-zi/moonshark
```

### 1. Real Disk-I/O `tshark`-Compatible CLI (Native Machine Code or Wasm-GC)

```bash
# Build standalone native machine-code binary (Linux / macOS / Windows with C compiler)
moon build --target native --release
./_build/native/release/build/cmd/main/main.exe -r examples/captures/quic_v1_http3_decrypted.pcapng

# Or run immediately on Wasm-GC with zero native toolchain:
# 1) Decrypt RFC 9001 QUIC v1 capture or dissect real tcpdump/rusticata files from disk
moon run --target wasm-gc cmd/main -- -r examples/captures/quic_v1_http3_decrypted.pcapng -Y "quic.decrypted == true"
moon run --target wasm-gc cmd/main -- -r conformance/third_party/tcpdump_dhcp-option-108.pcapng

# 2) Use classic tcpdump BPF syntax + stream NDJSON directly into jq / SIEM
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson

# 3) A/B Capture Regression Diff & Statistical Top Talkers / RTT Percentiles
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap
moon run --target wasm-gc cmd/main -- --sample incident_http_502 --stats

# 4) Filter & slice to a fresh Wireshark-compatible .pcapng + Markdown incident report
moon run --target wasm-gc cmd/main -- -r conformance/third_party/rusticata_test001-be.pcapng -Y "dhcp" -w sliced.pcapng --markdown -o report.md
```

### 2. Full 4-Backend Verification & Coverage Audit

```bash
moon check --deny-warn
moon check --target native --deny-warn
moon test --target native    # Linux / macOS / C toolchain
moon test --target wasm-gc
moon test --target wasm
moon test --target js

# Branch coverage audit (92.4% library coverage)
moon test --target wasm-gc --enable-coverage
moon coverage analyze -- -f summary
```

---

## Measured Footprint, Coverage & Throughput / 实测指标

Measured on MoonBit `v1.0.0-rc3+59b6157b9` (`--release`):

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release CLI (`cmd/main`, full 20 pkgs + AES-GCM + 14 captures)** | **294.7 KiB** (`301,781 bytes`) |
| **Browser ESM Bundle (`docs/moonshark_engine.js`)** | **Zero `node:fs` / `require` imports** — 100% client-side zero-upload |
| **5,000-Packet Single-Capture Stress Benchmark (`JS ESM --release`)** | **34,452 packets/sec** (`578.2 KiB` PCAPNG generated, L2–L7 dissected, TCP-reassembled & 23-detector diagnosed in **`145.1 ms`**, `3.89 MiB/s`) |
| **Automated Test Suite** | **251 / 251 tests passing** across `native`, `wasm-gc`, `wasm`, `js`, and `--release` (incl. **31 real upstream fixtures**, **IETF RFC 9001 §A.2 & RFC 7541 §C.4 vectors**, and **270 adversarial fuzz iterations**) |
| **Code Coverage (`moon coverage analyze`)** | **92.4% library & engine coverage** (`7,417 / 8,027`) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** (`moon check --deny-warn` & `--target native`) |

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)). Third-party fixture attributions are documented in [conformance/third_party/ATTRIBUTION.md](conformance/third_party/ATTRIBUTION.md).
