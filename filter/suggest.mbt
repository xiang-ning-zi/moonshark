///|
/// Canonical registry of all supported Wireshark-style display filter fields and protocol predicates,
/// plus Damerau-Levenshtein typo-aware "Did you mean?" field suggestion engine.

///|
let all_filter_fields : Array[String] = [
  // Protocol presence predicates
  "arp", "ip", "ipv4", "ipv6", "icmp", "icmpv6", "tcp", "udp", "dns", "dhcp", "http",
  "https", "http2", "http3", "ws", "websocket", "tls", "x509", "quic", "vxlan", "redis",
  "pg", "postgres", "postgresql", "ssh", "mysql", "mqtt", "grpc", "protobuf",
  // Frame metadata fields
   "frame.number", "frame.len", "frame.protocol", "frame.info", "frame.anomaly",
  // IPv4 / IPv6 fields
   "ip.src", "ipv4.src", "ipv6.src", "ip.dst", "ipv4.dst", "ipv6.dst", "ip.addr",
  "ip.ttl", "ip.proto", "ip.frag", "ip.mf", "ip.frag_offset", "ip.checksum_valid",
  // TCP fields
   "tcp.srcport", "tcp.dstport", "tcp.port", "tcp.len", "tcp.window", "tcp.stream",
  "tcp.flags.syn", "tcp.flags.ack", "tcp.flags.rst", "tcp.flags.fin", "tcp.flags.psh",
  "tcp.retrans", "tcp.ooo", "tcp.zero_window", "tcp.checksum_valid",
  // UDP fields
   "udp.srcport", "udp.dstport", "udp.port",
  // DNS fields
   "dns.qry.name", "dns.rcode", "dns.is_response", "dns.high_entropy",
  // DHCP fields
   "dhcp.type", "dhcp.hostname",
  // HTTP/1.x fields
   "http.method", "http.uri", "http.host", "http.status", "http.response.code", "http.chunked",
  "http.gzip_decoded",
  // HTTP/2 fields
   "http2.type", "http2.stream", "http2.error", "http2.method", "http2.path", "http2.authority",
  "http2.status", "http2.header",
  // HTTP/3 (RFC 9114 + QPACK) fields
   "http3.method", "http3.status", "http3.path",
  // TLS & X.509 certificate fields
   "tls.sni", "tls.handshake.extensions_server_name", "tls.ja3", "tls.ja4", "tls.alert",
  "tls.alert.level", "tls.version", "tls.weak", "tls.records", "tls.cert.cn", "tls.cert.issuer",
  "tls.cert.san", "tls.cert.self_signed", "tls.cert.expired", "tls.cert.sha256",
  "tls.cert.count", "tls.cert.is_ca", "tls.cert.key_bits", "tls.cert.key_alg", "tls.cert.weak_sig",
  // QUIC (RFC 9000 / 9001) fields
   "quic.decrypted", "quic.pn", "quic.stream_id", "quic.encrypted_1rtt",
  // Database, SSH, IoT, Cloud-native fields
   "redis.cmd", "redis.key", "redis.is_error", "redis.error", "pg.type", "pg.query",
  "pg.sqlstate", "pg.is_error", "pg.error", "ssh.version", "ssh.software", "ssh.legacy",
  "mysql.type", "mysql.query", "mysql.is_error", "mysql.error", "mysql.sqlstate",
  "mqtt.type", "mqtt.topic", "mqtt.client_id", "mqtt.cleartext_pwd", "grpc.fields",
  "grpc.len",
]

///|
/// Return a copy of all supported display filter field names and protocol predicates.
pub fn known_filter_fields() -> Array[String] {
  all_filter_fields.copy()
}

///|
/// Check whether `name` (case-insensitive) is a recognized MoonShark display filter field.
pub fn is_known_filter_field(name : String) -> Bool {
  let q = to_lower(name)
  for f in all_filter_fields {
    if f == q {
      return true
    }
  }
  false
}

///|
fn field_namespace(name : String) -> String {
  let sb = StringBuilder()
  for c in name {
    if c == '.' {
      break
    }
    sb.write_char(c)
  }
  sb.to_string()
}

