# 🦈 MoonShark

**Pure MoonBit, Zero-FFI Network Packet Capture (PCAP / PCAPNG) Dissector, Stateful TCP Stream Reassembler, Wireshark-Style Display Filter DSL Compiler, and Zero-Upload Browser Studio.**

> **MoonBit Online Open-Source Hackathon 2026–2027** | 100% Pure MoonBit | Zero External FFI | Multi-Target (`wasm-gc` / `wasm` / `js` / `native`) | Apache-2.0

---

## Why MoonShark? / 项目背景

When backend, SRE, or security engineers diagnose production outages with `.pcap` / `.pcapng` captures, those captures contain sensitive cookies, bearer tokens, internal hostnames, and customer payloads—making third-party cloud analysis tools a non-starter, while installing desktop Wireshark on every workstation or CI runner is heavy.

Meanwhile, the MoonBit package ecosystem (`mooncakes.io`) previously had **no native PCAP/PCAPNG capture parser or multi-layer network protocol dissector**.

**MoonShark** solves both problems from a single pure-MoonBit codebase:
1. **Reusable `mooncakes.io` Library**: Cleanly decoupled packages (`bytes`, `pcap`, `pcapng`, `l2`, `l3`, `l4`, `dns`, `http`, `tls`, `packet`, `flow`, `filter`, `samples`) with zero C/JS FFI and zero compiler warnings.
2. **Runnable CLI**: Inspect, filter, diagnose, and export JSON reports from terminal or CI pipelines.
3. **Zero-Upload Browser Studio (`docs/index.html`)**: Drag-and-drop any local `.pcap` / `.pcapng` capture (or click 1 of 5 built-in incident captures) and inspect packets, collapsible protocol trees, byte-linked hex dumps, TCP flows, and automated anomaly diagnostics entirely client-side—**0 bytes leave your browser**.

---

## Architecture / 系统架构

```text
  PCAP / PCAPNG Bytes
          │
          ▼
  ┌───────────────────┐     ┌────────────────────────────────────────┐
  │ pcap / pcapng     │────▶│ packet (L2 -> L3 -> L4 -> L7 Pipeline) │
  │ Unified Container │     │  • L2: Ethernet II, 802.1Q, SLL, ARP   │
  └───────────────────┘     │  • L3: IPv4 (+checksum), IPv6, ICMP    │
                            │  • L4: TCP (+options), UDP (+checksum) │
                            │  • L7: DNS, HTTP/1.1, WS, TLS/JA3, QUIC│
                            └───────────────────┬────────────────────┘
                                                │
                   ┌────────────────────────────┴────────────────────────────┐
                   ▼                                                         ▼
  ┌──────────────────────────────────┐          ┌─────────────────────────────────────┐
  │ flow (Stateful TCP & Diagnostics)│          │ filter (Wireshark Display Filter)   │
  │  • Bidirectional 5-tuple tracker │          │  • Lexer + Recursive-Descent Parser │
  │  • RFC 1982 seq stream reassembly│          │  • AST Evaluator (== != >= contains)│
  │  • RTT, Retrans, OOO, ZeroWin    │          │  • Column-accurate syntax errors    │
  │  • SYN Flood, DNS Storm, HTTP5xx │          └─────────────────────────────────────┘
  └────────────────┬─────────────────┘                             │
                   └──────────────────────┬────────────────────────┘
                                          ▼
          ┌──────────────────────────────────────────────────────────────┐
          │ MoonShark Public Facade (Library + JSON + CLI + Web Studio)  │
          └──────────────────────────────────────────────────────────────┘
```

---

## Protocol & Diagnostic Coverage / 协议与诊断覆盖

| Layer / Domain | Supported Protocols & Capabilities |
| :--- | :--- |
| **Capture Containers** | Classic **PCAP** (LE/BE, µs/ns magic), **PCAPNG** (SHB, IDB with `if_tsresol`, EPB, SPB, options & comments), automatic format detection |
| **Link Layer (L2)** | Ethernet II, stacked IEEE **802.1Q / 802.1ad (QinQ)** VLANs, Linux SLL v1/v2, BSD/macOS Null Loopback, Raw IP, **ARP** (RFC 826) |
| **Network Layer (L3)** | **IPv4** (RFC 791 + live RFC 1071 checksum verification), **IPv6** (RFC 8200 + extension header walking), **ICMP** & **ICMPv6** |
| **Transport Layer (L4)** | **TCP** (RFC 9293 flags, MSS / Window Scale / SACK / Timestamp options, IPv4 pseudo-header checksum), **UDP** (RFC 768) |
| **Application Layer (L7)** | **DNS** (RFC 1035 with compression pointer decompression & loop-DoS guard), **HTTP/1.1**, **WebSocket** (RFC 6455 XOR unmasking), **TLS 1.2/1.3** (SNI, ALPN, Cipher Suites, GREASE filter, pure-MoonBit MD5 **JA3** hash), **QUIC v1/v2** Long Header |
| **Stateful Flow & Diagnostics** | Bidirectional TCP stream reassembly, SYN/SYN-ACK RTT calculation, automated detection of **Retransmissions**, **Out-of-Order segments**, **Zero-Window Stalls**, **Abrupt RSTs**, **Slow Handshakes**, **TCP SYN Floods**, **DNS NXDOMAIN/SERVFAIL Storms**, **HTTP 5xx Errors**, and **Checksum Errors** |
| **Display Filter DSL** | Full compiler supporting `&&` / `and`, `\|\|` / `or`, `!` / `not`, `(...)`, `==`, `!=`, `>`, `>=`, `<`, `<=`, `contains`, `startswith` across 35+ protocol fields |

