///|
/// Classic `tcpdump` / libpcap BPF Filter Compatibility Compiler:
/// Translates classic BPF expressions (e.g. `host 10.12.0.21 and tcp dst port 80`,
/// `src net 10.12.0.0/16 and not arp`, `portrange 80-443`) into MoonShark's typed
/// Wireshark Display Filter AST with zero external dependencies.

///|
fn split_bpf_words(input : String) -> Array[String] {
  let out : Array[String] = []
  let sb = StringBuilder()
  let flush = fn() {
    let s = sb.to_string()
    if s.length() > 0 {
      out.push(s)
      sb.reset()
    }
  }
  for c in input {
    if c == ' ' || c == '\t' || c == '\r' || c == '\n' {
      flush()
    } else if c == '(' || c == ')' || c == '!' {
      flush()
      let p = StringBuilder()
      p.write_char(c)
      out.push(p.to_string())
    } else {
      sb.write_char(c)
    }
  }
  flush()
  out
}

///|
fn strip_bpf_prefix(input : String) -> (String, Bool) {
  let trimmed = StringBuilder()
  let mut started = false
  for c in input {
    if !started && (c == ' ' || c == '\t') {
      continue
    }
    started = true
    trimmed.write_char(c)
  }
  let s = trimmed.to_string()
  let ls = to_lower(s)
  if ls.has_prefix("bpf:") {
    let rest = StringBuilder()
    let mut idx = 0
    for c in s {
      if idx >= 4 {
        rest.write_char(c)
      }
      idx += 1
    }
    (rest.to_string(), true)
  } else {
    (s, false)
  }
}

///|
/// Check whether a filter string uses classic `tcpdump` / BPF primitive keywords.
pub fn looks_like_bpf(input : String) -> Bool {
  let (clean, explicit) = strip_bpf_prefix(input)
  if explicit {
    return true
  }
  let words = split_bpf_words(clean)
  for w in words {
    let lw = to_lower(w)
    if lw == "host" ||
      lw == "net" ||
      lw == "port" ||
      lw == "portrange" ||
      lw == "src" ||
      lw == "dst" ||
      lw == "greater" ||
      lw == "less" {
      return true
    }
  }
  false
}

///|
fn split_dash_pair(s : String) -> (String, String)? {
  let a = StringBuilder()
  let b = StringBuilder()
  let mut seen = false
  for c in s {
    if !seen && c == '-' {
      seen = true
    } else if !seen {
      a.write_char(c)
    } else {
      b.write_char(c)
    }
  }
  if seen && a.to_string().length() > 0 && b.to_string().length() > 0 {
    Some((a.to_string(), b.to_string()))
  } else {
    None
  }
}

///|
/// Translate a classic `tcpdump` / BPF filter string into a canonical MoonShark display filter expression.
pub fn translate_bpf_to_display_filter(
  input : String,
) -> String raise FilterError {
  let (clean, _) = strip_bpf_prefix(input)
  let words = split_bpf_words(clean)
  let n = words.length()
  let out : Array[String] = []
  let mut i = 0

  while i < n {
    let lw = to_lower(words[i])
    if lw == "(" ||
      lw == ")" ||
      lw == "and" ||
      lw == "&&" ||
      lw == "or" ||
      lw == "||" ||
      lw == "not" ||
      lw == "!" {
      out.push(words[i])
      i += 1
      continue
    }

    // Optional protocol qualifier: tcp / udp
    let mut proto = ""
    let mut dir = ""
    let start_i = i
    if lw == "tcp" || lw == "udp" {
      // Only treat as qualifier if followed by src/dst/port/portrange
      if i + 1 < n {
        let nxt = to_lower(words[i + 1])
        if nxt == "src" || nxt == "dst" || nxt == "port" || nxt == "portrange" {
          proto = lw
          i += 1
        }
      }
    }
    if i < n {
      let dw = to_lower(words[i])
      if dw == "src" || dw == "dst" {
        if i + 1 < n {
          let nxt = to_lower(words[i + 1])
          if nxt == "host" ||
            nxt == "net" ||
            nxt == "port" ||
            nxt == "portrange" {
            dir = dw
            i += 1
          }
        }
      }
    }

    if i >= n {
      raise ParseError(pos=start_i, message="incomplete BPF expression")
    }
    let kw = to_lower(words[i])
    if kw == "host" || kw == "net" {
      if i + 1 >= n {
        raise ParseError(pos=i, message="expected address after '\{kw}'")
      }
      let target = words[i + 1]
      let field = match dir {
        "src" => "ip.src"
        "dst" => "ip.dst"
        _ => "ip.addr"
      }
      out.push("\{field} == \"\{target}\"")
      i += 2
    } else if kw == "port" {
      if i + 1 >= n {
        raise ParseError(pos=i, message="expected port number after 'port'")
      }
      let pnum = words[i + 1]
      let suffix = match dir {
        "src" => "srcport"
        "dst" => "dstport"
        _ => "port"
      }
      if proto == "tcp" {
        out.push("tcp.\{suffix} == \{pnum}")
      } else if proto == "udp" {
        out.push("udp.\{suffix} == \{pnum}")
      } else {
        out.push("(tcp.\{suffix} == \{pnum} || udp.\{suffix} == \{pnum})")
      }
      i += 2
    } else if kw == "portrange" {
      if i + 1 >= n {
        raise ParseError(pos=i, message="expected lo-hi after 'portrange'")
      }
      let suffix = match dir {
        "src" => "srcport"
        "dst" => "dstport"
        _ => "port"
      }
      match split_dash_pair(words[i + 1]) {
        Some((lo, hi)) =>
          if proto == "tcp" {
            out.push("(tcp.\{suffix} >= \{lo} && tcp.\{suffix} <= \{hi})")
          } else if proto == "udp" {
            out.push("(udp.\{suffix} >= \{lo} && udp.\{suffix} <= \{hi})")
          } else {
            out.push(
              "((tcp.\{suffix} >= \{lo} && tcp.\{suffix} <= \{hi}) || (udp.\{suffix} >= \{lo} && udp.\{suffix} <= \{hi}))",
            )
          }
        None =>
          raise ParseError(
            pos=i + 1,
            message="invalid portrange '\{words[i + 1]}', expected lo-hi",
          )
      }
      i += 2
    } else if kw == "greater" {
      if i + 1 >= n {
        raise ParseError(pos=i, message="expected byte length after 'greater'")
      }
      out.push("frame.len >= \{words[i + 1]}")
      i += 2
    } else if kw == "less" {
      if i + 1 >= n {
        raise ParseError(pos=i, message="expected byte length after 'less'")
      }
      out.push("frame.len <= \{words[i + 1]}")
      i += 2
    } else if kw == "ip6" {
      out.push("ipv6")
      i += 1
    } else if kw == "icmp6" {
      out.push("icmpv6")
      i += 1
    } else {
      // Pass through standard protocol tokens (tcp, udp, icmp, arp, dns, tls, http, quic, ...)
      out.push(words[i])
      i += 1
    }
  }

  let sb = StringBuilder()
  for k = 0; k < out.length(); k = k + 1 {
    if k > 0 {
      sb.write_char(' ')
    }
    sb.write_string(out[k])
  }
  sb.to_string()
}