///|
/// Optimal String Alignment (Damerau-Levenshtein) edit distance supporting
/// insertion, deletion, substitution, and adjacent character transposition.
fn damerau_levenshtein(a : String, b : String) -> Int32 {
  let ca : Array[Char] = []
  for c in a {
    ca.push(c)
  }
  let cb : Array[Char] = []
  for c in b {
    cb.push(c)
  }
  let m = ca.length()
  let n = cb.length()
  if m == 0 {
    return n
  }
  if n == 0 {
    return m
  }
  let cols = n + 1
  let dp : Array[Int32] = Array::make((m + 1) * cols, 0)
  for i = 0; i <= m; i = i + 1 {
    dp[i * cols] = i
  }
  for j = 0; j <= n; j = j + 1 {
    dp[j] = j
  }
  for i = 1; i <= m; i = i + 1 {
    for j = 1; j <= n; j = j + 1 {
      let cost = if ca[i - 1] == cb[j - 1] { 0 } else { 1 }
      let del = dp[(i - 1) * cols + j] + 1
      let ins = dp[i * cols + (j - 1)] + 1
      let sub = dp[(i - 1) * cols + (j - 1)] + cost
      let mut best = if del < ins { del } else { ins }
      if sub < best {
        best = sub
      }
      if i > 1 && j > 1 && ca[i - 1] == cb[j - 2] && ca[i - 2] == cb[j - 1] {
        let trans = dp[(i - 2) * cols + (j - 2)] + 1
        if trans < best {
          best = trans
        }
      }
      dp[i * cols + j] = best
    }
  }
  dp[m * cols + n]
}

///|
fn abs_diff(a : Int32, b : Int32) -> Int32 {
  if a >= b {
    a - b
  } else {
    b - a
  }
}

///|
/// Suggest the closest known MoonShark filter field for a mistyped identifier,
/// e.g. `tcp.prot` -> `Some("tcp.port")`, `htp.status` -> `Some("http.status")`,
/// `quic.decrypt` -> `Some("quic.decrypted")`.
/// Returns `None` if `name` is already valid or has no plausible nearby match.
pub fn suggest_filter_field(name : String) -> String? {
  let q = to_lower(name)
  let qlen = q.length()
  if qlen < 3 || is_known_filter_field(q) {
    return None
  }
  let max_dist = if qlen == 3 { 1 } else if qlen <= 6 { 2 } else { 3 }
  let q_ns = field_namespace(q)
  let q_has_dot = q.contains(".")

  let mut best_field : String? = None
  let mut best_dist = max_dist + 1
  let mut best_same_ns = false
  let mut best_len_diff = 999

  for cand in all_filter_fields {
    let d = damerau_levenshtein(q, cand)
    if d <= max_dist {
      let same_ns = q_has_dot && field_namespace(cand) == q_ns
      let len_diff = abs_diff(cand.length(), qlen)
      let better = if d < best_dist {
        true
      } else if d == best_dist {
        if same_ns && !best_same_ns {
          true
        } else if same_ns == best_same_ns {
          if len_diff < best_len_diff {
            true
          } else if len_diff == best_len_diff {
            match best_field {
              Some(bf) => cand < bf
              None => true
            }
          } else {
            false
          }
        } else {
          false
        }
      } else {
        false
      }
      if better {
        best_field = Some(cand)
        best_dist = d
        best_same_ns = same_ns
        best_len_diff = len_diff
      }
    }
  }

  // For truncated dotted prefixes (e.g. `http.gzip` -> `http.gzip_decoded`,
  // `quic.stream` -> `quic.stream_id`), prefer exact prefix over weak dist-3 edits.
  let mut pref_best : String? = None
  if q_has_dot && qlen >= 6 {
    for cand in all_filter_fields {
      if cand.has_prefix(q) {
        match pref_best {
          None => pref_best = Some(cand)
          Some(cur) =>
            if cand.length() < cur.length() ||
              (cand.length() == cur.length() && cand < cur) {
              pref_best = Some(cand)
            }
        }
      }
    }
  }

  match best_field {
    Some(_) =>
      if best_dist <= 2 {
        best_field
      } else {
        match pref_best {
          Some(_) => pref_best
          None => best_field
        }
      }
    None => pref_best
  }
}

///|
fn validate_field_name(field : String, pos : Int32) -> Unit raise FilterError {
  if is_known_filter_field(field) {
    return
  }
  match suggest_filter_field(field) {
    Some(sug) =>
      raise ParseError(
        pos~,
        message="unknown filter field '\{field}' — did you mean '\{sug}'?",
      )
    None => raise ParseError(pos~, message="unknown filter field '\{field}'")
  }
}
