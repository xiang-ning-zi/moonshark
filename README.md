# 🦈 MoonShark v1.0

[![MoonShark CI](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml/badge.svg)](https://github.com/xiang-ning-zi/moonshark/actions/workflows/stable_check.yml)
[![mooncakes.io](https://img.shields.io/badge/mooncakes.io-xiang--ning--zi%2Fmoonshark%20v1.0.0-f59e0b.svg)](https://mooncakes.io/docs/xiang-ning-zi/moonshark)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)
[![Pure MoonBit](https://img.shields.io/badge/MoonBit-100%25%20Zero--FFI-38bdf8.svg)](https://www.moonbitlang.com/)

**100% Pure MoonBit, Zero-FFI Network, Database, IoT & Threat-Intelligence Packet Capture (PCAP / PCAPNG) Dissector — Wireshark-Style Follow-TCP Stream Reassembler, 20 Automated Anomaly & Security Detectors with Health Grading, 70+ Field CIDR/Set Display Filter DSL Compiler, 4-Format Exporter (`tshark` Filtered PCAPNG / Markdown / CSV / Mermaid), CLI, and Zero-Upload Interactive Studio.**

> **Live Zero-Upload Studio v1.0**: [https://xiang-ning-zi.github.io/moonshark/](https://xiang-ning-zi.github.io/moonshark/)
> **Official Package (`mooncakes.io`)**: [https://mooncakes.io/docs/xiang-ning-zi/moonshark](https://mooncakes.io/docs/xiang-ning-zi/moonshark) (`moon add xiang-ning-zi/moonshark`)
> **2-Minute Live Demo & Judge Q&A**: [docs/DEMO_GUIDE.md](docs/DEMO_GUIDE.md) | **Architecture Spec**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | **Changelog**: [CHANGELOG.md](CHANGELOG.md)
> **MoonBit Hackathon 2026–2027** | **18 Packages** | **214/214 Tests** (`wasm-gc` / `wasm` / `js`) | **93.6% Library Coverage** | **22,840 pkts/sec** | **0 Warnings**

---

## Why MoonShark? / 项目背景

When backend, SRE, or security engineers diagnose production outages with `.pcap` / `.pcapng` captures, those captures contain **cleartext Bearer tokens, SQL queries, Redis `AUTH` keys, MQTT passwords, and customer payloads**—making third-party cloud upload tools a non-starter, while desktop Wireshark is heavy to deploy across workstations and CI pipelines.

Meanwhile, the MoonBit package ecosystem (`mooncakes.io`) previously had **no native PCAP/PCAPNG capture parser or multi-layer network protocol dissector**.

**MoonShark v1.0** fills that ecosystem gap from a single 100% pure-MoonBit, zero-FFI codebase:
1. **Reusable `mooncakes.io` Library (18 Packages)**: Decoupled protocol dissectors covering **L2–L7 networking**, **Big Three production databases (Redis, PostgreSQL, MySQL)**, **IoT (MQTT)**, **Cloud-Native RPC (HTTP/2 + schemaless gRPC/Protobuf)**, and **Threat Intelligence (Shannon entropy DNS exfiltration, Nmap port scan, cleartext secret leak, JA3 + FoxIO JA4)**.
2. **Runnable CLI (`cmd/main`) + Library Quickstart (`examples/quickstart`) + Wireshark Fixtures (`examples/captures/`)**: Filter, slice captures into new `.pcapng` files, run single-file 2,000-packet benchmarks, and export JSON / Markdown / CSV / Mermaid reports (`205.2 KiB` Wasm-GC release binary).
3. **Zero-Upload Interactive Studio v1.0 (`docs/index.html`)**: Drag-and-drop any local `.pcap` / `.pcapng` (or explore **12 built-in production & red-team captures**) with **Capture Health Grading (`A+`..`F`)**, **Red/Blue Follow TCP Stream (ASCII/Hex)**, **Interactive SVG Sequence Ladder, Host Topology Graph & Packet Volume Sparkline**, **4-Format 1-Click Exports**, **Wireshark Keyboard Shortcuts**, **Dark/Light Theme**, and a **live single-file 2,000-packet benchmark**—**0 bytes leave your browser**.

---

## Architecture / 系统架构

```text
  PCAP / PCAPNG Bytes (Local File, Synthetic Stress Generator, or 12 Built-In Captures)
          │
          ▼
  ┌───────────────────┐     ┌──────────────────────────────────────────────────────────┐
  │ pcap / pcapng     │────▶│ packet (L2 -> L3 -> L4 -> L7 Dissector)                  │
  │ Unified Container │     │  • L2: Ethernet II, 802.1Q/1ad QinQ, SLL v1/2, ARP/RARP  │
  └───────────────────┘     │  • L3: IPv4 (+checksum), IPv6 (+ext headers), ICMPv4/v6  │
                            │  • L4: TCP (9 flags+options+checksum), UDP               │
                            │  • Web/Sec: DNS, DHCPv4, HTTP/1.1, HTTP/2, WS,           │
                            │             TLS 1.2/1.3 (JA3+JA4+Alerts), QUIC, SSH      │
                            │  • DB/Cloud: Redis RESP, PostgreSQL v3, MySQL, MQTT, gRPC│
                            └───────────────────────────┬──────────────────────────────┘
                                                        │
                   ┌────────────────────────────────────┴───────────────────────────────────┐
                   ▼                                                                        ▼
  ┌───────────────────────────────────────────┐          ┌────────────────────────────────────────────┐
  │ flow (Follow-TCP & 20 Threat Detectors)   │          │ filter (Wireshark Display Filter DSL)      │
  │  • RFC 1982 seq wraparound reassembly     │          │  • Lexer + Recursive-Descent Parser + AST  │
  │  • Red/Blue Follow-TCP stream_turns       │          │  • IPv4 CIDR (10.40.0.0/16) & in {...}     │
  │  • Capture Health Score (0..100, A+..F)   │          │  • 70+ typed fields (incl. dns.high_entropy│
  │  • Port Scan, DNS Entropy Exfil, Secret   │          │    mysql.*, mqtt.*, grpc.*, frame.anomaly) │
  │    Leaks, DB/TLS/HTTP2/DHCP/TCP Faults    │          └────────────────────────────────────────────┘
  └────────────────┬──────────────────────────┘                                         │
                   └─────────────────────────────────┬──────────────────────────────────┘
                                                     ▼
          ┌──────────────────────────────────────────────────────────────────────────────────┐
          │ MoonShark Facade (JSON · Filtered PCAPNG · Markdown · CSV · Mermaid · Studio)    │
          └──────────────────────────────────────────────────────────────────────────────────┘
```

---

## Protocol & Threat-Intelligence Matrix / 全栈协议与 20 类诊断覆盖

| Domain | Supported Protocols & Capabilities |
| :--- | :--- |
| **Crypto & Math (Zero FFI)** | Zero-copy `ByteReader` / `ByteWriter`, RFC 1071 Checksums, **RFC 1321 MD5 (100% cov)**, **FIPS 180-4 SHA-256 (98.8% cov)**, **Shannon Entropy** (`bits/char`), IPv4 CIDR matcher, RFC 5952 IPv6 |
| **Capture Containers** | Classic **PCAP** (LE/BE, µs/ns), **PCAPNG** (SHB/IDB/EPB/SPB, `if_tsresol`, comments), **Filtered PCAPNG Slicing (`export_filtered_pcapng`)** |
| **Network Core (L2–L4)** | Ethernet II, stacked **802.1Q / 802.1ad QinQ VLAN**, Linux SLL v1/v2, Null Loopback, Raw IP, ARP/RARP, IPv4 (+checksum/DSCP/ECN/fragments), IPv6 (+extension chain), ICMP/ICMPv6, TCP (9 flags, MSS/WS/SACK/TS), UDP |
| **Web, Infra & Crypto (L7)** | DNS (+32-hop pointer-loop DoS guard), DHCPv4 (DORA/NAK + TLV), HTTP/1.1, HTTP/2 (`GOAWAY`/`RST_STREAM`), WebSocket (RFC 6455 XOR unmask), TLS 1.2/1.3 (SNI/ALPN/GREASE/**JA3**/**FoxIO JA4**/Alerts), QUIC v1/v2, SSH Banner (RFC 4253) |
| **DB, IoT & Cloud-Native (L7)** | **Redis RESP2/3**, **PostgreSQL Wire v3**, **MySQL Wire**, **MQTT v3.1.1/v5.0**, **Schemaless gRPC/Protobuf over HTTP/2** |
| **20 Automated Diagnostics** | Slow Handshake · Retransmissions · Out-of-Order · Zero-Window · RST · SYN Flood · HTTP 5xx · HTTP/2 Errors · TLS Fatal Alerts · DHCP NAK · DNS Error Storm · Bad Checksums · Redis Errors · PostgreSQL Errors · Legacy SSHv1 · **MySQL Errors** · **MQTT Refusals** · **Cleartext Secret/Token Leaks** · **High-Entropy DNS Exfiltration** · **Nmap TCP Port Scan** |
| **70+ Field Display Filter DSL** | `&&`/`and`, `\|\|`/`or`, `!`/`not`, `(...)`, comparisons, `contains`, `startswith`, **IPv4 CIDR (`ip.addr == 10.40.0.0/16`)**, **Set membership (`tcp.port in {80, 443}`)**, **`dns.high_entropy`**, **`frame.anomaly`**, and canonical AST serializer |

---

## Display Filter Cookbook / 过滤语法速查

```text
dns.high_entropy == true || mqtt.cleartext_pwd == true || ssh.legacy == true
(redis.is_error || pg.sqlstate == "40P01" || mysql.is_error) && ip.addr == 10.0.0.0/8
grpc && grpc.fields >= 3
ip.addr == 10.12.0.0/16 && tcp.port in {80, 443, 8080} && frame.anomaly == true
tls.ja4 startswith "t13d" || tls.alert == "certificate_expired"
```

---

## Built-In Captures (12 Real-World Scenarios) & Wireshark Fixtures

| Sample ID | Format | Health | Highlights |
| :--- | :---: | :---: | :--- |
| `security_pentest_exfil` | PCAPNG | **D (40)** | Nmap 6-port SYN scan + high-entropy DNS tunneling + HTTP Bearer & Redis `AUTH` secret leaks |
| `incident_http_502` | PCAPNG | **D (30)** | DNS + 235 ms SYN-ACK RTT + Retransmission + Zero-Window + HTTP 502 + RST |
| `db_redis_postgres_outage` | PCAPNG | **C (50)** | Redis `-OOM maxmemory` + PostgreSQL `40P01 deadlock` + RST + Red/Blue Follow-TCP |
| `mysql_mqtt_iot_breach` | PCAPNG | **C (50)** | MySQL `#1205 Lock wait timeout` + MQTT cleartext password + `CONNACK Not Authorized` |
| `tls_fatal_cert_expired` | PCAPNG | **B (70)** | TLS 1.3 ClientHello (JA3 + JA4) + Fatal `certificate_expired` alert + RST |
| `dhcp_http2_enterprise` | PCAPNG | **B (70)** | DHCP DORA + `NAK` + HTTP/2 Preface, SETTINGS & `GOAWAY ENHANCE_YOUR_CALM` |
| `syn_flood_security` | PCAP | **B (80)** | ARP + ICMP baseline + 6-source spoofed SYN flood (star attack topology) |
| `dns_nxdomain_storm` | PCAPNG | **A (90)** | Healthy DNS + 4 NXDOMAIN/SERVFAIL failures + HTTP/3 QUIC v1 Initial |
| `websocket_realtime` | PCAP | **A (90)** | HTTP 101 Upgrade + RFC 6455 masked frames + out-of-order TCP recovery |
| `ssh_vlan_ipv6_corp` | PCAPNG | **A (90)** | 802.1Q VLAN 100 + SSH-2.0 & deprecated `SSH-1.99` audit + IPv6 ICMPv6 + IPv6 HTTP |
| `tls_ja3_handshake` | PCAP | **A+ (100)** | Clean GREASE-protected TLS 1.3 handshake (`api.moonbitlang.cn`) with JA3 + JA4 |
| `grpc_protobuf_microservices` | PCAPNG | **A+ (100)** | Cloud-native HTTP/2 + schemaless gRPC/Protobuf RPC field extraction |

> Binary `.pcapng` fixtures are included in `examples/captures/` so anyone can open them directly in desktop **Wireshark** to cross-verify byte-for-byte RFC compliance.

---

## Quick Start / 快速上手

### 0. Install from `mooncakes.io`

```bash
moon add xiang-ning-zi/moonshark
```

### 1. Run Full Multi-Target Verification & Coverage Audit

```bash
moon check --deny-warn
moon test --target wasm-gc
moon test --target wasm
moon test --target js

# Inspect exact branch coverage (93.6% library coverage)
moon test --target wasm-gc --enable-coverage
moon coverage analyze -- -f summary
```

### 2. Run Library Example, CLI Exporters & 2,000-Packet Stress Benchmark

```bash
# Runnable library quickstart demo
moon run --target wasm-gc examples/quickstart

# Single-file 2,000-packet stress benchmark
moon run --target wasm-gc cmd/main -- --bench 2000

# Export Markdown postmortem, CSV table, Mermaid sequence, or JSON report
moon run cmd/main -- --sample security_pentest_exfil --markdown
moon run cmd/main -- --sample db_redis_postgres_outage --csv
moon run cmd/main -- --sample grpc_protobuf_microservices --mermaid
moon run cmd/main -- --sample incident_http_502 --filter 'ip.addr == 10.12.0.0/16 && frame.anomaly == true' --json
```

---

## Measured Footprint, Coverage & Throughput / 实测指标

Measured on MoonBit `v1.0.0-rc3+59b6157b9` (`--release`):

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release Binary (`cmd/main`)** | **205.2 KiB** (`210,135 bytes`) — complete 18-package engine + 12 embedded captures |
| **Wasm-GC Release Binary (`web_api`)** | **203.9 KiB** (`208,770 bytes`) |
| **Single-File 2,000-Packet Stress Throughput** | **22,840 packets/sec** (`236.9 KiB` single PCAPNG file generated, dissected L2–L7, TCP-reassembled & 20-detector diagnosed in **`87.6 ms`** on Node.js) |
| **Automated Test Suite** | **214 / 214 tests passing** across `wasm-gc`, `wasm`, `js`, and `wasm-gc --release` (incl. **100-iteration deterministic binary fuzzer** & **1,000-packet stress test**) |
| **Code Coverage (`moon coverage analyze`)** | **93.6% library & engine coverage** (`5,294 / 5,655`) / **92.0% total repo** (`5,294 / 5,757`) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** (`moon check --deny-warn`) |

---

## License

Licensed under the **Apache License 2.0** ([LICENSE](LICENSE)).
