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
  LParen
  RParen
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
      // Could be an integer OR an IPv4 address like 192.168.1.1
      let sb = StringBuilder()
      let mut has_dot_or_colon = false
      while i < n &&
            (
              (chars[i] >= '0' && chars[i] <= '9') ||
              chars[i] == '.' ||
              chars[i] == ':'
            ) {
        if chars[i] == '.' || chars[i] == ':' {
          has_dot_or_colon = true
        }
        sb.write_char(chars[i])
        i += 1
      }
      let raw = sb.to_string()
      if has_dot_or_colon {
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
      let _ = self.advance()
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
/// Compile a Wireshark-style display filter expression into an AST.
pub fn parse_filter(input : String) -> Expr raise FilterError {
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
fn extract_field(pkt : @packet.DissectedPacket, field : String) -> FieldValue {
  match field {
    // Protocol presence checks
    "arp" => VBool(pkt.arp is Some(_))
    "ip" | "ipv4" => VBool(pkt.ipv4 is Some(_))
    "ipv6" => VBool(pkt.ipv6 is Some(_))
    "icmp" => VBool(pkt.icmp is Some(_))
    "tcp" => VBool(pkt.tcp is Some(_))
    "udp" => VBool(pkt.udp is Some(_))
    "dns" => VBool(pkt.dns is Some(_))
    "http" => VBool(pkt.http is Some(_))
    "ws" | "websocket" => VBool(pkt.ws is Some(_))
    "tls" => VBool(pkt.tls is Some(_))
    "quic" => VBool(pkt.quic is Some(_))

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
    "tls.version" =>
      match pkt.tls {
        Some(tl) => VStr(tl.effective_version)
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
                if to_lower(s) == to_lower(b) {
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
