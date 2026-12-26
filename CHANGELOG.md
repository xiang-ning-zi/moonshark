# Changelog

All notable changes to **MoonShark** are documented in this file.

## [0.10.0] - 2026-12-26 (Flagship HTTP/3 + QUIC 1-RTT + Zero-FFI Gzip + PCAPNG DSB + IDE Studio v0.10 Edition)

### Added
- **Full RFC 9001/9369 QUIC Handshake & 1-RTT Short Header Decryption + RFC 9000 Frame Parser (`tls/quic_full.mbt`, `flow/flow.mbt`)**:
  - Derives QUIC `quic key`/`quic iv`/`quic hp` (and RFC 9369 `quicv2` labels) across ALL 3 TLS 1.3 cipher suites (`AES-128-GCM`, `AES-256-GCM-SHA384`, and `ChaCha20-Poly1305` RFC 9001 §5.4.4 5-byte HP mask) with zero FFI.
  - Verified byte-for-byte on the **official IETF RFC 9001 Appendix A.5 ChaCha20-Poly1305 1-RTT Short Header test vector**, plus AES-128/256/ChaCha20 round-trip & tampered-tag rejection.
  - Parses RFC 9000 decrypted frames (`PADDING`, `PING`, `ACK`, `CRYPTO`, `NEW_TOKEN`, `STREAM`, `MAX_DATA`, `CONNECTION_CLOSE`, `HANDSHAKE_DONE`), decrypts QUIC Handshake X.509 certificates, and adds **Detector #25 (QUIC `CONNECTION_CLOSE` Faults)**.
