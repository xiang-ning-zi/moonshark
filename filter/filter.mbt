///|
/// Syntax or evaluation error raised by the Wireshark-style Display Filter DSL compiler.
#derive(Eq, Debug)
pub(all) suberror FilterError {
  LexError(pos~ : Int32, message~ : String)
  ParseError(pos~ : Int32, message~ : String)
}

///|
pub impl Show for FilterError with fn output(self, logger) {
  match self {
    LexError(pos~, message~) =>
      logger.write_string("Filter lex error at col \{pos}: \{message}")
    ParseError(pos~, message~) =>
      logger.write_string("Filter parse error at col \{pos}: \{message}")
  }
}

///|
#derive(Eq, Debug)
pub(all) enum CmpOp {
  Eq
  Ne
  Gt
  Ge
  Lt
  Le
  Contains
  StartsWith
}

///|
#derive(Eq, Debug)
pub(all) enum Literal {
  Str(String)
  Num(Int32)
  Bool(Bool)
}

///|
/// Compiled Abstract Syntax Tree for Wireshark-style display filter expressions.
#derive(Eq, Debug)
pub(all) enum Expr {
  Or(Expr, Expr)
  And(Expr, Expr)
  Not(Expr)
  HasField(String)
  Compare(field~ : String, op~ : CmpOp, value~ : Literal)
  InSet(field~ : String, values~ : Array[Literal])
}

///|
fn CmpOp::symbol(self : CmpOp) -> String {
  match self {
    Eq => "=="
    Ne => "!="
    Gt => ">"
    Ge => ">="
    Lt => "<"
    Le => "<="
    Contains => "contains"
    StartsWith => "startswith"
  }
}

///|
fn Literal::to_display(self : Literal) -> String {
  match self {
    Str(s) => "\"\{s}\""
    Num(n) => n.to_string()
    Bool(b) => b.to_string()
  }
}

///|
/// Render the compiled filter AST in canonical parenthesized form.
pub fn Expr::to_canonical(self : Expr) -> String {
  match self {
    Or(a, b) => "(\{a.to_canonical()} || \{b.to_canonical()})"
    And(a, b) => "(\{a.to_canonical()} && \{b.to_canonical()})"
    Not(x) => "(!\{x.to_canonical()})"
    HasField(f) => f
    Compare(field~, op~, value~) =>
      "\{field} \{op.symbol()} \{value.to_display()}"
    InSet(field~, values~) => {
      let sb = StringBuilder()
      sb.write_string("\{field} in {")
      for i = 0; i < values.length(); i = i + 1 {
        if i > 0 {
          sb.write_string(", ")
        }
        sb.write_string(values[i].to_display())
      }
      sb.write_char('}')
      sb.to_string()
    }
  }
}

///|
priv enum TokenKind {
  Ident(String)
  StringLit(String)
  NumberLit(Int32)
  And
  Or
  Not
  Eq
  Ne
  Gt
  Ge
  Lt
  Le
  Contains
  StartsWith
  In
  LParen
  RParen
  LBrace
  RBrace
  Comma
  Eof
}

///|
priv struct Token {
  kind : TokenKind
  pos : Int32
}