---

## Display Filter Examples / 过滤语法示例

```text
tcp.port == 443 && tls.sni contains "moonbitlang"
tcp.retrans || tcp.zero_window || tcp.flags.rst
http.status >= 500 && ip.addr == 10.12.4.88
dns.rcode == 3 || dns.rcode == 2
(ws || quic) && frame.len > 60
```

---

## Quick Start / 快速上手

### 1. Run Full Test Suite (Multi-Target)

```bash
moon check
moon test --target wasm-gc
moon test --target js
```

### 2. Run the CLI

```bash
# List all 5 built-in incident captures
moon run cmd/main -- --list

# Analyze the HTTP 502 outage scenario (PCAPNG)
moon run cmd/main -- --sample incident_http_502

# Filter TLS 1.3 handshake by SNI
moon run cmd/main -- --sample tls_ja3_handshake --filter 'tls.sni contains "moonbitlang"'

# Export structured JSON report
moon run cmd/main -- --sample syn_flood_security --json
```

### 3. Open the Zero-Upload Browser Studio

Build the compiled MoonBit browser bundle and serve `docs/`:

```bash
moon build --target js --release
cp _build/js/release/build/web_api/web_api.js docs/moonshark_engine.js
npx serve docs
```

Or open the deployed GitHub Pages Studio directly in your browser.

---

## Package Structure / 模块结构

| Package | Responsibility |
| :--- | :--- |
| `bytes/` | Zero-copy `ByteReader`, `ByteWriter`, hex/MAC/IPv4/RFC 5952 IPv6 codecs, RFC 1071 Internet Checksum, RFC 1321 MD5 |
| `pcap/` | Classic libpcap parser & writer (LE/BE, microsecond & nanosecond precision) |
| `pcapng/` | PCAPNG block parser/writer (SHB/IDB/EPB/SPB) & unified format auto-detector |
| `l2/` | Ethernet II, 802.1Q VLAN, Linux SLL, Null Loopback, Raw IP, ARP dissectors |
| `l3/` | IPv4, IPv6 (with extension headers), ICMP & ICMPv6 dissectors |
| `l4/` | TCP (flags, options, pseudo-header checksum) & UDP dissectors |
| `dns/` | RFC 1035 DNS parser/builder with compression pointer decompression & loop protection |
| `http/` | HTTP/1.1 request/response & RFC 6455 WebSocket unmasking dissectors |
| `tls/` | TLS 1.2/1.3 ClientHello/ServerHello (SNI/ALPN/JA3) & QUIC v1/v2 Initial dissectors |
| `packet/` | Unified L2–L7 dissector producing byte-range-annotated protocol trees |
| `flow/` | Stateful bidirectional TCP reassembler, RTT tracker & automated anomaly diagnostics |
| `filter/` | Wireshark-style Display Filter DSL lexer, recursive-descent AST parser & evaluator |
| `samples/` | 5 RFC-valid diagnostic PCAP/PCAPNG incident capture generators |
| `cmd/main/` | Executable CLI analyzer |
| `web_api/` | JS/ESM export bridge compiled directly from MoonBit |
| `docs/` | Zero-upload interactive Browser Studio (GitHub Pages ready) |

---

## Measured Footprint & Throughput / 实测体积与性能

Measured on MoonBit `v1.0.0-rc3` (`--release`):

| Metric | Measured Result |
| :--- | :--- |
| **Wasm-GC Release Binary (`cmd/main`)** | **126 KiB** (`128,950 bytes`) — full PCAP/PCAPNG + L2–L7 dissectors + TCP flow tracker + Display Filter DSL + 5 built-in captures |
| **End-to-End JS/ESM Pipeline Throughput** | **~9,905 packets/sec** (5,000 PCAPNG packets parsed, L2–L7 dissected, stateful TCP analyzed, Display Filter compiled & evaluated, and serialized to full JSON in `504.8 ms` on Node.js) |
| **Compiler Diagnostics** | **0 warnings, 0 errors** across all 15 packages (`wasm-gc` & `js` targets) |
| **Automated Test Suite** | **39 / 39 tests passing** on both `wasm-gc` and `js` targets |

---

## License

Licensed under the **Apache License 2.0** (`LICENSE`).
