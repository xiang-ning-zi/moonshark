# Third-Party Conformance Capture Attribution

The `.pcap` and `.pcapng` files in this directory are unmodified upstream test fixtures used exclusively for independent protocol conformance testing of MoonShark. All upstream projects use Apache-2.0-compatible open-source licenses:

1. **`rusticata_*`** — From [rusticata/pcap-parser](https://github.com/rusticata/pcap-parser) (`assets/`), dual-licensed under **Apache-2.0 / MIT** (including official PCAPNG specification big-endian/little-endian reference test files `test001`, `test010`, `test016`, `test017`, and `ntp.pcap`).
2. **`tcpdump_*`** — From [the-tcpdump-group/tcpdump](https://github.com/the-tcpdump-group/tcpdump) (`tests/`), licensed under **BSD-3-Clause** (covering DNS, DHCP, ICMPv6, BGP, malformed ARP, DNS compression-loop DoS `dns-zlip-1.pcap`, and malformed IPv6 edge cases).
