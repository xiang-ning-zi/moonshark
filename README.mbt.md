# 🦈 MoonShark v0.6

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.6.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)
[![Pure MoonBit](https://img.shields.io/badge/MoonBit-100%25%20Pure%20Core-38bdf8.svg)](https://www.moonbitlang.com/)

**Pure MoonBit Packet Capture (PCAP / PCAPNG) Dissector, A/B Capture Regression Diff Engine, `tshark`-Compatible Disk-I/O CLI (`-r`/`-Y`/`-w`/`-o`/`--diff`/`--stats`), and Zero-Upload Browser Studio — Verified on 31 Unmodified Real-World `rusticata` & `tcpdump` Upstream Fixtures, featuring Coalesced TLS + X.509 v3 SPKI/CA Auditing, Flow-Level Stateful RFC 7541 HPACK HTTP/2 Decompression, VXLAN Tunnel Inspection, RFC 791 IPv4 Fragment & HTTP Chunked Reassembly, Top Talkers & RTT Percentiles, 23 Automated Threat & PKI Diagnostics, and a 90+ Field CIDR/Set Display Filter DSL Compiler.**

> **Live Zero-Upload Studio v0.6**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **Official Package (`mooncakes.io`)**: [https://mooncakes.io/docs/xiang-ning-zi/moonshark](https://mooncakes.io/docs/xiang-ning-zi/moonshark) (`moon add xiang-ning-zi/moonshark`)
> **2-Minute Live Demo & Judge Q&A**: [docs/DEMO_GUIDE.md](docs/DEMO_GUIDE.md) | **Architecture Spec**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | **Changelog**: [CHANGELOG.md](CHANGELOG.md)
> **MoonBit Hackathon 2026–2027** | **20 Packages** | **245/245 Tests** (`wasm-gc` / `wasm` / `js`) | **31 Real Upstream Fixtures** | **92.6% Library Coverage** | **0 Warnings**

---

## Why MoonShark? / 项目背景

When backend, SRE, or security engineers diagnose production outages with `.pcap` / `.pcapng` captures, those files contain **cleartext Bearer tokens, SQL queries, Redis `AUTH` keys, MQTT passwords, X.509 certificates, and customer payloads**—making third-party cloud upload tools unacceptable, while desktop Wireshark is heavy to embed in CI pipelines or browser workflows.

Meanwhile, the MoonBit package ecosystem (`mooncakes.io`) previously had **no native PCAP/PCAPNG capture parser, X.509 DER decoder, HPACK Huffman decoder, or multi-layer network dissector**.

**MoonShark v0.5** solves this from a unified pure-MoonBit architecture:
1. **100% Zero-FFI Core Protocol Library (`mooncakes.io`, 18 core packages using only `moonbitlang/core`)**: Decoupled dissectors covering **L2–L7 networking**, **ASN.1 DER & RFC 5280 X.509 v3 certificate chains**, **RFC 7541 HPACK HTTP/2 header decompression (Static + Dynamic Table + full 256-symbol Appendix B Canonical Huffman tree)**, **RFC 791 IPv4 fragment reassembly**, **HTTP/1.1 chunked body reassembly**, **Big Three databases (Redis, PostgreSQL, MySQL)**, **IoT (MQTT)**, **schemaless gRPC/Protobuf**, and **Threat Intelligence (Shannon entropy DNS exfiltration, Nmap port scan, secret leak, JA3 + FoxIO JA4)**.
2. **Real Disk-I/O `tshark`-Compatible CLI (`cmd/main`, using official `moonbitlang/x/fs`)**: Directly read local `.pcap`/`.pcapng` files (`-r`), filter with Wireshark syntax (`-Y`), slice matched frames to a new `.pcapng` file (`-w`), and write JSON / Markdown / CSV / Mermaid reports (`-o`) (`246.5 KiB` Wasm-GC release binary).
3. **Independent Third-Party Conformance Suite (`conformance/`, 18 Real Captures)**: Verified continuously in CI against unmodified upstream captures from **`rusticata/pcap-parser`** (Apache-2.0/MIT) and **`the-tcpdump-group/tcpdump`** (BSD-3-Clause), proving Big-Endian/Little-Endian parity, real DHCP/DNS/ICMPv6/BGP dissection, and zero-panic resilience against real CVE/fuzz inputs (`dns-zlip-1.pcap`, `arp-too-long-tha.pcap`, `ipv6-bad-version.pcap`).
4. **Zero-Upload Interactive Studio v0.5 (`docs/index.html`)**: Pure browser ESM bundle with **zero `node:fs` imports** and **0 bytes uploaded**—drag-and-drop any local `.pcap`/`.pcapng` or explore **13 built-in diagnostic scenarios** with Health Grading (`A+`..`F`), Red/Blue Follow-TCP Stream, interactive SVG Sequence Ladder / Host Topology / Volume Sparkline, 4-format 1-click exports, and a live single-file 2,000-packet benchmark.

---

## Independent Third-Party Conformance Verification / 第三方真实抓包黄金测试

All 18 unmodified upstream captures under [`conformance/third_party/`](conformance/third_party/ATTRIBUTION.md) are executed on every push across **`wasm-gc`, `wasm`, and `js`** (with strict RFC 8259 JSON parsing + PCAPNG re-export round-trip parity):

| Upstream Source (License) | Real Fixtures Verified | Verified Assertions |
| :--- | :--- | :--- |
| **`rusticata/pcap-parser`** (Apache-2.0 / MIT) | `test001-{be,le}.pcapng`, `test010-le.pcapng`, `test016-{be,le}.pcapng`, `test017-{be,le}.pcapng`, `ntp.pcap` | Exact **Big-Endian vs Little-Endian PCAPNG parity** across packet counts, bytes, protocols, endpoints, and info summaries; NTP UDP/123 dissection |
| **`the-tcpdump-group/tcpdump`** (BSD-3-Clause) | `dhcp-mud.pcap`, `dhcp-option-108.pcapng`, `dns-badcookie.pcap`, `dns-uri.pcap`, `icmpv6-ns-nonce.pcap`, `icmpv6-RFC2894-RR.pcap`, `bgp-enhanced-route-refresh.pcapng` | Real-world DHCP hostname extraction (`MacBookPro`, `raspberrypi`), DNS `SOA`/`URI` queries, ICMPv6 Neighbor Solicitation, BGP PCAPNG |
| **`tcpdump` Hostile / CVE Suite** (BSD-3-Clause) | `dns-zlip-1.pcap` (compression-loop DoS), `arp-too-long-tha.pcap`, `ipv6-bad-version.pcap` | **Zero panics, zero infinite loops**, bounded graceful partial dissection, valid JSON & PCAPNG round-trip |

---

## Protocol, Crypto & Threat-Intelligence Matrix / 全栈协议与 22 类诊断覆盖

| Domain | Supported Protocols & Systems Algorithms |
| :--- | :--- |
| **Crypto, Math & Encoding (Zero FFI)** | Zero-copy `ByteReader` / `ByteWriter`, RFC 1071 Checksums, **RFC 1321 MD5**, **FIPS 180-4 SHA-256**, **Shannon Entropy** (`bits/char`), **ASN.1 DER TLV & Base-128 OID**, **RFC 7541 Appendix B Canonical Huffman Codec**, IPv4 CIDR, RFC 5952 IPv6 |
| **Capture Containers** | Classic **PCAP** (LE/BE, µs/ns), **PCAPNG** (BE/LE, SHB/IDB/EPB/SPB, `if_tsresol`, comments), **Filtered PCAPNG Slicing (`export_filtered_pcapng` / CLI `-w`)** |
| **Network Core (L2–L4)** | Ethernet II, stacked **802.1Q / 802.1ad QinQ VLAN**, Linux SLL v1/v2, Null Loopback, Raw IP, ARP/RARP, IPv4 (+checksum + **RFC 791 Fragment Reassembly & Overlap/Teardrop detection**), IPv6 (+extension chain), ICMP/ICMPv6, TCP (9 flags, MSS/WS/SACK/TS), UDP |
| **Web, PKI & Crypto (L7)** | DNS (+32-hop pointer-loop DoS guard), DHCPv4 (DORA/NAK + TLV), HTTP/1.1 (**+ RFC 9112 Chunked Body Reassembly**), **HTTP/2 (+ RFC 7541 HPACK Static/Dynamic Table + Huffman `HEADERS` decompression)**, WebSocket (RFC 6455 XOR unmask), **TLS 1.2/1.3 (SNI/ALPN/GREASE/JA3/FoxIO JA4/Alerts + X.509 v3 Certificate Chain)**, QUIC v1/v2, SSH Banner (RFC 4253) |
| **DB, IoT & Cloud-Native (L7)** | **Redis RESP2/3**, **PostgreSQL Wire v3**, **MySQL Wire**, **MQTT v3.1.1/v5.0**, **Schemaless gRPC/Protobuf over HTTP/2** |
| **22 Automated Diagnostics** | Slow Handshake · Retransmissions · Out-of-Order · Zero-Window · RST · SYN Flood · HTTP/1.1 & HTTP/2 5xx · HTTP/2 `GOAWAY`/`RST_STREAM` · TLS Fatal Alerts · **Expired/Self-Signed X.509 Certs** · **IPv4 Fragmentation / Teardrop Overlap** · DHCP NAK · DNS Error Storm · Bad Checksums · Redis Errors · PostgreSQL Errors · Legacy SSHv1 · MySQL Errors · MQTT Refusals · Cleartext Secret/Token Leaks (HTTP/1.1, HTTP/2 HPACK, Redis, MQTT) · High-Entropy DNS Exfiltration · Nmap TCP Port Scan |
| **85+ Field Display Filter DSL** | `&&`/`and`, `\|\|`/`or`, `!`/`not`, `(...)`, comparisons, `contains`, `startswith`, **IPv4 CIDR (`ip.addr == 10.40.0.0/16`)**, **Set membership (`tcp.port in {80, 443}`)**, **`x509` / `tls.cert.*`**, **`http2.method`/`path`/`status`/`header`**, **`ip.frag`**, **`http.chunked`**, **`dns.high_entropy`**, **`frame.anomaly`**, and canonical AST serializer |

---

## Quick Start / 快速上手

```bash
moon add xiang-ning-zi/moonshark

# Real disk-I/O CLI (-r read, -Y filter, -w slice PCAPNG, -o save report)
moon run --target wasm-gc cmd/main -- -r conformance/third_party/tcpdump_dhcp-option-108.pcapng
moon run --target wasm-gc cmd/main -- -r conformance/third_party/rusticata_test001-be.pcapng -Y "dhcp" -w sliced.pcapng
moon run --target wasm-gc cmd/main -- -r sliced.pcapng --markdown -o report.md

# Full cross-target verification (232 tests incl. 18 real third-party captures)
moon check --deny-warn
moon test --target wasm-gc
moon test --target wasm
moon test --target js
```

---

## Measured Footprint, Coverage & Throughput / 实测指标

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release Binary (`cmd/main` with real disk I/O + A/B Diff)** | **275.6 KiB** (`282,237 bytes`) — complete 20-package engine + 13 embedded captures |
| **Browser ESM Bundle (`docs/moonshark_engine.js`)** | **Zero `node:fs` imports** — 100% client-side zero-upload execution |
| **Single-File 2,000-Packet Stress Throughput** | **33,857 packets/sec** (`236.9 KiB` PCAPNG dissected L2–L7 & 22-detector diagnosed in **`59.1 ms`**) |
| **Automated Test Suite** | **245 / 245 tests passing** across `wasm-gc`, `wasm`, `js`, and `wasm-gc --release` (incl. **31 unmodified `rusticata`/`tcpdump` upstream fixtures** & **270-iter fuzzers**) |
| **Code Coverage (`moon coverage analyze`)** | **92.6% library & engine coverage** (`6,770 / 7,312`) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** (`moon check --deny-warn`) |

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)).
