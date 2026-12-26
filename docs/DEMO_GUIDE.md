# MoonShark v0.10 — 2-Minute Grand Prize Live Demo & Judge Q&A Guide

> **Live Studio v0.10**: https://xiang-ning-zi.github.io/moonshark/
> **Package Registry**: https://mooncakes.io/docs/xiang-ning-zi/moonshark (`moon add xiang-ning-zi/moonshark`)
> **Repository**: https://github.com/xiang-ning-zi/moonshark

---

## 1. 2-Minute Live Demo Script (Zero Setup Required)

### 0:00 – 0:40 | 1-Click Self-Decrypting PCAPNG DSB: QUIC 1-RTT HTTP/3 QPACK + Zero-FFI Gzip + SHA-1 X.509 (`quic_http3_dsb_gzip_demo`)
1. Open **https://xiang-ning-zi.github.io/moonshark/** — loads `quic_http3_dsb_gzip_demo` inside a crisp `100vh` IDE workbench with **0 bytes uploaded** and shows the **`🔐 内嵌 DSB 密钥已自动解密`** pill immediately (no manual keylog paste needed!).
2. Inspect **Frame #5** & **Frame #6**: MoonShark auto-decrypts **RFC 9001 QUIC 1-RTT ChaCha20-Poly1305** Short Header packets, decodes **RFC 9114 HTTP/3 + RFC 9204 QPACK** `POST /v3/edge/telemetry` (**`📋 Copy as cURL --http3`**) and `200 OK` (auto-gunzipped JSON!), plus **Frame #7** `CONNECTION_CLOSE` (`H3_REQUEST_CANCELLED`).
3. Click **Frame #14**: auto-decrypts **TLS 1.3 HTTPS 503** AND auto-decompresses the **RFC 1952 Gzip** body (`148B -> 170B`) purely in MoonBit — rendering a syntax-highlighted **Smart JSON Pretty-Printer Card** inside the Protocol Tree and Follow TCP Stream, while **Frame #12** triggers **Detector #24 (Weak SHA-1 X.509 Signature)**!

### 0:40 – 1:10 | IDE Workbench UX: Filter Autocomplete, Typo Hints, Split Resizers & Export Self-Decrypting `.pcapng`
1. Type `tcp.prot == 443` in the filter bar -> MoonShark immediately suggests **`did you mean 'tcp.port'?`** with a 1-click fix button; press `Ctrl+Space` for live IDE autocomplete.
2. Drag the horizontal/vertical split-pane resizers, press `j`/`k` to step frames, `d` to toggle `原始报文` / `🔓 解密明文` Hex views, and `t` to toggle Dark/Light theme.
3. Open **`⬇ 导出 ▾`** -> **`🔐 导出自解密 .pcapng (含 DSB 密钥)`** to export a single `.pcapng` with embedded `0x0000000A` (`TLSK`) block that auto-decrypts directly in desktop Wireshark!

### 1:10 – 1:35 | Interactive Clickable IO-Graph, Visual Analytics & Local Two-File A/B Diff
1. Press `2` (**「📊 可视化与压测」**): click any bar in the **Interactive IO-Graph** to filter/jump to frames in that time bucket, inspect **SVG Sequence Ladder** & **Host Topology**, and run the live 2,000-packet stress benchmark.
2. Press `5` (**「⚖️ A/B 回归 Diff」**): compare built-in scenarios OR drop two local `.pcap`/`.pcapng` files client-side.

### 1:35 – 2:00 | Real `tshark`-Compatible CLI & 4-Backend Verification
```bash
# Self-decrypting DSB PCAPNG (QUIC 1-RTT HTTP/3 + Gzip HTTPS 503 + SHA-1 X.509) with ZERO --keylog!
moon run --target wasm-gc cmd/main -- -r examples/captures/quic_http3_dsb_gzip_demo.pcapng

# Export a Wireshark-compatible self-decrypting DSB .pcapng (--embed-secrets)
moon run --target wasm-gc cmd/main -- -r examples/captures/https_tls13_keylog_demo.pcapng --keylog examples/captures/https_tls13_keylog.log -w self_decrypting.pcapng --embed-secrets -Y "http || http2"

# Real upstream captures + classic BPF + A/B Diff + NDJSON
moon run --target wasm-gc cmd/main -- --diff conformance/third_party/rusticata_test001-be.pcapng conformance/third_party/tcpdump_vxlan.pcap
moon run --target wasm-gc cmd/main -- --sample incident_http_502 -Y "src net 10.12.0.0/16 and tcp dst port 80" --ndjson

# Full verification (295/295 tests, 91.2% library coverage, 0 warnings)
moon check --deny-warn && moon check --target native --deny-warn
moon test --target wasm-gc && moon test --target wasm && moon test --target js
```

---

## 2. Anticipated Technical Judge Q&A

- **Q: Which real-world TLS 1.3 & QUIC cipher suites can MoonShark decrypt without OpenSSL/zlib FFI?**
  - **All three RFC 8446 / RFC 9001 cipher suites**: `TLS_AES_128_GCM_SHA256` (`0x1301`), `TLS_AES_256_GCM_SHA384` (`0x1302`), and `TLS_CHACHA20_POLY1305_SHA256` (`0x1303`) — plus pure-MoonBit RFC 1951/1952 DEFLATE/GZIP decompression with a 256 KiB bomb cap — verified byte-for-byte against official FIPS 197, NIST SP 800-38D, FIPS 180-4, RFC 4231, RFC 5869, RFC 8439, **RFC 9001 §A.2 & §A.5**, and Node.js `zlib` vectors.
- **Q: How is real-world protocol correctness proved beyond synthetic tests?**
  - `conformance/` runs **33 real fixtures**: 31 unmodified upstream files from `rusticata/pcap-parser`, `rusticata/x509-parser` (`IGC_A.der`, `v1.der`, `ed25519.der`), `rusticata/tls-parser`, and `the-tcpdump-group/tcpdump` (incl. 7 CVE/ASAN fuzz captures) **plus 2 genuine live OpenSSL 3.x TLS 1.3 captures** (`TLS_AES_256_GCM_SHA384` and `TLS_CHACHA20_POLY1305_SHA256`).
- **Q: Why does MoonShark matter for the MoonBit ecosystem?**
  - It fills a core systems gap on `mooncakes.io` (native PCAP/PCAPNG DSB, X.509 DER, HPACK/QPACK, HTTP/3, Gzip/DEFLATE, AES-GCM, ChaCha20-Poly1305, QUIC 1-RTT) while showcasing MoonBit's superpower: **one zero-FFI codebase compiling to a 409.0 KiB Wasm-GC binary, native machine code, Wasm, and a zero-upload browser IDE**.
