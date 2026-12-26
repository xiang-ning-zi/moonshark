# 🦈 MoonShark

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v0.3.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)
[![Pure MoonBit](https://img.shields.io/badge/MoonBit-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)

**Pure MoonBit, Zero-FFI Network & Database Packet Capture (PCAP / PCAPNG) Dissector, Wireshark-Style Follow-TCP Stream Reassembler with 15 Automated Anomaly Detectors, CIDR/Set Display Filter DSL Compiler, Filtered PCAPNG Exporter (`tshark -w`), Markdown Postmortem Reporter, CLI, and Zero-Upload Interactive Studio v3.**

> **Live Zero-Upload Studio v3**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **Official Package (`mooncakes.io`)**: [https://mooncakes.io/docs/xiang-ning-zi/moonshark](https://mooncakes.io/docs/xiang-ning-zi/moonshark) (`moon add xiang-ning-zi/moonshark`)
> **Architecture & Engineering Spec**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | **Changelog**: [CHANGELOG.md](CHANGELOG.md)
> **MoonBit Online Open-Source Hackathon 2026–2027** | 17 Packages | **181/181 Tests** (`wasm-gc` / `wasm` / `js`) | **93.3% Library Coverage** | **0 Warnings**

---

## Why MoonShark? / 项目背景

When backend, SRE, or security engineers diagnose production outages with `.pcap` / `.pcapng` captures, those captures contain sensitive cookies, bearer tokens, SQL queries, Redis keys, and internal hostnames—making third-party cloud upload tools a non-starter, while installing desktop Wireshark on every workstation or CI runner is heavy.

Meanwhile, the MoonBit package ecosystem (`mooncakes.io`) previously had **no native PCAP/PCAPNG capture parser or multi-layer network protocol dissector**.

**MoonShark** solves both problems from a single pure-MoonBit codebase:
1. **Reusable `mooncakes.io` Library (17 Packages)**: Cleanly decoupled protocol dissectors (`bytes`, `pcap`, `pcapng`, `l2`, `l3`, `l4`, `dns`, `dhcp`, `http`, `tls`, `db`, `packet`, `flow`, `filter`, `samples`) with zero C/JS FFI and zero compiler warnings.
2. **Runnable CLI (`cmd/main`) & Library Quickstart (`examples/quickstart`)**: Inspect, filter with Wireshark syntax, slice captures into filtered `.pcapng` files, diagnose 15 anomaly classes, and export strict RFC 8259 JSON or Markdown incident reports (`172.9 KiB` Wasm-GC release binary).
3. **Zero-Upload Interactive Browser Studio v3 (`docs/index.html`)**: Drag-and-drop any local `.pcap` / `.pcapng` capture (or explore 9 built-in production incident captures) with 3-pane packet inspection, byte-linked Hex dump, **Wireshark-style Red/Blue Follow TCP Stream (ASCII/Hex)**, **interactive SVG sequence ladder diagrams**, **interactive Host Topology SVG graphs**, **1-click filtered `.pcapng` & Markdown report export**, and a **live 5,000-packet in-browser benchmark**—**0 bytes leave your browser**.

---

## Architecture / 系统架构

```text
  PCAP / PCAPNG Bytes
          │
          ▼
  ┌───────────────────┐     ┌─────────────────────────────────────────────────┐
  │ pcap / pcapng     │────▶│ packet (L2 -> L3 -> L4 -> L7 Dissector)         │
  │ Unified Container │     │  • L2: Ethernet II, 802.1Q/1ad QinQ, SLL, ARP   │
  └───────────────────┘     │  • L3: IPv4 (+checksum), IPv6 (+ext), ICMPv4/6  │
                            │  • L4: TCP (+options+checksum), UDP             │
                            │  • L7: DNS, DHCPv4, HTTP/1.1, HTTP/2, WS,       │
                            │        TLS 1.2/1.3 (JA3+JA4+Alerts), QUIC v1/2, │
                            │        Redis RESP2/3, PostgreSQL v3, SSH Banner │
                            └────────────────────────┬────────────────────────┘
                                                     │
                   ┌─────────────────────────────────┴──────────────────────────────────┐
                   ▼                                                                    ▼
  ┌────────────────────────────────────────┐          ┌──────────────────────────────────────────┐
  │ flow (Stateful TCP & 15 Diagnostics)   │          │ filter (Wireshark Display Filter DSL)    │
  │  • Bidirectional 5-tuple tracker       │          │  • Lexer + Recursive-Descent Parser      │
  │  • RFC 1982 seq wraparound reassembly  │          │  • IPv4 CIDR (10.40.0.0/16) & in {...}   │
  │  • Red/Blue Follow-TCP stream_turns    │          │  • Canonical AST serializer              │
  │  • Network, TLS, HTTP/2, DHCP, DNS,    │          │  • 55+ protocol & database fields        │
  │    Redis OOM, PG 40P01, Legacy SSHv1   │          └──────────────────────────────────────────┘
  └────────────────┬───────────────────────┘                                        │
                   └───────────────────────────────┬────────────────────────────────┘
                                                   ▼
          ┌─────────────────────────────────────────────────────────────────────────┐
          │ MoonShark Facade (JSON · Filtered PCAPNG · Markdown · CLI · Studio v3)  │
          └─────────────────────────────────────────────────────────────────────────┘
```

---

## Protocol & Diagnostic Coverage / 协议与诊断覆盖

| Layer / Domain | Supported Protocols & Capabilities |
| :--- | :--- |
| **Crypto & Primitives** | Zero-copy `ByteReader` / `ByteWriter`, RFC 1071 Internet & IPv4/IPv6 Pseudo-Header Checksums, **RFC 1321 MD5 (100% cov)**, **FIPS 180-4 SHA-256 (98.8% cov)**, IPv4 CIDR matcher, RFC 5952 IPv6 |
| **Capture Containers** | Classic **PCAP** (LE/BE, µs/ns magic), **PCAPNG** (SHB, IDB with `if_tsresol`, EPB, SPB, options & comments), **Filtered PCAPNG slicing export (`export_filtered_pcapng`)** |
| **Link Layer (L2)** | Ethernet II, stacked IEEE **802.1Q / 802.1ad (QinQ)** VLANs, Linux SLL v1/v2, BSD/macOS Null Loopback, Raw IP, **ARP / RARP** (RFC 826) |
| **Network Layer (L3)** | **IPv4** (RFC 791 + live checksum verification, DSCP/ECN, fragmentation), **IPv6** (RFC 8200 + extension header walking), **ICMP** & **ICMPv6** |
| **Transport Layer (L4)** | **TCP** (all 9 flags, MSS / Window Scale / SACK / Timestamp options, IPv4 pseudo-header checksum), **UDP** (RFC 768) |
| **Web, Security & Infra (L7)** | **DNS** (RFC 1035 + 32-hop cycle-DoS guard), **DHCPv4** (RFC 2131 DORA/NAK + TLV), **HTTP/1.1**, **HTTP/2** (RFC 9113 preface, frames, `GOAWAY`/`RST_STREAM`), **WebSocket** (RFC 6455 XOR unmasking), **TLS 1.2/1.3** (SNI, ALPN, GREASE, **JA3** MD5, **FoxIO JA4** SHA-256, Warning & Fatal Alerts), **QUIC v1/v2**, **SSH Banner** (RFC 4253 + legacy SSHv1 audit) |
| **Database Protocols (L7)** | **Redis RESP2/RESP3** (commands, keys, bulk/array/integer/simple replies, error replies like `-OOM` / `-NOAUTH`), **PostgreSQL Wire Protocol v3** (`Startup`, `Query`, `Parse`, `Bind`, `Execute`, `CommandComplete`, `ReadyForQuery`, Backend `ErrorResponse` SQLSTATE & Severity) |
| **15 Automated Diagnostics** | **Slow TCP Handshake**, **TCP Retransmissions**, **Out-of-Order Segments**, **Zero-Window Stalls**, **Abrupt RSTs**, **TCP SYN Floods**, **HTTP 5xx**, **HTTP/2 GOAWAY/RST_STREAM**, **TLS Fatal Alerts**, **DHCP NAK**, **DNS Error Storms**, **Invalid Checksums**, **Redis Server Errors**, **PostgreSQL Error Responses**, and **Legacy SSHv1 Banners** |
| **Display Filter DSL** | Full compiler supporting `&&`/`and`, `\|\|`/`or`, `!`/`not`, `(...)`, `==`/`eq`, `!=`/`ne`, `>`/`gt`, `>=`/`ge`, `<`/`lt`, `<=`/`le`, `contains`, `startswith`, **IPv4 CIDR (`ip.addr == 10.40.0.0/16`)**, **Set membership (`redis.cmd in {"GET", "SET"}`)**, and canonical AST output across **55+ fields** |

---

## Display Filter Cookbook / 过滤语法示例

```text
(redis.is_error || pg.sqlstate == "40P01") && ip.addr == 10.40.0.0/16
ip.addr == 10.12.0.0/16 && tcp.port in {80, 443, 8080}
tls.ja4 startswith "t13d" || tls.alert == "certificate_expired"
ssh.legacy == true || (ipv6 && ip.ttl >= 64)
dhcp && dhcp.type == "NAK" || http2.error == "ENHANCE_YOUR_CALM"
tcp.retrans || tcp.zero_window || http.status >= 500
```

---

## Built-In Incident Captures (9 Scenarios) / 内置 9 套真实故障抓包样例

| Sample ID | Format | Highlights |
| :--- | :--- | :--- |
| `incident_http_502` | PCAPNG | DNS + 235 ms slow SYN-ACK RTT + TCP retransmission + Zero-Window stall + HTTP 502 + RST (5 diagnostics) |
| `tls_ja3_handshake` | PCAP | GREASE-protected TLS 1.3 ClientHello (`api.moonbitlang.cn`), JA3 + JA4 extraction, ServerHello negotiation |
| `syn_flood_security` | PCAP | ARP + ICMP baseline + 6-source spoofed SYN flood triggering Critical Security alert (star topology!) |
| `dns_nxdomain_storm` | PCAPNG | Healthy DNS lookup + 4 NXDOMAIN/SERVFAIL failures + HTTP/3 QUIC v1 Initial |
| `websocket_realtime` | PCAP | HTTP 101 Upgrade + RFC 6455 masked frames + out-of-order TCP recovery |
| `tls_fatal_cert_expired` | PCAPNG | TLS 1.3 ClientHello (JA3 & JA4) + Fatal `certificate_expired` alert + abrupt RST |
| `dhcp_http2_enterprise` | PCAPNG | DHCP DISCOVER/OFFER/REQUEST/ACK/NAK + HTTP/2 Preface, SETTINGS & `GOAWAY ENHANCE_YOUR_CALM` |
| `db_redis_postgres_outage` | PCAPNG | Redis `GET`/`SET` hitting `-OOM maxmemory` + PostgreSQL `SELECT`/`UPDATE` hitting `40P01 deadlock` + RST |
| `ssh_vlan_ipv6_corp` | PCAPNG | 802.1Q VLAN 100 SSH-2.0 + deprecated `SSH-1.99` security audit + IPv6 ICMPv6 ND + IPv6 HTTP |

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

# Inspect live branch coverage (93.3% library coverage)
moon test --target wasm-gc --enable-coverage
moon coverage analyze -- -f summary
```

### 2. Run the Library Quickstart Example & CLI

```bash
# Run the self-contained library quickstart demo (builds PCAP, compiles CIDR+Set filter, extracts JA4)
moon run --target wasm-gc examples/quickstart

# List all 9 built-in diagnostic captures
moon run cmd/main -- --list

# Export a Markdown postmortem report for the Redis + PostgreSQL outage
moon run cmd/main -- --sample db_redis_postgres_outage --markdown

# Filter with IPv4 CIDR subnet + database error fields
moon run cmd/main -- --sample db_redis_postgres_outage --filter 'redis.is_error || pg.sqlstate == "40P01"'

# Export strict RFC 8259 JSON report (with Follow-TCP stream_turns)
moon run cmd/main -- --sample incident_http_502 --json
```

### 3. Open the Zero-Upload Browser Studio v3

Visit [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/) directly, or rebuild & preview locally:

```bash
moon build --target js --release
cp _build/js/release/build/web_api/web_api.js docs/moonshark_engine.js
npx serve docs
```

---

## Package Structure & Measured Coverage / 17 模块结构

| Package | Responsibility | Coverage |
| :--- | :--- | :---: |
| `bytes/` | Zero-copy `ByteReader`/`ByteWriter`, hex/MAC/IPv4/IPv6/CIDR, RFC 1071 Checksum, **MD5 (100%)**, **SHA-256 (98.8%)** | **97.7%** |
| `pcap/` | Classic libpcap parser & writer (LE/BE, µs/ns precision, `LinkType`) | **96.5%** |
| `pcapng/` | PCAPNG block parser/writer (SHB/IDB/EPB/SPB) & unified format auto-detector | **84.0%** |
| `l2/` | Ethernet II, 802.1Q/802.1ad QinQ VLAN, Linux SLL v1/v2, Null Loopback, Raw IP, ARP/RARP | **98.9%** |
| `l3/` | IPv4 (checksum, DSCP/ECN, fragments), IPv6 (extension headers), ICMP & ICMPv6 | **92.4%** |
| `l4/` | TCP (9 flags, options, pseudo-header checksum) & UDP | **97.0%** |
| `dns/` | RFC 1035 DNS parser/builder with compression pointer decompression & loop-DoS guard | **89.6%** |
| `dhcp/` | RFC 2131 DHCPv4 parser/builder with TLV options decoding | **97.2%** |
| `http/` | HTTP/1.1, RFC 9113 HTTP/2 binary frames & errors, RFC 6455 WebSocket unmasking | **89.0%** |
| `tls/` | TLS 1.2/1.3 (SNI, ALPN, GREASE, JA3, FoxIO JA4, Alerts) & QUIC v1/v2 Long Header | **91.4%** |
| `db/` | **Redis RESP2/3 (91.1%)**, **PostgreSQL Wire v3 (95.9%)**, **RFC 4253 SSH Banner (100%)** | **94.8%** |
| `packet/` | Unified L2–L7 dissector producing byte-range-annotated protocol trees | **90.3%** |
| `flow/` | Stateful bidirectional TCP reassembler (RFC 1982), Follow-TCP `stream_turns`, 15 detectors | **96.8%** |
| `filter/` | Wireshark-style Display Filter DSL compiler (55+ fields, CIDR, `in {...}`, canonical AST) | **89.8%** |
| `samples/` | 9 RFC-valid diagnostic PCAP/PCAPNG incident capture generators | **97.4%** |
| `cmd/main/` + `examples/` | Executable CLI (`--json` / `--markdown` / `--filter`) + runnable `examples/quickstart` | Executable |
| `web_api/` + `docs/` | JS/ESM `foreign_library` export bridge + Zero-Upload Interactive Studio v3 | **91.3%** |

---

## Measured Footprint, Coverage & Throughput / 实测指标

Measured on MoonBit `v1.0.0-rc3+59b6157b9` (`--release`):

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release Binary (`cmd/main`)** | **172.9 KiB** (`177,087 bytes`) — complete 17-package engine + 9 embedded incident captures |
| **Wasm-GC Release Binary (`web_api`)** | **172.0 KiB** (`176,144 bytes`) |
| **End-to-End JS/ESM Pipeline Throughput** | **17,194 packets/sec** (`5,000` PCAPNG packets hex-decoded, dissected L2–L7, TCP-reassembled, 15-detector diagnosed & JSON-parsed in `290.8 ms` on Node.js) |
| **Automated Test Suite** | **181 / 181 tests passing** across `wasm-gc`, `wasm`, `js`, and `wasm-gc --release` |
| **Code Coverage (`moon coverage analyze`)** | **93.3% library & engine coverage** (`4,487 / 4,811`) / **91.8% total repo** (`4,487 / 4,888`) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** (`moon check --deny-warn`) |

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)).
