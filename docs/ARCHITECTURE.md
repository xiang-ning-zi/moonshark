# MoonShark Architecture & Engineering Specification (v0.9.0)

> **100% Pure MoonBit Core (Zero FFI) + `tshark`-Compatible Disk-I/O CLI · 20 Packages · 4 Backends (`native`, `wasm-gc`, `wasm`, `js`) · 269 Cross-Target Tests · 31 Unmodified Upstream Fixtures · 93.5% Library Coverage · 331.2 KiB Wasm-GC · 0 Warnings**

---

## 1. Design Goals & Architectural Principles

1. **Zero-FFI Pure MoonBit Core**: Every binary codec, RFC 1071 checksum, cryptographic primitive (FIPS 197 AES-128/256, NIST SP 800-38D AES-128/256-GCM, RFC 8439 ChaCha20-Poly1305, FIPS 180-4 SHA-256/384, RFC 2104 HMAC-SHA256/384, RFC 5869 HKDF-SHA256/384, RFC 1321 MD5, Shannon Entropy), ASN.1 DER / X.509 v3 decoder, RFC 7541 HPACK Huffman engine, protocol dissector, RFC 793 TCP stream reassembler, and dual Wireshark + `tcpdump` BPF filter compiler is written purely in MoonBit using **exclusively `moonbitlang/core`**.
2. **Strict Host I/O Isolation (`moonbitlang/x/fs`)**: Disk I/O is isolated strictly to `cmd/main` (CLI) and `conformance/` (real-fixture verifier). All 18 core library packages and `web_api/` (`docs/moonshark_engine.js`) have **zero `node:fs` / `require()` imports**, guaranteeing true zero-upload client-side browser privacy and identical behavior across `native`, `wasm-gc`, `wasm`, and `js`.
3. **Byte-Span Annotated Protocol Tree**: Every layer emitted by `packet::dissect_packet` carries exact `(offset, length)` byte coordinates inside `raw_data`, verified by invariant fuzz tests (`offset >= 0 && offset + length <= raw_data.length()`) to guarantee pixel-accurate Hex + ASCII synchronization in Studio v0.9.
4. **Defensive Parsing & DoS Resistance**: All parsers operate on bounds-checked `ByteReader` sub-cursors, never panic on hostile/truncated input, and enforce explicit structural caps:
   - Classic PCAP record length capped at `64 MiB` (`ParseError::LimitExceeded`).
   - PCAPNG block lengths validated (`>= 12`, 32-bit aligned, bounded against input) with full `if_tsresol` (decimal & binary $2^{-n}$) and SPB/EPB support.
   - Stacked 802.1Q / 802.1ad QinQ VLAN tags capped at `4`; IPv6 extension headers capped at `8`.
   - RFC 1035 DNS name decompression pointer hops capped at `32` (neutralizing cyclic pointer-loop DoS such as `tcpdump`'s `dns-zlip-1.pcap`).

---

## 2. Package Dependency DAG (20 Packages)

```text
                       ┌──────────────────────────────┐
                       │      bytes (foundation)      │
                       │ ByteReader / Writer / CIDR   │
                       │ AES-128/256-GCM · ChaCha20   │
                       │ Poly1305 · SHA-256/384 · MD5 │
                       │ HMAC/HKDF-256/384 · Entropy  │
                       └──────────────┬───────────────┘
         ┌─────────┬─────────┬────────┼────────┬─────────┬─────────┐
         ▼         ▼         ▼        ▼        ▼         ▼         ▼
      ┌──────┐ ┌──────┐ ┌──────┐ ┌────────┐ ┌──────┐ ┌──────┐ ┌────────┐
      │ pcap │ │  l3  │ │  l4  │ │  x509  │ │ dns  │ │ http │ │db/cloud│
      └──┬───┘ │+frag │ └──┬───┘ │ASN1/DER│ └──┬───┘ │+hpack│ │Redis/PG│
         │     └──┬───┘    │     └───┬────┘    │     │+h2+ws│ │MySQL/  │
    ┌────┴────┐   │        │         ▼         │     └──┬───┘ │MQTT/gRP│
    ▼         ▼   │        │     ┌────────┐    │        │     └───┬────┘
┌────────┐ ┌─────┐│        │     │  tls   │    │ ┌──────┴─┐       │
│ pcapng │ │ l2  ││        │     │+quic1/2│    │ │  dhcp  │       │
└────┬───┘ └──┬──┘│        │     │+keylog │    │ └───┬────┘       │
     │        └───┴────────┴─────┴───┬────┴────┴─────┴────────────┘
     │                               ▼
     │                    ┌────────────────────┐
     │                    │   packet (L2–L7)   │
     │                    └────┬──────────┬────┘
     │                         ▼          ▼
     │                    ┌────────┐ ┌────────┐
     │                    │  flow  │ │ filter │
     │                    │23 diags│ │DSL+BPF │
     │                    │+stats  │ └───┬────┘
     │                    └───┬────┘     │
     ▼                        ▼          ▼
  ┌────────────────────────────────────────────┐   ┌───────────┐
  │           moonshark (Root Facade)          │◀──│  samples  │
  │ analyze_capture / diff / stream / JSON/CSV │   │ 15 traces │
  └──────┬──────────────────┬──────────────────┘   └───────────┘
         ▼                  ▼                  ▼
  ┌────────────┐     ┌──────────────┐   ┌─────────────┐
  │  cmd/main  │     │   web_api    │   │ conformance │
  │  CLI Tool  │     │ Zero-FFI ESM │   │ 31 Upstream │
  │ (x/fs I/O) │     └──────┬───────┘   │  Fixtures   │
  └────────────┘            ▼           └─────────────┘
                     ┌──────────────┐
                     │ Studio v0.9  │
                     │ IDE + Charts │
                     └──────────────┘
```

---

## 3. Core Subsystems Deep Dive

### 3.1 Pure-MoonBit Cryptographic & Decryption Stack (`bytes/`, `tls/`, `flow/`)
- **Full RFC 8446 TLS 1.3 Cipher Suite Coverage (Zero FFI)**:
  - `0x1301` **`TLS_AES_128_GCM_SHA256`**: FIPS 197 AES-128 + NIST SP 800-38D AES-128-GCM ($GF(2^{128})$ GHASH) + HKDF-SHA256.
  - `0x1302` **`TLS_AES_256_GCM_SHA384`**: FIPS 197 AES-256 (14 rounds) + NIST SP 800-38D AES-256-GCM + FIPS 180-4 SHA-384 + HKDF-SHA384.
  - `0x1303` **`TLS_CHACHA20_POLY1305_SHA256`**: RFC 8439 ChaCha20 + constant-time 5×26-bit limb Poly1305 AEAD + HKDF-SHA256.
  - All primitives pass official NIST / IETF standard test vectors (FIPS 197 §C.1 & §C.3, NIST SP 800-38D TC 2/4/16, FIPS 180-4 SHA-256/384, RFC 4231, RFC 5869 §A.1, RFC 8439 §2.5.2 & §2.8.2).
- **RFC 9001 / RFC 9369 QUIC v1 & v2 Initial Decryption (`tls/quic_decrypt.mbt`)**: Derives `client in` / `server in` secrets, strips AES-128-ECB Header Protection, decrypts & authenticates AES-128-GCM payloads, extracts `CRYPTO` frames, and dissects inner TLS 1.3 `ClientHello` (SNI, ALPN, JA3, FoxIO JA4). Verified byte-for-byte on the official 1,200-byte **IETF RFC 9001 Appendix A.2** vector.
- **Multi-Record Coalesced TLS 1.3 `SSLKEYLOGFILE` Engine (`tls/keylog.mbt`, `flow/flow.mbt`)**: Parses Chrome / Firefox / `curl` 32B & 48B secrets, walks coalesced `0x17` records per TCP segment (separating inner `0x16` `NewSessionTicket`, `0x15` Encrypted Alerts, and `0x17` Application Data), and feeds decrypted plaintext directly into HTTP/1.1 OR stateful cross-packet HTTP/2 (`h2`) HPACK dissection, `Copy as cURL`, Follow TCP Stream, and automated detectors.

### 3.2 PKI, Compression & Reassembly (`x509/`, `http/`, `l3/`, `flow/`)
- **ASN.1 DER & RFC 5280 X.509 v3 (`x509/`)**: Strict DER TLV parser, base-128 OIDs, UTCTime & GeneralizedTime validity, RSA exact modulus bit length / ECDSA P-256/P-384 / Ed25519 SPKI, `BasicConstraints` (`is_ca`), SAN DNS names, SHA-256 thumbprints — verified on French Gov Root CA `IGC_A.der`, `v1.der`, `ed25519.der`.
- **RFC 7541 HPACK (`http/hpack.mbt`)**: 61-entry Static Table, per-flow FIFO Dynamic Table, and 256-symbol + EOS Appendix B Canonical Huffman tree (Kraft sum $= 2^{30}$, verified on official RFC 7541 §C.4 multi-packet flows).
- **RFC 793 Overlap-Aware TCP Reassembly & MTU-Split TLS (`flow/flow.mbt`)**: RFC 1982 modular 32-bit sequence sorting, duplicate overlap trimming on partial retransmissions, and multi-segment MTU-split TLS Certificate reassembly.
- **RFC 791 IPv4 Fragment Reassembly (`l3/frag.mbt`) & HTTP/1.1 Chunked Body (`http/http.mbt`)**: Byte-coverage out-of-order reassembly with Teardrop overlap & hole detection.

### 3.3 Dual Wireshark + Classic `tcpdump` BPF Compiler (`filter/`)
- Compiles both Wireshark display syntax (`quic.decrypted && http2.status >= 500`) and classic `tcpdump` BPF expressions (`src net 10.12.0.0/16 and tcp dst port 80`) into one canonical typed AST covering 85+ protocol fields, IPv4 CIDR matching, and set membership (`in {...}`).

### 3.4 Automated Diagnostics, Stats & A/B Diff (`flow/`, `diff.mbt`)
- **23 Automated Detectors** + quantitative `health_score` (`0..100`) & `health_grade` (`A+`..`F`), covering TCP reliability/latency/zero-window/RST/SYN flood, HTTP & HTTP/2 5xx/GOAWAY, TLS Fatal Alerts (cleartext & decrypted TLS 1.3), Weak TLS/RSA, Expired/Self-Signed X.509, IPv4 Teardrop fragments, DHCP NAK, DNS NXDOMAIN/high-entropy exfiltration, Bad Checksums, Redis/PostgreSQL/MySQL errors, MQTT auth refusals, Legacy SSHv1, Cleartext Credential Leaks, and Port Scans.
- **Statistical Analytics (`flow/stats.mbt`)**: Top Talkers by bytes, Top L4 Service Ports, and TCP handshake RTT percentiles (`min` / `p50` / `p95` / `max`).
- **A/B Capture Regression Diff (`diff.mbt`)**: Computes `REGRESSION` / `IMPROVED` / `UNCHANGED` verdicts, health-score delta, newly introduced & resolved anomalies, and protocol traffic shifts across both CLI (`--diff`) and local two-file Studio uploads (`diff_hex_json`).

---

## 4. Verification, Coverage & Footprint (Measured on `v0.9.0`)

- **Static Quality**: `moon check --deny-warn` & `moon check --target native --deny-warn` — **0 warnings, 0 errors**.
- **4-Backend Automated Suite**: **269 / 269 tests passing** identically across `native`, `wasm-gc`, `wasm`, `js`, and `wasm-gc --release` — including **31 unmodified upstream `rusticata` & `tcpdump` fixtures** and **270 adversarial fuzz iterations**.
- **Library Coverage (`moon coverage analyze`)**: **93.5%** (`8,301 / 8,875` across all library & engine packages; `bytes/sha384` **100%**, `bytes/sha256` **98.8%**, `bytes/writer` **98.6%**, `dhcp` **97.9%**, `l4` **97.6%**, `moonshark` **97.4%**, `bytes/aes_gcm` **96.1%**, `bytes/chacha20_poly1305` **96.0%**, `pcapng` **95.9%**, `diff` **95.7%**).
- **Release Footprint**: Wasm-GC release CLI (`cmd/main`, all 20 packages + full TLS 1.3 crypto + 15 captures): **331.2 KiB** (`339,184 bytes`).