- **RFC 9114 HTTP/3 & RFC 9204 QPACK 99-Entry Static Table Dissector (`http/http3.mbt`, `flow/flow.mbt`, `moonshark.mbt`)**:
  - Decodes HTTP/3 `DATA`, `HEADERS`, `SETTINGS`, `GOAWAY`, `MAX_PUSH_ID`, `CANCEL_PUSH` frames and the complete 99-entry RFC 9204 Appendix A QPACK Static Table (reusing MoonShark's RFC 7541 Huffman decoder).
  - Wires decrypted QUIC 1-RTT `STREAM` payloads into `"HTTP/3 (QUIC 1-RTT Decrypted)"` layers, **`Copy as cURL --http3`**, `decrypted_hex`, and HTTP/3 5xx diagnostics.
- **100% Pure-MoonBit RFC 1951 DEFLATE Inflate & RFC 1952 GZIP Auto-Decompression (`bytes/gzip.mbt`, `http/http.mbt`, `packet/packet.mbt`, `flow/flow.mbt`)**:
  - Supports all 3 DEFLATE block types (`BTYPE=00` stored, `BTYPE=01` fixed Huffman, `BTYPE=10` dynamic Huffman with LZ77 overlap copy), RFC 1950 zlib (`inflate_zlib`), RFC 1952 GZIP headers + IEEE CRC-32/ISIZE verification, and a 256 KiB decompression-bomb cap — verified on real Node.js `zlib.gzipSync`/`zlib.deflateRawSync` vectors.
  - Automatically decompresses `Content-Encoding: gzip` / `deflate` across cleartext HTTP/1.1, decrypted TLS 1.3 HTTPS, and decrypted HTTP/3, displaying `Gzip Decompressed: <raw>B -> <decoded>B`, readable UTF-8/JSON in `Body Preview`, `decrypted_hex`, and Follow TCP Stream.
- **IETF PCAPNG Decryption Secrets Block (`0x0000000A`, `TLSK`) Auto-Decryption & Export (`pcapng/pcapng.mbt`, `moonshark.mbt`, `web_api/`, `cmd/main/`)**:
  - Automatically extracts and merges embedded `TLSK` DSB secrets from `.pcapng` files (setting `has_embedded_dsb = true` on `AnalysisReport`) so opening a single self-contained `.pcapng` auto-decrypts TLS 1.3 & QUIC with ZERO extra files.
  - Added CLI `--embed-secrets` flag and `web_api` `export_filtered_pcapng_with_dsb_hex(sample_id, hex_capture, filter_query, keylog)` to export self-decrypting `.pcapng` files compatible with desktop Wireshark & MoonShark.
- **Deep X.509 Extension Forensics & Detector #24 (`x509/x509.mbt`, `packet/packet.mbt`, `flow/flow.mbt`)**:
  - Decodes outer/TBS `signatureAlgorithm` OIDs (incl. weak `sha1WithRSAEncryption`, `md5WithRSAEncryption`, `md2WithRSAEncryption`, `ecdsa-with-SHA1`), `KeyUsage` (`2.5.29.15`), and `ExtendedKeyUsage` (`2.5.29.37`).
  - Surfaces `Signature Algorithm`, `Key Usage`, and `Extended Key Usage` in X.509 Protocol Tree layers and adds **Detector #24 (Weak X.509 SHA-1 / MD5 Certificate Signature)**.
- **Live OpenSSL 3.5.9 `TLS_CHACHA20_POLY1305_SHA256` Interop Fixture (`conformance/interop_extra_test.mbt`)**:
  - Checked in genuine live-captured `conformance/third_party/openssl_tls13_chacha20_real.pcapng` + `.keylog` (33rd real fixture) verifying end-to-end zero-FFI decryption of real OpenSSL ChaCha20-Poly1305 TLS 1.3 handshake, encrypted RSA-2048 X.509 cert + SAN, HTTP POST, 200 OK, and `close_notify` alert.
- **Flagship Scenario #16 (`quic_http3_dsb_gzip_demo`) + Binary Fixture (`examples/captures/quic_http3_dsb_gzip_demo.pcapng`)**:
  - Self-decrypting DSB-embedded PCAPNG (4,936 B) combining QUIC Initial + ChaCha20-Poly1305 QUIC Handshake & 1-RTT HTTP/3 QPACK (`curl --http3` + Gzip JSON 200 + `CONNECTION_CLOSE`) + TLS 1.3 legacy SHA-1 X.509 cert + Gzip-compressed 503 JSON response.
- **Smart Filter Compiler (`filter/suggest.mbt`) & IDE Studio v0.10.0 (`docs/index.html`)**:
  - Added `http3`, `http3.method`, `http3.status`, `http3.path`, `quic.stream_id`, `quic.encrypted_1rtt`, `http.gzip_decoded`, `tls.cert.weak_sig` fields + Damerau-Levenshtein `"did you mean?"` typo validation (`tcp.prot` -> `tcp.port`).
  - Upgraded Studio to **v0.10.0**: IDE Filter Autocomplete (`Ctrl+Space`), Draggable Horizontal/Vertical Split-Pane Resizers, Smart JSON Pretty-Printer Card (Protocol Tree & Follow TCP Stream), Interactive Clickable IO-Graph, Pro Keyboard Shortcuts (`j`/`k`/`1`-`5`/`d`/`t`), `🔐 内嵌 DSB 密钥已自动解密` badge, and 1-click `🔐 导出自解密 .pcapng (含 DSB 密钥)`.
- **Verification Milestone**:
  - **295 / 295 tests passing** identically across `wasm-gc`, `wasm`, `js`, and `wasm-gc --release` (incl. **33 real fixtures**) · **91.2% library coverage** (`10,510 / 11,519`) · **409.0 KiB** Wasm-GC release CLI · **23,974 pkts/sec** 5k-pkt JS ESM benchmark · **0 warnings**.

## [0.9.1] - 2026-12-26 (Real OpenSSL 3.x TLS 1.3 Interop, Decrypted Plaintext Hex View, Keylog-Preserving Exports & Cohesive Studio UX)

### Added & Fixed
- **Real OpenSSL 3.x TLS 1.3 Live Interoperability (`tls/keylog.mbt`, `flow/flow.mbt`, `conformance/`)**:
  - Added `decrypt_tls13_segment` to walk coalesced real-world wire TLS segments (`ServerHello (0x16) + ChangeCipherSpec (0x14) + EncryptedHandshake (0x17)` & `CCS + Finished + HTTP AppData`), decrypting BOTH `CLIENT/SERVER_HANDSHAKE_TRAFFIC_SECRET` and `CLIENT/SERVER_TRAFFIC_SECRET_0` seamlessly.
  - Added RFC 8446 §4.4.2 `parse_tls13_handshake_certs` to decrypt and dissect **encrypted TLS 1.3 X.509 certificate chains** (`EncryptedExtensions`, `Certificate`, `CertificateVerify`, `Finished`), populating `X.509 Certificate (TLS 1.3 Decrypted)` layers and triggering PKI audits.
  - Checked in genuine live-captured **`conformance/third_party/openssl_tls13_real.pcapng` + `.keylog`** (32nd real fixture, generated by real OpenSSL 3.x negotiating `TLS_AES_256_GCM_SHA384`) and verified end-to-end decryption of the real encrypted RSA-2048 X.509 certificate, `POST /v1/openssl-verified`, `200 OK`, and `close_notify` alert across all 4 MoonBit backends.
- **Wireshark-Grade `Wire` vs `🔓 Decrypted Plaintext` Hex + ASCII View (`packet/packet.mbt`, `tls/quic_decrypt.mbt`, `moonshark.mbt`, `docs/index.html`)**:
  - Serializes `decrypted_hex` for both decrypted TLS 1.3 and decrypted RFC 9001 QUIC CRYPTO frames; Studio provides a 1-click Hex view switcher (`原始报文` / `🔓 解密明文`) that automatically switches to decrypted plaintext when inspecting decrypted layers.
- **Fixed Keylog Loss on All 4 Exports (`moonshark.mbt`, `web_api/web_api.mbt`, `cmd/main/main.mbt`, `docs/index.html`)**:
  - Added `keylog~` to `export_filtered_pcapng` and 4 keylog-preserving browser exports (`export_filtered_pcapng_with_keylog_hex`, `export_markdown_with_keylog`, `export_csv_with_keylog`, `export_mermaid_with_keylog`) so exporting `.pcapng`, Markdown, CSV, or Mermaid after TLS 1.3 decryption preserves 100% of decrypted HTTPS frames and diagnostics.
- **Cohesive Studio v0.9.1 UX (`docs/index.html`)**:
  - Full-window frosted-glass drag-and-drop overlay auto-detecting `.pcap`/`.pcapng` captures and `.log`/`.keylog` SSLKEYLOGFILE files; unified Chinese UI headers & labels; contextual keylog status pill showing actual decrypted frame count; 1-click clear-filter empty-state CTA.
  - **270 / 270 tests passing** across `native`, `wasm-gc`, `wasm`, `js`, and `--release` · **0 warnings**.

## [0.9.0] - 2026-12-26 (Grand Prize Peak Edition: Full TLS 1.3 Cipher Suite Stack, Decrypted HTTP/2 h2, RFC 793 Overlap Reassembly & True IDE Workbench Studio v0.9)

### Added
- **100% Complete RFC 8446 TLS 1.3 Zero-FFI Cryptographic Stack (`bytes/sha384.mbt`, `bytes/aes_gcm.mbt`, `bytes/hkdf.mbt`, `bytes/chacha20_poly1305.mbt`)**:
  - **FIPS 180-4 SHA-384** + **RFC 2104 HMAC-SHA384** + **RFC 5869 HKDF-SHA384** + `HKDF-Expand-Label-SHA384` (verified on official NIST FIPS 180-4 & RFC 4231 vectors).
  - **FIPS 197 AES-256** (14 rounds) + **NIST SP 800-38D AES-256-GCM** (verified on FIPS 197 §C.3 & NIST SP 800-38D Test Case 16).
  - **IETF RFC 8439 ChaCha20 + Constant-Time 5×26-bit Limb Poly1305 AEAD** (`TLS_CHACHA20_POLY1305_SHA256`, verified byte-for-byte on official RFC 8439 §2.5.2 & §2.8.2 test vectors).
- **Multi-Cipher, Multi-Record Coalesced TLS 1.3 `SSLKEYLOGFILE` + Decrypted HTTP/2 (`h2`) & Encrypted Alert Engine (`tls/keylog.mbt`, `flow/flow.mbt`)**:
  - Supports ALL THREE RFC 8446 cipher suites (`0x1301` AES-128-GCM-SHA256, `0x1302` AES-256-GCM-SHA384 with 48-byte secrets, `0x1303` ChaCha20-Poly1305-SHA256) with automatic negotiated-cipher & secret-length dispatch.
  - Walks back-to-back coalesced `0x17` records in a single TCP segment (`decrypt_tls13_records`), separating `NewSessionTicket (0x16)`, surfacing decrypted **Encrypted TLS 1.3 Fatal Alerts (`0x15`)**, and piping decrypted Application Data (`0x17`) seamlessly into **HTTP/1.1** OR **stateful cross-packet HTTP/2 (`h2`) HPACK** dissection + **`Copy as cURL --http2`**.
  - Upgraded **Scenario #15 (`https_tls13_keylog_demo`)** and `examples/captures/https_tls13_keylog_demo.pcapng` + `.log` to a real 2-flow multi-cipher outage (AES-128-GCM HTTP/1.1 502 + AES-256-GCM-SHA384 coalesced `NewSessionTicket` + HTTP/2 `h2` 503 + Encrypted Fatal Alert).
- **RFC 793 Overlap-Deduplicated TCP Stream Reassembly (`flow/flow.mbt`)**:
  - Upgrades `reassemble_preview` with exact RFC 1982 modular sequence sorting and overlapping partial-retransmission prefix deduplication (eliminating duplicate stream bytes cleanly).
- **Studio v0.9 True IDE Split-Pane Workbench & Light Theme Polish (`docs/index.html`)**:
  - Locked desktop viewport (`100vh` split panes with independent internal scrolling in Packet List, Protocol Tree, and Hex Dump) so `#layerTree` auto-scrolls directly to active L7 layers (`QUIC`, `HTTP/2 (TLS 1.3 Decrypted)`) inside one clean non-scrolling workbench.
  - High-contrast Light Theme overrides for Hex highlights, HTTPS badges, cURL bars, and header pills.
- **Verification & Coverage Milestone**:
  - **269 / 269 cross-target tests passing** identically across `native`, `wasm-gc`, `wasm`, `js`, and `--release` (incl. **31 upstream fixtures**, official NIST/IETF vectors for all 3 TLS 1.3 suites + RFC 9001/9369 QUIC + RFC 7541 HPACK, all PCAPNG `if_tsresol` modes, GeneralizedTime/ECDSA X.509 certs, and 270 fuzz iterations).
  - **93.5% library coverage** (`8,301 / 8,875`) · **331.2 KiB** Wasm-GC release CLI · **0 warnings**.

## [0.8.0] - 2026-12-26 (Flagship Polish Edition: RFC 8446 TLS 1.3 SSLKEYLOGFILE Decryption, MTU-Split TLS Reassembly, Copy as cURL & Minimalist Studio v0.8)

### Added
- **Pure-MoonBit RFC 8446 TLS 1.3 `SSLKEYLOGFILE` Live Decryption (`tls/keylog.mbt`, `flow/flow.mbt`, `cmd/main`, `web_api/`)**:
  - Parses standard Wireshark / Chrome / Firefox / `curl` NSS `SSLKEYLOGFILE` entries (`CLIENT_TRAFFIC_SECRET_0`, `SERVER_TRAFFIC_SECRET_0`, `CLIENT/SERVER_HANDSHAKE_TRAFFIC_SECRET`), matches flows by TLS `ClientHello` 32-byte `client_random`, derives per-direction AES-128-GCM key & IV via `HKDF-Expand-Label("key" / "iv")`, and decrypts encrypted TLS 1.3 Application Data (`0x17`) records in sequence with constant-time GCM authentication.
  - Automatically decodes decrypted plaintext HTTP/1.1 requests & responses, upgrades frames to `HTTPS`, populates `HTTP (TLS 1.3 Decrypted)` Protocol Tree layers, updates Follow TCP Stream turns with decrypted plaintext, updates `protocol_counts`, and triggers downstream HTTP 5xx & credential-exposure diagnostics.
  - Added CLI `-k` / `--keylog <file>`, flagship **Scenario #15 (`https_tls13_keylog_demo`)**, desktop-Wireshark fixture pair (`examples/captures/https_tls13_keylog_demo.pcapng` + `examples/captures/https_tls13_keylog.log`), and browser ESM endpoints (`analyze_sample_with_keylog_json`, `analyze_hex_with_keylog_json`, `get_demo_keylog`).
- **Multi-Segment MTU-Split TCP Reassembly for TLS Handshake & Certificate Chains (`flow/flow.mbt`)**:
  - Buffers and reassembles multi-segment TLS records split across consecutive TCP MTU boundaries (such as real 3–5 KiB X.509 certificate chains), attaching decoded X.509 Certificate layers and triggering PKI/X.509 audits seamlessly across split frames.
- **RFC 9369 QUIC v2 & Server Initial Decryption Verification (`tls/quic_decrypt.mbt`, `tls/quic_test.mbt`)**:
  - Verified both QUIC v1 (`0x00000001`), QUIC v2 (`0x6b3343cf`, `quicv2 key/iv/hp`), and `server in` Initial decryption round-trips alongside byte-for-byte IETF RFC 9001 Appendix A.2 verification.
- **Shell-Safe `Copy as cURL` Generator (`http/http.mbt`, `http/http2.mbt`, `moonshark.mbt`)**:
  - Generates ready-to-run `curl` / `curl --http2` commands from HTTP/1.1, decrypted HTTPS, and HPACK-decoded HTTP/2 requests with single-quote shell-injection escaping and smart non-default port handling.
- **Minimalist Studio v0.8 Redesign (`docs/index.html`)**:
  - Replaced the crowded 14-button toolbar with a sleek categorized `<select>` picker + 4 Hero Quick-Switch Pills + consolidated Export dropdown (`Markdown` / `CSV` / `Mermaid` / `原包`).
  - Added collapsible **`🔑 SSLKEYLOGFILE`** drawer with 1-click demo decrypt CTA, **`🔍` Click-to-Filter** buttons on every filterable Protocol Tree field, auto-scrolling active L7 Protocol Tree, **`📋 Copy as cURL`** preview bar, and **local two-file A/B Diff** (`diff_hex_json`).
- **Verification Milestone**:
  - **256 / 256 tests passing** across `native`, `wasm-gc`, `wasm`, `js`, and `--release` · **92.5% library coverage** (`7,758 / 8,384`) · **319.4 KiB** Wasm-GC release CLI · **0 warnings**.

## [0.7.0] - 2026-12-26 (Grand Prize Moat Edition: RFC 9001 QUIC Decryption, BPF Compiler & 4-Backend Native CI)

### Added
- **Zero-FFI Pure-MoonBit Cryptographic Stack (`bytes/hkdf.mbt`, `bytes/aes_gcm.mbt`)**:
  - **FIPS 197 AES-128** block cipher (verified on official FIPS 197 Appendix C.1 vectors).
  - **NIST SP 800-38D AES-128-GCM** authenticated encryption & constant-time tag verification in $GF(2^{128})$ (verified on NIST SP 800-38D Test Cases 2 & 4 + tampered-ciphertext rejection).
  - **RFC 2104 HMAC-SHA256**, **RFC 5869 HKDF-SHA256**, and **RFC 8446 / RFC 9001 `HKDF-Expand-Label`** (verified on RFC 4231, RFC 5869 §A.1, and RFC 9001 §A.1 vectors).
- **Pure-MoonBit RFC 9001 QUIC v1/v2 Encrypted Initial Packet Decryption (`tls/quic_decrypt.mbt`)**:
  - Derives QUIC Initial secrets (`client in` / `server in`), removes AES-128-ECB Header Protection, decrypts & authenticates the payload with AES-128-GCM, extracts the RFC 9000 `CRYPTO` frame, and feeds the inner TLS 1.3 `ClientHello` into MoonShark's TLS dissector to recover **hidden HTTP/3 SNI, ALPN (`h3`), JA3, and FoxIO JA4** — **with zero C/OpenSSL/WebCrypto FFI**.
  - Verified **byte-for-byte against the official 1,200-byte IETF RFC 9001 Appendix A.2 Client Initial test vector** (`DCID=8394c8f03e515708`, `PN=2`, exact protected header + sample `c00000000108...d242b123dc9b`, decrypting `SNI=example.com`, `ALPN=alpn`).
  - Added `quic.decrypted` and `quic.pn` display filter fields plus flagship **Scenario #14 (`quic_v1_http3_decrypted`)** and Wireshark-verifiable binary fixture `examples/captures/quic_v1_http3_decrypted.pcapng`.
- **Classic `tcpdump` / BPF Filter Compatibility Compiler (`filter/bpf.mbt`) & NDJSON Pipeline (`--ndjson`)**:
  - Automatically compiles classic BPF syntax (`host`, `src/dst host`, `net`, `src/dst net`, `port`, `tcp/udp src/dst port`, `portrange lo-hi`, `greater`, `less`) into MoonShark's typed Wireshark Display Filter AST seamlessly in both CLI and Studio.
  - Added `format_ndjson_report` and CLI `--ndjson` for direct `jq` / ClickHouse / DuckDB / SIEM ingestion.
- **4-Backend Native Machine-Code CI Matrix (`native` + `wasm-gc` + `wasm` + `js`)**:
  - Added `moon check --target native --deny-warn`, `moon test --target native`, and `moon build --target native --release` + live native 5,000-packet stress benchmark to CI alongside `wasm-gc`, `wasm`, and `js`.
- **Studio v0.7 & Visual README Showcase (`docs/screenshots/`)**:
  - Upgraded live Studio to **Studio v0.7** (14 built-in captures, live RFC 9001 QUIC decryption on default load, BPF quick filter, A/B Diff tab, Top Talkers/RTT card) and embedded 4 live high-resolution Studio v0.7 screenshots directly into `README.md`.
- **Verification Milestone**:
  - **251 / 251 tests passing** across `native`, `wasm-gc`, `wasm`, `js`, and `--release` · **92.4% library coverage** (`7,417 / 8,027`) · **34,452 pkts/sec** (5,000-pkt single PCAPNG in `145.1 ms` on JS ESM) · **0 warnings**.

## [0.6.0] - 2026-12-26 (Stateful Flow, A/B Diff & 31-Fixture Conformance Edition)

### Added
- **31 Independent Real-World Upstream Conformance Fixtures (`conformance/third_party/`)**:
  - Expanded from 18 to **27 unmodified upstream `.pcap`/`.pcapng` captures** (adding real stacked `802.1ad QinQ` VLAN, real HTTP/1.1 XML, real TCP RST, Raw IPv4 LinkType 101, VXLAN, and 4 additional `tcpdump` CVE/ASAN/heap-overflow security regression captures) **plus 3 real production X.509 DER certificates** (`IGC_A.der` French Government Root CA v3 RSA-2048 CA, `v1.der`, `ed25519.der` from `rusticata/x509-parser`) and **1 real wire TLS ClientHello** (`client_hello_dhe.bin` from `rusticata/tls-parser`).
- **Coalesced Multi-Record TLS & Production X.509 SPKI / CA / Weak-Crypto Audit (`x509/`, `tls/`, `flow/`)**:
  - Walks back-to-back coalesced TLS records and multi-handshake records in a single TCP segment (e.g. `ServerHello + Certificate + ServerHelloDone`).
  - Decodes X.509 SubjectPublicKeyInfo (`RSA` exact modulus bit length, `ECDSA P-256/P-384/P-521`, `Ed25519`/`Ed448`) and `BasicConstraints` (`is_ca`).
  - Added **Detector #23 (Deprecated TLS 1.0/1.1/SSL 3.0 or Weak RC4/3DES/NULL Cipher)** and weak RSA (<2048-bit) audit, plus `tls.cert.is_ca`, `tls.cert.key_bits`, `tls.cert.key_alg`, `tls.weak`, `tls.records` filter fields.
- **Coalesced Multi-Frame HTTP/2 & Cross-Packet Stateful HPACK Dynamic Table Engine (`http/http2.mbt`, `flow/`)**:
  - Parses all back-to-back coalesced HTTP/2 frames in one TCP segment (`Magic Preface + SETTINGS + HEADERS`).
  - Runs a persistent per-direction `HpackDecoder` across packets on each TCP flow, resolving dynamic-table references (index 62+) inserted by earlier packets on the same connection (verified on RFC 7541 §C.4 multi-packet flows).
- **Full DNS RR Decoding (SOA / URI / CAA) + RFC 7348 VXLAN Tunnel Decapsulation (`dns/`, `packet/`)**:
  - Decodes DNS `SOA` (`mname`/`rname`/`serial`), `URI` (RFC 7553), and `CAA` (RFC 8659) answers cleanly.
  - Decapsulates RFC 7348 VXLAN UDP/4789 tunnels (24-bit VNI + inner Ethernet/IPv4 endpoints, verified on real `tcpdump_vxlan.pcap`).
- **A/B Capture Regression Diff Engine, Streaming Iterator & Statistical Analytics (`diff.mbt`, `flow/stats.mbt`, `cmd/main`)**:
  - `diff_captures` / `diff_reports` computes `REGRESSION` / `IMPROVED` / `UNCHANGED` verdicts, health-score delta, newly introduced & resolved anomalies, and protocol traffic shifts.
  - `CaptureStats` computes Top Talkers by bytes, Top L4 Service Ports, average frame size, and TCP handshake RTT percentiles (`min` / `p50` / `p95` / `max`).
  - `for_each_packet` provides early-stop streaming packet dissection.
  - Added CLI flags `--diff <a.pcap> <b.pcap>`, `--stats`, and `-c` / `--limit <N>`.
- **Studio v0.6 (`docs/index.html`) & Adversarial Fuzz Hardening**:
  - Added **5th Tab `⚖️ A/B 抓包回归对比 Diff`** and **Top Talkers + RTT Percentiles Card** in Studio v0.6.
  - Added **170 new deterministic adversarial fuzz iterations** (ASN.1/X.509, HPACK/Huffman bitstream, IPv4 fragment offset/boundary) bringing the suite to **245 / 245 cross-target tests** (`wasm-gc`, `wasm`, `js`, `--release`) with **92.6% library coverage** (`6,770 / 7,312`) and **0 warnings**.

## [0.5.0] - 2026-12-26 (Systems Conformance & Deep Protocol Edition)

### Added
- **Independent 18-File Third-Party Real-World Conformance Suite (`conformance/`)**:
  - Verified against **18 unmodified upstream `.pcap` and `.pcapng` captures** from **`rusticata/pcap-parser`** (Apache-2.0/MIT — official PCAPNG Big-Endian vs Little-Endian reference files `test001`, `test010`, `test016`, `test017`, and `ntp.pcap`) and **`the-tcpdump-group/tcpdump`** (BSD-3-Clause — real DHCP, DNS, ICMPv6, BGP, malformed ARP/IPv6, and DNS compression-loop DoS `dns-zlip-1.pcap`), with full provenance in `conformance/third_party/ATTRIBUTION.md`.
  - Automated CI verification of BE/LE endianness parity, RFC 8259 JSON validity, hostile fuzz resilience, and PCAPNG round-trip preservation on all 18 files across `wasm-gc`, `wasm`, and `js`.
- **Real Disk-I/O `tshark`-Compatible CLI (`cmd/main`, via `moonbitlang/x/fs`)**:
  - Added `-r` / `--read <file.pcap|.pcapng>` to dissect real packet captures directly from local disk.
  - Added `-Y` / `-f` / `--filter <expr>` + `-w` / `--write <out.pcapng>` to filter and slice real captures to fresh `.pcapng` files on disk.
  - Added `-o` / `--output <file>` to export CLI text, JSON, Markdown, CSV, or Mermaid reports directly to disk.
  - Core library packages and browser bundle (`web_api` / `docs/moonshark_engine.js`) remain **100% zero-FFI `moonbitlang/core`** with zero `node:fs` imports.
- **Pure-MoonBit ASN.1 DER & RFC 5280 X.509 v3 Certificate Chain Decoder (`x509/` + `tls/`)**:
  - Complete DER TLV reader/writer (multi-byte definite lengths, strict DER indefinite-length rejection), base-128 OID dotted-decimal decoder, UTCTime/GeneralizedTime validity parser, Issuer/Subject DN & CN extraction, SAN DNS extension parsing, self-signed check, and SHA-256 certificate thumbprint.
  - Wired into TLS Handshake type `11` (`Certificate`) for multi-certificate chain inspection, dedicated `X.509 Certificate` protocol tree layers, **Detector #21 (Expired / Self-Signed X.509 Certificate Audit)**, and `x509` / `tls.cert.*` display filter fields.
- **Pure-MoonBit RFC 7541 HPACK HTTP/2 Header Decompression (`http/hpack.mbt` + `http/http2.mbt`)**:
  - Complete 61-entry Appendix A Static Table, stateful FIFO Dynamic Table with size-update & eviction (`HpackDecoder`), prefix integer codec, and full 256-symbol + EOS **Appendix B Canonical Huffman encoder & decoder** (Kraft sum $= 2^{30}$, 0 mismatches; verified on official RFC 7541 §C.4 test vectors).
  - Wired into HTTP/2 `HEADERS` frames, exposing decoded `:method`, `:path`, `:authority`, `:status`, and custom headers in the protocol tree, filter DSL (`http2.method`, `http2.path`, `http2.authority`, `http2.status`, `http2.header`), and HTTP/2 5xx / cleartext secret-leak detectors.
- **RFC 791 IPv4 Fragment Reassembly (`l3/frag.mbt`) & RFC 9112 HTTP/1.1 Chunked Body Reassembly (`http/http.mbt`)**:
  - Reassembles out-of-order IPv4 fragments by `(src_ip, dst_ip, id, proto)` with byte-coverage tracking, missing-hole detection, and **Detector #22 (IPv4 Fragmentation / Overlapping Teardrop Detection)**.
  - Cleanly decodes `Transfer-Encoding: chunked` HTTP/1.1 bodies (stripping hex chunk lengths and chunk extensions).
  - Added 13th built-in scenario `tls_x509_hpack_ipfrag` and upgraded Studio to **Studio v0.5** (22 detectors, 85+ filter fields, 13 scenarios).
- **Quality & Performance Milestone**:
  - **232 / 232 cross-target tests** passing identically on `wasm-gc`, `wasm`, `js`, and `wasm-gc --release`; **92.7% library coverage** (`6,218 / 6,710`); **33,857 pkts/sec** single-capture Node benchmark; **0 warnings**.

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
