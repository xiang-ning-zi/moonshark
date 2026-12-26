# 🦈 MoonShark

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.2.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)
[![Pure MoonBit](https://img.shields.io/badge/MoonBit-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)

**Pure MoonBit, Zero-FFI Network Packet Capture (PCAP / PCAPNG) Dissector, Stateful TCP Stream Reassembler with 12 Automated Anomaly Detectors, Wireshark-Style CIDR/Set Display Filter DSL Compiler, CLI, and Zero-Upload Interactive Browser Studio.**

> **Live Zero-Upload Studio**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **Official Package (`mooncakes.io`)**: [https://mooncakes.io/docs/xiang-ning-zi/moonshark](https://mooncakes.io/docs/xiang-ning-zi/moonshark) (`moon add xiang-ning-zi/moonshark`)
> **Architecture & Engineering Spec**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
> **MoonBit Online Open-Source Hackathon 2026–2027** | 16 Packages | **128/128 Tests** (`wasm-gc` / `wasm` / `js`) | **90.4% Library Coverage** | **0 Warnings**

---

## Why MoonShark? / 项目背景

When backend, SRE, or security engineers diagnose production outages with `.pcap` / `.pcapng` captures, those captures contain sensitive cookies, bearer tokens, internal hostnames, and customer payloads—making third-party cloud analysis tools a non-starter, while installing desktop Wireshark on every workstation or CI runner is heavy.

Meanwhile, the MoonBit package ecosystem (`mooncakes.io`) previously had **no native PCAP/PCAPNG capture parser or multi-layer network protocol dissector**.

**MoonShark** solves both problems from a single pure-MoonBit codebase:
1. **Reusable `mooncakes.io` Library (16 Packages)**: Cleanly decoupled protocol dissectors (`bytes`, `pcap`, `pcapng`, `l2`, `l3`, `l4`, `dns`, `dhcp`, `http`, `tls`, `packet`, `flow`, `filter`, `samples`) with zero C/JS FFI and zero compiler warnings.
2. **Runnable CLI (`cmd/main`)**: Inspect, filter with Wireshark syntax, diagnose 12 anomaly classes, and export strict RFC 8259 JSON reports from terminal or CI pipelines (`149.6 KiB` Wasm-GC release binary).
3. **Zero-Upload Interactive Browser Studio v2 (`docs/index.html`)**: Drag-and-drop any local `.pcap` / `.pcapng` capture (or explore 7 built-in real-world incident captures) with 3-pane packet inspection, byte-linked Hex dump, **interactive SVG packet sequence ladder diagrams**, compiled filter AST preview, and a **live 5,000-packet in-browser benchmark**—**0 bytes leave your browser**.

---

## Architecture / 系统架构

```text
  PCAP / PCAPNG Bytes
          │
          ▼
  ┌───────────────────┐     ┌───────────────────────────────────────────────┐
  │ pcap / pcapng     │────▶│ packet (L2 -> L3 -> L4 -> L7 Dissector)       │
  │ Unified Container │     │  • L2: Ethernet II, 802.1Q/1ad QinQ, SLL, ARP │
  └───────────────────┘     │  • L3: IPv4 (+checksum), IPv6 (+ext), ICMPv4/6│
                            │  • L4: TCP (+options+checksum), UDP           │
                            │  • L7: DNS, DHCPv4, HTTP/1.1, HTTP/2, WS,     │
                            │        TLS 1.2/1.3 (JA3+JA4+Alerts), QUIC v1/2│
                            └───────────────────────┬───────────────────────┘
                                                    │
                   ┌────────────────────────────────┴────────────────────────────────┐
                   ▼                                                                 ▼
  ┌──────────────────────────────────────┐          ┌──────────────────────────────────────────┐
  │ flow (Stateful TCP & 12 Diagnostics) │          │ filter (Wireshark Display Filter DSL)    │
  │  • Bidirectional 5-tuple tracker     │          │  • Lexer + Recursive-Descent Parser      │
  │  • RFC 1982 seq wraparound reassembly│          │  • IPv4 CIDR (10.12.0.0/16) & in {...}   │
  │  • RTT, Retrans, OOO, ZeroWin, RST   │          │  • Canonical AST serializer              │
  │  • SYN Flood, DNS Storm, HTTP 5xx,   │          │  • 45+ protocol fields & exact col errs  │
  │    H2 GOAWAY, TLS Fatal, DHCP NAK    │          └──────────────────────────────────────────┘
  └────────────────┬─────────────────────┘                                       │
                   └──────────────────────────────┬──────────────────────────────┘
                                                  ▼
          ┌──────────────────────────────────────────────────────────────────────┐
          │  MoonShark Facade (Library + RFC 8259 JSON + CLI + Studio v2 SVG)    │
          └──────────────────────────────────────────────────────────────────────┘
```

---

## Protocol & Diagnostic Coverage / 协议与诊断覆盖

| Layer / Domain | Supported Protocols & Capabilities |
| :--- | :--- |
| **Crypto & Primitives** | Zero-copy `ByteReader` / `ByteWriter`, RFC 1071 Internet & IPv4/IPv6 Pseudo-Header Checksums, **RFC 1321 MD5**, **FIPS 180-4 SHA-256**, IPv4 CIDR subnet matcher, RFC 5952 IPv6 formatter |
| **Capture Containers** | Classic **PCAP** (LE/BE, µs/ns magic), **PCAPNG** (SHB, IDB with `if_tsresol`, EPB, SPB, options & comments), automatic format detection |
| **Link Layer (L2)** | Ethernet II, stacked IEEE **802.1Q / 802.1ad (QinQ)** VLANs, Linux SLL v1/v2, BSD/macOS Null Loopback, Raw IP, **ARP** (RFC 826) |
| **Network Layer (L3)** | **IPv4** (RFC 791 + live checksum verification, DSCP/ECN, fragmentation), **IPv6** (RFC 8200 + extension header walking), **ICMP** & **ICMPv6** |
| **Transport Layer (L4)** | **TCP** (all 9 flags, MSS / Window Scale / SACK / Timestamp options, IPv4 pseudo-header checksum), **UDP** (RFC 768) |
| **Application Layer (L7)** | **DNS** (RFC 1035 with compression pointer decompression & 32-hop cycle-DoS guard), **DHCPv4** (RFC 2131 DORA/NAK + TLV options), **HTTP/1.1**, **HTTP/2** (RFC 9113 preface, frames, `GOAWAY`/`RST_STREAM` error codes), **WebSocket** (RFC 6455 XOR unmasking), **TLS 1.2/1.3** (SNI, ALPN, Cipher Suites, GREASE filter, **JA3** MD5, **FoxIO JA4** SHA-256, Warning & Fatal Alerts), **QUIC v1/v2** Long Header |
| **12 Automated Diagnostics** | **Slow TCP Handshake**, **TCP Retransmissions**, **Out-of-Order Segments**, **TCP Zero-Window Stalls**, **Abrupt RSTs**, **TCP SYN Floods**, **HTTP 5xx Errors**, **HTTP/2 GOAWAY/RST_STREAM Faults**, **TLS Fatal Alerts**, **DHCP NAK Rejections**, **DNS NXDOMAIN/SERVFAIL Storms**, and **Invalid Checksums** |
| **Display Filter DSL** | Full compiler supporting `&&`/`and`, `\|\|`/`or`, `!`/`not`, `(...)`, `==`/`eq`, `!=`/`ne`, `>`/`gt`, `>=`/`ge`, `<`/`lt`, `<=`/`le`, `contains`, `startswith`, **IPv4 CIDR matching (`ip.addr == 10.12.0.0/16`)**, **Set membership (`tcp.port in {80, 443}`)**, and canonical AST output across 45+ fields |

---

## Display Filter Cookbook / 过滤语法示例

```text
ip.addr == 10.12.0.0/16 && tcp.port in {80, 443, 8080}
tcp.retrans || tcp.zero_window || tcp.flags.rst
tls.ja4 startswith "t13d" || tls.alert == "certificate_expired"
dhcp && dhcp.type == "NAK" || http2.error == "ENHANCE_YOUR_CALM"
http.status >= 500 && ip.src == 10.12.4.0/24
dns.rcode in {2, 3} || quic
```

---

## Built-In Incident Captures (7 Scenarios) / 内置 7 套真实故障抓包样例

| Sample ID | Format | Highlights |
| :--- | :--- | :--- |
| `incident_http_502` | PCAPNG | DNS + 235 ms slow SYN-ACK RTT + TCP retransmission + Zero-Window stall + HTTP 502 + RST (5 diagnostics) |
| `tls_ja3_handshake` | PCAP | GREASE-protected TLS 1.3 ClientHello (`api.moonbitlang.cn`), JA3 + JA4 extraction, ServerHello negotiation |
| `syn_flood_security` | PCAP | ARP + ICMP baseline + 6-source spoofed SYN flood triggering Critical Security alert |
| `dns_nxdomain_storm` | PCAPNG | Healthy DNS lookup + 4 NXDOMAIN/SERVFAIL failures + HTTP/3 QUIC v1 Initial |
| `websocket_realtime` | PCAP | HTTP 101 Upgrade + RFC 6455 masked frames + out-of-order TCP recovery |
| `tls_fatal_cert_expired` | PCAPNG | TLS 1.3 ClientHello (JA3 & JA4) + Fatal `certificate_expired` alert + abrupt RST |
| `dhcp_http2_enterprise` | PCAPNG | DHCP DISCOVER/OFFER/REQUEST/ACK/NAK + HTTP/2 Preface, SETTINGS & `GOAWAY ENHANCE_YOUR_CALM` |

---

## Quick Start / 快速上手

### 0. Install as a Library from `mooncakes.io`

```bash
moon add xiang-ning-zi/moonshark
```

### 1. Run Full Multi-Target Verification & Coverage Audit

```bash
moon check --deny-warn
moon test --target wasm-gc
moon test --target wasm
moon test --target js

# Optional: inspect live branch coverage
moon test --target wasm-gc --enable-coverage
moon coverage analyze -- -f summary
```

### 2. Run the Library Quickstart Example & CLI

```bash
# Run the self-contained library quickstart demo (builds PCAP, compiles CIDR+Set filter, extracts JA4)
moon run --target wasm-gc examples/quickstart

# List all 7 built-in diagnostic captures
moon run cmd/main -- --list

# Analyze the HTTP 502 outage scenario (PCAPNG)
moon run cmd/main -- --sample incident_http_502

# Filter with IPv4 CIDR subnet + set membership
moon run cmd/main -- --sample incident_http_502 --filter 'ip.addr == 10.12.0.0/16 && tcp.port in {80, 443}'

# Filter TLS Fatal Alerts & JA4 fingerprint
moon run cmd/main -- --sample tls_fatal_cert_expired --filter 'tls.alert || tls.ja4 startswith "t13d"'

# Export strict RFC 8259 JSON report
moon run cmd/main -- --sample dhcp_http2_enterprise --json
```

### 3. Open the Zero-Upload Browser Studio v2

Visit [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/) directly, or rebuild & preview locally:

```bash
moon build --target js --release
cp _build/js/release/build/web_api/web_api.js docs/moonshark_engine.js
npx serve docs
```

---

## Package Structure / 16 模块结构

| Package | Responsibility | Coverage |
| :--- | :--- | :---: |
| `bytes/` | Zero-copy `ByteReader`/`ByteWriter`, hex/MAC/IPv4/IPv6/CIDR, RFC 1071 Checksum, RFC 1321 MD5, FIPS 180-4 SHA-256 | **95.9%** |
| `pcap/` | Classic libpcap parser & writer (LE/BE, µs/ns precision, `LinkType`) | **96.5%** |
| `pcapng/` | PCAPNG block parser/writer (SHB/IDB/EPB/SPB) & unified format auto-detector | **79.1%** |
| `l2/` | Ethernet II, 802.1Q/802.1ad QinQ VLAN, Linux SLL v1/v2, Null Loopback, Raw IP, ARP | **89.4%** |
| `l3/` | IPv4 (checksum, DSCP/ECN, fragments), IPv6 (extension headers), ICMP & ICMPv6 | **82.8%** |
| `l4/` | TCP (9 flags, options, pseudo-header checksum) & UDP | **97.0%** |
| `dns/` | RFC 1035 DNS parser/builder with compression pointer decompression & loop-DoS guard | **83.1%** |
| `dhcp/` | RFC 2131 DHCPv4 parser/builder with TLV options decoding | **97.2%** |
| `http/` | HTTP/1.1, RFC 9113 HTTP/2 binary frames & errors, RFC 6455 WebSocket unmasking | **87.8%** |
| `tls/` | TLS 1.2/1.3 (SNI, ALPN, GREASE, JA3, FoxIO JA4, Alerts) & QUIC v1/v2 Long Header | **85.9%** |
| `packet/` | Unified L2–L7 dissector producing byte-range-annotated protocol trees | **90.1%** |
| `flow/` | Stateful bidirectional TCP reassembler (RFC 1982) & 12 automated anomaly detectors | **95.7%** |
| `filter/` | Wireshark-style Display Filter DSL compiler (CIDR, `in {...}`, canonical AST) | **87.8%** |
| `samples/` | 7 RFC-valid diagnostic PCAP/PCAPNG incident capture generators | **97.2%** |
| `cmd/main/` | Executable CLI analyzer (`wasm-gc` / `js`) | CLI |
| `web_api/` + `docs/` | JS/ESM `foreign_library` export bridge + Zero-Upload Interactive Studio v2 | **80.8%** |

---

## Measured Footprint, Coverage & Throughput / 实测指标

Measured on MoonBit `v1.0.0-rc3+59b6157b9` (`--release`):

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release Binary (`cmd/main`)** | **149.6 KiB** (`153,214 bytes`) — complete 16-package engine + 7 embedded incident captures |
| **Wasm-GC Release Binary (`web_api`)** | **147.0 KiB** (`150,579 bytes`) |
| **End-to-End JS/ESM Pipeline Throughput** | **14,735 packets/sec** (`5,000` PCAPNG packets hex-decoded, dissected L2–L7, TCP-reassembled, 12-detector diagnosed & JSON-parsed in `339.3 ms` on Node.js) |
| **Automated Test Suite** | **128 / 128 tests passing** across `wasm-gc`, `wasm`, and `js` |
| **Code Coverage (`moon coverage analyze`)** | **90.4% library & engine coverage** (`3,684 / 4,074`) / **89.7% total repo** (`3,684 / 4,105`) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** (`moon check --deny-warn`) |

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)).
