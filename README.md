# 🦈 MoonShark v0.10

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.10.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![4 Backends](https://img.shields.io/badge/Targets-Native%20%7C%20Wasm--GC%20%7C%20Wasm%20%7C%20JS-10b981.svg)](https://www.moonbitlang.com/)
[![Pure MoonBit Core](https://img.shields.io/badge/Core%20Library-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

**Pure MoonBit Packet Capture (PCAP / PCAPNG with IETF `TLSK` DSB) Dissector, Zero-FFI RFC 9001/9369 QUIC Handshake & 1-RTT + RFC 9114 HTTP/3 QPACK & Full RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Decryptor (`AES-128-GCM`, `AES-256-GCM-SHA384`, `ChaCha20-Poly1305` + Decrypted HTTP/2 `h2` & HTTP/3 `h3`), Zero-FFI RFC 1951/1952 Gzip/DEFLATE Auto-Decompressor, Deep X.509 Forensics, Typo-Aware Wireshark + `tcpdump` BPF Filter Compiler, Local A/B Diff Engine, `tshark`-Compatible CLI, and Zero-Upload IDE Browser Studio — Verified Across All 4 MoonBit Backends (`native`, `wasm-gc`, `wasm`, `js`) and 33 Real Fixtures.**

> **Live Zero-Upload Studio v0.10**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **Official Package (`mooncakes.io`)**: [https://mooncakes.io/docs/xiang-ning-zi/moonshark](https://mooncakes.io/docs/xiang-ning-zi/moonshark) (`moon add xiang-ning-zi/moonshark`)
> **2-Minute Live Demo & Judge Q&A**: [docs/DEMO_GUIDE.md](docs/DEMO_GUIDE.md) · **Architecture**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) · **Changelog**: [CHANGELOG.md](CHANGELOG.md)
> **20 Packages** · **295/295 Tests** (`wasm-gc` / `wasm` / `js` / `--release` + `native` check) · **33 Real Fixtures (incl. Live OpenSSL 3.x AES-256-GCM & ChaCha20-Poly1305)** · **91.2% Library Coverage** · **0 Warnings**

---

## Live Studio v0.10 Showcase / 零上传 IDE 工作台实景预览

> **Zero bytes leave your browser** — drop any sensitive `.pcap` / `.pcapng` (including self-decrypting DSB `.pcapng`!) + `SSLKEYLOGFILE` directly into [MoonShark Studio v0.10](https://xiang-ning-zi.github.io/moonshark/).

| 🔓 PCAPNG DSB Auto-Decrypt + QUIC 1-RTT HTTP/3 QPACK + `curl --http3` | 🔑 TLS 1.3 Gzip Auto-Decompress + Smart JSON Pretty-Viewer & Hex |
| :---: | :---: |
| ![PCAPNG DSB Auto-Decrypt QUIC 1-RTT HTTP/3 QPACK & curl --http3](docs/screenshots/01-quic-decrypt-dissector.png) | ![TLS 1.3 Gzip Auto-Decompress & Smart JSON Pretty-Viewer](docs/screenshots/02-tls13-keylog-curl.png) |
| **📊 Interactive SVG Sequence, Host Topology & 2k-pkt Bench** | **⚖️ Local Two-File A/B Packet Capture Regression Diff** |
| ![Visual Analytics, Topology Graph & 2k-pkt Benchmark](docs/screenshots/03-visual-analytics.png) | ![Local Two-File A/B Capture Regression Diff](docs/screenshots/04-ab-regression-diff.png) |

---

## Why MoonShark? / 定位对比与工程护城河

| Capability | **MoonShark v0.10 (Pure MoonBit)** | Desktop Wireshark / `tshark` | Cloud PCAP Analyzers | Python Scapy |
| :--- | :--- | :--- | :--- | :--- |
| **Zero-Upload Browser IDE** | **Yes (`100vh` local ESM, autocomplete, split resizers, IO-Graph, JSON viewer)** | No (desktop Qt/C install) | No (uploads sensitive captures) | No |
| **Zero Native C / OpenSSL / zlib FFI** | **Yes (pure MoonBit AES-128/256-GCM, ChaCha20, SHA-384, Gzip/DEFLATE, DER, HPACK/QPACK)** | No (`libpcap`, `libgcrypt`, `zlib`) | Server-side native binaries | Depends on C libs |
| **Single-Codebase Targets** | **4 (`native`, `wasm-gc` 409.0 KiB, `wasm`, `js`)** | Native C only | Server only | Python runtime |
| **QUIC 1-RTT HTTP/3 + DSB + TLS 1.3** | **Built-in RFC 9001/9369 QUIC 1-RTT + HTTP/3 QPACK + PCAPNG DSB (`TLSK`) + ALL 3 TLS 1.3 Suites** | Built-in (`libgcrypt`) | Limited | External plugins |
| **A/B Diff + cURL (`--http2`/`--http3`) + 25 Diags** | **Built-in (CLI + Studio + self-decrypting `.pcapng`/JSON/NDJSON/MD/CSV/Mermaid)** | Manual scripts / plugins | Paid tiers | DIY scripting |

### Core Technical Moats

1. **100% Complete Zero-FFI RFC 8446 TLS 1.3, RFC 9001/9369 QUIC 1-RTT & RFC 9114 HTTP/3 QPACK Stack (`bytes/`, `tls/`, `http/`, `flow/`)**:
   - **All 3 RFC 8446 TLS 1.3 & QUIC Cipher Suites in Pure MoonBit**: `TLS_AES_128_GCM_SHA256` (`0x1301`), `TLS_AES_256_GCM_SHA384` (`0x1302`), and `TLS_CHACHA20_POLY1305_SHA256` (`0x1303`) — verified byte-for-byte against official NIST & IETF vectors (FIPS 197 §C.1/C.3, SP 800-38D TC 2/4/16, FIPS 180-4, RFC 4231, RFC 5869, RFC 8439 §2.5.2/2.8.2, **RFC 9001 Appendix A.2 & A.5**).
   - **Full RFC 9001 QUIC Initial, Handshake & 1-RTT Short Header Decryption + RFC 9114 HTTP/3 & RFC 9204 QPACK**: Strips AES-ECB / ChaCha20 Header Protection, parses RFC 9000 frames (`CRYPTO`, `STREAM`, `ACK`, `CONNECTION_CLOSE`, `HANDSHAKE_DONE`), decodes HTTP/3 frames + all 99 QPACK Static Table entries (with Huffman decoding), and generates shell-safe **`Copy as cURL --http3`**.
   - **IETF PCAPNG Decryption Secrets Block (`0x0000000A`, `TLSK`) + Live OpenSSL 3.x Interop**: Opening a single self-contained `.pcapng` with embedded `TLSK` secrets auto-decrypts TLS 1.3 & QUIC with ZERO extra files; `--embed-secrets` / `export_filtered_pcapng_with_dsb_hex` exports Wireshark-compatible self-decrypting `.pcapng` files. Verified end-to-end on BOTH live OpenSSL 3.x **`TLS_AES_256_GCM_SHA384`** AND live OpenSSL 3.5.9 **`TLS_CHACHA20_POLY1305_SHA256`** wire captures (decrypting real RSA-2048 X.509 certs, HTTP, and `close_notify`).
2. **Zero-FFI RFC 1951/1952 Gzip/DEFLATE, Deep X.509 Forensics & Stateful Dissection (20 Packages)**:
   - **Zero-FFI Gzip / Zlib / Raw DEFLATE (`bytes/gzip.mbt`, `http/http.mbt`, `flow/flow.mbt`)**: Full stored, fixed-Huffman, and dynamic-Huffman LZ77 inflate + CRC-32/ISIZE verification + 256 KiB decompression-bomb cap; auto-decompresses `Content-Encoding: gzip` / `deflate` across HTTP/1.1, decrypted TLS 1.3 HTTPS, and HTTP/3 directly into Protocol Tree, JSON Pretty-Printer, `decrypted_hex`, and Follow TCP Stream.
   - **Deep X.509 Forensics + Detector #24 (`x509/`, `flow/`)**: Decodes outer/TBS signature algorithms (detecting broken **SHA-1 / MD5 / MD2** signatures), `KeyUsage`, `ExtendedKeyUsage`, RSA/ECDSA/Ed25519 SPKI, `BasicConstraints`, SAN DNS, and MTU-split TLS Certificate chains (verified on `IGC_A.der`, `v1.der`, `ed25519.der`).
   - **RFC 793 Overlap-Deduplicated TCP Reassembly, Stateful RFC 7541 HPACK HTTP/2, IPv4 Fragment Reassembly, VXLAN, DNS (SOA/URI/CAA), Redis/PostgreSQL/MySQL/MQTT/Schemaless gRPC**.
3. **33 Real Conformance Fixtures + 270 Adversarial Fuzz Iterations**:
   - Verified against **31 unmodified upstream `rusticata` & `tcpdump` fixtures** + **2 live OpenSSL 3.x TLS 1.3 captures** (`AES-256-GCM-SHA384` & `ChaCha20-Poly1305`) — including CVE/ASAN/heap-overflow & DNS compression-loop DoS captures.
4. **Typo-Aware Dual Wireshark + `tcpdump` BPF Compiler (`filter/suggest.mbt`) + A/B Regression Diff**:
   - Supports 95+ fields (incl. `http3.*`, `quic.stream_id`, `quic.encrypted_1rtt`, `http.gzip_decoded`, `tls.cert.weak_sig`), Damerau-Levenshtein `"did you mean?"` typo suggestions (`tcp.prot` -> `tcp.port`), classic BPF, A/B Diff, Top Talkers/RTT percentiles, and 6 export formats.
5. **True 4-Backend Engineering (`native` + `wasm-gc` + `wasm` + `js`)**:
   - All 18 core library packages and `web_api` (`docs/moonshark_engine.js`) depend **exclusively on `moonbitlang/core`** (0 `node:fs` / `require(` imports), while `cmd/main` uses `moonbitlang/x/fs` for real disk I/O.

---

## Independent Third-Party Conformance Suite / 33 份第三方与真实 OpenSSL 黄金样本

All **33 real fixtures** ([`conformance/third_party/ATTRIBUTION.md`](conformance/third_party/ATTRIBUTION.md)) run on every CI build:

| Upstream Source (License) | Real Fixtures Verified | Verified Assertions |
| :--- | :--- | :--- |
| **`rusticata/pcap-parser`** (Apache-2.0 / MIT) | `test001-{be,le}.pcapng`, `test010-le.pcapng`, `test016-{be,le}.pcapng`, `test017-{be,le}.pcapng`, `ntp.pcap` | Exact **Big-Endian vs Little-Endian PCAPNG parity** across packet counts, bytes, protocols, endpoints, and info; NTP UDP/123 |
| **`rusticata/x509-parser` & `tls-parser`** (Apache-2.0 / MIT) | `IGC_A.der` (French Gov Root CA), `v1.der`, `ed25519.der`, `client_hello_dhe.bin` | Real X.509 v3 **RSA-2048 CA** (`CN=IGC/A`, `is_ca=true`), X.509 v1, **Ed25519-256**, and wire TLS ClientHello JA3/JA4 |
| **`the-tcpdump-group/tcpdump`** (BSD-3-Clause) | `802.1ad_QinQ.pcap`, `ipv4_tcp_http_xml.pcap`, `tcp_rst_data.pcap`, `LINKTYPE_RAW_ipv4.pcap`, `vxlan.pcap`, `dhcp-mud.pcap`, `dhcp-option-108.pcapng`, `dns-badcookie.pcap`, `dns-uri.pcap`, `icmpv6-ns-nonce.pcap`, `icmpv6-RFC2894-RR.pcap`, `bgp-enhanced-route-refresh.pcapng` | Stacked QinQ VLAN, HTTP/1.1 200 OK, TCP RST, Raw IPv4 LinkType 101, **VXLAN VNI + inner IPv4**, DHCP (`MacBookPro`), **DNS SOA & URI**, ICMPv6, BGP |
| **`tcpdump` Hostile / CVE / ASAN Suite** (BSD-3-Clause) | `dns-zlip-1.pcap`, `arp-too-long-tha.pcap`, `ipv6-bad-version.pcap`, `kday1.pcap`, `heapoverflow-tcp_print.pcap`, `ipv4_invalid_hdr_length.pcap`, `ip6_frag_asan.pcap` | **Zero panics, zero infinite loops**, graceful partial dissection, valid RFC 8259 JSON & PCAPNG round-trip |
| **Live OpenSSL 3.x TLS 1.3 Interop** (Apache-2.0) | `openssl_tls13_real.pcapng` (`AES-256-GCM-SHA384`) & `openssl_tls13_chacha20_real.pcapng` (`ChaCha20-Poly1305-SHA256`) + `.keylog` | Decrypts real OpenSSL 3.x coalesced `ServerHello+CCS+EncryptedExtensions+RSA-2048 X.509 Cert+Finished`, `CCS+Finished+HTTP POST`, `NewSessionTicket+200 OK+close_notify` across BOTH AES-256-GCM and ChaCha20-Poly1305 with **zero OpenSSL FFI** |

---

## Quick Start / 快速上手

```bash
# 1. Install library from mooncakes.io
moon add xiang-ning-zi/moonshark

# 2. Auto-decrypt self-contained PCAPNG DSB (QUIC 1-RTT HTTP/3 + Gzip HTTPS 503 + SHA-1 X.509) with ZERO --keylog!
moon run --target wasm-gc cmd/main -- -r examples/captures/quic_http3_dsb_gzip_demo.pcapng

# 3. Decrypt multi-cipher TLS 1.3 & export a self-decrypting Wireshark-compatible DSB .pcapng (--embed-secrets)
moon run --target wasm-gc cmd/main -- -r examples/captures/https_tls13_keylog_demo.pcapng --keylog examples/captures/https_tls13_keylog.log -w self_decrypting.pcapng --embed-secrets -Y "http || http2"

# 4. Classic tcpdump BPF -> NDJSON SIEM stream, A/B Diff & RTT/Top Talkers stats
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap
moon run --target wasm-gc cmd/main -- --sample incident_http_502 --stats

# 5. Native machine-code binary & full 4-backend verification (295/295 tests, 91.2% lib coverage)
moon build --target native --release
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## Measured Footprint, Coverage & Throughput / 实测指标

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release CLI (`cmd/main`, 20 pkgs + full QUIC/TLS/HTTP3/Gzip + 16 captures)** | **409.0 KiB** (`418,789 bytes`) |
| **Browser ESM Bundle (`docs/moonshark_engine.js`)** | **0 `node:fs` / `require(` imports** — 100% zero-upload client-side (`1,862,611 B`) |
| **5,000-Packet Single-Capture Stress Benchmark (JS ESM `--release`)** | **23,974 pkts/sec** (`208.6 ms` for `578.2 KiB`) |
| **Automated Test Suite** | **295 / 295 tests passing** identically across `wasm-gc`, `wasm`, `js`, and `wasm-gc --release` (incl. **33 real fixtures**, official NIST/IETF vectors incl. RFC 9001 §A.2/A.5, Node zlib Gzip/DEFLATE vectors, and **270+ fuzz iterations**) |
| **Code Coverage (`moon coverage analyze`)** | **91.2% library coverage** (`10,510 / 11,519`; `bytes/sha256` 98.8%, `bytes/writer` 98.6%, `dhcp` 97.9%, `l4` 97.6%, `bytes/aes_gcm` 96.1%, `bytes/chacha20_poly1305` 96.0%, `moonshark` 96.0%) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** (`moon check --deny-warn` & `--target native --deny-warn`) |

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)). Third-party fixture attributions are documented in [conformance/third_party/ATTRIBUTION.md](conformance/third_party/ATTRIBUTION.md).
