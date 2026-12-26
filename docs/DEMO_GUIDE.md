# MoonShark v0.8 — 2-Minute Live Demo & Judge Q&A Guide

> **Live Studio v0.8**: https://xiang-ning-zi.github.io/moonshark/
> **Package Registry**: https://mooncakes.io/docs/xiang-ning-zi/moonshark (`moon add xiang-ning-zi/moonshark`)
> **Repository**: https://github.com/xiang-ning-zi/moonshark

---

## 1. 2-Minute Live Demo Script (Zero Setup Required)

### 0:00 – 0:30 | Pure-MoonBit RFC 9001 QUIC v1 / HTTP3 Decryption (`quic_v1_http3_decrypted`)
1. Open **https://xiang-ning-zi.github.io/moonshark/** — loads `quic_v1_http3_decrypted` locally in the browser with **0 bytes uploaded**.
2. Inspect **Frame #3** and **Frame #4** (the official 1,200-byte **IETF RFC 9001 Appendix A.2** vector): MoonShark derives Initial keys via pure-MoonBit HKDF-SHA256, strips AES-128-ECB Header Protection, decrypts & authenticates the payload with AES-128-GCM, and reveals the hidden inner TLS 1.3 `ClientHello` (**SNI `h3.moonbitlang.cn` / `example.com`**, **ALPN `h3` / `alpn`**, **JA3 / FoxIO JA4**) with byte-level synchronized Hex highlighting.
3. Click any **`🔍`** button in the Protocol Tree (e.g. `SNI` or `RFC 9001 Decryption`) to instantly generate and apply a typed Wireshark filter.

### 0:30 – 1:05 | Live RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Decryption + `Copy as cURL` (`https_tls13_keylog_demo`)
1. Click the **`🔑 HTTPS Keylog`** hero pill:
   - Before loading keys, Frames #6 and #7 are opaque encrypted `TLS 1.2 Application Data` and Health Grade is **`A+ (100/100)`** (faults hidden inside AES-128-GCM ciphertext).
2. Click **`⚡ 一键载入演示 SSLKEYLOGFILE 并实时解密`**:
   - Instantly decrypts Frames #6 & #7 purely in browser memory into **`[HTTPS] [DECRYPTED] POST /v1/checkout/pay HTTP/1.1`** and **`[HTTPS] [DECRYPTED] HTTP/1.1 502 Bad Gateway`**.
   - Health Grade drops **`A+ (100/100) → C (60/100)`**, surfacing 2 CRITICAL alerts, populating **Follow TCP Stream** with plaintext HTTP turns, and unlocking the green **`📋 Copy as cURL`** button to reproduce the decrypted HTTPS call in one click!

### 1:05 – 1:35 | Interactive Visual Analytics, Live 2,000-Packet Benchmark & Local Two-File A/B Diff
1. Switch to `incident_http_502` and open **「📊 可视化与压测」**:
   - Inspect the clickable **SVG Sequence Ladder**, **Host Communication Topology** (click any host to auto-filter), **Top Talkers & RTT Percentiles**, and click **「▶ 运行 2,000 包全栈压测」** (generates and dissects a single 231 KiB mixed-protocol PCAPNG live in-browser at **25,000+ pkts/sec**).
2. Open **「⚖️ A/B 回归 Diff」**:
   - Compare any two built-in scenarios OR drop two local `.pcap`/`.pcapng` files (`📂 本地文件 A` / `📂 本地文件 B`) for zero-upload release regression diffing.

### 1:35 – 2:00 | Real `tshark`-Compatible CLI (`--keylog`, BPF, `--diff`, `--ndjson`) & 4-Backend Verification
```bash
# Live TLS 1.3 SSLKEYLOGFILE decryption from local disk
moon run --target wasm-gc cmd/main -- -r examples/captures/https_tls13_keylog_demo.pcapng --keylog examples/captures/https_tls13_keylog.log -Y "http"

# Real third-party tcpdump / rusticata captures + classic BPF syntax + A/B Diff
moon run --target wasm-gc cmd/main -- -r conformance/third_party/rusticata_test001-be.pcapng -Y "dhcp" -w sliced.pcapng
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson

# Full 4-backend verification (256 tests incl. 31 unmodified upstream fixtures)
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## 2. Anticipated Technical Judge Q&A

- **Q: How is protocol & cryptographic accuracy verified beyond self-generated fixtures?**
  - `conformance/` runs **31 unmodified upstream third-party files** from `rusticata/pcap-parser`, `rusticata/x509-parser` (incl. real French Government Root CA `IGC_A.der`, `v1.der`, `ed25519.der`), `rusticata/tls-parser`, and `the-tcpdump-group/tcpdump` (incl. QinQ VLAN, VXLAN, HTTP XML, Raw IPv4, DHCP, DNS SOA/URI, and 7 CVE/ASAN fuzz captures).
  - Cryptographic & codec engines are verified against **official NIST / IETF standard test vectors**: FIPS 197 AES-128 §C.1, NIST SP 800-38D AES-128-GCM, RFC 4231 HMAC-SHA256, RFC 5869 HKDF-SHA256, **RFC 9001 Appendix A.2** (1,200-byte QUIC v1 Initial), **RFC 9369** (QUIC v2), **RFC 8446** (TLS 1.3 Keylog), and **RFC 7541 §C.4** (HPACK Huffman & stateful Dynamic Table).
- **Q: Does adding `moonbitlang/x/fs` for real CLI disk I/O break zero-FFI or browser zero-upload?**
  - No. `moonbitlang/x/fs` is strictly isolated to `cmd/main` and `conformance/`. All 18 core library packages and `web_api/` (`docs/moonshark_engine.js`) depend exclusively on `moonbitlang/core` with **zero `node:fs` / `require` imports**.
- **Q: Why MoonShark over desktop Wireshark or cloud PCAP sites?**
  - Cloud analyzers require uploading sensitive production captures (tokens, SQL, passwords) to third-party servers. Desktop Wireshark requires heavy C installs (`libpcap`, `libgcrypt`, Qt/GLib) and cannot be embedded in browser tools or lightweight Wasm-GC pipelines. MoonShark compiles one pure-MoonBit core to **319 KiB Wasm-GC**, **native machine code**, **Wasm**, and **zero-upload browser ESM** — complete with built-in QUIC/TLS 1.3 decryption, A/B Diff, BPF filtering, and Copy as cURL.
