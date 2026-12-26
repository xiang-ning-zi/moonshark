# Changelog

All notable changes to **MoonShark** are documented in this file.

## [0.4.0] - 2026-12-26 (Grand Finals Edition)

### Added
- **Cloud-Native, IoT & Threat-Intel Protocols (`cloud/` + `bytes/entropy.mbt`)**:
  - **MySQL Wire Protocol (`cloud/mysql.mbt`)**: Server Greeting, `COM_QUERY`, `COM_PING`, `COM_QUIT`, `OK_Packet`, and `ERR_Packet` (error code, SQLSTATE, message).
  - **MQTT v3.1.1 / v5.0 IoT (`cloud/mqtt.mbt`)**: Variable-byte remaining length, `CONNECT` (client ID, username, cleartext password detection), `CONNACK` reason codes, `PUBLISH` (QoS 0/1/2, topic, payload), `SUBSCRIBE`, `PINGREQ`, `DISCONNECT`.
  - **Schemaless gRPC / Protobuf over HTTP/2 (`cloud/grpc.mbt`)**: Decodes gRPC length-prefixed frames inside HTTP/2 `DATA` frames and extracts Protobuf wire fields (`varint`, `fixed64`, `length-delimited` UTF-8/bytes, `fixed32`) without requiring a `.proto` schema.
  - **Pure-MoonBit Shannon Entropy (`bytes/entropy.mbt`)**: Zero-FFI base-2 Shannon entropy for DGA and DNS exfiltration detection.
- **20 Automated Threat-Intel & Fault Detectors + Capture Health Grading (`flow/`)**:
  - Added MySQL Error Responses, MQTT Auth Refusals, Cleartext Credential/Token Leaks (HTTP `Authorization` Basic/Bearer, `X-API-Key`, URI secrets, Redis `AUTH`, MQTT cleartext password), High-Entropy DNS Exfiltration Tunneling (`>= 3.5 bits/char`), and Nmap-style TCP Port Scan Reconnaissance (`>= 5` distinct ports).
  - Added quantitative `health_score` (`0..100`) and `health_grade` (`A+`..`F`).
- **70+ Display Filter Fields, 4 Export Formats & Single-Capture Stress Harness**:
  - Added `mysql.*`, `mqtt.*`, `grpc.*`, `dns.high_entropy`, and `frame.anomaly` filter fields.
  - Added RFC 4180 CSV exporter (`format_csv_report`), Mermaid `sequenceDiagram` exporter (`format_mermaid_sequence`), and `generate_synthetic_capture(n)` single-file multi-thousand-packet stress generator (`cmd/main --bench`).
  - Added 3 real desktop-Wireshark-verifiable binary `.pcapng` fixtures under `examples/captures/`.
- **Studio v1.0 (`docs/index.html`) & Grand Finals Documentation (`docs/DEMO_GUIDE.md`)**:
  - Capture Health Grade gauge, Packet Byte-Volume Timeline Sparkline SVG, CSV & Mermaid 1-click export buttons, Dark/Light theme toggle, Wireshark keyboard shortcuts (`↑`/`↓`, `/`, `Esc`), and live single-file 2,000-packet stress benchmark (**22,840 packets/sec**).
- **Testing & Quality Milestone**:
  - **214 / 214 cross-target tests** (`wasm-gc`, `wasm`, `js`, `--release`) including a **100-iteration deterministic binary fuzzer** and **1,000-packet single-capture stress test**, achieving **93.6% library coverage** (`5,294 / 5,655`) with **0 compiler warnings**.

## [0.3.0] - 2026-12-26

### Added
- **Production Database & Infrastructure Protocol Package (`db/`)**:
  - **Redis RESP2/RESP3 (`db/redis.mbt`)**: Decodes client commands (`GET`, `SET`, `HGETALL`, `PING`, etc.), simple/bulk/integer/array replies, and error replies (`-OOM`, `-WRONGTYPE`, `-NOAUTH`, `-ERR`).
  - **PostgreSQL Wire Protocol v3 (`db/postgres.mbt`)**: Decodes `Startup`, `Query`, `Parse`, `Bind`, `Execute`, `CommandComplete`, `ReadyForQuery`, `Authentication`, `RowDescription`, `DataRow`, `Terminate`, and Backend `ErrorResponse` (Severity, SQLSTATE, Error Message).
  - **RFC 4253 SSH Banner (`db/ssh.mbt`)**: Extracts protocol version & software string and detects deprecated legacy `SSH-1.x` / `SSH-1.99` endpoints.
- **15 Automated Anomaly Detectors & 9 Built-In Incident Captures**:
  - Added **Redis Server Errors** (Critical), **PostgreSQL Error Responses** (Critical), and **Legacy SSHv1 Banner** (Warning) detectors.
  - Added `db_redis_postgres_outage` (Redis maxmemory OOM + PostgreSQL `40P01` deadlock + RST) and `ssh_vlan_ipv6_corp` (802.1Q VLAN 100 + IPv6/ICMPv6 + IPv6 HTTP + legacy SSH-1.99 audit).
