# MoonShark v0.9 — 2-Minute Grand Prize Live Demo & Judge Q&A Guide

> **Live Studio v0.9**: https://xiang-ning-zi.github.io/moonshark/
> **Package Registry**: https://mooncakes.io/docs/xiang-ning-zi/moonshark (`moon add xiang-ning-zi/moonshark`)
> **Repository**: https://github.com/xiang-ning-zi/moonshark

---

## 1. 2-Minute Live Demo Script (Zero Setup Required)

### 0:00 – 0:30 | Pure-MoonBit RFC 9001 QUIC v1 / HTTP3 Decryption (`quic_v1_http3_decrypted`)
1. Open **https://xiang-ning-zi.github.io/moonshark/** — loads `quic_v1_http3_decrypted` locally inside a crisp `100vh` IDE split-pane workbench with **0 bytes uploaded**.
2. Inspect **Frame #3** and **Frame #4** (official 1,200-byte **IETF RFC 9001 Appendix A.2** vector): MoonShark derives Initial keys via zero-FFI HKDF-SHA256, removes AES-128-ECB Header Protection, authenticates & decrypts with AES-128-GCM, and auto-scrolls the Protocol Tree straight to the inner TLS 1.3 `ClientHello` (**SNI**, **ALPN `h3`**, **JA3 / FoxIO JA4**) with synchronized Hex highlighting.
3. Click any **`🔍`** button in the Protocol Tree to instantly generate and apply a typed Wireshark display filter.

### 0:30 – 1:10 | Multi-Cipher RFC 8446 TLS 1.3 (`AES-128-GCM` + `AES-256-GCM-SHA384` + HTTP/2 `h2`) Keylog Decryption
1. Click the **`🔑 HTTPS Keylog`** hero pill:
   - Before loading keys, Frames #6/#7 and #13/#14 are opaque encrypted `TLS 1.2 Application Data` and Health Grade is **`A+ (100/100)`**.
2. Click **`⚡ 一键载入演示 SSLKEYLOGFILE 并实时解密`**:
   - Instantly decrypts **BOTH** flows purely in browser memory (zero OpenSSL/WebCrypto FFI!):
     - **Flow #1 (`TLS_AES_128_GCM_SHA256`)**: Frames #6 & #7 reveal `POST /v1/checkout/pay` (`📋 Copy as cURL`) + `502 Bad Gateway`.
     - **Flow #2 (`TLS_AES_256_GCM_SHA384`)**: Frames #13 & #14 strip coalesced `NewSessionTicket (0x16)`, decrypt **HTTP/2 (`h2`) HPACK** `POST /v2/ledger/commit` (**`📋 Copy as cURL --http2`**) + `503` + **Encrypted TLS 1.3 Fatal Alert (`internal_error`)**!
   - Health Grade drops **`A+ (100/100) → D (40/100)`**, firing 3 CRITICAL diagnostics and populating **Follow TCP Stream** with readable decrypted transcripts.

### 1:10 – 1:35 | Visual Analytics, Live 2,000-Packet Benchmark & Local Two-File A/B Diff
1. Switch to `incident_http_502` -> **「📊 可视化与压测」**: inspect clickable **SVG Sequence Ladder**, **Host Communication Topology**, **Top Talkers & RTT Percentiles**, and click **「▶ 运行 2,000 包全栈压测」**.
2. Open **「⚖️ A/B 回归 Diff」**: compare built-in scenarios OR drop two local `.pcap`/`.pcapng` files (`📂 本地文件 A` / `📂 本地文件 B`) client-side.

### 1:35 – 2:00 | Real `tshark`-Compatible CLI & 4-Backend Verification
```bash
# Multi-cipher TLS 1.3 (HTTP/1.1 + HTTP/2 h2) live disk decryption via --keylog
moon run --target wasm-gc cmd/main -- -r examples/captures/https_tls13_keylog_demo.pcapng --keylog examples/captures/https_tls13_keylog.log -Y "http || http2"

# Real upstream tcpdump / rusticata captures + classic BPF + A/B Diff + NDJSON
moon run --target wasm-gc cmd/main -- -r conformance/third_party/rusticata_test001-be.pcapng -Y "dhcp" -w sliced.pcapng
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson

# Full 4-backend verification (269 tests, 93.5% library coverage, 0 warnings)
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## 2. Anticipated Technical Judge Q&A

- **Q: Which real-world TLS 1.3 cipher suites can MoonShark decrypt without OpenSSL/C FFI?**
  - **All three RFC 8446 cipher suites**: `TLS_AES_128_GCM_SHA256` (`0x1301`), `TLS_AES_256_GCM_SHA384` (`0x1302`), and `TLS_CHACHA20_POLY1305_SHA256` (`0x1303`) — all implemented purely in MoonBit and verified byte-for-byte against official FIPS 197, NIST SP 800-38D, FIPS 180-4, RFC 4231, RFC 5869, and RFC 8439 vectors.
- **Q: How is real-world protocol correctness proved beyond synthetic tests?**
  - `conformance/` runs **31 unmodified upstream files** from `rusticata/pcap-parser`, `rusticata/x509-parser` (incl. French Gov Root CA `IGC_A.der`, `v1.der`, `ed25519.der`), `rusticata/tls-parser`, and `the-tcpdump-group/tcpdump` (QinQ VLAN, VXLAN, HTTP XML, Raw IPv4, DHCP, DNS SOA/URI, and 7 CVE/ASAN fuzz captures) across `native`, `wasm-gc`, `wasm`, and `js` on every CI push.
- **Q: Why does MoonShark matter for the MoonBit ecosystem?**
  - It fills a core systems gap on `mooncakes.io` (zero prior native PCAP/PCAPNG, X.509 DER, HPACK, AES-GCM, ChaCha20-Poly1305, or QUIC packages) while showcasing MoonBit's superpower: **one zero-FFI codebase compiling to a 331 KiB Wasm-GC binary, native machine code, Wasm, and a zero-upload browser Studio**.
