# MoonShark v1.0 — 2-Minute Grand Finals Live Demo & Judge Q&A Guide

> **Live Studio URL**: https://xiang-ning-zi.github.io/moonshark/
> **Package Registry**: https://mooncakes.io/docs/xiang-ning-zi/moonshark (`moon add xiang-ning-zi/moonshark`)
> **Repository**: https://github.com/xiang-ning-zi/moonshark

---

## 1. 2-Minute Live Demo Script (Zero Setup Required)

### 0:00 – 0:25 | Red-Team Threat Detection (`security_pentest_exfil`)
1. Open **https://xiang-ning-zi.github.io/moonshark/** — it loads `security_pentest_exfil` by default completely client-side with **0 bytes uploaded**.
2. Point out the **Health Grade `D (40/100)`** badge and switch to **「🚨 20类威胁与故障诊断」**:
   - **Nmap TCP Port Scan** (`198.51.100.77 -> 10.70.0.10`, 6 distinct ports);
   - **High-Entropy DNS Exfiltration Tunneling** (pure-MoonBit Shannon entropy `> 4.0 bits/char`);
   - **Cleartext Credential Leak** (HTTP `Authorization: Bearer ...` + `api_key=...` + Redis `AUTH`).
3. Click **`Frame #7`** right inside the diagnostic alert -> jumps straight to the DNS packet tree & synchronized Hex highlight.

### 0:25 – 0:55 | Backend Database Outage + Red/Blue Follow TCP Stream
1. Click **`PCAPNG · db_redis_postgres_outage`** and open **「🔀 Follow TCP Stream 红蓝流重组」**:
   - Show Wireshark-style **Red (`Client → Server`) / Blue (`Server → Client`)** conversation for Redis (`GET` / `SET` / `-OOM maxmemory`) and PostgreSQL (`SELECT` / `UPDATE` / `ERROR [40P01] deadlock detected`).
   - Toggle **ASCII / Hex** live.
2. Click **`PCAPNG · grpc_protobuf_microservices`** -> show **schemaless gRPC/Protobuf decoding** over HTTP/2 (`#1="checkout-svc"`, `#2="ord-2026-99812"`, `#1="APPROVED"`) with **Health Grade `A+ (100/100)`**.

### 0:55 – 1:30 | Interactive SVG Visualizations + Single-File 2,000-Packet Live Benchmark
1. Open **「📊 时序图 · 拓扑图 · 流量曲线 · 压测」**:
   - Show the **Interactive Sequence Ladder SVG**, **Host Communication Topology Graph SVG** (click a host node to auto-filter `ip.addr == ...`), and **Packet Volume Timeline Sparkline**.
   - Click **「▶ 运行单文件 2,000 包全栈压测」**: generates and fully dissects a single 237 KiB mixed-protocol PCAPNG file right inside the browser at **~22,000+ packets/sec**!

### 1:30 – 2:00 | Display Filter DSL + 4-Format Exports + CLI / Wireshark Interop
1. Click **「CIDR + 集合 in」** quick filter -> highlight the live **Compiled AST** badge.
2. Click **「✂ 切包 .pcapng」** (like `tshark -Y ... -w` right in browser), **「📝 Markdown」**, **「📊 CSV」**, or **「🧜 Mermaid」**.
3. Show CLI + Wireshark cross-verification:
   ```bash
   moon run --target wasm-gc examples/quickstart
   moon run --target wasm-gc cmd/main -- --bench 2000
   # Open examples/captures/security_pentest_exfil.pcapng in desktop Wireshark to verify byte-for-byte RFC compliance!
   ```

---

## 2. Anticipated Technical Judge Q&A

- **Q: Why zero FFI instead of binding `libpcap` / `tshark`?**
  - Zero FFI guarantees identical deterministic execution across `wasm-gc`, `wasm`, and `js`, keeps the full 18-package Wasm-GC release binary at just **205.2 KiB**, enables true zero-upload browser execution for sensitive captures, and makes `xiang-ning-zi/moonshark` immediately reusable by any `mooncakes.io` consumer without native toolchain headaches.
- **Q: How do you prevent panics or DoS on malformed/untrusted captures?**
  - All parsers use bounds-checked zero-copy `ByteReader` cursors with explicit structural caps (DNS 32-hop pointer cycle guard, 64 MiB PCAP record limit, 4-tag VLAN stack cap, 8-header IPv6 extension cap), verified by a **100-iteration deterministic binary fuzzer** (50 random buffers + 50 bit-flipped/truncated real frames) that proves 0 panics and exact byte-span invariants (`offset + length <= frame_len`).
- **Q: How are cryptographic hashes & entropy verified without stdlib/FFI crypto?**
  - RFC 1321 MD5 (100% coverage), FIPS 180-4 SHA-256 (98.8% coverage), RFC 1071 Internet & IPv4/IPv6 pseudo-header checksums, and Shannon entropy (`ln` via range reduction + atanh series, 93.8% coverage) are verified against official RFC/NIST/mathematical reference vectors across all 3 compilation targets.
