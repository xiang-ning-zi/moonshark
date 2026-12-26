# MoonShark v0.5 — 2-Minute Grand Finals Live Demo & Judge Q&A Guide

> **Live Studio URL**: https://xiang-ning-zi.github.io/moonshark/
> **Package Registry**: https://mooncakes.io/docs/xiang-ning-zi/moonshark (`moon add xiang-ning-zi/moonshark`)
> **Repository**: https://github.com/xiang-ning-zi/moonshark

---

## 1. 2-Minute Live Demo Script (Zero Setup Required)

### 0:00 – 0:30 | Deep Protocol Dissection (`tls_x509_hpack_ipfrag` — Default Landing)
1. Open **https://xiang-ning-zi.github.io/moonshark/** — loads `tls_x509_hpack_ipfrag` completely client-side with **0 bytes uploaded**.
2. Click **Frame #5 (`TLS Certificate`)** -> show the dedicated **`X.509 Certificate`** layer decoded purely in MoonBit ASN.1 DER (Subject/Issuer DN, SAN DNS names `pay.moonshark.io, api.moonshark.io`, Validity, Self-Signed, 64-hex SHA-256 Thumbprint).
3. Click **Frame #6 & #7 (`HTTP2 HEADERS`)** -> show **RFC 7541 HPACK Huffman-decompressed headers** (`:method: POST`, `:path: /v2/billing/settle`, `:status: 503`), then **Frame #8 (`HTTP`)** showing cleanly reassembled `Transfer-Encoding: chunked` JSON body, and **Frames #9–#10 (`IPv4-Frag`)** cleanly reassembled by the RFC 791 engine.
4. Open **「🚨 22类威胁与PKI/故障诊断」** -> see **PKI / X.509 Critical**, **HTTP/2 503 Application Error**, and **IPv4 Fragmentation Reassembled** alerts fired automatically.

### 0:30 – 1:05 | Red-Team Threat Detection & Database Outage Follow-TCP
1. Click **`PCAPNG · security_pentest_exfil`**:
   - Show **Health Grade `D (40/100)`**, **Nmap 6-port SYN scan**, **High-Entropy DNS Exfiltration** (pure-MoonBit Shannon entropy), and **Cleartext Bearer/Redis AUTH leaks**.
2. Click **`PCAPNG · db_redis_postgres_outage`** and open **「🔀 Follow TCP Stream 红蓝流重组」**:
   - Show Wireshark-style **Red/Blue** Redis OOM + PostgreSQL `40P01` deadlock conversation with **ASCII / Hex** toggle.

### 1:05 – 1:35 | Interactive SVG Visualizations + Live 2,000-Packet Benchmark
1. Open **「📊 时序图 · 拓扑图 · 流量曲线 · 压测」**:
   - Show the **Sequence Ladder SVG**, **Host Topology SVG** (click a host node to auto-filter), and **Packet Volume Sparkline**.
   - Click **「▶ 运行单文件 2,000 包全栈压测」**: generates and dissects a single 237 KiB mixed-protocol PCAPNG file live in-browser (**33,857 pkts/sec** on Node, ~14,000+ pkts/sec in headless browser).

### 1:35 – 2:00 | Real `tshark`-Style Disk CLI & 18 Third-Party Real Captures
```bash
# Read real unmodified tcpdump / rusticata captures directly from disk!
moon run --target wasm-gc cmd/main -- -r conformance/third_party/tcpdump_dhcp-option-108.pcapng
moon run --target wasm-gc cmd/main -- -r conformance/third_party/rusticata_test001-be.pcapng -Y "dhcp" -w sliced.pcapng
moon run --target wasm-gc cmd/main -- -r sliced.pcapng --markdown -o report.md
# Run all 232 cross-target tests including 18 unmodified real third-party captures
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## 2. Anticipated Technical Judge Q&A

- **Q: How do you prove protocol accuracy against real-world captures instead of only self-generated tests?**
  - `conformance/` runs **18 unmodified upstream `.pcap`/`.pcapng` files** from `rusticata/pcap-parser` (Apache-2.0/MIT) and `the-tcpdump-group/tcpdump` (BSD-3-Clause) across `wasm-gc`, `wasm`, and `js` on every CI run — verifying exact Big-Endian/Little-Endian parity, real DHCP/DNS/ICMPv6/BGP dissection, and zero-panic handling of real CVE/DoS captures (`dns-zlip-1.pcap`, `arp-too-long-tha.pcap`, `ipv6-bad-version.pcap`).
- **Q: Does adding `moonbitlang/x/fs` for real CLI disk I/O break zero-FFI or browser deployment?**
  - No! `moonbitlang/x/fs` is isolated strictly to `cmd/main` (CLI) and `conformance/` (test runner). All 18 core library packages and `web_api/` (`docs/moonshark_engine.js`) depend exclusively on `moonbitlang/core` with **zero `node:fs` imports**.
- **Q: How are ASN.1/X.509, HPACK Huffman, MD5, and SHA-256 verified without external crypto/compression libraries?**
  - RFC 7541 Appendix B Canonical Huffman table is mathematically generated from the 256 bit lengths (Kraft sum $= 2^{30}$, 0 mismatches) and verified against official **RFC 7541 §C.4** multi-request Dynamic Table & Huffman vectors; MD5 (RFC 1321) and SHA-256 (FIPS 180-4) pass official RFC/NIST vectors; X.509 DER & IPv4 fragment reassembly are verified on edge/hostile/out-of-order/overlap inputs.
