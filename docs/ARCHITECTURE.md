# MoonShark Architecture & Engineering Specification (v0.10.0)

> **100% Pure MoonBit Core (Zero FFI) + `tshark`-Compatible Disk-I/O CLI · 20 Packages · 4 Backends (`native`, `wasm-gc`, `wasm`, `js`) · 295 Cross-Target Tests · 33 Real Fixtures · 91.2% Library Coverage · 409.0 KiB Wasm-GC · 0 Warnings**

---

## 1. Design Goals & Architectural Principles

1. **Zero-FFI Pure MoonBit Core**: Every binary codec, RFC 1071 checksum, cryptographic & compression primitive (FIPS 197 AES-128/256, NIST SP 800-38D AES-128/256-GCM, RFC 8439 ChaCha20-Poly1305, FIPS 180-4 SHA-256/384, RFC 2104 HMAC-SHA256/384, RFC 5869 HKDF-SHA256/384, RFC 1321 MD5, RFC 1951/1952 DEFLATE/GZIP + CRC-32, Shannon Entropy), PCAPNG DSB (`0x0000000A` `TLSK`) codec, ASN.1 DER / X.509 v3 extension decoder, RFC 7541 HPACK & RFC 9204 QPACK Huffman engine, RFC 9114 HTTP/3 & RFC 9000/9001 QUIC 1-RTT dissector, RFC 793 TCP stream reassembler, and typo-aware Wireshark + `tcpdump` BPF filter compiler is written purely in MoonBit using **exclusively `moonbitlang/core`**.
2. **Strict Host I/O Isolation (`moonbitlang/x/fs`)**: Disk I/O is isolated strictly to `cmd/main` (CLI) and `conformance/` (real-fixture verifier). All 18 core library packages and `web_api/` (`docs/moonshark_engine.js`) have **zero `node:fs` / `require(` imports**, guaranteeing true zero-upload client-side browser privacy and identical behavior across `native`, `wasm-gc`, `wasm`, and `js`.
3. **Byte-Span Annotated Protocol Tree**: Every layer emitted by `packet::dissect_packet` carries exact `(offset, length)` byte coordinates inside `raw_data`, verified by invariant fuzz tests (`offset >= 0 && offset + length <= raw_data.length()`) to guarantee pixel-accurate Hex + ASCII synchronization in Studio v0.10.
4. **Defensive Parsing & DoS Resistance**: All parsers operate on bounds-checked `ByteReader` sub-cursors, never panic on hostile/truncated input, and enforce explicit structural caps:
   - Classic PCAP record length capped at `64 MiB` (`ParseError::LimitExceeded`).
   - PCAPNG block lengths validated (`>= 12`, 32-bit aligned, bounded against input) with full `if_tsresol` (decimal & binary $2^{-n}$), SPB/EPB, and truncated-DSB rejection.
   - Zero-FFI DEFLATE/GZIP enforces a strict `256 KiB` (`max_output`) decompression-bomb cap and verifies IEEE 802.3 CRC-32 + ISIZE trailers.
   - Stacked 802.1Q / 802.1ad QinQ VLAN tags capped at `4`; IPv6 extension headers capped at `8`.
   - RFC 1035 DNS name decompression pointer hops capped at `32` (neutralizing cyclic pointer-loop DoS such as `tcpdump`'s `dns-zlip-1.pcap`).

---

## 2. Package Dependency DAG (20 Packages)

```text
                       ┌───────────────────────────────┐
                       │      bytes (foundation)       │
                       │ ByteReader / Writer / CIDR    │
                       │ AES-128/256-GCM · ChaCha20    │
                       │ Poly1305 · SHA-256/384 · MD5  │
                       │ HMAC/HKDF · Gzip/DEFLATE/CRC  │
                       └──────────────┬────────────────┘
         ┌─────────┬─────────┬────────┼────────┬─────────┬─────────┐
         ▼         ▼         ▼        ▼        ▼         ▼         ▼
      ┌──────┐ ┌──────┐ ┌──────┐ ┌────────┐ ┌──────┐ ┌───────┐ ┌────────┐
      │ pcap │ │  l3  │ │  l4  │ │  x509  │ │ dns  │ │ http  │ │db/cloud│
      └──┬───┘ │+frag │ └──┬───┘ │ASN1/DER│ └──┬───┘ │+hpack │ │Redis/PG│
         │     └──┬───┘    │     │+KU/EKU │    │     │+h2/h3 │ │MySQL/  │
    ┌────┴────┐   │        │     └───┬────┘    │     │+qpack │ │MQTT/gRP│
    ▼         ▼   │        │         ▼         │     └───┬───┘ └───┬────┘
┌────────┐ ┌─────┐│        │     ┌────────┐    │ ┌───────┴─┐       │
│ pcapng │ │ l2  ││        │     │  tls   │    │ │  dhcp   │       │
│ +DSB   │ └──┬──┘│        │     │+quic1/2│    │ └────┬────┘       │
└────┬───┘    │   │        │     │+1rtt/kl│    │      │            │
     │        └───┴────────┴─────┴───┬────┴────┴──────┴────────────┘
     │                               ▼
     │                    ┌────────────────────┐
     │                    │   packet (L2–L7)   │
     │                    └────┬──────────┬────┘
     │                         ▼          ▼
     │                    ┌────────┐ ┌─────────┐
     │                    │  flow  │ │ filter  │
     │                    │25 diags│ │DSL+BPF  │
     │                    │+stats  │ │+suggest │
     │                    └───┬────┘ └────┬────┘
     ▼                        ▼           ▼
  ┌─────────────────────────────────────────────┐   ┌───────────┐
  │           moonshark (Root Facade)           │◀──│  samples  │
  │ analyze_capture / diff / stream / DSB/JSON  │   │ 16 traces │
  └──────┬──────────────────┬───────────────────┘   └───────────┘
         ▼                  ▼                  ▼
  ┌────────────┐     ┌──────────────┐   ┌──────────────┐
  │  cmd/main  │     │   web_api    │   │ conformance  │
  │  CLI Tool  │     │ Zero-FFI ESM │   │  33 Real     │
  │ (x/fs I/O) │     └──────┬───────┘   │  Fixtures    │
  └────────────┘            ▼           └──────────────┘
                     ┌──────────────┐
                     │ Studio v0.10 │
                     │ IDE + IO-Grp │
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
- **RFC 9001 / RFC 9369 QUIC Initial, Handshake & 1-RTT Decryption (`tls/quic_decrypt.mbt`, `tls/quic_full.mbt`)**: Derives `client in`/`server in` Initial secrets plus `quic key`/`quic iv`/`quic hp` (and `quicv2` labels) across AES-128-GCM, AES-256-GCM, and ChaCha20-Poly1305 (RFC 9001 §5.4.4 HP mask), parses RFC 9000 frames (`CRYPTO`, `STREAM`, `ACK`, `CONNECTION_CLOSE`, `HANDSHAKE_DONE`), and dissects inner TLS 1.3 handshakes and RFC 9114 HTTP/3 + RFC 9204 QPACK streams (`curl --http3`). Verified byte-for-byte on official **IETF RFC 9001 Appendix A.2 & A.5**.
- **PCAPNG DSB (`0x0000000A`, `TLSK`) & Multi-Record Coalesced TLS 1.3 `SSLKEYLOGFILE` Engine (`pcapng/pcapng.mbt`, `tls/keylog.mbt`, `flow/flow.mbt`)**: Automatically merges embedded PCAPNG DSB secrets with user keylogs (`has_embedded_dsb`), exports Wireshark-compatible self-decrypting `.pcapng` (`--embed-secrets` / `export_filtered_pcapng_with_dsb_hex`), walks coalesced real wire TLS segments (`ServerHello + CCS + EncryptedHandshake` + `AppData + Alerts`), and feeds decrypted plaintext directly into HTTP/1.1 (+ auto-gunzip) OR stateful HTTP/2 (`h2`) HPACK dissection. Verified on real OpenSSL 3.x `TLS_AES_256_GCM_SHA384` and `TLS_CHACHA20_POLY1305_SHA256` captures.

### 3.2 PKI, Compression & Reassembly (`x509/`, `bytes/gzip.mbt`, `http/`, `l3/`, `flow/`)
- **ASN.1 DER & RFC 5280 X.509 v3 (`x509/`)**: Strict DER TLV parser, base-128 OIDs, UTCTime & GeneralizedTime validity, outer/TBS signature algorithm decoding (flagging weak SHA-1/MD5/MD2 via Detector #24), `KeyUsage`, `ExtendedKeyUsage`, RSA/ECDSA/Ed25519 SPKI, `BasicConstraints` (`is_ca`), SAN DNS names, SHA-256 thumbprints — verified on French Gov Root CA `IGC_A.der`, `v1.der`, `ed25519.der`.
- **Zero-FFI RFC 1951/1952 DEFLATE/GZIP (`bytes/gzip.mbt`) & RFC 7541 HPACK / RFC 9204 QPACK (`http/`)**: Full stored/fixed/dynamic Huffman DEFLATE + zlib + GZIP CRC-32/ISIZE with 256 KiB bomb cap; 61-entry HPACK Static Table + per-flow Dynamic Table + 99-entry QPACK Static Table + 256-symbol Appendix B Canonical Huffman tree.
- **RFC 793 Overlap-Aware TCP Reassembly & MTU-Split TLS (`flow/flow.mbt`)**: RFC 1982 modular 32-bit sequence sorting, duplicate overlap trimming on partial retransmissions, and multi-segment MTU-split TLS Certificate reassembly.
- **RFC 791 IPv4 Fragment Reassembly (`l3/frag.mbt`) & HTTP/1.1 Chunked Body (`http/http.mbt`)**: Byte-coverage out-of-order reassembly with Teardrop overlap & hole detection.

### 3.3 Typo-Aware Dual Wireshark + Classic `tcpdump` BPF Compiler (`filter/`)
- Compiles both Wireshark display syntax (`http3.method == "POST" && quic.stream_id == 0`) and classic `tcpdump` BPF expressions (`src net 10.12.0.0/16 and tcp dst port 80`) into one canonical typed AST covering 95+ protocol fields, IPv4 CIDR matching, set membership (`in {...}`), and Damerau-Levenshtein `"did you mean?"` typo validation (`filter/suggest.mbt`).

### 3.4 Automated Diagnostics, Stats & A/B Diff (`flow/`, `diff.mbt`)
- **25 Automated Detectors** + quantitative `health_score` (`0..100`) & `health_grade` (`A+`..`F`), covering TCP reliability/latency/zero-window/RST/SYN flood, HTTP/HTTP2/HTTP3 5xx & GOAWAY, QUIC `CONNECTION_CLOSE` faults, TLS Fatal Alerts (cleartext & decrypted TLS 1.3), Weak TLS/RSA, Expired/Self-Signed X.509, **Weak SHA-1/MD5 X.509 Signatures (#24)**, IPv4 Teardrop fragments, DHCP NAK, DNS NXDOMAIN/high-entropy exfiltration, Bad Checksums, Redis/PostgreSQL/MySQL errors, MQTT auth refusals, Legacy SSHv1, Cleartext Credential Leaks, and Port Scans.
- **Statistical Analytics (`flow/stats.mbt`)**: Top Talkers by bytes, Top L4 Service Ports, and TCP handshake RTT percentiles (`min` / `p50` / `p95` / `max`).
- **A/B Capture Regression Diff (`diff.mbt`)**: Computes `REGRESSION` / `IMPROVED` / `UNCHANGED` verdicts, health-score delta, newly introduced & resolved anomalies, and protocol traffic shifts across both CLI (`--diff`) and local two-file Studio uploads (`diff_hex_json`).

---

## 4. Verification, Coverage & Footprint (Measured on `v0.10.0`)

- **Static Quality**: `moon check --deny-warn` & `moon check --target native --deny-warn` — **0 warnings, 0 errors**.
- **Cross-Backend Automated Suite**: **295 / 295 tests passing** identically across `wasm-gc`, `wasm`, `js`, and `wasm-gc --release` — including **33 real fixtures** (31 upstream `rusticata` & `tcpdump` + 2 live OpenSSL 3.x TLS 1.3 captures) and **270+ adversarial fuzz iterations**.
- **Library Coverage (`moon coverage analyze`)**: **91.2%** (`10,510 / 11,519` across all library & engine packages; `bytes/sha256` **98.8%**, `bytes/writer` **98.6%**, `dhcp` **97.9%**, `l4` **97.6%**, `cloud/mysql` **96.8%**, `bytes/reader` **96.8%**, `pcap` **96.5%**, `samples` **96.2%**, `bytes/aes_gcm` **96.1%**, `bytes/chacha20_poly1305` **96.0%**, `moonshark` **96.0%**).
- **Release Footprint**: Wasm-GC release CLI (`cmd/main`, all 20 packages + full QUIC/TLS/HTTP3/Gzip + 16 captures): **409.0 KiB** (`418,789 bytes`). Browser ESM (`docs/moonshark_engine.js`): `1,862,611 bytes`, **0 `node:fs` / `require(` leaks**.