///|
fn is_ident_start(c : Char) -> Bool {
  (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'
}

///|
fn is_ident_char(c : Char) -> Bool {
  is_ident_start(c) || (c >= '0' && c <= '9') || c == '.' || c == '-'
}

///|
fn to_lower(s : String) -> String {
  let sb = StringBuilder()
  for c in s {
    let code = c.to_int()
    if code >= 65 && code <= 90 {
      sb.write_char((code + 32).unsafe_to_char())
    } else {
      sb.write_char(c)
    }
  }
  sb.to_string()
}

///|
fn tokenize(input : String) -> Array[Token] raise FilterError {
  let chars : Array[Char] = []
  for c in input {
    chars.push(c)
  }
  let n = chars.length()
  let tokens : Array[Token] = []
  let mut i = 0
  while i < n {
    let c = chars[i]
    if c == ' ' || c == '\t' || c == '\r' || c == '\n' {
      i += 1
      continue
    }
    let start = i
    if c == '(' {
      tokens.push({ kind: LParen, pos: start, })
      i += 1
    } else if c == ')' {
      tokens.push({ kind: RParen, pos: start, })
      i += 1
    } else if c == '{' {
      tokens.push({ kind: LBrace, pos: start, })
      i += 1
    } else if c == '}' {
      tokens.push({ kind: RBrace, pos: start, })
      i += 1
    } else if c == ',' {
      tokens.push({ kind: Comma, pos: start, })
      i += 1
    } else if c == '&' && i + 1 < n && chars[i + 1] == '&' {
      tokens.push({ kind: And, pos: start, })
      i += 2
    } else if c == '|' && i + 1 < n && chars[i + 1] == '|' {
      tokens.push({ kind: Or, pos: start, })
      i += 2
    } else if c == '=' && i + 1 < n && chars[i + 1] == '=' {
      tokens.push({ kind: Eq, pos: start, })
      i += 2
    } else if c == '!' && i + 1 < n && chars[i + 1] == '=' {
      tokens.push({ kind: Ne, pos: start, })
      i += 2
    } else if c == '!' {
      tokens.push({ kind: Not, pos: start, })
      i += 1
    } else if c == '>' && i + 1 < n && chars[i + 1] == '=' {
      tokens.push({ kind: Ge, pos: start, })
      i += 2
    } else if c == '>' {
      tokens.push({ kind: Gt, pos: start, })
      i += 1
    } else if c == '<' && i + 1 < n && chars[i + 1] == '=' {
      tokens.push({ kind: Le, pos: start, })
      i += 2
    } else if c == '<' {
      tokens.push({ kind: Lt, pos: start, })
      i += 1
    } else if c == '"' || c == '\'' {
      let quote = c
      i += 1
      let sb = StringBuilder()
      let mut closed = false
      while i < n {
        if chars[i] == '\\' && i + 1 < n {
          sb.write_char(chars[i + 1])
          i += 2
        } else if chars[i] == quote {
          i += 1
          closed = true
          break
        } else {
          sb.write_char(chars[i])
          i += 1
        }
      }
      if !closed {
        raise LexError(pos=start, message="unterminated string literal")
      }
      tokens.push({ kind: StringLit(sb.to_string()), pos: start, })
    } else if c >= '0' && c <= '9' {
      // Could be an integer, IPv4/IPv6 address, or CIDR block like 10.12.0.0/16
      let sb = StringBuilder()
      let mut has_addr_char = false
      while i < n &&
            (
              (chars[i] >= '0' && chars[i] <= '9') ||
              chars[i] == '.' ||
              chars[i] == ':' ||
              chars[i] == '/'
            ) {
        if chars[i] == '.' || chars[i] == ':' || chars[i] == '/' {
          has_addr_char = true
        }
        sb.write_char(chars[i])
        i += 1
      }
      let raw = sb.to_string()
      if has_addr_char {
        tokens.push({ kind: StringLit(raw), pos: start, })
      } else {
        let mut val = 0
        for d in raw {
          val = val * 10 + (d.to_int() - 48)
        }
        tokens.push({ kind: NumberLit(val), pos: start, })
      }
    } else if is_ident_start(c) {
      let sb = StringBuilder()
      while i < n && is_ident_char(chars[i]) {
        sb.write_char(chars[i])
        i += 1
      }
      let word = sb.to_string()
      let lw = to_lower(word)
      let kind : TokenKind = match lw {
        "and" => And
        "or" => Or
        "not" => Not
        "contains" => Contains
        "startswith" => StartsWith
        "in" => In
        "eq" => Eq
        "ne" => Ne
        "gt" => Gt
        "ge" => Ge
        "lt" => Lt
        "le" => Le
        _ => Ident(lw)
      }
      tokens.push({ kind, pos: start, })
    } else {
      raise LexError(pos=start, message="unexpected character '\{c}'")
    }
  }
  tokens.push({ kind: Eof, pos: n, })
  tokens
}

///|
priv struct Parser {
  tokens : Array[Token]
  mut pos : Int32
}

///|
fn Parser::peek(self : Parser) -> Token {
  self.tokens[self.pos]
}

///|
fn Parser::advance(self : Parser) -> Token {
  let t = self.tokens[self.pos]
  if self.pos + 1 < self.tokens.length() {
    self.pos += 1
  }
  t
}

///|
fn Parser::parse_or(self : Parser) -> Expr raise FilterError {
  let mut left = self.parse_and()
  while true {
    match self.peek().kind {
      Or => {
        let _ = self.advance()
        let right = self.parse_and()
        left = Or(left, right)
      }
      _ => break
    }
  }
  left
}

///|
fn Parser::parse_and(self : Parser) -> Expr raise FilterError {
  let mut left = self.parse_unary()
  while true {
    match self.peek().kind {
      And => {
        let _ = self.advance()
        let right = self.parse_unary()
        left = And(left, right)
      }
      _ => break
    }
  }
  left
}

///|
fn Parser::parse_unary(self : Parser) -> Expr raise FilterError {
  match self.peek().kind {
    Not => {
      let _ = self.advance()
      Not(self.parse_unary())
    }
    _ => self.parse_primary()
  }
}

///|
fn Parser::parse_primary(self : Parser) -> Expr raise FilterError {
  let tok = self.peek()
  match tok.kind {
    LParen => {
      let _ = self.advance()
      let inner = self.parse_or()
      match self.peek().kind {
        RParen => {
          let _ = self.advance()
          inner
        }
        _ =>
          raise ParseError(pos=self.peek().pos, message="expected closing ')'")
      }
    }
    Ident(field) => {
      validate_field_name(field, tok.pos)
      let _ = self.advance()
      match self.peek().kind {
        In => {
          let _ = self.advance()
          match self.peek().kind {
            LBrace => {
              let _ = self.advance()
              let values : Array[Literal] = []
              while true {
                match self.peek().kind {
                  RBrace => {
                    let _ = self.advance()
                    break
                  }
                  Comma => {
                    let _ = self.advance()
                    continue
                  }
                  Eof =>
                    raise ParseError(
                      pos=self.peek().pos,
                      message="unterminated set literal; expected '}'",
                    )
                  _ => {
                    let item = self.advance()
                    let lit : Literal = match item.kind {
                      StringLit(s) => Str(s)
                      NumberLit(n) => Num(n)
                      Ident("true") => Bool(true)
                      Ident("false") => Bool(false)
                      Ident(s) => Str(s)
                      _ =>
                        raise ParseError(
                          pos=item.pos,
                          message="expected literal inside '{...}' set",
                        )
                    }
                    values.push(lit)
                  }
                }
              }
              return InSet(field~, values~)
            }
            _ =>
              raise ParseError(
                pos=self.peek().pos,
                message="expected '{' after 'in' operator",
              )
          }
        }
        _ => ()
      }
      let op_opt : CmpOp? = match self.peek().kind {
        Eq => Some(Eq)
        Ne => Some(Ne)
        Gt => Some(Gt)
        Ge => Some(Ge)
        Lt => Some(Lt)
        Le => Some(Le)
        Contains => Some(Contains)
        StartsWith => Some(StartsWith)
        _ => None
      }
      match op_opt {
        None => HasField(field)
        Some(op) => {
          let _ = self.advance()
          let rhs = self.advance()
          let lit : Literal = match rhs.kind {
            StringLit(s) => Str(s)
            NumberLit(n) => Num(n)
            Ident("true") => Bool(true)
            Ident("false") => Bool(false)
            Ident(s) => Str(s)
            _ =>
              raise ParseError(
                pos=rhs.pos,
                message="expected literal value after comparison operator",
              )
          }
          Compare(field~, op~, value=lit)
        }
      }
    }
    _ =>
      raise ParseError(
        pos=tok.pos,
        message="expected field name, protocol name, or '('",
      )
  }
}

///|
/// Compile a Wireshark display filter OR classic `tcpdump` BPF expression into an AST.
pub fn parse_filter(input : String) -> Expr raise FilterError {
  if looks_like_bpf(input) {
    let translated = translate_bpf_to_display_filter(input)
    let tokens = tokenize(translated)
    let p : Parser = { tokens, pos: 0, }
    let expr = p.parse_or()
    match p.peek().kind {
      Eof => return expr
      _ =>
        raise ParseError(
          pos=p.peek().pos,
          message="unexpected trailing token in translated BPF filter",
        )
    }
  }
  let tokens = tokenize(input)
  let p : Parser = { tokens, pos: 0, }
  let expr = p.parse_or()
  match p.peek().kind {
    Eof => expr
    _ =>
      raise ParseError(
        pos=p.peek().pos,
        message="unexpected trailing token in filter expression",
      )
  }
}

///|
priv enum FieldValue {
  VBool(Bool)
  VInt(Int32)
  VStr(String)
  VMultiStr(Array[String])
  VMultiInt(Array[Int32])
  VNone
}

///|
fn has_layer_prefix(pkt : @packet.DissectedPacket, prefix : String) -> Bool {
  for l in pkt.layers {
    if l.name.has_prefix(prefix) {
      return true
    }
  }
  false
}

///|
fn has_layer_contains(pkt : @packet.DissectedPacket, needle : String) -> Bool {
  for l in pkt.layers {
    if l.name.contains(needle) {
      return true
    }
  }
  false
}

///|
fn find_layer_field(
  pkt : @packet.DissectedPacket,
  layer_prefix : String,
  keys : Array[String],
) -> String? {
  for l in pkt.layers {
    if l.name.has_prefix(layer_prefix) {
      for kv in l.fields {
        let lk = to_lower(kv.0)
        for want in keys {
          if lk == want {
            return Some(kv.1)
          }
        }
      }
    }
  }
  None
}

///|
fn parse_leading_int(s : String) -> Int32? {
  let mut started = false
  let mut val = 0
  for c in s {
    let code = c.to_int()
    if code >= 48 && code <= 57 {
      started = true
      val = val * 10 + (code - 48)
    } else if started {
      break
    } else if c != ' ' && c != '\t' {
      return None
    }
  }
  if started {
    Some(val)
  } else {
    None
  }
}

///|
fn is_weak_sig_text(s : String) -> Bool {
  let ls = to_lower(s)
  ls.contains("sha1") || ls.contains("sha-1") || ls.contains("md5")
}

///|
fn extract_field(pkt : @packet.DissectedPacket, field : String) -> FieldValue {
  match field {
    // Protocol presence checks
    "arp" => VBool(pkt.arp is Some(_))
    "ip" | "ipv4" => VBool(pkt.ipv4 is Some(_))
    "ipv6" => VBool(pkt.ipv6 is Some(_))
    "icmp" => VBool(pkt.icmp is Some(_))
    "icmpv6" =>
      VBool(pkt.protocol == "ICMPv6" || has_layer_prefix(pkt, "ICMPv6"))
    "tcp" => VBool(pkt.tcp is Some(_))
    "udp" => VBool(pkt.udp is Some(_))
    "dns" => VBool(pkt.dns is Some(_))
    "dhcp" => VBool(pkt.dhcp is Some(_))
    "http" => VBool(pkt.http is Some(_))
    "https" =>
      VBool(
        pkt.protocol == "HTTPS" || has_layer_contains(pkt, "TLS 1.3 Decrypted"),
      )
    "http2" => VBool(pkt.http2 is Some(_))
    "http3" =>
      VBool(
        pkt.protocol == "HTTP3" ||
        pkt.protocol == "HTTP/3" ||
        has_layer_prefix(pkt, "HTTP/3") ||
        has_layer_prefix(pkt, "HTTP3"),
      )
    "ws" | "websocket" => VBool(pkt.ws is Some(_))
    "tls" => VBool(pkt.tls is Some(_))
    "x509" => {
      let has_cert = match pkt.tls {
        Some(tl) => tl.certs.length() > 0
        None => false
      }
      VBool(has_cert || has_layer_prefix(pkt, "X.509"))
    }
    "quic" => VBool(pkt.quic is Some(_) || has_layer_prefix(pkt, "QUIC"))
    "vxlan" => VBool(pkt.protocol == "VXLAN" || has_layer_prefix(pkt, "VXLAN"))
    "redis" => VBool(pkt.redis is Some(_))
    "pg" | "postgres" | "postgresql" => VBool(pkt.postgres is Some(_))
    "ssh" => VBool(pkt.ssh is Some(_))
    "mysql" => VBool(pkt.mysql is Some(_))
    "mqtt" => VBool(pkt.mqtt is Some(_))
    "grpc" | "protobuf" => VBool(pkt.grpc is Some(_))

    // Frame fields
    "frame.number" => VInt(pkt.index)
    "frame.len" => VInt(pkt.captured_len)
    "frame.protocol" => VStr(to_lower(pkt.protocol))
    "frame.info" => VStr(pkt.info)

    // IP fields
    "ip.src" | "ipv4.src" | "ipv6.src" => VStr(pkt.src)
    "ip.dst" | "ipv4.dst" | "ipv6.dst" => VStr(pkt.dst)
    "ip.addr" => VMultiStr([pkt.src, pkt.dst])
    "ip.ttl" =>
      match pkt.ipv4 {
        Some(ip) => VInt(ip.ttl)
        None =>
          match pkt.ipv6 {
            Some(ip6) => VInt(ip6.hop_limit)
            None => VNone
          }
      }
    "ip.proto" =>
      match pkt.ipv4 {
        Some(ip) => VInt(ip.protocol)
        None => VNone
      }
    "ip.frag" =>
      match pkt.ipv4 {
        Some(ip) => VBool(ip.more_fragments || ip.fragment_offset > 0)
        None => VNone
      }
    "ip.mf" =>
      match pkt.ipv4 {
        Some(ip) => VBool(ip.more_fragments)
        None => VNone
      }
    "ip.frag_offset" =>
      match pkt.ipv4 {
        Some(ip) => VInt(ip.fragment_offset)
        None => VNone
      }

    // TCP fields
    "tcp.srcport" =>
      match pkt.tcp {
        Some(t) => VInt(t.src_port.reinterpret_as_int())
        None => VNone
      }
    "tcp.dstport" =>
      match pkt.tcp {
        Some(t) => VInt(t.dst_port.reinterpret_as_int())
        None => VNone
      }
    "tcp.port" =>
      match pkt.tcp {
        Some(t) =>
          VMultiInt([
            t.src_port.reinterpret_as_int(),
            t.dst_port.reinterpret_as_int(),
          ])
        None => VNone
      }
    "tcp.len" =>
      match pkt.tcp {
        Some(t) => VInt(t.payload_len)
        None => VNone
      }
    "tcp.window" =>
      match pkt.tcp {
        Some(t) => VInt(t.window.reinterpret_as_int())
        None => VNone
      }
    "tcp.stream" =>
      match pkt.flow_id {
        Some(fid) => VInt(fid)
        None => VNone
      }
    "tcp.flags.syn" =>
      match pkt.tcp {
        Some(t) => VBool(t.flags.syn)
        None => VNone
      }
    "tcp.flags.ack" =>
      match pkt.tcp {
        Some(t) => VBool(t.flags.ack)
        None => VNone
      }
    "tcp.flags.rst" =>
      match pkt.tcp {
        Some(t) => VBool(t.flags.rst)
        None => VNone
      }
    "tcp.flags.fin" =>
      match pkt.tcp {
        Some(t) => VBool(t.flags.fin)
        None => VNone
      }
    "tcp.flags.psh" =>
      match pkt.tcp {
        Some(t) => VBool(t.flags.psh)
        None => VNone
      }
    "tcp.retrans" => VBool(pkt.is_retransmission)
    "tcp.ooo" => VBool(pkt.is_out_of_order)
    "tcp.zero_window" => VBool(pkt.is_zero_window)

    // UDP fields
    "udp.srcport" =>
      match pkt.udp {
        Some(u) => VInt(u.src_port.reinterpret_as_int())
        None => VNone
      }
    "udp.dstport" =>
      match pkt.udp {
        Some(u) => VInt(u.dst_port.reinterpret_as_int())
        None => VNone
      }
    "udp.port" =>
      match pkt.udp {
        Some(u) =>
          VMultiInt([
            u.src_port.reinterpret_as_int(),
            u.dst_port.reinterpret_as_int(),
          ])
        None => VNone
      }

    // DNS fields
    "dns.qry.name" =>
      match pkt.dns {
        Some(d) =>
          if d.questions.length() > 0 {
            VStr(d.questions[0].name)
          } else {
            VNone
          }
        None => VNone
      }
    "dns.rcode" =>
      match pkt.dns {
        Some(d) => VInt(d.rcode)
        None => VNone
      }
    "dns.is_response" =>
      match pkt.dns {
        Some(d) => VBool(d.is_response)
        None => VNone
      }

    // HTTP fields
    "http.method" =>
      match pkt.http {
        Some(h) => if h.is_request { VStr(h.method_name) } else { VNone }
        None => VNone
      }
    "http.uri" =>
      match pkt.http {
        Some(h) => if h.is_request { VStr(h.uri) } else { VNone }
        None => VNone
      }
    "http.host" =>
      match pkt.http {
        Some(h) =>
          match h.host {
            Some(host) => VStr(host)
            None => VNone
          }
        None => VNone
      }
    "http.status" | "http.response.code" =>
      match pkt.http {
        Some(h) => if !h.is_request { VInt(h.status_code) } else { VNone }
        None => VNone
      }
    "http.chunked" =>
      match pkt.http {
        Some(h) => VBool(h.is_chunked)
        None => VNone
      }
    "http.gzip_decoded" => {
      let mut has_http_layer = pkt.http is Some(_)
      let mut decoded = false
      for l in pkt.layers {
        if l.name.has_prefix("HTTP") {
          has_http_layer = true
          for kv in l.fields {
            let lk = to_lower(kv.0)
            let lv = to_lower(kv.1)
            if lk == "gzip decompressed" ||
              lk == "deflate decompressed" ||
              lk == "content-encoding decompressed" ||
              (lk.contains("gzip") && lk.contains("decomp")) ||
              (lk == "content-encoding" && lv.contains("decomp")) {
              decoded = true
              break
            }
          }
        }
        if decoded {
          break
        }
      }
      if decoded {
        VBool(true)
      } else if has_http_layer {
        VBool(false)
      } else {
        VNone
      }
    }
    // HTTP/3 (RFC 9114 + QPACK) layer-backed fields
    "http3.method" => {
      let keys = ["method", ":method", "qpack :method"]
      match find_layer_field(pkt, "HTTP/3", keys) {
        Some(v) => VStr(v)
        None =>
          match find_layer_field(pkt, "HTTP3", keys) {
            Some(v) => VStr(v)
            None => VNone
          }
      }
    }
    "http3.status" => {
      let keys = ["status", ":status", "qpack :status"]
      let raw_opt = match find_layer_field(pkt, "HTTP/3", keys) {
        Some(v) => Some(v)
        None => find_layer_field(pkt, "HTTP3", keys)
      }
      match raw_opt {
        Some(v) =>
          match parse_leading_int(v) {
            Some(n) => VInt(n)
            None => VNone
          }
        None => VNone
      }
    }
    "http3.path" => {
      let keys = ["path", ":path", "qpack :path", "uri"]
      match find_layer_field(pkt, "HTTP/3", keys) {
        Some(v) => VStr(v)
        None =>
          match find_layer_field(pkt, "HTTP3", keys) {
            Some(v) => VStr(v)
            None => VNone
          }
      }
    }

    // TLS fields
    "tls.sni" | "tls.handshake.extensions_server_name" =>
      match pkt.tls {
        Some(tl) =>
          match tl.sni {
            Some(s) => VStr(s)
            None => VNone
          }
        None => VNone
      }
    "tls.ja3" =>
      match pkt.tls {
        Some(tl) =>
          match tl.ja3_hash {
            Some(h) => VStr(h)
            None => VNone
          }
        None => VNone
      }
    "tls.ja4" =>
      match pkt.tls {
        Some(tl) =>
          match tl.ja4_fingerprint {
            Some(h) => VStr(h)
            None => VNone
          }
        None => VNone
      }
    "tls.alert" =>
      match pkt.tls {
        Some(tl) =>
          match tl.alert_description {
            Some(d) => VStr(d)
            None => VNone
          }
        None => VNone
      }
    "tls.alert.level" =>
      match pkt.tls {
        Some(tl) =>
          match tl.alert_level {
            Some(l) => VStr(l)
            None => VNone
          }
        None => VNone
      }
    "tls.version" =>
      match pkt.tls {
        Some(tl) => VStr(tl.effective_version)
        None => VNone
      }
    "tls.cert.cn" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            match tl.certs[0].subject_cn {
              Some(cn) => VStr(cn)
              None => VStr(tl.certs[0].subject_dn)
            }
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.issuer" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            match tl.certs[0].issuer_cn {
              Some(cn) => VStr(cn)
              None => VStr(tl.certs[0].issuer_dn)
            }
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.san" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 && tl.certs[0].san_dns_names.length() > 0 {
            VMultiStr(tl.certs[0].san_dns_names)
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.self_signed" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            VBool(tl.certs[0].is_self_signed)
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.expired" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            let yr = tl.certs[0].not_after_year
            VBool(yr > 0 && yr < 2026)
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.sha256" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            VStr(tl.certs[0].sha256_fingerprint)
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.count" =>
      match pkt.tls {
        Some(tl) => VInt(tl.certs.length())
        None => VNone
      }
    "tls.cert.is_ca" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            VBool(tl.certs[0].is_ca)
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.key_bits" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            VInt(tl.certs[0].public_key_bits)
          } else {
            VNone
          }
        None => VNone
      }
    "tls.cert.key_alg" =>
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            VStr(tl.certs[0].public_key_algorithm)
          } else {
            VNone
          }
        None => VNone
      }
    "tls.weak" =>
      match pkt.tls {
        Some(tl) => VBool(tl.is_weak_tls)
        None => VNone
      }
    "tls.records" =>
      match pkt.tls {
        Some(tl) => VInt(tl.record_count)
        None => VNone
      }
    "tls.cert.weak_sig" => {
      let mut has_cert = false
      let mut weak = false
      match pkt.tls {
        Some(tl) =>
          if tl.certs.length() > 0 {
            has_cert = true
            for cert in tl.certs {
              if is_weak_sig_text(cert.signature_algorithm) {
                weak = true
                break
              }
            }
          }
        None => ()
      }
      if !weak {
        for l in pkt.layers {
          if l.name.has_prefix("X.509") {
            has_cert = true
            for kv in l.fields {
              let lk = to_lower(kv.0)
              let lv = to_lower(kv.1)
              if lk == "weak signature" &&
                (lv == "true" || lv.contains("weak") || is_weak_sig_text(lv)) {
                weak = true
                break
              } else if lk == "signature algorithm" && is_weak_sig_text(lv) {
                weak = true
                break
              }
            }
          }
          if weak {
            break
          }
        }
      }
      if weak {
        VBool(true)
      } else if has_cert {
        VBool(false)
      } else {
        VNone
      }
    }
    // QUIC fields (supports both Long Header struct and 1-RTT Short Header layer metadata)
    "quic.decrypted" =>
      match pkt.quic {
        Some(q) =>
          if q.decrypted is Some(_) {
            VBool(true)
          } else {
            match
              find_layer_field(pkt, "QUIC", [
                "rfc 9001 decryption", "decrypted packet number", "1-rtt decryption",
              ]) {
              Some(_) => VBool(true)
              None => VBool(false)
            }
          }
        None =>
          if has_layer_prefix(pkt, "QUIC") {
            match
              find_layer_field(pkt, "QUIC", [
                "rfc 9001 decryption", "decrypted packet number", "1-rtt decryption",
              ]) {
              Some(_) => VBool(true)
              None => VBool(false)
            }
          } else {
            VNone
          }
      }
    "quic.pn" =>
      match pkt.quic {
        Some(q) =>
          match q.decrypted {
            Some(dec) => VInt(dec.packet_number.to_int())
            None =>
              match
                find_layer_field(pkt, "QUIC", [
                  "decrypted packet number", "packet number",
                ]) {
                Some(v) =>
                  match parse_leading_int(v) {
                    Some(n) => VInt(n)
                    None => VNone
                  }
                None => VNone
              }
          }
        None =>
          match
            find_layer_field(pkt, "QUIC", [
              "decrypted packet number", "packet number",
            ]) {
            Some(v) =>
              match parse_leading_int(v) {
                Some(n) => VInt(n)
                None => VNone
              }
            None => VNone
          }
      }
    "quic.stream_id" => {
      let keys = ["stream id", "quic stream id"]
      let raw_opt = match find_layer_field(pkt, "QUIC", keys) {
        Some(v) => Some(v)
        None =>
          match find_layer_field(pkt, "HTTP/3", keys) {
            Some(v) => Some(v)
            None => find_layer_field(pkt, "HTTP3", keys)
          }
      }
      match raw_opt {
        Some(v) =>
          match parse_leading_int(v) {
            Some(n) => VInt(n)
            None => VNone
          }
        None => VNone
      }
    }
    "quic.encrypted_1rtt" => {
      let mut is_quic = pkt.quic is Some(_)
      let mut is_1rtt = false
      for l in pkt.layers {
        if l.name.has_prefix("QUIC") {
          is_quic = true
          for kv in l.fields {
            let lk = to_lower(kv.0)
            let lv = to_lower(kv.1)
            if lk == "packet type" &&
              (lv.contains("1-rtt") || lv.contains("short")) {
              is_1rtt = true
              break
            } else if lk == "encrypted 1-rtt" && lv == "true" {
              is_1rtt = true
              break
            }
          }
        }
        if is_1rtt {
          break
        }
      }
      if is_1rtt {
        VBool(true)
      } else if is_quic {
        VBool(false)
      } else {
        VNone
      }
    }
    // DHCP fields
    "dhcp.type" =>
      match pkt.dhcp {
        Some(d) => VStr(d.message_type_name)
        None => VNone
      }
    "dhcp.hostname" =>
      match pkt.dhcp {
        Some(d) =>
          match d.hostname {
            Some(h) => VStr(h)
            None => VNone
          }
        None => VNone
      }
    // HTTP/2 fields
    "http2.type" =>
      match pkt.http2 {
        Some(h2) => VStr(h2.frame_type_name)
        None => VNone
      }
    "http2.stream" =>
      match pkt.http2 {
        Some(h2) => VInt(h2.stream_id.reinterpret_as_int())
        None => VNone
      }
    "http2.error" =>
      match pkt.http2 {
        Some(h2) =>
          match h2.error_name {
            Some(e) => VStr(e)
            None => VNone
          }
        None => VNone
      }
    "http2.method" =>
      match pkt.http2 {
        Some(h2) => {
          let mut res : FieldValue = VNone
          for kv in h2.headers {
            if kv.0 == ":method" {
              res = VStr(kv.1)
              break
            }
          }
          res
        }
        None => VNone
      }
    "http2.path" =>
      match pkt.http2 {
        Some(h2) => {
          let mut res : FieldValue = VNone
          for kv in h2.headers {
            if kv.0 == ":path" {
              res = VStr(kv.1)
              break
            }
          }
          res
        }
        None => VNone
      }
    "http2.authority" =>
      match pkt.http2 {
        Some(h2) => {
          let mut res : FieldValue = VNone
          for kv in h2.headers {
            if kv.0 == ":authority" {
              res = VStr(kv.1)
              break
            }
          }
          res
        }
        None => VNone
      }
    "http2.status" =>
      match pkt.http2 {
        Some(h2) => {
          let mut res : FieldValue = VNone
          for kv in h2.headers {
            if kv.0 == ":status" {
              let mut n = 0
              let mut ok = kv.1.length() > 0
              for c in kv.1 {
                let code = c.to_int()
                if code >= 48 && code <= 57 {
                  n = n * 10 + (code - 48)
                } else {
                  ok = false
                }
              }
              if ok {
                res = VInt(n)
              }
              break
            }
          }
          res
        }
        None => VNone
      }
    "http2.header" =>
      match pkt.http2 {
        Some(h2) =>
          if h2.headers.length() > 0 {
            let arr : Array[String] = []
            for kv in h2.headers {
              arr.push("\{kv.0}: \{kv.1}")
            }
            VMultiStr(arr)
          } else {
            VNone
          }
        None => VNone
      }
    // Redis fields
    "redis.cmd" =>
      match pkt.redis {
        Some(r) =>
          match r.command {
            Some(c) => VStr(c)
            None => VNone
          }
        None => VNone
      }
    "redis.key" =>
      match pkt.redis {
        Some(r) =>
          match r.key {
            Some(k) => VStr(k)
            None => VNone
          }
        None => VNone
      }
    "redis.is_error" =>
      match pkt.redis {
        Some(r) => VBool(r.is_error)
        None => VNone
      }
    "redis.error" =>
      match pkt.redis {
        Some(r) =>
          match r.error_message {
            Some(em) => VStr(em)
            None => VNone
          }
        None => VNone
      }
    // PostgreSQL fields
    "pg.type" =>
      match pkt.postgres {
        Some(p) => VStr(p.msg_type)
        None => VNone
      }
    "pg.query" =>
      match pkt.postgres {
        Some(p) =>
          match p.query {
            Some(q) => VStr(q)
            None => VNone
          }
        None => VNone
      }
    "pg.sqlstate" =>
      match pkt.postgres {
        Some(p) =>
          match p.sqlstate {
            Some(s) => VStr(s)
            None => VNone
          }
        None => VNone
      }
    "pg.is_error" =>
      match pkt.postgres {
        Some(p) => VBool(p.is_error)
        None => VNone
      }
    "pg.error" =>
      match pkt.postgres {
        Some(p) =>
          match p.error_message {
            Some(em) => VStr(em)
            None => VNone
          }
        None => VNone
      }
    // SSH fields
    "ssh.version" =>
      match pkt.ssh {
        Some(s) => VStr(s.protocol_version)
        None => VNone
      }
    "ssh.software" =>
      match pkt.ssh {
        Some(s) => VStr(s.software)
        None => VNone
      }
    "ssh.legacy" =>
      match pkt.ssh {
        Some(s) => VBool(s.is_legacy_v1)
        None => VNone
      }
    // MySQL fields
    "mysql.type" =>
      match pkt.mysql {
        Some(m) => VStr(m.packet_type)
        None => VNone
      }
    "mysql.query" =>
      match pkt.mysql {
        Some(m) =>
          match m.query {
            Some(q) => VStr(q)
            None => VNone
          }
        None => VNone
      }
    "mysql.is_error" =>
      match pkt.mysql {
        Some(m) => VBool(m.is_error)
        None => VNone
      }
    "mysql.error" =>
      match pkt.mysql {
        Some(m) =>
          match m.error_message {
            Some(em) => VStr(em)
            None => VNone
          }
        None => VNone
      }
    "mysql.sqlstate" =>
      match pkt.mysql {
        Some(m) =>
          match m.sqlstate {
            Some(st) => VStr(st)
            None => VNone
          }
        None => VNone
      }
    // MQTT fields
    "mqtt.type" =>
      match pkt.mqtt {
        Some(m) => VStr(m.packet_type_name)
        None => VNone
      }
    "mqtt.topic" =>
      match pkt.mqtt {
        Some(m) =>
          match m.topic {
            Some(t) => VStr(t)
            None => VNone
          }
        None => VNone
      }
    "mqtt.client_id" =>
      match pkt.mqtt {
        Some(m) =>
          match m.client_id {
            Some(c) => VStr(c)
            None => VNone
          }
        None => VNone
      }
    "mqtt.cleartext_pwd" =>
      match pkt.mqtt {
        Some(m) => VBool(m.has_cleartext_password)
        None => VNone
      }
    // gRPC / Protobuf fields
    "grpc.fields" =>
      match pkt.grpc {
        Some(g) => VInt(g.fields.length())
        None => VNone
      }
    "grpc.len" =>
      match pkt.grpc {
        Some(g) => VInt(g.message_length)
        None => VNone
      }
    // DNS high-entropy tunneling predicate & frame anomaly shorthand
    "dns.high_entropy" =>
      match pkt.dns {
        Some(d) => {
          let mut hit = false
          for q in d.questions {
            let sb = StringBuilder()
            for c in q.name {
              if c == '.' {
                break
              }
              sb.write_char(c)
            }
            let lbl = sb.to_string()
            if lbl.length() >= 24 && @bin.shannon_entropy_string(lbl) >= 3.5 {
              hit = true
            }
          }
          VBool(hit)
        }
        None => VNone
      }
    "frame.anomaly" =>
      VBool(pkt.is_retransmission || pkt.is_out_of_order || pkt.is_zero_window)
    // Checksum flags
    "ip.checksum_valid" =>
      match pkt.ipv4 {
        Some(ip) => VBool(ip.checksum_valid)
        None => VNone
      }
    "tcp.checksum_valid" =>
      match pkt.tcp {
        Some(t) =>
          match t.checksum_valid {
            Some(v) => VBool(v)
            None => VNone
          }
        None => VNone
      }
    _ => VNone
  }
}

