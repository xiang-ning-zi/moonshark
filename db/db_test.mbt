///|
test "db: Redis RESP2 command, bulk reply, integer, simple string, and OOM error" {
  let cmd = @db.build_redis_command([
    "SET", "order:98412", "pending", "EX", "60",
  ])
  assert_true(@db.looks_like_redis(cmd, 0, cmd.length()))
  let pc = @db.parse_redis(cmd, 0, cmd.length())
  assert_true(pc.is_command)
  assert_eq(pc.command, Some("SET"))
  assert_eq(pc.key, Some("order:98412"))
  assert_eq(pc.args_count, 5)
  assert_eq(pc.is_error, false)
  assert_true(pc.summary().contains("SET order:98412"))

  let ok = @db.build_redis_reply('+', "OK")
  let pok = @db.parse_redis(ok, 0, ok.length())
  assert_eq(pok.resp_type, "SimpleString")
  assert_eq(pok.summary_text, "OK")

  let err = @db.build_redis_reply(
    '-', "OOM command not allowed when used memory > 'maxmemory'",
  )
  let perr = @db.parse_redis(err, 0, err.length())
  assert_true(perr.is_error)
  assert_true(perr.error_message.unwrap().contains("OOM"))
  assert_true(perr.summary().contains("Redis ERROR"))

  let bulk = @db.build_redis_reply('$', "cached_value")
  let pb = @db.parse_redis(bulk, 0, bulk.length())
  assert_eq(pb.resp_type, "BulkString")
  assert_true(pb.summary_text.contains("cached_value"))

  let num = @db.build_redis_reply(':', "42")
  let pn = @db.parse_redis(num, 0, num.length())
  assert_eq(pn.resp_type, "Integer")
  assert_eq(pn.summary_text, "42")
}

///|
test "db: Redis rejects non-RESP payloads cleanly" {
  assert_eq(@db.looks_like_redis(b"GET / HTTP/1.1\r\n", 0, 16), false)
  let mut caught = false
  try {
    let _ = @db.parse_redis(b"\x16\x03\x01\x00\x10", 0, 5)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "db: PostgreSQL v3 Startup, Query, CommandComplete, ReadyForQuery, and ErrorResponse" {
  let q = @db.build_pg_query("SELECT id, status FROM orders WHERE id = 98412;")
  assert_true(@db.looks_like_postgres(q, 0, q.length()))
  let pq = @db.parse_postgres(q, 0, q.length())
  assert_eq(pq.msg_type, "Query")
  assert_eq(pq.direction, "Frontend")
  assert_true(pq.query.unwrap().contains("SELECT id"))
  assert_true(pq.summary().contains("PG Query"))

  let cc = @db.build_pg_command_complete("SELECT 1")
  let pcc = @db.parse_postgres(cc, 0, cc.length(), is_server_port=true)
  assert_eq(pcc.msg_type, "CommandComplete")
  assert_eq(pcc.tag, Some("SELECT 1"))

  let err = @db.build_pg_error("ERROR", "40P01", "deadlock detected")
  let pe = @db.parse_postgres(err, 0, err.length(), is_server_port=true)
  assert_true(pe.is_error)
  assert_eq(pe.severity, Some("ERROR"))
  assert_eq(pe.sqlstate, Some("40P01"))
  assert_eq(pe.error_message, Some("deadlock detected"))
  assert_true(pe.summary().contains("40P01"))

  // Startup message (version 3.0 = 0x00030000)
  let sw = @bin.ByteWriter::new(capacity=32)
  let body = b"user\x00app_svc\x00\x00"
  sw.write_u32_be((8 + body.length()).reinterpret_as_uint())
  sw.write_u32_be(0x00030000U)
  sw.write_bytes(body)
  let startup = sw.to_bytes()
  let ps = @db.parse_postgres(startup, 0, startup.length())
  assert_eq(ps.msg_type, "Startup")
  assert_eq(ps.tag, Some("user=app_svc"))

  // ReadyForQuery ('Z', len=5, status='I')
  let rfq = @bin.from_hex("5a 00000005 49")
  let prfq = @db.parse_postgres(rfq, 0, rfq.length(), is_server_port=true)
  assert_eq(prfq.msg_type, "ReadyForQuery")
  assert_eq(prfq.tag, Some("Idle"))
}

///|
test "db: PostgreSQL rejects invalid framing" {
  assert_eq(@db.looks_like_postgres(b"HTTP/1.1 200 OK", 0, 15), false)
  let mut caught = false
  try {
    let _ = @db.parse_postgres(b"nope", 0, 4)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}

///|
test "db: SSH-2.0 and legacy SSH-1.99 banner parsing" {
  let b2 = @db.build_ssh_banner("2.0", "OpenSSH_9.6p1 Ubuntu-3")
  assert_true(@db.looks_like_ssh(b2, 0, b2.length()))
  let p2 = @db.parse_ssh_banner(b2, 0, b2.length())
  assert_eq(p2.protocol_version, "2.0")
  assert_eq(p2.software, "OpenSSH_9.6p1 Ubuntu-3")
  assert_eq(p2.is_legacy_v1, false)
  assert_true(p2.summary().contains("SSH-2.0"))

  let b1 = @db.build_ssh_banner("1.99", "OpenSSH_3.9p1")
  let p1 = @db.parse_ssh_banner(b1, 0, b1.length())
  assert_true(p1.is_legacy_v1)
  assert_true(p1.summary().contains("LEGACY SSHv1"))

  let mut caught = false
  try {
    let _ = @db.parse_ssh_banner(b"GET / HTTP/1.1", 0, 14)
  } catch {
    @bin.ParseError::InvalidHeader(..) => caught = true
    _ => ()
  }
  assert_true(caught)
}
