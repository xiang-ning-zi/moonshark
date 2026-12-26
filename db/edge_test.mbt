///|
test "db edge: Redis nil bulk string, negative int, empty array, and >64B preview truncation" {
  let nil_bulk = b"$-1\r\n"
  assert_true(@db.looks_like_redis(nil_bulk, 0, nil_bulk.length()))
  let p_nil = @db.parse_redis(nil_bulk, 0, nil_bulk.length())
  assert_eq(p_nil.summary_text, "(nil)")

  let neg_int = b":-42\r\n"
  let p_neg = @db.parse_redis(neg_int, 0, neg_int.length())
  assert_eq(p_neg.resp_type, "Integer")
  assert_eq(p_neg.summary_text, "-42")

  let empty_arr = b"*0\r\n"
  let p_arr = @db.parse_redis(empty_arr, 0, empty_arr.length())
  assert_eq(p_arr.is_command, false)
  assert_eq(p_arr.summary_text, "Array(0)")

  // >64-byte bulk string safely truncates preview without panicking
  let long_val = "abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrstuvwxyz0123456789EXTRA"
  let long_bulk = @db.build_redis_reply('$', long_val)
  let p_long = @db.parse_redis(long_bulk, 0, long_bulk.length())
  assert_eq(p_long.resp_type, "BulkString")
  assert_true(p_long.summary_text.length() <= 68)
}

///|
test "db edge: Redis array with nil item and single-arg PING command" {
  let ping = @db.build_redis_command(["ping"])
  let pp = @db.parse_redis(ping, 0, ping.length())
  assert_eq(pp.command, Some("PING"))
  assert_eq(pp.key, None)
  assert_true(pp.summary().contains("PING"))

  let mixed = b"*2\r\n$3\r\nGET\r\n$-1\r\n"
  let pm = @db.parse_redis(mixed, 0, mixed.length())
  assert_eq(pm.command, Some("GET"))
  assert_eq(pm.key, Some("(nil)"))
}

///|
test "db edge: Redis malformed inputs rejected cleanly" {
  assert_eq(@db.looks_like_redis(b"abc", 0, 3), false)
  assert_eq(@db.looks_like_redis(b"*abc\r\n", 0, 6), false)
  assert_eq(@db.looks_like_redis(b"+\r\n", 0, 3), false)
  assert_eq(@db.looks_like_redis(b"+NO_CRLF", 0, 8), false)
}

///|
test "db edge: PostgreSQL Parse, Bind, Execute, Auth, RowDescription, DataRow, Terminate" {
  let p_msg = @bin.from_hex("50 00000008 00 00 00 00")
  assert_eq(@db.parse_postgres(p_msg, 0, p_msg.length()).msg_type, "Parse")

  let b_msg = @bin.from_hex("42 00000006 00 00")
  assert_eq(@db.parse_postgres(b_msg, 0, b_msg.length()).msg_type, "Bind")

  // Client Execute ('E' with non-error body and is_server_port=false)
  let e_cli = @bin.from_hex("45 00000009 00 00000000")
  let pe = @db.parse_postgres(e_cli, 0, e_cli.length(), is_server_port=false)
  assert_eq(pe.msg_type, "Execute")
  assert_eq(pe.is_error, false)

  let auth = @bin.from_hex("52 00000008 00000000")
  assert_eq(
    @db.parse_postgres(auth, 0, auth.length(), is_server_port=true).msg_type,
    "Authentication",
  )

  let row_desc = @bin.from_hex("54 00000006 0000")
  assert_eq(
    @db.parse_postgres(row_desc, 0, row_desc.length(), is_server_port=true).msg_type,
    "RowDescription",
  )

  let data_row = @bin.from_hex("44 00000006 0000")
  assert_eq(
    @db.parse_postgres(data_row, 0, data_row.length(), is_server_port=true).msg_type,
    "DataRow",
  )

  let term = @bin.from_hex("58 00000004")
  assert_eq(@db.parse_postgres(term, 0, term.length()).msg_type, "Terminate")
}

///|
test "db edge: PostgreSQL ReadyForQuery states and long SQL query summary preview" {
  let in_tx = @db.parse_postgres(
    @bin.from_hex("5a 00000005 54"),
    0,
    6,
    is_server_port=true,
  )
  assert_eq(in_tx.tag, Some("InTransaction"))

  let failed_tx = @db.parse_postgres(
    @bin.from_hex("5a 00000005 45"),
    0,
    6,
    is_server_port=true,
  )
  assert_eq(failed_tx.tag, Some("FailedTransaction"))

  let long_sql = @db.build_pg_query(
    "SELECT id, user_id, total_amount, currency, status, created_at FROM production_orders WHERE status = 'PENDING' ORDER BY created_at DESC LIMIT 100;",
  )
  let pq = @db.parse_postgres(long_sql, 0, long_sql.length())
  assert_true(pq.summary().contains("..."))
}

///|
test "db edge: SSH minimal banner, SSH-1.5 legacy detection, and LF-only terminator" {
  let v15 = b"SSH-1.5-OldCiscoSwitch\n"
  let p15 = @db.parse_ssh_banner(v15, 0, v15.length())
  assert_eq(p15.protocol_version, "1.5")
  assert_eq(p15.software, "OldCiscoSwitch")
  assert_true(p15.is_legacy_v1)

  let bare = b"SSH-2.0\r\n"
  let pb = @db.parse_ssh_banner(bare, 0, bare.length())
  assert_eq(pb.protocol_version, "2.0")
  assert_eq(pb.software, "")
  assert_eq(pb.is_legacy_v1, false)
}