///|
fn eval_int_cmp(a : Int32, op : CmpOp, b : Int32) -> Bool {
  match op {
    Eq => a == b
    Ne => a != b
    Gt => a > b
    Ge => a >= b
    Lt => a < b
    Le => a <= b
    Contains | StartsWith => false
  }
}

///|
fn eval_str_cmp(a : String, op : CmpOp, b : String) -> Bool {
  // Support IPv4 CIDR subnet matching when comparing against a "x.x.x.x/prefix" literal
  if b.contains("/") && @bin.parse_ipv4_cidr(b) is Some(_) {
    let in_net = @bin.ipv4_in_cidr(a, b)
    match op {
      Eq => return in_net
      Ne => return !in_net
      _ => ()
    }
  }
  let la = to_lower(a)
  let lb = to_lower(b)
  match op {
    Eq => la == lb
    Ne => la != lb
    Contains => la.contains(lb)
    StartsWith => la.has_prefix(lb)
    Gt => la > lb
    Ge => la >= lb
    Lt => la < lb
    Le => la <= lb
  }
}

///|
/// Evaluate a compiled filter AST against a dissected packet.
pub fn eval_filter(expr : Expr, pkt : @packet.DissectedPacket) -> Bool {
  match expr {
    Or(a, b) => eval_filter(a, pkt) || eval_filter(b, pkt)
    And(a, b) => eval_filter(a, pkt) && eval_filter(b, pkt)
    Not(inner) => !eval_filter(inner, pkt)
    HasField(field) =>
      match extract_field(pkt, field) {
        VBool(b) => b
        VInt(_) | VStr(_) | VMultiStr(_) | VMultiInt(_) => true
        VNone => false
      }
    Compare(field~, op~, value~) =>
      match (extract_field(pkt, field), value) {
        (VInt(a), Num(b)) => eval_int_cmp(a, op, b)
        (VMultiInt(arr), Num(b)) =>
          match op {
            Ne => {
              let mut all_ne = true
              for x in arr {
                if x == b {
                  all_ne = false
                }
              }
              all_ne
            }
            _ => {
              let mut matched = false
              for x in arr {
                if eval_int_cmp(x, op, b) {
                  matched = true
                }
              }
              matched
            }
          }
        (VStr(a), Str(b)) => eval_str_cmp(a, op, b)
        (VMultiStr(arr), Str(b)) =>
          match op {
            Ne => {
              let mut all_ne = true
              for s in arr {
                if eval_str_cmp(s, Eq, b) {
                  all_ne = false
                }
              }
              all_ne
            }
            _ => {
              let mut matched = false
              for s in arr {
                if eval_str_cmp(s, op, b) {
                  matched = true
                }
              }
              matched
            }
          }
        (VBool(a), Bool(b)) =>
          match op {
            Eq => a == b
            Ne => a != b
            _ => false
          }
        (VBool(a), Num(b)) =>
          match op {
            Eq => a == (b != 0)
            Ne => a != (b != 0)
            _ => false
          }
        _ => false
      }
    InSet(field~, values~) => {
      for v in values {
        if eval_filter(Compare(field~, op=Eq, value=v), pkt) {
          return true
        }
      }
      false
    }
  }
}

///|
/// Filter a list of dissected packets using a Wireshark-style display filter expression.
/// An empty or whitespace-only expression matches all packets.
pub fn filter_packets(
  packets : Array[@packet.DissectedPacket],
  query : String,
) -> Array[@packet.DissectedPacket] raise FilterError {
  let mut has_non_ws = false
  for c in query {
    if c != ' ' && c != '\t' && c != '\r' && c != '\n' {
      has_non_ws = true
      break
    }
  }
  if !has_non_ws {
    return packets.copy()
  }
  let ast = parse_filter(query)
  let out : Array[@packet.DissectedPacket] = []
  for pkt in packets {
    if eval_filter(ast, pkt) {
      out.push(pkt)
    }
  }
  out
}