- **Wireshark Follow TCP Stream, `tshark`-Style Filtered PCAPNG Export & Markdown Reports**:
  - Added chronological `StreamTurn` capture (`stream_turns`) to `TcpFlow` and JSON serialization.
  - Added `export_filtered_pcapng(data, filter_query)` to slice any capture by display filter into a fresh RFC-valid `.pcapng` file.
  - Added `format_markdown_report(report)` and CLI `--markdown` flag for instant GitHub/Feishu incident postmortem reports.
  - Extended Display Filter DSL to **55+ fields** (`redis.*`, `pg.*`, `ssh.*`).
- **Studio v3 (`docs/index.html`)**:
  - Wireshark-style **Red/Blue Follow TCP Stream** viewer with **ASCII / Hex** toggle and 1-click Copy.
  - **Interactive Network Host Topology Graph (SVG)** highlighting anomalous/attack links with click-to-filter host selection.
  - One-click **Filtered `.pcapng` Export** (`tshark -Y ... -w`) and **Markdown Incident Report Export**.
- **Test & Coverage Milestone**:
  - Expanded suite to **181 / 181 cross-target tests** (`wasm-gc`, `wasm`, `js`, `--release`) achieving **93.3% library coverage** (`4,487 / 4,811`) with **0 compiler warnings**.

## [0.2.0] - 2026-12-26

### Added
- **Pure-MoonBit Cryptography & CIDR (`bytes/`)**: FIPS 180-4 SHA-256 (`sha256_bytes`, `sha256_hex`, `sha256_ascii_hex`) and IPv4 CIDR subnet matching (`parse_ipv4_cidr`, `ipv4_in_cidr`).
- **New Protocol Dissectors**:
  - `dhcp/`: RFC 2131 DHCPv4 parser & builder decoding DORA/NAK message types and standard TLV options (subnet mask, router, multi-DNS, hostname, lease time, server ID).
  - `http/http2.mbt`: RFC 9113 HTTP/2 connection preface & binary frame dissector with `GOAWAY` / `RST_STREAM` error code decoding.
  - `tls/tls.mbt`: FoxIO **JA4** SHA-256 TLS ClientHello fingerprinting (order- and GREASE-invariant) plus Warning & Fatal TLS Alert decoding.
- **Display Filter DSL v2 (`filter/`)**:
  - IPv4 CIDR subnet comparison (`ip.addr == 10.12.0.0/16`, `ip.src != 10.12.4.0/24`).
  - Set membership operator (`tcp.port in {80, 443, 8080}`, `http2.type in {"SETTINGS", "GOAWAY"}`).
  - Canonical AST serializer (`Expr::to_canonical()`), exposed in `AnalysisReport.filter_ast` and JSON export.
  - New fields: `dhcp.*`, `http2.*`, `tls.ja4`, `tls.alert`, `tls.alert.level`, `ip.checksum_valid`, `tcp.checksum_valid`.
- **12 Automated Anomaly Detectors & 7 Built-In Captures (`flow/`, `samples/`)**:
  - Added TLS Fatal Alert, HTTP/2 `GOAWAY`/`RST_STREAM` error, and DHCP `NAK` detectors.
  - Added `tls_fatal_cert_expired` and `dhcp_http2_enterprise` PCAPNG scenarios.
- **Interactive Browser Studio v2 (`docs/index.html`)**:
  - Interactive **SVG Packet Sequence Ladder Diagram** with click-to-inspect frame navigation and red/orange anomaly highlighting.
  - Protocol distribution horizontal bar chart.
  - One-click **5,000-packet live in-browser benchmark**.
  - Live compiled filter AST readout and clickable diagnostic frame chips.
- **Verification, Examples & CI**:
  - Expanded test suite from 39 to **128 cross-target tests** (`wasm-gc`, `wasm`, `js`, `--release`) achieving **90.4% library coverage** (`moon coverage analyze`) and strict RFC 8259 JSON verification via `@json.parse`.
  - Added runnable library example `examples/quickstart` (`moon run --target wasm-gc examples/quickstart`).
  - Added multi-OS GitHub Actions CI (`ubuntu-latest`, `macos-latest`, `windows-latest`) + Studio ESM smoke test and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## [0.1.0] - 2026-12-25

### Added
- Initial pure-MoonBit, zero-FFI architecture across 15 packages (`bytes`, `pcap`, `pcapng`, `l2`, `l3`, `l4`, `dns`, `http`, `tls`, `packet`, `flow`, `filter`, `samples`, `cmd/main`, `web_api`).
- Classic PCAP (LE/BE, µs/ns) & PCAPNG (SHB/IDB/EPB/SPB) parsers and writers.
- L2–L7 protocol dissectors: Ethernet II, stacked 802.1Q/802.1ad VLAN, Linux SLL v1/v2, Null Loopback, Raw IP, ARP, IPv4 (+checksum), IPv6 (+extension headers), ICMP/ICMPv6, TCP (+options/checksum), UDP, DNS (+compression pointer loop guard), HTTP/1.1, WebSocket (RFC 6455 unmasking), TLS 1.2/1.3 (SNI/ALPN/JA3), QUIC v1/v2.
- Stateful bidirectional TCP flow tracker with RFC 1982 sequence reassembly and 9 automated anomaly detectors.
- Wireshark-style Display Filter DSL compiler, CLI tool, 5 built-in incident captures, and Zero-Upload Browser Studio v1.
