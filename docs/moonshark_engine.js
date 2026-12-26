function _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo(param0, param1, param2, param3) {
  this.id = param0;
  this.title = param1;
  this.description = param2;
  this.format = param3;
}
function _M0TPC16string10StringView(param0, param1, param2) {
  this.str = param0;
  this.start = param1;
  this.end = param2;
}
function _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Str(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Str.prototype.$tag = 0;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Num(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Num.prototype.$tag = 1;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal4Bool(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal4Bool.prototype.$tag = 2;
function _M0DTPC16option6OptionGOsE4None() {}
_M0DTPC16option6OptionGOsE4None.prototype.$tag = 0;
var _M0DTPC16option6OptionGOsE4None__ = new _M0DTPC16option6OptionGOsE4None();
function _M0DTPC16option6OptionGOsE4Some(param0) {
  this._0 = param0;
}
_M0DTPC16option6OptionGOsE4Some.prototype.$tag = 1;
function _M0DTPC16option6OptionGOjE4None() {}
_M0DTPC16option6OptionGOjE4None.prototype.$tag = 0;
var _M0DTPC16option6OptionGOjE4None__ = new _M0DTPC16option6OptionGOjE4None();
function _M0DTPC16option6OptionGOjE4Some(param0) {
  this._0 = param0;
}
_M0DTPC16option6OptionGOjE4Some.prototype.$tag = 1;
var _M0FPB22uint64__to__string__js = (num, radix) => num.toString(radix);
function $oob() {
  throw new Error("Index out of bounds");
}
class $PanicError extends Error {}
function $panic(message) {
  throw new $PanicError(message);
}
function _M0TPB13StringBuilder(param0) {
  this.val = param0;
}
var _M0FPB12random__seed = () => {
  const cryptoObj = globalThis.crypto;
  if (cryptoObj != null && typeof cryptoObj.getRandomValues === "function") {
    try {
      const array = new Uint32Array(1);
      cryptoObj.getRandomValues(array);
      return array[0] | 0; // Convert to signed 32
    } catch (_) {
      // The host refuses Web Crypto here, e.g. Workers at module load
    }
  }
  return Math.floor(Math.random() * 0x100000000) | 0; // Fallback to Math.random
};
var _M0FPB19int__to__string__js = (x, radix) => {
  return x.toString(radix);
};
var _M0FPB20uint__to__string__js = (x, radix) => {
  return (x >>> 0).toString(radix);
};
function $makebytes(a, b) {
  const arr = new Uint8Array(a);
  if (b !== 0) {
    arr.fill(b);
  }
  return arr;
}
function $make_array_len_and_init(a, b) {
  const arr = new Array(a);
  arr.fill(b);
  return arr;
}
var _M0FPB13js__index__of = (s, start, end, p) => {
  if (end - start < p.length) return -1;
  if (end === s.length) return s.indexOf(p, start);
  const i = s.substring(start, end).indexOf(p);
  return i < 0 ? i : start + i;
};
var _M0FPB13js__substring = (s, start, end) => start === 0 && end === s.length ? s : s.substring(start, end);
var _M0FPB22js__code__unit__string = (c) => String.fromCharCode(c);
function $compare_int(a, b) {
  return (a >= b) - (a <= b);
}
function _M0TPB5ArrayGUjzEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGiE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB3MapGsiE(param0, param1, param2, param3, param4, param5, param6) {
  this.entries = param0;
  this.size = param1;
  this.capacity = param2;
  this.capacity_mask = param3;
  this.grow_at = param4;
  this.head = param5;
  this.tail = param6;
}
function _M0TPB3MapGssE(param0, param1, param2, param3, param4, param5, param6) {
  this.entries = param0;
  this.size = param1;
  this.capacity = param2;
  this.capacity_mask = param3;
  this.grow_at = param4;
  this.head = param5;
  this.tail = param6;
}
function _M0TPB3MapGjiE(param0, param1, param2, param3, param4, param5, param6) {
  this.entries = param0;
  this.size = param1;
  this.capacity = param2;
  this.capacity_mask = param3;
  this.grow_at = param4;
  this.head = param5;
  this.tail = param6;
}
function _M0TPB5EntryGsiE(param0, param1, param2, param3, param4, param5) {
  this.prev = param0;
  this.next = param1;
  this.psl = param2;
  this.hash = param3;
  this.key = param4;
  this.value = param5;
}
function _M0TPB5EntryGssE(param0, param1, param2, param3, param4, param5) {
  this.prev = param0;
  this.next = param1;
  this.psl = param2;
  this.hash = param3;
  this.key = param4;
  this.value = param5;
}
function _M0TPB5EntryGjiE(param0, param1, param2, param3, param4, param5) {
  this.prev = param0;
  this.next = param1;
  this.psl = param2;
  this.hash = param3;
  this.key = param4;
  this.value = param5;
}
function _M0TPB5EntryGsRPB5ArrayGiEE(param0, param1, param2, param3, param4, param5) {
  this.prev = param0;
  this.next = param1;
  this.psl = param2;
  this.hash = param3;
  this.key = param4;
  this.value = param5;
}
function _M0TPB5EntryGsRPB3MapGjiEE(param0, param1, param2, param3, param4, param5) {
  this.prev = param0;
  this.next = param1;
  this.psl = param2;
  this.hash = param3;
  this.key = param4;
  this.value = param5;
}
var $bytes_literal$0 = new Uint8Array();
function _M0TPB12MutArrayViewGjE(param0, param1, param2) {
  this.buf = param0;
  this.start = param1;
  this.end = param2;
}
function _M0TPB8MutLocalGiE(param0) {
  this.val = param0;
}
function _M0TPC16buffer6Buffer(param0, param1) {
  this.data = param0;
  this.len = param1;
}
function _M0TPB9ArrayViewGyE(param0, param1, param2) {
  this.buf = param0;
  this.start = param1;
  this.end = param2;
}
function _M0TP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter(param0) {
  this.buf = param0;
}
function _M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC15error5Error63xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eLexError(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTPC15error5Error63xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eLexError.prototype.$tag = 5;
function _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError.prototype.$tag = 4;
function _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(param0, param1, param2) {
  this._0 = param0;
  this._1 = param1;
  this._2 = param2;
}
_M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof.prototype.$tag = 3;
function _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader.prototype.$tag = 2;
function _M0DTPC15error5Error70xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnsupportedFormat(param0) {
  this._0 = param0;
}
_M0DTPC15error5Error70xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnsupportedFormat.prototype.$tag = 1;
function _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eLimitExceeded(param0) {
  this._0 = param0;
}
_M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eLimitExceeded.prototype.$tag = 0;
function _M0TPB5ArrayGjE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark5bytes10ByteReader(param0, param1, param2, param3) {
  this.data = param0;
  this.base = param1;
  this.pos = param2;
  this.end = param3;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5bytes10ByteReaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5bytes10ByteReaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5bytes10ByteReaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5bytes10ByteReaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGuRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGuRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGuRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGuRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGyRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGyRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGyRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGyRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGiRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGiRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGiRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGiRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGmRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGmRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGmRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGmRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9) {
  this.seq_id = param0;
  this.packet_type = param1;
  this.server_version = param2;
  this.query = param3;
  this.is_error = param4;
  this.error_code = param5;
  this.sqlstate = param6;
  this.error_message = param7;
  this.offset = param8;
  this.length = param9;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark5cloud10MqttPacket(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12) {
  this.packet_type = param0;
  this.packet_type_name = param1;
  this.qos = param2;
  this.retain = param3;
  this.client_id = param4;
  this.username = param5;
  this.has_cleartext_password = param6;
  this.topic = param7;
  this.payload_preview = param8;
  this.connack_code = param9;
  this.connack_reason = param10;
  this.offset = param11;
  this.length = param12;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark5cloud10ProtoFieldE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark5cloud10ProtoField(param0, param1, param2) {
  this.field_number = param0;
  this.wire_type = param1;
  this.value_summary = param2;
}
function _M0TP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessage(param0, param1, param2, param3, param4) {
  this.compressed = param0;
  this.message_length = param1;
  this.fields = param2;
  this.offset = param3;
  this.length = param4;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2db9SshBanner(param0, param1, param2, param3, param4, param5) {
  this.raw_banner = param0;
  this.protocol_version = param1;
  this.software = param2;
  this.is_legacy_v1 = param3;
  this.offset = param4;
  this.length = param5;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2db12RedisMessage(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9) {
  this.is_command = param0;
  this.resp_type = param1;
  this.command = param2;
  this.key = param3;
  this.args_count = param4;
  this.is_error = param5;
  this.error_message = param6;
  this.summary_text = param7;
  this.offset = param8;
  this.length = param9;
}
function _M0TPB5ArrayGsE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9) {
  this.direction = param0;
  this.msg_type = param1;
  this.query = param2;
  this.tag = param3;
  this.is_error = param4;
  this.severity = param5;
  this.sqlstate = param6;
  this.error_message = param7;
  this.offset = param8;
  this.length = param9;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacket(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19, param20) {
  this.op = param0;
  this.htype = param1;
  this.hlen = param2;
  this.hops = param3;
  this.xid = param4;
  this.ciaddr = param5;
  this.yiaddr = param6;
  this.siaddr = param7;
  this.giaddr = param8;
  this.chaddr = param9;
  this.message_type = param10;
  this.message_type_name = param11;
  this.hostname = param12;
  this.requested_ip = param13;
  this.server_id = param14;
  this.subnet_mask = param15;
  this.router = param16;
  this.dns_servers = param17;
  this.lease_time_sec = param18;
  this.offset = param19;
  this.length = param20;
}
function _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTPC16result6ResultGURPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordEiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGURPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordEiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGURPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordEiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGURPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordEiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark3dns9DnsRecord(param0, param1, param2, param3, param4) {
  this.name = param0;
  this.rtype = param1;
  this.rclass = param2;
  this.ttl = param3;
  this.rdata_summary = param4;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns11DnsQuestionE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark3dns11DnsQuestion(param0, param1, param2) {
  this.name = param0;
  this.qtype = param1;
  this.qclass = param2;
}
function _M0TP317xiang_2dning_2dzi9moonshark3dns10DnsMessage(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13) {
  this.tx_id = param0;
  this.is_response = param1;
  this.opcode = param2;
  this.authoritative = param3;
  this.truncated = param4;
  this.recursion_desired = param5;
  this.recursion_available = param6;
  this.rcode = param7;
  this.questions = param8;
  this.answers = param9;
  this.authorities = param10;
  this.additionals = param11;
  this.offset = param12;
  this.length = param13;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark4http10Http2Frame(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9) {
  this.has_preface = param0;
  this.frame_type = param1;
  this.frame_type_name = param2;
  this.flags = param3;
  this.stream_id = param4;
  this.payload_len = param5;
  this.error_code = param6;
  this.error_name = param7;
  this.offset = param8;
  this.length = param9;
}
function _M0TPB5ArrayGcE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TPB5ArrayGUssEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark4http11HttpMessage(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14) {
  this.is_request = param0;
  this.method_name = param1;
  this.uri = param2;
  this.version = param3;
  this.status_code = param4;
  this.reason = param5;
  this.headers = param6;
  this.host = param7;
  this.content_type = param8;
  this.user_agent = param9;
  this.content_length = param10;
  this.is_chunked = param11;
  this.body_preview = param12;
  this.offset = param13;
  this.length = param14;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark4http14WebSocketFrame(param0, param1, param2, param3, param4, param5, param6) {
  this.fin = param0;
  this.opcode = param1;
  this.masked = param2;
  this.payload_len = param3;
  this.payload_text = param4;
  this.offset = param5;
  this.length = param6;
}
function _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType12NullLoopback() {}
_M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType12NullLoopback.prototype.$tag = 0;
var _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType12NullLoopback__ = new _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType12NullLoopback();
function _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet() {}
_M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet.prototype.$tag = 1;
var _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__ = new _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet();
function _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType5RawIp() {}
_M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType5RawIp.prototype.$tag = 2;
var _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType5RawIp__ = new _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType5RawIp();
function _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8LinuxSll() {}
_M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8LinuxSll.prototype.$tag = 3;
var _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8LinuxSll__ = new _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8LinuxSll();
function _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9LinuxSll2() {}
_M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9LinuxSll2.prototype.$tag = 4;
var _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9LinuxSll2__ = new _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9LinuxSll2();
function _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9Ieee80211() {}
_M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9Ieee80211.prototype.$tag = 5;
var _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9Ieee80211__ = new _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9Ieee80211();
function _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType7Unknown(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType7Unknown.prototype.$tag = 6;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark4pcap10PcapHeader(param0, param1, param2, param3, param4, param5) {
  this.little_endian = param0;
  this.nanosecond_precision = param1;
  this.version_major = param2;
  this.version_minor = param3;
  this.snaplen = param4;
  this.link_type = param5;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark4pcap9RawPacket(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9) {
  this.index = param0;
  this.ts_sec = param1;
  this.ts_nsec = param2;
  this.interface_id = param3;
  this.link_type = param4;
  this.captured_len = param5;
  this.original_len = param6;
  this.file_offset = param7;
  this.comment = param8;
  this.data = param9;
}
function _M0TP317xiang_2dning_2dzi9moonshark4pcap11PcapCapture(param0, param1) {
  this.header = param0;
  this.packets = param1;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l27VlanTagE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark2l27VlanTag(param0, param1, param2, param3) {
  this.tpid = param0;
  this.pcp = param1;
  this.dei = param2;
  this.vid = param3;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2l29LinkFrame(param0, param1, param2, param3, param4, param5, param6, param7, param8) {
  this.link_type = param0;
  this.src_mac = param1;
  this.dst_mac = param2;
  this.vlans = param3;
  this.ethertype = param4;
  this.header_offset = param5;
  this.header_len = param6;
  this.payload_offset = param7;
  this.payload_len = param8;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2l29ArpPacket(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10) {
  this.hw_type = param0;
  this.proto_type = param1;
  this.hw_len = param2;
  this.proto_len = param3;
  this.opcode = param4;
  this.sender_mac = param5;
  this.sender_ip = param6;
  this.target_mac = param7;
  this.target_ip = param8;
  this.offset = param9;
  this.length = param10;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2l310Ipv4Packet(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19, param20) {
  this.version = param0;
  this.ihl = param1;
  this.dscp = param2;
  this.ecn = param3;
  this.total_length = param4;
  this.identification = param5;
  this.dont_fragment = param6;
  this.more_fragments = param7;
  this.fragment_offset = param8;
  this.ttl = param9;
  this.protocol = param10;
  this.header_checksum = param11;
  this.checksum_valid = param12;
  this.src_ip_raw = param13;
  this.dst_ip_raw = param14;
  this.src_ip = param15;
  this.dst_ip = param16;
  this.header_offset = param17;
  this.header_len = param18;
  this.payload_offset = param19;
  this.payload_len = param20;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2l310Ipv6Packet(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14) {
  this.version = param0;
  this.traffic_class = param1;
  this.flow_label = param2;
  this.payload_length = param3;
  this.next_header = param4;
  this.hop_limit = param5;
  this.src_ip_bytes = param6;
  this.dst_ip_bytes = param7;
  this.src_ip = param8;
  this.dst_ip = param9;
  this.extension_headers = param10;
  this.header_offset = param11;
  this.header_len = param12;
  this.payload_offset = param13;
  this.payload_len = param14;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2l310IcmpPacket(param0, param1, param2, param3, param4, param5, param6, param7, param8) {
  this.is_v6 = param0;
  this.icmp_type = param1;
  this.code = param2;
  this.checksum = param3;
  this.checksum_valid = param4;
  this.identifier = param5;
  this.sequence = param6;
  this.offset = param7;
  this.length = param8;
}
function _M0TP317xiang_2dning_2dzi9moonshark2l48TcpFlags(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9) {
  this.raw = param0;
  this.ns = param1;
  this.cwr = param2;
  this.ece = param3;
  this.urg = param4;
  this.ack = param5;
  this.psh = param6;
  this.rst = param7;
  this.syn = param8;
  this.fin = param9;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l49TcpOptionE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption3Mss(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption3Mss.prototype.$tag = 0;
function _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption11WindowScale(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption11WindowScale.prototype.$tag = 1;
function _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption13SackPermitted() {}
_M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption13SackPermitted.prototype.$tag = 2;
var _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption13SackPermitted__ = new _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption13SackPermitted();
function _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption4Sack(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption4Sack.prototype.$tag = 3;
function _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption9Timestamp(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption9Timestamp.prototype.$tag = 4;
function _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption7Unknown(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption7Unknown.prototype.$tag = 5;
function _M0TPB5ArrayGUjjEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2l410TcpSegment(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14) {
  this.src_port = param0;
  this.dst_port = param1;
  this.seq = param2;
  this.ack = param3;
  this.data_offset = param4;
  this.flags = param5;
  this.window = param6;
  this.checksum = param7;
  this.checksum_valid = param8;
  this.urgent_ptr = param9;
  this.options = param10;
  this.header_offset = param11;
  this.header_len = param12;
  this.payload_offset = param13;
  this.payload_len = param14;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark2l411UdpDatagram(param0, param1, param2, param3, param4, param5, param6, param7, param8) {
  this.src_port = param0;
  this.dst_port = param1;
  this.length = param2;
  this.checksum = param3;
  this.checksum_valid = param4;
  this.header_offset = param5;
  this.header_len = param6;
  this.payload_offset = param7;
  this.payload_len = param8;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark3tls9TlsRecord(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19) {
  this.content_type = param0;
  this.record_version = param1;
  this.record_length = param2;
  this.handshake_type = param3;
  this.handshake_version = param4;
  this.effective_version = param5;
  this.sni = param6;
  this.alpn = param7;
  this.cipher_suites = param8;
  this.selected_cipher = param9;
  this.extensions = param10;
  this.supported_groups = param11;
  this.ec_point_formats = param12;
  this.ja3_string = param13;
  this.ja3_hash = param14;
  this.ja4_fingerprint = param15;
  this.alert_level = param16;
  this.alert_description = param17;
  this.offset = param18;
  this.length = param19;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeader(param0, param1, param2, param3, param4, param5, param6, param7) {
  this.packet_type = param0;
  this.version = param1;
  this.version_name = param2;
  this.dcid_hex = param3;
  this.scid_hex = param4;
  this.token_len = param5;
  this.offset = param6;
  this.length = param7;
}
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer(param0, param1, param2, param3, param4) {
  this.name = param0;
  this.summary = param1;
  this.offset = param2;
  this.length = param3;
  this.fields = param4;
}
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function $f64_convert_i64_u(a) {
  return Number(a);
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayerE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB8MutLocalGsE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2l310IcmpPacketE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2l410TcpSegmentE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2l411UdpDatagramE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark3dns10DnsMessageE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4http11HttpMessageE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4http10Http2FrameE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark3tls9TlsRecordE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2db12RedisMessageE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2db15PostgresMessageE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2db9SshBannerE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketE(param0) {
  this.val = param0;
}
function _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageE(param0) {
  this.val = param0;
}
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark6packet15DissectedPacket(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19, param20, param21, param22, param23, param24, param25, param26, param27, param28, param29, param30, param31, param32, param33, param34, param35, param36, param37) {
  this.index = param0;
  this.ts_sec = param1;
  this.ts_nsec = param2;
  this.ts_us = param3;
  this.relative_ms = param4;
  this.captured_len = param5;
  this.original_len = param6;
  this.file_offset = param7;
  this.src = param8;
  this.dst = param9;
  this.protocol = param10;
  this.info = param11;
  this.layers = param12;
  this.link = param13;
  this.arp = param14;
  this.ipv4 = param15;
  this.ipv6 = param16;
  this.icmp = param17;
  this.tcp = param18;
  this.udp = param19;
  this.dns = param20;
  this.dhcp = param21;
  this.http = param22;
  this.http2 = param23;
  this.ws = param24;
  this.tls = param25;
  this.quic = param26;
  this.redis = param27;
  this.postgres = param28;
  this.ssh = param29;
  this.mysql = param30;
  this.mqtt = param31;
  this.grpc = param32;
  this.raw_data = param33;
  this.flow_id = param34;
  this.is_retransmission = param35;
  this.is_out_of_order = param36;
  this.is_zero_window = param37;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(param0, param1) {
  this.kind = param0;
  this.pos = param1;
}
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Ident(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Ident.prototype.$tag = 0;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind9StringLit(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind9StringLit.prototype.$tag = 1;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind9NumberLit(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind9NumberLit.prototype.$tag = 2;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3And() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3And.prototype.$tag = 3;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3And__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3And();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Or() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Or.prototype.$tag = 4;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Or__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Or();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Not() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Not.prototype.$tag = 5;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Not__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Not();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Eq() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Eq.prototype.$tag = 6;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Eq__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Eq();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ne() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ne.prototype.$tag = 7;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ne__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ne();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Gt() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Gt.prototype.$tag = 8;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Gt__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Gt();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ge() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ge.prototype.$tag = 9;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ge__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ge();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Lt() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Lt.prototype.$tag = 10;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Lt__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Lt();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Le() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Le.prototype.$tag = 11;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Le__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Le();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind8Contains() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind8Contains.prototype.$tag = 12;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind8Contains__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind8Contains();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind10StartsWith() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind10StartsWith.prototype.$tag = 13;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind10StartsWith__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind10StartsWith();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2In() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2In.prototype.$tag = 14;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2In__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2In();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LParen() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LParen.prototype.$tag = 15;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LParen__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LParen();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RParen() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RParen.prototype.$tag = 16;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RParen__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RParen();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LBrace() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LBrace.prototype.$tag = 17;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LBrace__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LBrace();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RBrace() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RBrace.prototype.$tag = 18;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RBrace__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RBrace();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Comma() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Comma.prototype.$tag = 19;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Comma__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Comma();
function _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Eof() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Eof.prototype.$tag = 20;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Eof__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Eof();
function _M0DTPC16result6ResultGRPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenERP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenERP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenERP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenERP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok.prototype.$tag = 1;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr2Or(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr2Or.prototype.$tag = 0;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr3And(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr3And.prototype.$tag = 1;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr3Not(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr3Not.prototype.$tag = 2;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr8HasField(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr8HasField.prototype.$tag = 3;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr7Compare(param0, param1, param2) {
  this._0 = param0;
  this._1 = param1;
  this._2 = param2;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr7Compare.prototype.$tag = 4;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr5InSet(param0, param1) {
  this._0 = param0;
  this._1 = param1;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr5InSet.prototype.$tag = 5;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok.prototype.$tag = 1;
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter7LiteralE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark6filter6Parser(param0, param1) {
  this.tokens = param0;
  this.pos = param1;
}
function _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool.prototype.$tag = 0;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt.prototype.$tag = 1;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr.prototype.$tag = 2;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue9VMultiStr(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue9VMultiStr.prototype.$tag = 3;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue9VMultiInt(param0) {
  this._0 = param0;
}
_M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue9VMultiInt.prototype.$tag = 4;
function _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone() {}
_M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone.prototype.$tag = 5;
var _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__ = new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone();
function _M0TP317xiang_2dning_2dzi9moonshark4flow10DirTracker(param0, param1, param2, param3, param4) {
  this.initialized = param0;
  this.highest_end_seq = param1;
  this.seen_seqs = param2;
  this.chunks = param3;
  this.bytes = param4;
}
function _M0TPB9ArrayViewGUjiEE(param0, param1, param2) {
  this.buf = param0;
  this.start = param1;
  this.end = param2;
}
function _M0TPB9ArrayViewGUsiEE(param0, param1, param2) {
  this.buf = param0;
  this.start = param1;
  this.end = param2;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow11FlowBuilderE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow10DiagnosticE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB9ArrayViewGUsRPB5ArrayGiEEE(param0, param1, param2) {
  this.buf = param0;
  this.start = param1;
  this.end = param2;
}
function _M0TPB9ArrayViewGUsRPB3MapGjiEEE(param0, param1, param2) {
  this.buf = param0;
  this.start = param1;
  this.end = param2;
}
function _M0TP317xiang_2dning_2dzi9moonshark4flow11FlowBuilder(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19, param20, param21) {
  this.id = param0;
  this.client_ip = param1;
  this.client_port = param2;
  this.server_ip = param3;
  this.server_port = param4;
  this.syn_ts_us = param5;
  this.syn_ack_ts_us = param6;
  this.has_syn = param7;
  this.has_syn_ack = param8;
  this.has_established = param9;
  this.has_fin = param10;
  this.has_rst = param11;
  this.packet_indices = param12;
  this.c2s = param13;
  this.s2c = param14;
  this.retransmissions = param15;
  this.out_of_order = param16;
  this.zero_windows = param17;
  this.rst_count = param18;
  this.sni = param19;
  this.http_host = param20;
  this.stream_turns = param21;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow10StreamTurnE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark4flow10StreamTurn(param0, param1, param2, param3, param4, param5) {
  this.packet_index = param0;
  this.is_client = param1;
  this.seq = param2;
  this.byte_len = param3;
  this.text = param4;
  this.hex = param5;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTPC16option6OptionGdE4None() {}
_M0DTPC16option6OptionGdE4None.prototype.$tag = 0;
var _M0DTPC16option6OptionGdE4None__ = new _M0DTPC16option6OptionGdE4None();
function _M0DTPC16option6OptionGdE4Some(param0) {
  this._0 = param0;
}
_M0DTPC16option6OptionGdE4Some.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(param0, param1, param2, param3, param4, param5) {
  this.severity = param0;
  this.category = param1;
  this.title = param2;
  this.detail = param3;
  this.packet_indices = param4;
  this.flow_id = param5;
}
function _M0TP317xiang_2dning_2dzi9moonshark4flow7TcpFlow(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19) {
  this.id = param0;
  this.client_ip = param1;
  this.client_port = param2;
  this.server_ip = param3;
  this.server_port = param4;
  this.state = param5;
  this.packet_indices = param6;
  this.total_packets = param7;
  this.client_bytes = param8;
  this.server_bytes = param9;
  this.handshake_rtt_ms = param10;
  this.retransmissions = param11;
  this.out_of_order = param12;
  this.zero_windows = param13;
  this.rst_count = param14;
  this.sni = param15;
  this.http_host = param16;
  this.client_stream_preview = param17;
  this.server_stream_preview = param18;
  this.stream_turns = param19;
}
function _M0TPB5ArrayGUsiEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark4flow12FlowAnalysis(param0, param1, param2, param3, param4) {
  this.flows = param0;
  this.diagnostics = param1;
  this.protocol_counts = param2;
  this.health_score = param3;
  this.health_grade = param4;
}
function _M0DTPC16result6ResultGRPB5ArrayGUjzEERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRPB5ArrayGUjzEERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRPB5ArrayGUjzEERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRPB5ArrayGUjzEERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6pcapng11SectionInfoE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6pcapng13InterfaceInfoE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP317xiang_2dning_2dzi9moonshark6pcapng11SectionInfo(param0, param1, param2, param3, param4, param5, param6) {
  this.little_endian = param0;
  this.major_version = param1;
  this.minor_version = param2;
  this.hardware = param3;
  this.os = param4;
  this.user_appl = param5;
  this.comment = param6;
}
function _M0TP317xiang_2dning_2dzi9moonshark6pcapng13InterfaceInfo(param0, param1, param2, param3, param4, param5) {
  this.id = param0;
  this.link_type = param1;
  this.snaplen = param2;
  this.name = param3;
  this.description = param4;
  this.ts_resol = param5;
}
function _M0TP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCapture(param0, param1, param2) {
  this.sections = param0;
  this.interfaces = param1;
  this.packets = param2;
}
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0TP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCapture(param0, param1, param2, param3) {
  this.format = param0;
  this.sections = param1;
  this.interfaces = param2;
  this.packets = param3;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark7samples10SampleInfoE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
var $bytes_literal$1 = new Uint8Array([0,0,0,0,0,0]);
function _M0TPB5ArrayGUisEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGUimEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6packet15DissectedPacketE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRPC15error5ErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRPC15error5ErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRPC15error5ErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRPC15error5ErrorE2Ok.prototype.$tag = 1;
function _M0TP217xiang_2dning_2dzi9moonshark14AnalysisReport(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12) {
  this.format = param0;
  this.total_packets = param1;
  this.matched_packets = param2;
  this.total_bytes = param3;
  this.duration_ms = param4;
  this.filter_query = param5;
  this.filter_ast = param6;
  this.packets = param7;
  this.flows = param8;
  this.diagnostics = param9;
  this.protocol_counts = param10;
  this.health_score = param11;
  this.health_grade = param12;
}
function _M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok.prototype.$tag = 1;
function _M0DTPC16result6ResultGUziERPC15error5ErrorE3Err(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGUziERPC15error5ErrorE3Err.prototype.$tag = 0;
function _M0DTPC16result6ResultGUziERPC15error5ErrorE2Ok(param0) {
  this._0 = param0;
}
_M0DTPC16result6ResultGUziERPC15error5ErrorE2Ok.prototype.$tag = 1;
function _M0TPB9ArrayViewGUssEE(param0, param1, param2) {
  this.buf = param0;
  this.start = param1;
  this.end = param2;
}
var _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger = { method_0: _M0IPB13StringBuilderPB6Logger13write__string, method_1: _M0IP016_24default__implPB6Logger16write__substringGRPB13StringBuilderE, method_2: _M0IPB13StringBuilderPB6Logger11write__view, method_3: _M0IPB13StringBuilderPB6Logger11write__char, method_4: _M0IP016_24default__implPB6Logger28write__string__interpolationGRPB13StringBuilderE, method_5: _M0IP016_24default__implPB6Logger5writeGRPB13StringBuilderE };
function _M0FP15Error10to__string(_e) {
  const _f = _M0FP15Error10_2amethods[_e.$tag]._1;
  return _f(_e);
}
var _M0FP15Error13_2amethods__0 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE };
var _M0FP15Error13_2amethods__1 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE };
var _M0FP15Error13_2amethods__2 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE };
var _M0FP15Error13_2amethods__3 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE };
var _M0FP15Error13_2amethods__4 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE };
var _M0FP15Error13_2amethods__5 = { _0: "", _1: _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE };
var _M0FP15Error10_2amethods = [_M0FP15Error13_2amethods__0, _M0FP15Error13_2amethods__1, _M0FP15Error13_2amethods__2, _M0FP15Error13_2amethods__3, _M0FP15Error13_2amethods__4, _M0FP15Error13_2amethods__5];
var _M0FP317xiang_2dning_2dzi9moonshark5bytes9sha256__k = [1116352408, 1899447441, -1245643825, -373957723, 961987163, 1508970993, -1841331548, -1424204075, -670586216, 310598401, 607225278, 1426881987, 1925078388, -2132889090, -1680079193, -1046744716, -459576895, -272742522, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986, -1740746414, -1473132947, -1341970488, -1084653625, -958395405, -710438585, 113926993, 338241895, 666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, -2117940946, -1838011259, -1564481375, -1474664885, -1035236496, -949202525, -778901479, -694614492, -200395387, 275423344, 430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779, 1955562222, 2024104815, -2067236844, -1933114872, -1866530822, -1538233109, -1090935817, -965641998];
var _M0FP317xiang_2dning_2dzi9moonshark5bytes6md5__s = [7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20, 4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21];
var _M0FP317xiang_2dning_2dzi9moonshark5bytes6md5__k = [-680876936, -389564586, 606105819, -1044525330, -176418897, 1200080426, -1473231341, -45705983, 1770035416, -1958414417, -42063, -1990404162, 1804603682, -40341101, -1502002290, 1236535329, -165796510, -1069501632, 643717713, -373897302, -701558691, 38016083, -660478335, -405537848, 568446438, -1019803690, -187363961, 1163531501, -1444681467, -51403784, 1735328473, -1926607734, -378558, -2022574463, 1839030562, -35309556, -1530992060, 1272893353, -155497632, -1094730640, 681279174, -358537222, -722521979, 76029189, -640364487, -421815835, 530742520, -995338651, -198630844, 1126891415, -1416354905, -57434055, 1700485571, -1894986606, -1051523, -2054922799, 1873313359, -30611744, -1560198380, 1309151649, -145523070, -1120210379, 718787259, -343485551];
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5347 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("incident_http_502", "HTTP 502 Outage + Slow Handshake + Retransmission + Zero-Window", "Production checkout API outage exhibiting DNS resolution, 235ms SYN RTT, TCP retransmission, HTTP 502 Bad Gateway, zero-window stall, and abrupt RST.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5348 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("tls_ja3_handshake", "TLS 1.3 Handshake + SNI/ALPN + JA3 Fingerprint", "Full HTTPS connection to api.moonbitlang.cn with GREASE-protected TLS 1.3 ClientHello, JA3 hash calculation, ServerHello cipher negotiation, and clean FIN teardown.", "PCAP");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5349 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("syn_flood_security", "SYN Flood Attack Detection + ARP & ICMP Baseline", "Mixed corporate LAN trace with ARP resolution, ICMP ping, a healthy HTTPS flow, and a 6-source SYN flood targeting 10.0.10.80:443.", "PCAP");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5350 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("dns_nxdomain_storm", "DNS NXDOMAIN Storm + QUIC v1 Initial", "Microservice cluster trace showing normal mooncakes.io DNS lookup alongside 4 NXDOMAIN/SERVFAIL failures and an HTTP/3 QUIC v1 Initial packet.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5351 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("websocket_realtime", "WebSocket Masked Frames + Out-of-Order TCP Recovery", "Realtime telemetry socket carrying HTTP Upgrade, RFC 6455 masked client text & ping/pong frames, and out-of-order TCP delivery.", "PCAP");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5352 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("tls_fatal_cert_expired", "TLS 1.3 Fatal Alert (certificate_expired) + JA3/JA4 Fingerprint", "Client connects to expired-api.corp.internal, emits TLS 1.3 ClientHello (with JA3 & JA4 hashes), receives Fatal certificate_expired alert and abrupt RST.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5353 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("dhcp_http2_enterprise", "DHCP DORA + NAK + HTTP/2 GOAWAY (ENHANCE_YOUR_CALM)", "Enterprise subnet trace featuring DHCP DISCOVER/OFFER/REQUEST/ACK/NAK lease exchange followed by HTTP/2 Preface, SETTINGS, and GOAWAY rate-limit abort.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5354 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("db_redis_postgres_outage", "Redis OOM + PostgreSQL Deadlock (40P01) Backend Outage", "Production microservice data-tier failure showing Redis GET/SET hitting OOM maxmemory limit alongside PostgreSQL SELECT/UPDATE deadlock (SQLSTATE 40P01) and abrupt RST.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5355 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("ssh_vlan_ipv6_corp", "802.1Q VLAN + IPv6/ICMPv6 + Legacy SSH-1.99 Security Audit", "Dual-stack enterprise core capture with 802.1Q VLAN-tagged SSH-2.0 and deprecated SSH-1.99 banners plus IPv6 Neighbor Discovery and IPv6 HTTP traffic.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5356 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("mysql_mqtt_iot_breach", "MySQL Lock Timeout (#1205) + MQTT IoT Cleartext Password & Auth Refusal", "Industrial backend capture featuring MySQL 8.0 greeting, inventory UPDATE hitting ERR #1205 lock wait timeout, and MQTT IoT CONNECT exposing cleartext password with CONNACK Not Authorized.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5357 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("security_pentest_exfil", "Nmap Port Scan + High-Entropy DNS Exfiltration + Cleartext Bearer/Redis AUTH Leak", "Red-team intrusion scenario combining a 6-port TCP SYN scan, high-entropy DNS tunneling exfiltration (>4.0 bits/char), HTTP Bearer secret exposure, and cleartext Redis AUTH.", "PCAPNG");
var _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5358 = new _M0TP317xiang_2dning_2dzi9moonshark7samples10SampleInfo("grpc_protobuf_microservices", "Cloud-Native HTTP/2 + Schemaless gRPC/Protobuf Microservice RPCs", "Service mesh capture decoding HTTP/2 preface, SETTINGS, schemaless gRPC length-prefixed Protobuf request/response fields, and WINDOW_UPDATE flow control.", "PCAPNG");
var _M0FPB4seed = _M0FPB12random__seed();
var _M0MPC16string10StringView4findN6constrS950 = 0;
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4965 = false;
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4966 = false;
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4967 = new _M0TPC16string10StringView("password=", 0, 9);
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4968 = new _M0TPC16string10StringView("api_key=", 0, 8);
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4969 = new _M0TPC16string10StringView("secret=", 0, 7);
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4970 = new _M0TPC16string10StringView("token=", 0, 6);
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4971 = new _M0TPC16string10StringView("basic ", 0, 6);
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4972 = new _M0TPC16string10StringView("bearer ", 0, 7);
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4973 = "Fatal";
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4974 = 6;
var _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4975 = "AUTH";
var _M0FP317xiang_2dning_2dzi9moonshark6filter14eval__str__cmpN6recordS4823 = new _M0TPC16string10StringView("/", 0, 1);
var _M0FP317xiang_2dning_2dzi9moonshark2db18parse__ssh__bannerN6recordS2675 = new _M0TPC16string10StringView("1.", 0, 2);
var _M0FP317xiang_2dning_2dzi9moonshark4http11parse__httpN6recordS3227 = new _M0TPC16string10StringView("HTTP/", 0, 5);
var _M0FP317xiang_2dning_2dzi9moonshark4http11parse__httpN6recordS3228 = new _M0TPC16string10StringView("chunked", 0, 7);
var _M0FP317xiang_2dning_2dzi9moonshark6packet11dissect__l4N5tupleS3932 = { _0: "Security Warning", _1: "Cleartext Password Sent" };
var _M0FP317xiang_2dning_2dzi9moonshark6pcapng19parse__any__captureN6constrS5342 = "capture0";
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4478 = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal4Bool(true);
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4479 = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal4Bool(false);
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4480 = 0;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4481 = 1;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4482 = 2;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4483 = 3;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4484 = 4;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4485 = 5;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4486 = 6;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4487 = 7;
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4488 = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal4Bool(true);
var _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4489 = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal4Bool(false);
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419 = 1735141000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5458 = "Server rejected handshake: certificate_expired";
var _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5459 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5458);
var _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5460 = "eth0-edge";
var _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5461 = "MoonShark/0.2";
var _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN2t0S5462 = 1735145000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5577 = "High-entropy DNS tunneling exfiltration payload";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5578 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5577);
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5579 = "Cleartext HTTP Bearer token + api_key query param";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5580 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5579);
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5581 = "Cleartext Redis AUTH command";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5582 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5581);
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5583 = "ids0-tap";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5584 = "MoonShark/1.0";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN2t0S5585 = 1735150000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5467 = "dev-laptop";
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5468 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5467);
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5469 = 3600;
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5470 = new _M0DTPC16option6OptionGOjE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5469);
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5471 = "dev-laptop";
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5472 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5471);
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5473 = 3600;
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5474 = new _M0DTPC16option6OptionGOjE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5473);
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5475 = "Stale lease rejected with DHCP NAK";
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5476 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5475);
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5477 = "HTTP/2 rate limit triggered GOAWAY ENHANCE_YOUR_CALM";
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5478 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5477);
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5479 = "vlan20-corp";
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5480 = "MoonShark/0.2";
var _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481 = 1735146000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5533 = "Legacy SSH-1.99 banner detected on VLAN 100 core switch";
var _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5534 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5533);
var _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5535 = "bond0.100";
var _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5536 = "MoonShark/0.3";
var _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537 = 1735148000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN6constrS5437 = "cni0";
var _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN6constrS5438 = "MoonShark/0.1";
var _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439 = 1735143000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5496 = "Redis maxmemory OOM failure";
var _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5497 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5496);
var _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5498 = "PostgreSQL SQLSTATE 40P01 deadlock detected";
var _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5499 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5498);
var _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5500 = "eth0-db-tier";
var _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5501 = "MoonShark/0.3";
var _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502 = 1735147000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5557 = "factory_ops";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5558 = "ProdMqtt#2026!";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5559 = "MySQL ERR #1205 lock wait timeout";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5560 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5559);
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5561 = "MQTT CONNECT sent cleartext password";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5562 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5561);
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5563 = "eth0-iot";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5564 = "MoonShark/1.0";
var _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565 = 1735149000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5404 = "High 235ms SYN-ACK latency";
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5405 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5404);
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5406 = "Retransmitted POST request after timeout";
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5407 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5406);
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5408 = "Backend receive buffer full (Zero Window)";
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5409 = new _M0DTPC16option6OptionGOsE4Some(_M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5408);
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5410 = "eth0-prod";
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5411 = "MoonShark/0.1";
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412 = 1735140000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444 = 1735144000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429 = 1735142000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5597 = { _0: 1, _1: "checkout-svc" };
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5598 = { _0: 2, _1: "ord-2026-99812" };
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5599 = { _0: 3, _1: "CNY" };
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5600 = { _0: 4, _1: 12000n };
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5601 = { _0: 1, _1: "APPROVED" };
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5602 = { _0: 2, _1: "tx-88a7f2c1" };
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5603 = { _0: 3, _1: 200n };
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN6constrS5604 = "envoy0";
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN6constrS5605 = "MoonShark/1.0";
var _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606 = 1735151000n;
var _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN5tupleS5619 = { _0: 1, _1: "ping-svc" };
var _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN5tupleS5620 = { _0: 2, _1: 1n };
var _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN6constrS5621 = "bench0";
var _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN6constrS5622 = "MoonShark/1.0";
var _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN2t0S5623 = 1735160000n;
function _M0MPC16uint646UInt6418to__string_2einner(self, radix) {
  return _M0FPB22uint64__to__string__js(self, radix);
}
function _M0FPB13consume4__acc(acc, input) {
  const _p = (acc >>> 0) + ((Math.imul(input, -1028477379) | 0) >>> 0) | 0;
  return Math.imul(_p << 17 | (_p >>> 15 | 0), 668265263) | 0;
}
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGRP317xiang_2dning_2dzi9moonshark5cloud10ProtoFieldEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPC15array10FixedArray12unsafe__blitGyE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGjEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGcEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGiEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGyEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPB18UninitializedArray12unsafe__blitGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGRP317xiang_2dning_2dzi9moonshark5cloud10ProtoFieldEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray12unsafe__blitGyE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGyEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray12unsafe__blitGjE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGjEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray12unsafe__blitGcE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGcEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray12unsafe__blitGiE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGiEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGyE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Uint8Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGyE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGjE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGjE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGcE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGcE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGiE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGiE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB13StringBuilder13write__objectGjE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGjE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGcE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGcE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE(self, obj) {
  _M0IP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorPB4Show6output(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGiE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGiE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGsE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGsE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGmE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGmE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGdE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGdE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGbE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGbE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB18UninitializedArray23make__and__blit_2einnerGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(src, allocate_len, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPB18UninitializedArray23unsafe__make__and__blitGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(src, allocate_len, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0MPB18UninitializedArray23make__and__blit_2einnerGjE(src, allocate_len, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPB18UninitializedArray23unsafe__make__and__blitGjE(src, allocate_len, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0MPB18UninitializedArray23make__and__blit_2einnerGcE(src, allocate_len, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPB18UninitializedArray23unsafe__make__and__blitGcE(src, allocate_len, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0MPB18UninitializedArray23make__and__blit_2einnerGiE(src, allocate_len, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPB18UninitializedArray23unsafe__make__and__blitGiE(src, allocate_len, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0MPB13StringBuilder21StringBuilder_2einner(capacity) {
  return capacity >= 0 ? new _M0TPB13StringBuilder("") : $panic("capacity must be non-negative");
}
function _M0IPB13StringBuilderPB6Logger11write__char(self, ch) {
  self.val = `${self.val}${String.fromCodePoint(ch)}`;
}
function _M0IPB13StringBuilderPB6Logger13write__string(self, str) {
  self.val = `${self.val}${str}`;
}
function _M0MPC16string6String26unsafe__clamp__end__offset(self, base, lo, end_bound, end) {
  const rel_lo = lo - base | 0;
  const len = end_bound - base | 0;
  if (end <= rel_lo) {
    return lo;
  } else {
    if (end >= len) {
      return end_bound;
    } else {
      const pos = base + end | 0;
      let _tmp;
      const _p = self.charCodeAt(pos);
      if (_p >= 56320 && _p <= 57343) {
        const _p$2 = self.charCodeAt(pos - 1 | 0);
        _tmp = _p$2 >= 55296 && _p$2 <= 56319;
      } else {
        _tmp = false;
      }
      if (_tmp) {
        return pos - 1 | 0;
      } else {
        return pos;
      }
    }
  }
}
function _M0MPC16string6String28unsafe__clamp__start__offset(self, base, end_bound, start) {
  const len = end_bound - base | 0;
  if (start <= 0) {
    return base;
  } else {
    if (start >= len) {
      return end_bound;
    } else {
      const pos = base + start | 0;
      let _tmp;
      const _p = self.charCodeAt(pos);
      if (_p >= 56320 && _p <= 57343) {
        const _p$2 = self.charCodeAt(pos - 1 | 0);
        _tmp = _p$2 >= 55296 && _p$2 <= 56319;
      } else {
        _tmp = false;
      }
      if (_tmp) {
        return pos + 1 | 0;
      } else {
        return pos;
      }
    }
  }
}
function _M0IP016_24default__implPB7Compare2ltGsE(x, y) {
  return _M0IPC16string6StringPB7Compare7compare(x, y) < 0;
}
function _M0IP016_24default__implPB7Compare2gtGsE(x, y) {
  return _M0IPC16string6StringPB7Compare7compare(x, y) > 0;
}
function _M0IP016_24default__implPB7Compare2leGsE(x, y) {
  return _M0IPC16string6StringPB7Compare7compare(x, y) <= 0;
}
function _M0IP016_24default__implPB7Compare2geGsE(x, y) {
  return _M0IPC16string6StringPB7Compare7compare(x, y) >= 0;
}
function _M0FPB14avalanche__acc(acc) {
  let acc$2 = acc;
  acc$2 = acc$2 ^ (acc$2 >>> 15 | 0);
  acc$2 = Math.imul(acc$2, -2048144777) | 0;
  acc$2 = acc$2 ^ (acc$2 >>> 13 | 0);
  acc$2 = Math.imul(acc$2, -1028477379) | 0;
  acc$2 = acc$2 ^ (acc$2 >>> 16 | 0);
  return acc$2;
}
function _M0FPB13finalize__acc(acc) {
  return _M0FPB14avalanche__acc(acc);
}
function _M0IP016_24default__implPB6Logger28write__string__interpolationGRPB13StringBuilderE(self, show) {
  show.method_table.method_0(show.self, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0IP016_24default__implPB6Logger5writeGRPB13StringBuilderE(self, show) {
  show.method_table.method_0(show.self, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0IP016_24default__implPB6Logger16write__substringGRPB13StringBuilderE(self, value, start, len) {
  const _bind = start + len | 0;
  const _bind$2 = value.length;
  const _bind$3 = _M0MPC16string6String28unsafe__clamp__start__offset(value, 0, _bind$2, start);
  const _bind$4 = _M0MPC16string6String26unsafe__clamp__end__offset(value, 0, _bind$3, _bind$2, _bind);
  _M0IPB13StringBuilderPB6Logger11write__view(self, new _M0TPC16string10StringView(value, _bind$3, _bind$4));
}
function _M0IP016_24default__implPB4Show6outputGjE(self, logger) {
  logger.method_table.method_0(logger.self, _M0IPC14uint4UIntPB4Show10to__string(self));
}
function _M0IP016_24default__implPB4Show6outputGcE(self, logger) {
  logger.method_table.method_0(logger.self, _M0IPC14char4CharPB4Show10to__string(self));
}
function _M0IP016_24default__implPB4Show6outputGiE(self, logger) {
  logger.method_table.method_0(logger.self, _M0IPC13int3IntPB4Show10to__string(self));
}
function _M0IP016_24default__implPB4Show6outputGsE(self, logger) {
  logger.method_table.method_0(logger.self, self);
}
function _M0IP016_24default__implPB4Show6outputGmE(self, logger) {
  logger.method_table.method_0(logger.self, _M0IPC16uint646UInt64PB4Show10to__string(self));
}
function _M0IP016_24default__implPB4Show6outputGdE(self, logger) {
  logger.method_table.method_0(logger.self, _M0IPC16double6DoublePB4Show10to__string(self));
}
function _M0IP016_24default__implPB4Show6outputGbE(self, logger) {
  logger.method_table.method_0(logger.self, self ? "true" : "false");
}
function _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE(self) {
  const logger = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0IP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorPB4Show6output(self, { self: logger, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
  return logger.val;
}
function _M0IP016_24default__implPB4Show10to__stringGRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE(self) {
  const logger = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0IP317xiang_2dning_2dzi9moonshark6filter11FilterErrorPB4Show6output(self, { self: logger, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
  return logger.val;
}
function _M0MPC13int3Int18to__string_2einner(self, radix) {
  return _M0FPB19int__to__string__js(self, radix);
}
function _M0MPC14uint4UInt18to__string_2einner(self, radix) {
  return _M0FPB20uint__to__string__js(self, radix);
}
function _M0MPC16string10StringView9to__owned(self) {
  return self.str.substring(self.start, self.end);
}
function _M0MPC16string6String20unsafe__range__equal(self, start, other, other_start, len) {
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < len) {
      if (self.charCodeAt(start + i | 0) === other.charCodeAt(other_start + i | 0)) {
      } else {
        return false;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return true;
}
function _M0IPB13StringBuilderPB6Logger11write__view(self, str) {
  self.val = `${self.val}${_M0MPC16string10StringView9to__owned(str)}`;
}
function _M0FPB19kmp__failure__table(pattern) {
  const m = pattern.end - pattern.start | 0;
  const table = $make_array_len_and_init(m, 0);
  let k = 0;
  let _tmp = 1;
  while (true) {
    const i = _tmp;
    if (i < m) {
      const c = pattern.str.charCodeAt(pattern.start + i | 0);
      while (true) {
        if (k > 0 && c !== pattern.str.charCodeAt(pattern.start + k | 0)) {
          const _tmp$2 = k - 1 | 0;
          k = _tmp$2 >>> 0 < table.length ? table[_tmp$2] : $oob();
          continue;
        } else {
          break;
        }
      }
      if (c === pattern.str.charCodeAt(pattern.start + k | 0)) {
        k = k + 1 | 0;
      }
      if (i >>> 0 < table.length) {
        table[i] = k;
      } else {
        $oob();
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return table;
}
function _M0FPB24find__pattern__kmp__from(target, pattern, start) {
  const n = target.end - target.start | 0;
  const m = pattern.end - pattern.start | 0;
  const table = _M0FPB19kmp__failure__table(pattern);
  let k = 0;
  let _tmp = start;
  while (true) {
    const i = _tmp;
    if (i < n) {
      const c = target.str.charCodeAt(target.start + i | 0);
      while (true) {
        if (k > 0 && c !== pattern.str.charCodeAt(pattern.start + k | 0)) {
          const _tmp$2 = k - 1 | 0;
          k = _tmp$2 >>> 0 < table.length ? table[_tmp$2] : $oob();
          continue;
        } else {
          break;
        }
      }
      if (c === pattern.str.charCodeAt(pattern.start + k | 0)) {
        k = k + 1 | 0;
      }
      if (k === m) {
        return (i - m | 0) + 1 | 0;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return undefined;
}
function _M0FPB36find__two__anchor__candidate__scalar(data, start, candidate_end, first, last_offset, last) {
  let _tmp = start;
  while (true) {
    const pos = _tmp;
    if (pos < candidate_end) {
      if (data.charCodeAt(pos) === first && data.charCodeAt(pos + last_offset | 0) === last) {
        return pos;
      }
      _tmp = pos + 1 | 0;
      continue;
    } else {
      return -1;
    }
  }
}
function _M0FPB42find__two__anchor__candidate__from__string(data, start, candidate_end, first, last_offset, last) {
  return _M0FPB36find__two__anchor__candidate__scalar(data, start, candidate_end, first, last_offset, last);
}
function _M0FPB21string__ranges__equal(left, left_start, right, right_start, length) {
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < length) {
      if (left.charCodeAt(left_start + i | 0) !== right.charCodeAt(right_start + i | 0)) {
        return false;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return true;
}
function _M0FPB22find__by__two__anchors(target, pattern) {
  const target_len = target.end - target.start | 0;
  const pattern_len = pattern.end - pattern.start | 0;
  const target_start = target.start;
  const pattern_start = pattern.start;
  const last_offset = pattern_len - 1 | 0;
  const candidate_end = ((target_start + target_len | 0) - pattern_len | 0) + 1 | 0;
  const first = pattern.str.charCodeAt(pattern.start);
  const last = pattern.str.charCodeAt(pattern.start + last_offset | 0);
  const middle_len = last_offset - 1 | 0;
  let _tmp = target_start;
  let _tmp$2 = 0;
  while (true) {
    const pos = _tmp;
    const failures = _tmp$2;
    if (pos < candidate_end) {
      const found = _M0FPB42find__two__anchor__candidate__from__string(target.str, pos, candidate_end, first, last_offset, last);
      if (found < 0) {
        return undefined;
      }
      if (_M0FPB21string__ranges__equal(target.str, found + 1 | 0, pattern.str, pattern_start + 1 | 0, middle_len)) {
        return found - target_start | 0;
      }
      const failures$2 = failures + 1 | 0;
      const scanned = found - target_start | 0;
      if (failures$2 > 64 || failures$2 > (4 + (scanned / 8 | 0) | 0)) {
        return _M0FPB24find__pattern__kmp__from(target, pattern, scanned + 1 | 0);
      }
      _tmp = found + 1 | 0;
      _tmp$2 = failures$2;
      continue;
    } else {
      return undefined;
    }
  }
}
function _M0FPB13find__pattern(target, pattern) {
  if ((pattern.end - pattern.start | 0) <= 250) {
    const target_start = target.start;
    const pattern_start = pattern.start;
    const found = _M0FPB13js__index__of(target.str, target_start, target_start + (target.end - target.start | 0) | 0, _M0FPB13js__substring(pattern.str, pattern_start, pattern_start + (pattern.end - pattern.start | 0) | 0));
    return found < 0 ? undefined : found - target_start | 0;
  } else {
    return _M0FPB22find__by__two__anchors(target, pattern);
  }
}
function _M0FPB24find__code__unit__scalar(data, start, end, code) {
  let _tmp = start;
  while (true) {
    const pos = _tmp;
    if (pos < end) {
      if (data.charCodeAt(pos) === code) {
        return pos;
      }
      _tmp = pos + 1 | 0;
      continue;
    } else {
      return -1;
    }
  }
}
function _M0FPB30find__code__unit__from__string(data, start, end, code) {
  return (end - start | 0) <= 8 ? _M0FPB24find__code__unit__scalar(data, start, end, code) : _M0FPB13js__index__of(data, start, end, _M0FPB22js__code__unit__string(code));
}
function _M0FPB28find__code__unit__from__view(target, start, end, code) {
  const target_start = target.start;
  const found = _M0FPB30find__code__unit__from__string(target.str, target_start + start | 0, target_start + end | 0, code);
  return found < 0 ? -1 : found - target_start | 0;
}
function _M0MPC16string10StringView16find__code__unit(self, code) {
  const found = _M0FPB28find__code__unit__from__view(self, 0, self.end - self.start | 0, code);
  return found < 0 ? undefined : found;
}
function _M0MPC16string10StringView4find(self, str) {
  const pattern_len = str.end - str.start | 0;
  switch (pattern_len) {
    case 0: {
      return _M0MPC16string10StringView4findN6constrS950;
    }
    case 1: {
      return _M0MPC16string10StringView16find__code__unit(self, str.str.charCodeAt(str.start));
    }
    default: {
      return pattern_len > (self.end - self.start | 0) ? undefined : _M0FPB13find__pattern(self, str);
    }
  }
}
function _M0MPC16string10StringView11has__prefix(self, str) {
  const str_len = str.end - str.start | 0;
  return str_len <= (self.end - self.start | 0) ? (str_len === 0 || self.str.charCodeAt(self.start) === str.str.charCodeAt(str.start) ? _M0MPC16string6String20unsafe__range__equal(self.str, self.start, str.str, str.start, str_len) : false) : false;
}
function _M0MPC16string6String11has__prefix(self, str) {
  return _M0MPC16string10StringView11has__prefix(new _M0TPC16string10StringView(self, 0, self.length), str);
}
function _M0FPB23array__growth__capacity(current, len, required) {
  if (required < len) {
    $panic("Array capacity overflow");
  }
  const start = current === 0 ? 8 : current;
  let _tmp = start;
  while (true) {
    const space = _tmp;
    if (space < required) {
      const next = Math.imul(space, 2) | 0;
      if (next <= space) {
        return required;
      }
      _tmp = next;
      continue;
    } else {
      return space;
    }
  }
}
function _M0MPC15array5Array8capacityGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(self) {
  return self.buf.length;
}
function _M0MPC15array5Array8capacityGjE(self) {
  return self.buf.length;
}
function _M0MPC15array5Array8capacityGcE(self) {
  return self.buf.length;
}
function _M0MPC15array5Array8capacityGiE(self) {
  return self.buf.length;
}
function _M0MPC15array5Array14resize__bufferGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(self, new_capacity) {
  const old_buf = self.buf;
  self.buf = [];
  const len = self.len;
  const copy_len = len < new_capacity ? len : new_capacity;
  const new_buf = _M0MPB18UninitializedArray23make__and__blit_2einnerGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(old_buf, new_capacity, copy_len, 0, 0);
  self.buf = new_buf;
}
function _M0MPC15array5Array14resize__bufferGjE(self, new_capacity) {
  const old_buf = self.buf;
  self.buf = [];
  const len = self.len;
  const copy_len = len < new_capacity ? len : new_capacity;
  const new_buf = _M0MPB18UninitializedArray23make__and__blit_2einnerGjE(old_buf, new_capacity, copy_len, 0, 0);
  self.buf = new_buf;
}
function _M0MPC15array5Array14resize__bufferGcE(self, new_capacity) {
  const old_buf = self.buf;
  self.buf = [];
  const len = self.len;
  const copy_len = len < new_capacity ? len : new_capacity;
  const new_buf = _M0MPB18UninitializedArray23make__and__blit_2einnerGcE(old_buf, new_capacity, copy_len, 0, 0);
  self.buf = new_buf;
}
function _M0MPC15array5Array14resize__bufferGiE(self, new_capacity) {
  const old_buf = self.buf;
  self.buf = [];
  const len = self.len;
  const copy_len = len < new_capacity ? len : new_capacity;
  const new_buf = _M0MPB18UninitializedArray23make__and__blit_2einnerGiE(old_buf, new_capacity, copy_len, 0, 0);
  self.buf = new_buf;
}
function _M0MPC15array5Array7reallocGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(self, required) {
  const old_cap = _M0MPC15array5Array8capacityGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(self);
  const new_cap = _M0FPB23array__growth__capacity(old_cap, self.len, required);
  _M0MPC15array5Array14resize__bufferGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(self, new_cap);
}
function _M0MPC15array5Array7reallocGjE(self, required) {
  const old_cap = _M0MPC15array5Array8capacityGjE(self);
  const new_cap = _M0FPB23array__growth__capacity(old_cap, self.len, required);
  _M0MPC15array5Array14resize__bufferGjE(self, new_cap);
}
function _M0MPC15array5Array7reallocGcE(self, required) {
  const old_cap = _M0MPC15array5Array8capacityGcE(self);
  const new_cap = _M0FPB23array__growth__capacity(old_cap, self.len, required);
  _M0MPC15array5Array14resize__bufferGcE(self, new_cap);
}
function _M0MPC15array5Array7reallocGiE(self, required) {
  const old_cap = _M0MPC15array5Array8capacityGiE(self);
  const new_cap = _M0FPB23array__growth__capacity(old_cap, self.len, required);
  _M0MPC15array5Array14resize__bufferGiE(self, new_cap);
}
function _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(self, value) {
  if (self.len === self.buf.length) {
    _M0MPC15array5Array7reallocGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(self, self.len + 1 | 0);
  }
  const length = self.len;
  self.buf[length] = value;
  self.len = length + 1 | 0;
}
function _M0MPC15array5Array4pushGjE(self, value) {
  if (self.len === self.buf.length) {
    _M0MPC15array5Array7reallocGjE(self, self.len + 1 | 0);
  }
  const length = self.len;
  self.buf[length] = value;
  self.len = length + 1 | 0;
}
function _M0MPC15array5Array4pushGcE(self, value) {
  if (self.len === self.buf.length) {
    _M0MPC15array5Array7reallocGcE(self, self.len + 1 | 0);
  }
  const length = self.len;
  self.buf[length] = value;
  self.len = length + 1 | 0;
}
function _M0MPC15array5Array4pushGiE(self, value) {
  if (self.len === self.buf.length) {
    _M0MPC15array5Array7reallocGiE(self, self.len + 1 | 0);
  }
  const length = self.len;
  self.buf[length] = value;
  self.len = length + 1 | 0;
}
function _M0FPB36string__contains__code__unit__scalar(str, start, end, code) {
  let _tmp = start;
  while (true) {
    const i = _tmp;
    if (i < end) {
      if (str.charCodeAt(i) === code) {
        return true;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return false;
}
function _M0FPB28string__contains__code__unit(str, start, end, code) {
  return _M0FPB36string__contains__code__unit__scalar(str, start, end, code);
}
function _M0MPC16string10StringView20contains__code__unit(self, code) {
  return _M0FPB28string__contains__code__unit(self.str, self.start, self.end, code);
}
function _M0MPC16string10StringView8contains(self, str) {
  const _bind = str.end - str.start | 0;
  switch (_bind) {
    case 0: {
      return true;
    }
    case 1: {
      return _M0MPC16string10StringView20contains__code__unit(self, str.str.charCodeAt(str.start));
    }
    default: {
      const _bind$2 = _M0MPC16string10StringView4find(self, str);
      return !(_bind$2 === undefined);
    }
  }
}
function _M0MPC16string6String8contains(self, str) {
  return _M0MPC16string10StringView8contains(new _M0TPC16string10StringView(self, 0, self.length), str);
}
function _M0IPC14char4CharPB4Show10to__string(self) {
  return String.fromCodePoint(self);
}
function _M0IPC16string6StringPB7Compare7compare(self, other) {
  const len = self.length;
  const _bind = $compare_int(len, other.length);
  if (_bind === 0) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const x = self.charCodeAt(i);
        const y = other.charCodeAt(i);
        if (x !== y) {
          return x < y ? -1 : 1;
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    return 0;
  } else {
    return _bind;
  }
}
function _M0IPC13int3IntPB4Show10to__string(self) {
  return _M0MPC13int3Int18to__string_2einner(self, 10);
}
function _M0IPC14uint4UIntPB4Show10to__string(self) {
  return _M0MPC14uint4UInt18to__string_2einner(self, 10);
}
function _M0IPC16uint646UInt64PB4Show10to__string(self) {
  return _M0MPC16uint646UInt6418to__string_2einner(self, 10);
}
function _M0MPC15array5Array20unsafe__make__uninitGUjzEE(len) {
  return new _M0TPB5ArrayGUjzEE(new Array(len), len);
}
function _M0MPC15array5Array20unsafe__make__uninitGiE(len) {
  return new _M0TPB5ArrayGiE(new Array(len), len);
}
function _M0IPC16option6OptionPB2Eq5equalGiE(self, other) {
  if (self === undefined) {
    return other === undefined;
  } else {
    const _Some = self;
    const _x = _Some;
    if (other === undefined) {
      return false;
    } else {
      const _Some$2 = other;
      const _y = _Some$2;
      return _x === _y;
    }
  }
}
function _M0IPC16option6OptionPB2Eq5equalGsE(self, other) {
  if (self === undefined) {
    return other === undefined;
  } else {
    const _Some = self;
    const _x = _Some;
    if (other === undefined) {
      return false;
    } else {
      const _Some$2 = other;
      const _y = _Some$2;
      return _x === _y;
    }
  }
}
function _M0IPC16option6OptionPB2Eq5equalGbE(self, other) {
  if (self === -1) {
    return other === -1;
  } else {
    const _Some = self;
    const _x = _Some;
    if (other === -1) {
      return false;
    } else {
      const _Some$2 = other;
      const _y = _Some$2;
      return _x === _y;
    }
  }
}
function _M0MPC16option6Option10unwrap__orGjE(self, default$$) {
  if (self === undefined) {
    return default$$;
  } else {
    const _Some = self;
    const _t = _Some;
    return _t;
  }
}
function _M0MPC16option6Option10unwrap__orGiE(self, default$$) {
  if (self === undefined) {
    return default$$;
  } else {
    const _Some = self;
    const _t = _Some;
    return _t;
  }
}
function _M0MPC16option6Option10unwrap__orGsE(self, default$$) {
  if (self === undefined) {
    return default$$;
  } else {
    const _Some = self;
    const _t = _Some;
    return _t;
  }
}
function _M0FPB21calc__grow__threshold(capacity) {
  return (Math.imul(capacity / 16 | 0, 13) | 0) + ((Math.imul(capacity % 16 | 0, 13) | 0) / 16 | 0) | 0;
}
function _M0MPC13int3Int20next__power__of__two(self) {
  if (self >= 0) {
    if (self <= 1) {
      return 1;
    }
    if (self > 1073741824) {
      return 1073741824;
    }
    return (2147483647 >> (Math.clz32(self - 1 | 0) - 1 | 0)) + 1 | 0;
  } else {
    return $panic();
  }
}
function _M0FPB8new__mapGsiE(capacity) {
  const capacity$2 = _M0MPC13int3Int20next__power__of__two(capacity);
  const _bind = capacity$2 - 1 | 0;
  const _bind$2 = _M0FPB21calc__grow__threshold(capacity$2);
  const _bind$3 = $make_array_len_and_init(capacity$2, undefined);
  const _bind$4 = undefined;
  return new _M0TPB3MapGsiE(_bind$3, 0, capacity$2, _bind, _bind$2, _bind$4, -1);
}
function _M0FPB8new__mapGssE(capacity) {
  const capacity$2 = _M0MPC13int3Int20next__power__of__two(capacity);
  const _bind = capacity$2 - 1 | 0;
  const _bind$2 = _M0FPB21calc__grow__threshold(capacity$2);
  const _bind$3 = $make_array_len_and_init(capacity$2, undefined);
  const _bind$4 = undefined;
  return new _M0TPB3MapGssE(_bind$3, 0, capacity$2, _bind, _bind$2, _bind$4, -1);
}
function _M0FPB8new__mapGjiE(capacity) {
  const capacity$2 = _M0MPC13int3Int20next__power__of__two(capacity);
  const _bind = capacity$2 - 1 | 0;
  const _bind$2 = _M0FPB21calc__grow__threshold(capacity$2);
  const _bind$3 = $make_array_len_and_init(capacity$2, undefined);
  const _bind$4 = undefined;
  return new _M0TPB3MapGjiE(_bind$3, 0, capacity$2, _bind, _bind$2, _bind$4, -1);
}
function _M0FPB21capacity__for__length(length) {
  if (length <= _M0FPB21calc__grow__threshold(1073741824)) {
    let capacity = _M0MPC13int3Int20next__power__of__two(length);
    if (length > _M0FPB21calc__grow__threshold(capacity)) {
      capacity = Math.imul(capacity, 2) | 0;
    }
    return capacity;
  } else {
    return $panic("Map capacity overflow");
  }
}
function _M0MPB3Map20add__entry__to__tailGsiE(self, idx, entry) {
  const _bind = self.tail;
  if (_bind === -1) {
    self.head = entry;
  } else {
    const _tmp = self.entries;
    const _p = _bind >>> 0 < _tmp.length ? _tmp[_bind] : $oob();
    let _tmp$2;
    if (_p === undefined) {
      _tmp$2 = $panic();
    } else {
      const _p$2 = _p;
      _tmp$2 = _p$2;
    }
    _tmp$2.next = entry;
  }
  self.tail = idx;
  self.entries[idx] = entry;
  self.size = self.size + 1 | 0;
}
function _M0MPB3Map20add__entry__to__tailGssE(self, idx, entry) {
  const _bind = self.tail;
  if (_bind === -1) {
    self.head = entry;
  } else {
    const _tmp = self.entries;
    const _p = _bind >>> 0 < _tmp.length ? _tmp[_bind] : $oob();
    let _tmp$2;
    if (_p === undefined) {
      _tmp$2 = $panic();
    } else {
      const _p$2 = _p;
      _tmp$2 = _p$2;
    }
    _tmp$2.next = entry;
  }
  self.tail = idx;
  self.entries[idx] = entry;
  self.size = self.size + 1 | 0;
}
function _M0MPB3Map20add__entry__to__tailGjiE(self, idx, entry) {
  const _bind = self.tail;
  if (_bind === -1) {
    self.head = entry;
  } else {
    const _tmp = self.entries;
    const _p = _bind >>> 0 < _tmp.length ? _tmp[_bind] : $oob();
    let _tmp$2;
    if (_p === undefined) {
      _tmp$2 = $panic();
    } else {
      const _p$2 = _p;
      _tmp$2 = _p$2;
    }
    _tmp$2.next = entry;
  }
  self.tail = idx;
  self.entries[idx] = entry;
  self.size = self.size + 1 | 0;
}
function _M0MPB3Map10set__entryGsiE(self, entry, new_idx) {
  const _bind = entry.next;
  if (_bind === undefined) {
    self.tail = new_idx;
  } else {
    const _Some = _bind;
    const _next = _Some;
    _next.prev = new_idx;
  }
  self.entries[new_idx] = entry;
}
function _M0MPB3Map10set__entryGssE(self, entry, new_idx) {
  const _bind = entry.next;
  if (_bind === undefined) {
    self.tail = new_idx;
  } else {
    const _Some = _bind;
    const _next = _Some;
    _next.prev = new_idx;
  }
  self.entries[new_idx] = entry;
}
function _M0MPB3Map10set__entryGjiE(self, entry, new_idx) {
  const _bind = entry.next;
  if (_bind === undefined) {
    self.tail = new_idx;
  } else {
    const _Some = _bind;
    const _next = _Some;
    _next.prev = new_idx;
  }
  self.entries[new_idx] = entry;
}
function _M0MPB3Map10push__awayGsiE(self, idx, entry) {
  let _tmp = entry.psl + 1 | 0;
  let _tmp$2 = idx + 1 & self.capacity_mask;
  let _tmp$3 = entry;
  while (true) {
    const psl = _tmp;
    const idx$2 = _tmp$2;
    const entry$2 = _tmp$3;
    const _bind = self.entries[idx$2];
    if (_bind === undefined) {
      entry$2.psl = psl;
      _M0MPB3Map10set__entryGsiE(self, entry$2, idx$2);
      return;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (psl > _curr_entry.psl) {
        entry$2.psl = psl;
        _M0MPB3Map10set__entryGsiE(self, entry$2, idx$2);
        _tmp = _curr_entry.psl + 1 | 0;
        _tmp$2 = idx$2 + 1 & self.capacity_mask;
        _tmp$3 = _curr_entry;
        continue;
      } else {
        _tmp = psl + 1 | 0;
        _tmp$2 = idx$2 + 1 & self.capacity_mask;
        continue;
      }
    }
  }
}
function _M0MPB3Map10push__awayGssE(self, idx, entry) {
  let _tmp = entry.psl + 1 | 0;
  let _tmp$2 = idx + 1 & self.capacity_mask;
  let _tmp$3 = entry;
  while (true) {
    const psl = _tmp;
    const idx$2 = _tmp$2;
    const entry$2 = _tmp$3;
    const _bind = self.entries[idx$2];
    if (_bind === undefined) {
      entry$2.psl = psl;
      _M0MPB3Map10set__entryGssE(self, entry$2, idx$2);
      return;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (psl > _curr_entry.psl) {
        entry$2.psl = psl;
        _M0MPB3Map10set__entryGssE(self, entry$2, idx$2);
        _tmp = _curr_entry.psl + 1 | 0;
        _tmp$2 = idx$2 + 1 & self.capacity_mask;
        _tmp$3 = _curr_entry;
        continue;
      } else {
        _tmp = psl + 1 | 0;
        _tmp$2 = idx$2 + 1 & self.capacity_mask;
        continue;
      }
    }
  }
}
function _M0MPB3Map10push__awayGjiE(self, idx, entry) {
  let _tmp = entry.psl + 1 | 0;
  let _tmp$2 = idx + 1 & self.capacity_mask;
  let _tmp$3 = entry;
  while (true) {
    const psl = _tmp;
    const idx$2 = _tmp$2;
    const entry$2 = _tmp$3;
    const _bind = self.entries[idx$2];
    if (_bind === undefined) {
      entry$2.psl = psl;
      _M0MPB3Map10set__entryGjiE(self, entry$2, idx$2);
      return;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (psl > _curr_entry.psl) {
        entry$2.psl = psl;
        _M0MPB3Map10set__entryGjiE(self, entry$2, idx$2);
        _tmp = _curr_entry.psl + 1 | 0;
        _tmp$2 = idx$2 + 1 & self.capacity_mask;
        _tmp$3 = _curr_entry;
        continue;
      } else {
        _tmp = psl + 1 | 0;
        _tmp$2 = idx$2 + 1 & self.capacity_mask;
        continue;
      }
    }
  }
}
function _M0MPB3Map20rehash__place__entryGsiE(self, outer) {
  const hash = outer.hash;
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      outer.psl = psl;
      outer.prev = self.tail;
      _M0MPB3Map20add__entry__to__tailGsiE(self, idx, outer);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr = _Some;
      if (psl > _curr.psl) {
        _M0MPB3Map10push__awayGsiE(self, idx, _curr);
        outer.psl = psl;
        outer.prev = self.tail;
        _M0MPB3Map20add__entry__to__tailGsiE(self, idx, outer);
        return undefined;
      } else {
        _tmp = psl + 1 | 0;
        _tmp$2 = idx + 1 & self.capacity_mask;
        continue;
      }
    }
  }
}
function _M0MPB3Map20rehash__place__entryGssE(self, outer) {
  const hash = outer.hash;
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      outer.psl = psl;
      outer.prev = self.tail;
      _M0MPB3Map20add__entry__to__tailGssE(self, idx, outer);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr = _Some;
      if (psl > _curr.psl) {
        _M0MPB3Map10push__awayGssE(self, idx, _curr);
        outer.psl = psl;
        outer.prev = self.tail;
        _M0MPB3Map20add__entry__to__tailGssE(self, idx, outer);
        return undefined;
      } else {
        _tmp = psl + 1 | 0;
        _tmp$2 = idx + 1 & self.capacity_mask;
        continue;
      }
    }
  }
}
function _M0MPB3Map20rehash__place__entryGjiE(self, outer) {
  const hash = outer.hash;
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      outer.psl = psl;
      outer.prev = self.tail;
      _M0MPB3Map20add__entry__to__tailGjiE(self, idx, outer);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr = _Some;
      if (psl > _curr.psl) {
        _M0MPB3Map10push__awayGjiE(self, idx, _curr);
        outer.psl = psl;
        outer.prev = self.tail;
        _M0MPB3Map20add__entry__to__tailGjiE(self, idx, outer);
        return undefined;
      } else {
        _tmp = psl + 1 | 0;
        _tmp$2 = idx + 1 & self.capacity_mask;
        continue;
      }
    }
  }
}
function _M0MPB3Map4growGsiE(self) {
  const old_head = self.head;
  const new_capacity = self.capacity << 1;
  self.entries = $make_array_len_and_init(new_capacity, undefined);
  self.capacity = new_capacity;
  self.capacity_mask = new_capacity - 1 | 0;
  self.grow_at = _M0FPB21calc__grow__threshold(self.capacity);
  self.size = 0;
  self.head = undefined;
  self.tail = -1;
  let _tmp = old_head;
  while (true) {
    const x = _tmp;
    if (x === undefined) {
      return;
    } else {
      const _Some = x;
      const _e = _Some;
      const next_in_chain = _e.next;
      _e.next = undefined;
      _M0MPB3Map20rehash__place__entryGsiE(self, _e);
      _tmp = next_in_chain;
      continue;
    }
  }
}
function _M0MPB3Map4growGssE(self) {
  const old_head = self.head;
  const new_capacity = self.capacity << 1;
  self.entries = $make_array_len_and_init(new_capacity, undefined);
  self.capacity = new_capacity;
  self.capacity_mask = new_capacity - 1 | 0;
  self.grow_at = _M0FPB21calc__grow__threshold(self.capacity);
  self.size = 0;
  self.head = undefined;
  self.tail = -1;
  let _tmp = old_head;
  while (true) {
    const x = _tmp;
    if (x === undefined) {
      return;
    } else {
      const _Some = x;
      const _e = _Some;
      const next_in_chain = _e.next;
      _e.next = undefined;
      _M0MPB3Map20rehash__place__entryGssE(self, _e);
      _tmp = next_in_chain;
      continue;
    }
  }
}
function _M0MPB3Map4growGjiE(self) {
  const old_head = self.head;
  const new_capacity = self.capacity << 1;
  self.entries = $make_array_len_and_init(new_capacity, undefined);
  self.capacity = new_capacity;
  self.capacity_mask = new_capacity - 1 | 0;
  self.grow_at = _M0FPB21calc__grow__threshold(self.capacity);
  self.size = 0;
  self.head = undefined;
  self.tail = -1;
  let _tmp = old_head;
  while (true) {
    const x = _tmp;
    if (x === undefined) {
      return;
    } else {
      const _Some = x;
      const _e = _Some;
      const next_in_chain = _e.next;
      _e.next = undefined;
      _M0MPB3Map20rehash__place__entryGjiE(self, _e);
      _tmp = next_in_chain;
      continue;
    }
  }
}
function _M0MPB3Map15set__with__hashGsiE(self, key, value, hash) {
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      if (self.size >= self.grow_at) {
        _M0MPB3Map4growGsiE(self);
        _tmp = 0;
        _tmp$2 = hash & self.capacity_mask;
        continue;
      }
      const _bind$2 = self.tail;
      const _bind$3 = undefined;
      const entry = new _M0TPB5EntryGsiE(_bind$2, _bind$3, psl, hash, key, value);
      _M0MPB3Map20add__entry__to__tailGsiE(self, idx, entry);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (_curr_entry.hash === hash && _curr_entry.key === key) {
        _curr_entry.value = value;
        return undefined;
      }
      if (psl > _curr_entry.psl) {
        if (self.size >= self.grow_at) {
          _M0MPB3Map4growGsiE(self);
          _tmp = 0;
          _tmp$2 = hash & self.capacity_mask;
          continue;
        }
        _M0MPB3Map10push__awayGsiE(self, idx, _curr_entry);
        const _bind$2 = self.tail;
        const _bind$3 = undefined;
        const entry = new _M0TPB5EntryGsiE(_bind$2, _bind$3, psl, hash, key, value);
        _M0MPB3Map20add__entry__to__tailGsiE(self, idx, entry);
        return undefined;
      }
      _tmp = psl + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map15set__with__hashGssE(self, key, value, hash) {
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      if (self.size >= self.grow_at) {
        _M0MPB3Map4growGssE(self);
        _tmp = 0;
        _tmp$2 = hash & self.capacity_mask;
        continue;
      }
      const _bind$2 = self.tail;
      const _bind$3 = undefined;
      const entry = new _M0TPB5EntryGssE(_bind$2, _bind$3, psl, hash, key, value);
      _M0MPB3Map20add__entry__to__tailGssE(self, idx, entry);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (_curr_entry.hash === hash && _curr_entry.key === key) {
        _curr_entry.value = value;
        return undefined;
      }
      if (psl > _curr_entry.psl) {
        if (self.size >= self.grow_at) {
          _M0MPB3Map4growGssE(self);
          _tmp = 0;
          _tmp$2 = hash & self.capacity_mask;
          continue;
        }
        _M0MPB3Map10push__awayGssE(self, idx, _curr_entry);
        const _bind$2 = self.tail;
        const _bind$3 = undefined;
        const entry = new _M0TPB5EntryGssE(_bind$2, _bind$3, psl, hash, key, value);
        _M0MPB3Map20add__entry__to__tailGssE(self, idx, entry);
        return undefined;
      }
      _tmp = psl + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map15set__with__hashGjiE(self, key, value, hash) {
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      if (self.size >= self.grow_at) {
        _M0MPB3Map4growGjiE(self);
        _tmp = 0;
        _tmp$2 = hash & self.capacity_mask;
        continue;
      }
      const _bind$2 = self.tail;
      const _bind$3 = undefined;
      const entry = new _M0TPB5EntryGjiE(_bind$2, _bind$3, psl, hash, key, value);
      _M0MPB3Map20add__entry__to__tailGjiE(self, idx, entry);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (_curr_entry.hash === hash && _curr_entry.key === key) {
        _curr_entry.value = value;
        return undefined;
      }
      if (psl > _curr_entry.psl) {
        if (self.size >= self.grow_at) {
          _M0MPB3Map4growGjiE(self);
          _tmp = 0;
          _tmp$2 = hash & self.capacity_mask;
          continue;
        }
        _M0MPB3Map10push__awayGjiE(self, idx, _curr_entry);
        const _bind$2 = self.tail;
        const _bind$3 = undefined;
        const entry = new _M0TPB5EntryGjiE(_bind$2, _bind$3, psl, hash, key, value);
        _M0MPB3Map20add__entry__to__tailGjiE(self, idx, entry);
        return undefined;
      }
      _tmp = psl + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map15set__with__hashGsRPB5ArrayGiEE(self, key, value, hash) {
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      if (self.size >= self.grow_at) {
        _M0MPB3Map4growGssE(self);
        _tmp = 0;
        _tmp$2 = hash & self.capacity_mask;
        continue;
      }
      const _bind$2 = self.tail;
      const _bind$3 = undefined;
      const entry = new _M0TPB5EntryGsRPB5ArrayGiEE(_bind$2, _bind$3, psl, hash, key, value);
      _M0MPB3Map20add__entry__to__tailGssE(self, idx, entry);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (_curr_entry.hash === hash && _curr_entry.key === key) {
        _curr_entry.value = value;
        return undefined;
      }
      if (psl > _curr_entry.psl) {
        if (self.size >= self.grow_at) {
          _M0MPB3Map4growGssE(self);
          _tmp = 0;
          _tmp$2 = hash & self.capacity_mask;
          continue;
        }
        _M0MPB3Map10push__awayGssE(self, idx, _curr_entry);
        const _bind$2 = self.tail;
        const _bind$3 = undefined;
        const entry = new _M0TPB5EntryGsRPB5ArrayGiEE(_bind$2, _bind$3, psl, hash, key, value);
        _M0MPB3Map20add__entry__to__tailGssE(self, idx, entry);
        return undefined;
      }
      _tmp = psl + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map15set__with__hashGsRPB3MapGjiEE(self, key, value, hash) {
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const psl = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      if (self.size >= self.grow_at) {
        _M0MPB3Map4growGssE(self);
        _tmp = 0;
        _tmp$2 = hash & self.capacity_mask;
        continue;
      }
      const _bind$2 = self.tail;
      const _bind$3 = undefined;
      const entry = new _M0TPB5EntryGsRPB3MapGjiEE(_bind$2, _bind$3, psl, hash, key, value);
      _M0MPB3Map20add__entry__to__tailGssE(self, idx, entry);
      return undefined;
    } else {
      const _Some = _bind;
      const _curr_entry = _Some;
      if (_curr_entry.hash === hash && _curr_entry.key === key) {
        _curr_entry.value = value;
        return undefined;
      }
      if (psl > _curr_entry.psl) {
        if (self.size >= self.grow_at) {
          _M0MPB3Map4growGssE(self);
          _tmp = 0;
          _tmp$2 = hash & self.capacity_mask;
          continue;
        }
        _M0MPB3Map10push__awayGssE(self, idx, _curr_entry);
        const _bind$2 = self.tail;
        const _bind$3 = undefined;
        const entry = new _M0TPB5EntryGsRPB3MapGjiEE(_bind$2, _bind$3, psl, hash, key, value);
        _M0MPB3Map20add__entry__to__tailGssE(self, idx, entry);
        return undefined;
      }
      _tmp = psl + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map3setGsiE(self, key, value) {
  _M0MPB3Map15set__with__hashGsiE(self, key, value, _M0IPC16string6StringPB4Hash4hash(key));
}
function _M0MPB3Map3setGssE(self, key, value) {
  _M0MPB3Map15set__with__hashGssE(self, key, value, _M0IPC16string6StringPB4Hash4hash(key));
}
function _M0MPB3Map3setGjiE(self, key, value) {
  _M0MPB3Map15set__with__hashGjiE(self, key, value, _M0IPC14uint4UIntPB4Hash4hash(key));
}
function _M0MPB3Map3setGsRPB5ArrayGiEE(self, key, value) {
  _M0MPB3Map15set__with__hashGsRPB5ArrayGiEE(self, key, value, _M0IPC16string6StringPB4Hash4hash(key));
}
function _M0MPB3Map3setGsRPB3MapGjiEE(self, key, value) {
  _M0MPB3Map15set__with__hashGsRPB3MapGjiEE(self, key, value, _M0IPC16string6StringPB4Hash4hash(key));
}
function _M0MPB3Map3MapGsiE(arr, capacity) {
  const length = arr.end - arr.start | 0;
  let capacity$2;
  if (capacity === undefined) {
    capacity$2 = length === 0 ? 8 : _M0FPB21capacity__for__length(length);
  } else {
    const _Some = capacity;
    const _capacity = _Some;
    capacity$2 = _capacity >= 0 ? _M0FPB21capacity__for__length(_capacity > length ? _capacity : length) : $panic("capacity must be non-negative");
  }
  const m = _M0FPB8new__mapGsiE(capacity$2);
  const _bind = arr.end - arr.start | 0;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const e = arr.buf[arr.start + _ | 0];
      _M0MPB3Map3setGsiE(m, e._0, e._1);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return m;
}
function _M0MPB3Map3MapGssE(arr, capacity) {
  const length = arr.end - arr.start | 0;
  let capacity$2;
  if (capacity === undefined) {
    capacity$2 = length === 0 ? 8 : _M0FPB21capacity__for__length(length);
  } else {
    const _Some = capacity;
    const _capacity = _Some;
    capacity$2 = _capacity >= 0 ? _M0FPB21capacity__for__length(_capacity > length ? _capacity : length) : $panic("capacity must be non-negative");
  }
  const m = _M0FPB8new__mapGssE(capacity$2);
  const _bind = arr.end - arr.start | 0;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const e = arr.buf[arr.start + _ | 0];
      _M0MPB3Map3setGssE(m, e._0, e._1);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return m;
}
function _M0MPB3Map3MapGjiE(arr, capacity) {
  const length = arr.end - arr.start | 0;
  let capacity$2;
  if (capacity === undefined) {
    capacity$2 = length === 0 ? 8 : _M0FPB21capacity__for__length(length);
  } else {
    const _Some = capacity;
    const _capacity = _Some;
    capacity$2 = _capacity >= 0 ? _M0FPB21capacity__for__length(_capacity > length ? _capacity : length) : $panic("capacity must be non-negative");
  }
  const m = _M0FPB8new__mapGjiE(capacity$2);
  const _bind = arr.end - arr.start | 0;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const e = arr.buf[arr.start + _ | 0];
      _M0MPB3Map3setGjiE(m, e._0, e._1);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return m;
}
function _M0MPB3Map3MapGsRPB5ArrayGiEE(arr, capacity) {
  const length = arr.end - arr.start | 0;
  let capacity$2;
  if (capacity === undefined) {
    capacity$2 = length === 0 ? 8 : _M0FPB21capacity__for__length(length);
  } else {
    const _Some = capacity;
    const _capacity = _Some;
    capacity$2 = _capacity >= 0 ? _M0FPB21capacity__for__length(_capacity > length ? _capacity : length) : $panic("capacity must be non-negative");
  }
  const m = _M0FPB8new__mapGssE(capacity$2);
  const _bind = arr.end - arr.start | 0;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const e = arr.buf[arr.start + _ | 0];
      _M0MPB3Map3setGsRPB5ArrayGiEE(m, e._0, e._1);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return m;
}
function _M0MPB3Map3MapGsRPB3MapGjiEE(arr, capacity) {
  const length = arr.end - arr.start | 0;
  let capacity$2;
  if (capacity === undefined) {
    capacity$2 = length === 0 ? 8 : _M0FPB21capacity__for__length(length);
  } else {
    const _Some = capacity;
    const _capacity = _Some;
    capacity$2 = _capacity >= 0 ? _M0FPB21capacity__for__length(_capacity > length ? _capacity : length) : $panic("capacity must be non-negative");
  }
  const m = _M0FPB8new__mapGssE(capacity$2);
  const _bind = arr.end - arr.start | 0;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const e = arr.buf[arr.start + _ | 0];
      _M0MPB3Map3setGsRPB3MapGjiEE(m, e._0, e._1);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return m;
}
function _M0MPB3Map3getGsiE(self, key) {
  const hash = _M0IPC16string6StringPB4Hash4hash(key);
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const i = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      return undefined;
    } else {
      const _Some = _bind;
      const _entry = _Some;
      if (_entry.hash === hash && _entry.key === key) {
        return _entry.value;
      }
      if (i > _entry.psl) {
        return undefined;
      }
      _tmp = i + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map3getGssE(self, key) {
  const hash = _M0IPC16string6StringPB4Hash4hash(key);
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const i = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      return undefined;
    } else {
      const _Some = _bind;
      const _entry = _Some;
      if (_entry.hash === hash && _entry.key === key) {
        return _entry.value;
      }
      if (i > _entry.psl) {
        return undefined;
      }
      _tmp = i + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map3getGsRPB5ArrayGiEE(self, key) {
  const hash = _M0IPC16string6StringPB4Hash4hash(key);
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const i = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      return undefined;
    } else {
      const _Some = _bind;
      const _entry = _Some;
      if (_entry.hash === hash && _entry.key === key) {
        return _entry.value;
      }
      if (i > _entry.psl) {
        return undefined;
      }
      _tmp = i + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map3getGsRPB3MapGjiEE(self, key) {
  const hash = _M0IPC16string6StringPB4Hash4hash(key);
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const i = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      return undefined;
    } else {
      const _Some = _bind;
      const _entry = _Some;
      if (_entry.hash === hash && _entry.key === key) {
        return _entry.value;
      }
      if (i > _entry.psl) {
        return undefined;
      }
      _tmp = i + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map8containsGssE(self, key) {
  const hash = _M0IPC16string6StringPB4Hash4hash(key);
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const i = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      return false;
    } else {
      const _Some = _bind;
      const _entry = _Some;
      if (_entry.hash === hash && _entry.key === key) {
        return true;
      }
      if (i > _entry.psl) {
        return false;
      }
      _tmp = i + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0MPB3Map8containsGjiE(self, key) {
  const hash = _M0IPC14uint4UIntPB4Hash4hash(key);
  let _tmp = 0;
  let _tmp$2 = hash & self.capacity_mask;
  while (true) {
    const i = _tmp;
    const idx = _tmp$2;
    const _bind = self.entries[idx];
    if (_bind === undefined) {
      return false;
    } else {
      const _Some = _bind;
      const _entry = _Some;
      if (_entry.hash === hash && _entry.key === key) {
        return true;
      }
      if (i > _entry.psl) {
        return false;
      }
      _tmp = i + 1 | 0;
      _tmp$2 = idx + 1 & self.capacity_mask;
      continue;
    }
  }
}
function _M0IPC16string6StringPB4Hash4hash(self) {
  let acc = (_M0FPB4seed >>> 0) + (374761393 >>> 0) | 0;
  const _bind = self.length;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const cu = self.charCodeAt(_);
      acc = (acc >>> 0) + (4 >>> 0) | 0;
      acc = _M0FPB13consume4__acc(acc, cu);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return _M0FPB13finalize__acc(acc);
}
function _M0IPC14uint4UIntPB4Hash4hash(self) {
  const acc = (((_M0FPB4seed >>> 0) + (374761393 >>> 0) | 0) >>> 0) + (4 >>> 0) | 0;
  return _M0FPB13finalize__acc(_M0FPB13consume4__acc(acc, self));
}
function _M0MPC15array10FixedArray23unsafe__make__and__blitGyE(src, allocate_len, init, src_offset, dst_offset, blit_len) {
  const dst = $makebytes(allocate_len, init);
  _M0MPC15array10FixedArray12unsafe__blitGyE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPC15array10FixedArray23make__and__blit_2einnerGyE(src, allocate_len, init, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPC15array10FixedArray23unsafe__make__and__blitGyE(src, allocate_len, init, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0IPC16double6DoublePB4Show10to__string(self) {
  return String(self);
}
function _M0MPC15bytes5Bytes11from__array(arr) {
  const len = arr.end - arr.start | 0;
  if (len === 0) {
    return $bytes_literal$0;
  }
  const result = _M0MPB18UninitializedArray23unsafe__make__and__blitGyE(arr.buf, len, arr.start, 0, len);
  return result;
}
function _M0MPC15array12MutArrayView4swapGjE(arr, i, j) {
  const temp = arr.buf[arr.start + i | 0];
  arr.buf[arr.start + i | 0] = arr.buf[arr.start + j | 0];
  arr.buf[arr.start + j | 0] = temp;
}
function _M0MPC15array12MutArrayView5sliceGjE(arr, start, end) {
  const _bind = arr.end - arr.start | 0;
  if (start < 0 || (start > end || end > _bind)) {
    $panic();
  }
  return new _M0TPB12MutArrayViewGjE(arr.buf, start + arr.start | 0, end + arr.start | 0);
}
function _M0MPC15array12MutArrayView14rev__in__placeGjE(arr) {
  const len = arr.end - arr.start | 0;
  const mid_len = len / 2 | 0;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < mid_len) {
      const j = (len - i | 0) - 1 | 0;
      const temp = arr.buf[arr.start + i | 0];
      arr.buf[arr.start + i | 0] = arr.buf[arr.start + j | 0];
      arr.buf[arr.start + j | 0] = temp;
      _tmp = i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FPB17fixed__get__limit(len) {
  let _tmp = len;
  let _tmp$2 = 0;
  while (true) {
    const len$2 = _tmp;
    const limit = _tmp$2;
    if (len$2 > 0) {
      _tmp = len$2 / 2 | 0;
      _tmp$2 = limit + 1 | 0;
      continue;
    } else {
      return limit;
    }
  }
}
function _M0FPB19fixed__bubble__sortGjE(arr) {
  const _bind = arr.end - arr.start | 0;
  let _tmp = 1;
  while (true) {
    const i = _tmp;
    if (i < _bind) {
      let _tmp$2 = i;
      while (true) {
        const j = _tmp$2;
        if (j > 0 && arr.buf[arr.start + (j - 1 | 0) | 0] >>> 0 > arr.buf[arr.start + j | 0] >>> 0) {
          _M0MPC15array12MutArrayView4swapGjE(arr, j, j - 1 | 0);
          _tmp$2 = j - 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FPB20fixed__choose__pivotN7sort__2S1904GjE(arr, swaps, a, b) {
  if (arr.buf[arr.start + a | 0] >>> 0 > arr.buf[arr.start + b | 0] >>> 0) {
    _M0MPC15array12MutArrayView4swapGjE(arr, a, b);
    swaps.val = swaps.val + 1 | 0;
    return;
  } else {
    return;
  }
}
function _M0FPB20fixed__choose__pivotN7sort__3S1905GjE(arr, swaps, a, b, c) {
  _M0FPB20fixed__choose__pivotN7sort__2S1904GjE(arr, swaps, a, b);
  _M0FPB20fixed__choose__pivotN7sort__2S1904GjE(arr, swaps, b, c);
  _M0FPB20fixed__choose__pivotN7sort__2S1904GjE(arr, swaps, a, b);
}
function _M0FPB20fixed__choose__pivotGjE(arr) {
  const len = arr.end - arr.start | 0;
  const swaps = new _M0TPB8MutLocalGiE(0);
  const b = Math.imul(len / 4 | 0, 2) | 0;
  if (len >= 8) {
    const a = Math.imul(len / 4 | 0, 1) | 0;
    const c = Math.imul(len / 4 | 0, 3) | 0;
    if (len > 50) {
      _M0FPB20fixed__choose__pivotN7sort__3S1905GjE(arr, swaps, a - 1 | 0, a, a + 1 | 0);
      _M0FPB20fixed__choose__pivotN7sort__3S1905GjE(arr, swaps, b - 1 | 0, b, b + 1 | 0);
      _M0FPB20fixed__choose__pivotN7sort__3S1905GjE(arr, swaps, c - 1 | 0, c, c + 1 | 0);
    }
    _M0FPB20fixed__choose__pivotN7sort__3S1905GjE(arr, swaps, a, b, c);
  }
  if (swaps.val === 12) {
    _M0MPC15array12MutArrayView14rev__in__placeGjE(arr);
    return { _0: (len - b | 0) - 1 | 0, _1: true };
  } else {
    return { _0: b, _1: swaps.val === 0 };
  }
}
function _M0FPB17fixed__sift__downGjE(arr, index) {
  const len = arr.end - arr.start | 0;
  const half = len / 2 | 0;
  let _tmp = index;
  while (true) {
    const index$2 = _tmp;
    if (index$2 < half) {
      const left = (Math.imul(index$2, 2) | 0) + 1 | 0;
      const right = left + 1 | 0;
      const child = right < len && arr.buf[arr.start + left | 0] >>> 0 < arr.buf[arr.start + right | 0] >>> 0 ? right : left;
      if (arr.buf[arr.start + index$2 | 0] >>> 0 >= arr.buf[arr.start + child | 0] >>> 0) {
        return undefined;
      }
      _M0MPC15array12MutArrayView4swapGjE(arr, index$2, child);
      _tmp = child;
      continue;
    } else {
      return;
    }
  }
}
function _M0FPB17fixed__heap__sortGjE(arr) {
  const len = arr.end - arr.start | 0;
  const _bind = len / 2 | 0;
  let _tmp = _bind - 1 | 0;
  let _tmp$2 = _bind > 0;
  while (true) {
    const i = _tmp;
    const _more = _tmp$2;
    if (_more) {
      _M0FPB17fixed__sift__downGjE(arr, i);
      _tmp = i - 1 | 0;
      _tmp$2 = i > 0;
      continue;
    } else {
      break;
    }
  }
  let _tmp$3 = len - 1 | 0;
  let _tmp$4 = len > 1;
  while (true) {
    const i = _tmp$3;
    const _more = _tmp$4;
    if (_more) {
      _M0MPC15array12MutArrayView4swapGjE(arr, 0, i);
      _M0FPB17fixed__sift__downGjE(_M0MPC15array12MutArrayView5sliceGjE(arr, 0, i), 0);
      _tmp$3 = i - 1 | 0;
      _tmp$4 = i > 1;
      continue;
    } else {
      return;
    }
  }
}
function _M0FPB16fixed__partitionGjE(arr, pivot_index) {
  _M0MPC15array12MutArrayView4swapGjE(arr, pivot_index, (arr.end - arr.start | 0) - 1 | 0);
  const pivot = arr.buf[arr.start + ((arr.end - arr.start | 0) - 1 | 0) | 0];
  const _bind = (arr.end - arr.start | 0) - 1 | 0;
  let _tmp = 0;
  let _tmp$2 = 0;
  let _tmp$3 = true;
  while (true) {
    const j = _tmp;
    const i = _tmp$2;
    const partitioned = _tmp$3;
    if (j < _bind) {
      if (arr.buf[arr.start + j | 0] >>> 0 < pivot >>> 0) {
        if (i !== j) {
          _M0MPC15array12MutArrayView4swapGjE(arr, i, j);
          _tmp = j + 1 | 0;
          _tmp$2 = i + 1 | 0;
          _tmp$3 = false;
          continue;
        } else {
          _tmp = j + 1 | 0;
          _tmp$2 = i + 1 | 0;
          continue;
        }
      } else {
        _tmp = j + 1 | 0;
        continue;
      }
    } else {
      _M0MPC15array12MutArrayView4swapGjE(arr, i, (arr.end - arr.start | 0) - 1 | 0);
      return { _0: i, _1: partitioned };
    }
  }
}
function _M0FPB24fixed__try__bubble__sortGjE(arr) {
  const _bind = arr.end - arr.start | 0;
  let _tmp = 1;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp;
    const tries = _tmp$2;
    if (i < _bind) {
      let sorted;
      let _tmp$3 = i;
      let _tmp$4 = true;
      while (true) {
        const j = _tmp$3;
        const sorted$2 = _tmp$4;
        if (j > 0 && arr.buf[arr.start + (j - 1 | 0) | 0] >>> 0 > arr.buf[arr.start + j | 0] >>> 0) {
          _M0MPC15array12MutArrayView4swapGjE(arr, j, j - 1 | 0);
          _tmp$3 = j - 1 | 0;
          _tmp$4 = false;
          continue;
        } else {
          sorted = sorted$2;
          break;
        }
      }
      if (!sorted) {
        const tries$2 = tries + 1 | 0;
        if (tries$2 > 8) {
          return false;
        }
        _tmp = i + 1 | 0;
        _tmp$2 = tries$2;
        continue;
      } else {
        _tmp = i + 1 | 0;
        continue;
      }
    } else {
      return true;
    }
  }
}
function _M0FPB18fixed__quick__sortGjE(arr, pred, limit) {
  let _tmp = limit;
  let _tmp$2 = arr;
  let _tmp$3 = pred;
  let _tmp$4 = true;
  let _tmp$5 = true;
  while (true) {
    const limit$2 = _tmp;
    const arr$2 = _tmp$2;
    const pred$2 = _tmp$3;
    const was_partitioned = _tmp$4;
    const balanced = _tmp$5;
    const len = arr$2.end - arr$2.start | 0;
    if (len <= 16) {
      if (len >= 2) {
        _M0FPB19fixed__bubble__sortGjE(arr$2);
      }
      return undefined;
    }
    if (limit$2 === 0) {
      _M0FPB17fixed__heap__sortGjE(arr$2);
      return undefined;
    }
    const _bind = _M0FPB20fixed__choose__pivotGjE(arr$2);
    const _pivot_index = _bind._0;
    const _likely_sorted = _bind._1;
    if (was_partitioned && (balanced && _likely_sorted)) {
      if (_M0FPB24fixed__try__bubble__sortGjE(arr$2)) {
        return undefined;
      }
    }
    const _bind$2 = _M0FPB16fixed__partitionGjE(arr$2, _pivot_index);
    const _pivot = _bind$2._0;
    const _partitioned = _bind$2._1;
    const _p = len - _pivot | 0;
    const balanced$2 = (_pivot > _p ? _p : _pivot) >= (len / 8 | 0);
    const limit$3 = !balanced$2 ? limit$2 - 1 | 0 : limit$2;
    if (pred$2 === undefined) {
    } else {
      const _Some = pred$2;
      const _p$2 = _Some;
      if (_p$2 === arr$2.buf[arr$2.start + _pivot | 0]) {
        let i;
        let _tmp$6 = _pivot;
        while (true) {
          const i$2 = _tmp$6;
          if (i$2 < len && _p$2 === arr$2.buf[arr$2.start + i$2 | 0]) {
            _tmp$6 = i$2 + 1 | 0;
            continue;
          } else {
            i = i$2;
            break;
          }
        }
        _tmp = limit$3;
        _tmp$2 = _M0MPC15array12MutArrayView5sliceGjE(arr$2, i, len);
        _tmp$4 = _partitioned;
        _tmp$5 = balanced$2;
        continue;
      }
    }
    const left = _M0MPC15array12MutArrayView5sliceGjE(arr$2, 0, _pivot);
    const right = _M0MPC15array12MutArrayView5sliceGjE(arr$2, _pivot + 1 | 0, len);
    if ((left.end - left.start | 0) < (right.end - right.start | 0)) {
      _M0FPB18fixed__quick__sortGjE(left, pred$2, limit$3);
      _tmp = limit$3;
      _tmp$2 = right;
      _tmp$3 = arr$2.buf[arr$2.start + _pivot | 0];
      _tmp$4 = _partitioned;
      _tmp$5 = balanced$2;
      continue;
    } else {
      _M0FPB18fixed__quick__sortGjE(right, arr$2.buf[arr$2.start + _pivot | 0], limit$3);
      _tmp = limit$3;
      _tmp$2 = left;
      _tmp$4 = _partitioned;
      _tmp$5 = balanced$2;
      continue;
    }
  }
}
function _M0MPC15array12MutArrayView4sortGjE(self) {
  _M0FPB18fixed__quick__sortGjE(self, undefined, _M0FPB17fixed__get__limit(self.end - self.start | 0));
}
function _M0MPC15array5Array4sortGjE(self) {
  const _bind = self.len;
  _M0MPC15array12MutArrayView4sortGjE(new _M0TPB12MutArrayViewGjE(self.buf, 0, _bind));
}
function _M0MPC15array5Array12unsafe__blitGUjzEE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGRP317xiang_2dning_2dzi9moonshark5cloud10ProtoFieldEE(dst.buf, dst_offset, src.buf, src_offset, len);
}
function _M0MPC15array5Array12unsafe__blitGiE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGiEE(dst.buf, dst_offset, src.buf, src_offset, len);
}
function _M0MPC15array5Array4makeGiE(len, elem) {
  const arr = _M0MPC15array5Array20unsafe__make__uninitGiE(len);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < len) {
      arr.buf[i] = elem;
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return arr;
}
function _M0MPC15array5Array4copyGUjzEE(self) {
  const len = self.len;
  if (len === 0) {
    return new _M0TPB5ArrayGUjzEE([], 0);
  }
  const arr = _M0MPC15array5Array20unsafe__make__uninitGUjzEE(len);
  _M0MPC15array5Array12unsafe__blitGUjzEE(arr, 0, self, 0, len);
  return arr;
}
function _M0MPC15array5Array4copyGiE(self) {
  const len = self.len;
  if (len === 0) {
    return new _M0TPB5ArrayGiE([], 0);
  }
  const arr = _M0MPC15array5Array20unsafe__make__uninitGiE(len);
  _M0MPC15array5Array12unsafe__blitGiE(arr, 0, self, 0, len);
  return arr;
}
function _M0FPC16buffer24buffer__growth__capacity(current, len, required) {
  if (required < len) {
    $panic("Buffer capacity overflow");
  }
  let _tmp = current > 8 ? current : 8;
  while (true) {
    const space = _tmp;
    if (space >= required) {
      return space;
    }
    const next = Math.imul(space, 2) | 0;
    if (next <= space) {
      return required;
    }
    _tmp = next;
    continue;
  }
}
function _M0MPC16buffer6Buffer4grow(self, required) {
  const new_capacity = _M0FPC16buffer24buffer__growth__capacity(self.data.length, self.len, required);
  const new_data = _M0MPC15array10FixedArray23make__and__blit_2einnerGyE(self.data, new_capacity, 0, self.len, 0, 0);
  self.data = new_data;
}
function _M0MPC16buffer6Buffer14Buffer_2einner(capacity) {
  if (capacity >= 0) {
    const data = $makebytes(capacity, 0);
    return new _M0TPC16buffer6Buffer(data, 0);
  } else {
    return $panic("capacity must be non-negative");
  }
}
function _M0MPC16buffer6Buffer11write__byte(self, value) {
  if (self.len >= self.data.length) {
    _M0MPC16buffer6Buffer4grow(self, self.len + 1 | 0);
  }
  self.data[self.len] = value;
  self.len = self.len + 1 | 0;
}
function _M0MPC16buffer6Buffer9to__bytes(self) {
  const _bind = self.data;
  const _bind$2 = self.len;
  const _bind$3 = _bind.length;
  const _bind$4 = 0 > _bind$3 ? _bind$3 : 0;
  const _bind$5 = _bind$2 < 0 ? 0 : _bind$2 > _bind$3 ? _bind$3 : _bind$2;
  return _M0MPC15bytes5Bytes11from__array(new _M0TPB9ArrayViewGyE(_bind, _bind$4, _bind$5 > _bind$4 ? _bind$5 : _bind$4));
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(capacity) {
  return new _M0TP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter(_M0MPC16buffer6Buffer14Buffer_2einner(capacity));
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(self, v) {
  _M0MPC16buffer6Buffer11write__byte(self.buf, v & 255);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11write__byte(self, b) {
  _M0MPC16buffer6Buffer11write__byte(self.buf, b);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(self, v) {
  const _tmp = self.buf;
  const _p = v >>> 8 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp, _p & 255);
  const _tmp$2 = self.buf;
  const _p$2 = v & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$2, _p$2 & 255);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(self, v) {
  const _tmp = self.buf;
  const _p = v & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp, _p & 255);
  const _tmp$2 = self.buf;
  const _p$2 = v >>> 8 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$2, _p$2 & 255);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u24__be(self, v) {
  const _tmp = self.buf;
  const _p = v >>> 16 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp, _p & 255);
  const _tmp$2 = self.buf;
  const _p$2 = v >>> 8 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$2, _p$2 & 255);
  const _tmp$3 = self.buf;
  const _p$3 = v & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$3, _p$3 & 255);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(self, v) {
  const _tmp = self.buf;
  const _p = v >>> 24 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp, _p & 255);
  const _tmp$2 = self.buf;
  const _p$2 = v >>> 16 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$2, _p$2 & 255);
  const _tmp$3 = self.buf;
  const _p$3 = v >>> 8 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$3, _p$3 & 255);
  const _tmp$4 = self.buf;
  const _p$4 = v & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$4, _p$4 & 255);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(self, v) {
  const _tmp = self.buf;
  const _p = v & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp, _p & 255);
  const _tmp$2 = self.buf;
  const _p$2 = v >>> 8 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$2, _p$2 & 255);
  const _tmp$3 = self.buf;
  const _p$3 = v >>> 16 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$3, _p$3 & 255);
  const _tmp$4 = self.buf;
  const _p$4 = v >>> 24 & 255;
  _M0MPC16buffer6Buffer11write__byte(_tmp$4, _p$4 & 255);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u64__be(self, v) {
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(self, Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asUintN(64, v) >> BigInt(32 & 63)) & 4294967295n))) | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(self, Number(BigInt.asUintN(32, BigInt.asUintN(64, v & 4294967295n))) | 0);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u64__le(self, v) {
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(self, Number(BigInt.asUintN(32, BigInt.asUintN(64, v & 4294967295n))) | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(self, Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asUintN(64, v) >> BigInt(32 & 63)) & 4294967295n))) | 0);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(self, data) {
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < data.length) {
      _M0MPC16buffer6Buffer11write__byte(self.buf, i >>> 0 < data.length ? data[i] : $oob());
      _tmp = i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(self, s) {
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char;
      _M0MPC16buffer6Buffer11write__byte(self.buf, code & 255);
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      return;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(self, count) {
  let _tmp = 0;
  while (true) {
    const _i = _tmp;
    if (_i < count) {
      _M0MPC16buffer6Buffer11write__byte(self.buf, 0);
      _tmp = _i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(self) {
  return _M0MPC16buffer6Buffer9to__bytes(self.buf);
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(n) {
  const d = n & 15;
  return d < 10 ? 48 + d | 0 : 87 + d | 0;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(b) {
  const v = b;
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0IPB13StringBuilderPB6Logger11write__char(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(v >> 4));
  _M0IPB13StringBuilderPB6Logger11write__char(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(v & 15));
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(data) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < data.length) {
      const v = i >>> 0 < data.length ? data[i] : $oob();
      _M0IPB13StringBuilderPB6Logger11write__char(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(v >> 4));
      _M0IPB13StringBuilderPB6Logger11write__char(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(v & 15));
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes16parse__hex__char(c) {
  const code = c;
  return code >= 48 && code <= 57 ? code - 48 | 0 : code >= 97 && code <= 102 ? code - 87 | 0 : code >= 65 && code <= 70 ? code - 55 | 0 : undefined;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex(hex) {
  const nibbles = new _M0TPB5ArrayGiE([], 0);
  let idx = 0;
  const _bind = hex.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = hex.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = hex.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      _L$2: {
        if (_decoded_char === 32 || (_decoded_char === 9 || (_decoded_char === 10 || (_decoded_char === 13 || (_decoded_char === 58 || _decoded_char === 45))))) {
          idx = idx + 1 | 0;
          break _L$2;
        }
        const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark5bytes16parse__hex__char(_decoded_char);
        if (_bind$2 === undefined) {
          const _tmp$2 = idx;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "invalid hex character: ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGcE(_string_builder, _decoded_char);
          return new _M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(_tmp$2, _string_builder.val));
        } else {
          const _Some = _bind$2;
          const _v = _Some;
          _M0MPC15array5Array4pushGiE(nibbles, _v);
        }
        idx = idx + 1 | 0;
        break _L$2;
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  if ((nibbles.len % 2 | 0) !== 0) {
    return new _M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(idx, "odd number of hex nibbles"));
  }
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(nibbles.len / 2 | 0);
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < nibbles.len) {
      if (i < 0 || i >= nibbles.len) {
        $panic();
      }
      const _tmp$3 = nibbles.buf[i] << 4;
      const _bind$2 = i + 1 | 0;
      if (_bind$2 < 0 || _bind$2 >= nibbles.len) {
        $panic();
      }
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, _tmp$3 | nibbles.buf[_bind$2]);
      _tmp$2 = i + 2 | 0;
      continue;
    } else {
      break;
    }
  }
  return new _M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out));
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, offset) {
  if (offset < 0 || (offset + 6 | 0) > data.length) {
    return "00:00:00:00:00:00";
  }
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < 6) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 58);
      }
      const _tmp$2 = offset + i | 0;
      const v = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
      _M0IPB13StringBuilderPB6Logger11write__char(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(v >> 4));
      _M0IPB13StringBuilderPB6Logger11write__char(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(v & 15));
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(ip) {
  const a = ip >>> 24 & 255;
  const b = ip >>> 16 & 255;
  const c = ip >>> 8 & 255;
  const d = ip & 255;
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGjE(_string_builder, a);
  const _p = ".";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGjE(_string_builder, b);
  const _p$2 = ".";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGjE(_string_builder, c);
  const _p$3 = ".";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGjE(_string_builder, d);
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes11parse__ipv4(s) {
  const parts = new _M0TPB5ArrayGjE([], 0);
  let cur = 0;
  let has_digit = false;
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char === 46) {
        if (!has_digit || cur >>> 0 > 255 >>> 0) {
          return undefined;
        }
        _M0MPC15array5Array4pushGjE(parts, cur);
        cur = 0;
        has_digit = false;
      } else {
        if (_decoded_char >= 48 && _decoded_char <= 57) {
          has_digit = true;
          cur = ((Math.imul(cur, 10) | 0) >>> 0) + ((_decoded_char - 48 | 0) >>> 0) | 0;
          if (cur >>> 0 > 255 >>> 0) {
            return undefined;
          }
        } else {
          return undefined;
        }
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  if (!has_digit || cur >>> 0 > 255 >>> 0) {
    return undefined;
  }
  _M0MPC15array5Array4pushGjE(parts, cur);
  if (parts.len !== 4) {
    return undefined;
  }
  if (0 >= parts.len) {
    $panic();
  }
  const _tmp$2 = parts.buf[0] << 24;
  if (1 >= parts.len) {
    $panic();
  }
  const _tmp$3 = _tmp$2 | parts.buf[1] << 16;
  if (2 >= parts.len) {
    $panic();
  }
  const _tmp$4 = _tmp$3 | parts.buf[2] << 8;
  if (3 >= parts.len) {
    $panic();
  }
  return _tmp$4 | parts.buf[3];
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes24write__hex__u16__compact(sb, v) {
  if (v === 0) {
    _M0IPB13StringBuilderPB6Logger11write__char(sb, 48);
    return undefined;
  }
  let started = false;
  let _tmp = 12;
  while (true) {
    const shift = _tmp;
    if (shift >= 0) {
      const nib = v >> shift & 15;
      if (nib !== 0 || started) {
        started = true;
        _M0IPB13StringBuilderPB6Logger11write__char(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes11hex__nibble(nib));
      }
      _tmp = shift - 4 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv6(data, offset) {
  if (offset < 0 || (offset + 16 | 0) > data.length) {
    return "::";
  }
  const groups = new _M0TPB5ArrayGiE([], 0);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < 8) {
      const _tmp$2 = offset + (Math.imul(i, 2) | 0) | 0;
      const hi = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
      const _tmp$3 = (offset + (Math.imul(i, 2) | 0) | 0) + 1 | 0;
      const lo = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
      _M0MPC15array5Array4pushGiE(groups, hi << 8 | lo);
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  let best_start = -1;
  let best_len = 0;
  let cur_start = -1;
  let cur_len = 0;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < 8) {
      if (i < 0 || i >= groups.len) {
        $panic();
      }
      if (groups.buf[i] === 0) {
        if (cur_start === -1) {
          cur_start = i;
          cur_len = 1;
        } else {
          cur_len = cur_len + 1 | 0;
        }
        if (cur_len > best_len && cur_len >= 2) {
          best_start = cur_start;
          best_len = cur_len;
        }
      } else {
        cur_start = -1;
        cur_len = 0;
      }
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let i = 0;
  while (true) {
    if (i < 8) {
      if (i === best_start) {
        const _p = "::";
        sb.val = `${sb.val}${_p}`;
        i = i + best_len | 0;
        continue;
      }
      if (i > 0 && !(best_start >= 0 && i === (best_start + best_len | 0))) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 58);
      }
      const _bind = i;
      if (_bind < 0 || _bind >= groups.len) {
        $panic();
      }
      _M0FP317xiang_2dning_2dzi9moonshark5bytes24write__hex__u16__compact(sb, groups.buf[_bind]);
      i = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes13sha256__bytes(data) {
  const msg_len = data.length;
  const bit_len = BigInt.asUintN(64, BigInt.asUintN(64, BigInt(msg_len)) * 8n);
  const rem = (msg_len + 1 | 0) % 64 | 0;
  const pad_zeros = rem <= 56 ? 56 - rem | 0 : 120 - rem | 0;
  const total_len = ((msg_len + 1 | 0) + pad_zeros | 0) + 8 | 0;
  const padded = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(total_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(padded, data);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(padded, 128);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(padded, pad_zeros);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u64__be(padded, bit_len);
  const buf = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(padded);
  let h0 = 1779033703;
  let h1 = -1150833019;
  let h2 = 1013904242;
  let h3 = -1521486534;
  let h4 = 1359893119;
  let h5 = -1694144372;
  let h6 = 528734635;
  let h7 = 1541459225;
  const w = $make_array_len_and_init(64, 0);
  let chunk = 0;
  while (true) {
    if (chunk < total_len) {
      let _tmp = 0;
      while (true) {
        const i = _tmp;
        if (i < 16) {
          const off = chunk + (Math.imul(i, 4) | 0) | 0;
          const _p = off >>> 0 < buf.length ? buf[off] : $oob();
          const _tmp$2 = _p << 24;
          const _tmp$3 = off + 1 | 0;
          const _p$2 = _tmp$3 >>> 0 < buf.length ? buf[_tmp$3] : $oob();
          const _tmp$4 = _tmp$2 | _p$2 << 16;
          const _tmp$5 = off + 2 | 0;
          const _p$3 = _tmp$5 >>> 0 < buf.length ? buf[_tmp$5] : $oob();
          const _tmp$6 = _tmp$4 | _p$3 << 8;
          const _tmp$7 = off + 3 | 0;
          const _p$4 = _tmp$7 >>> 0 < buf.length ? buf[_tmp$7] : $oob();
          if (i >>> 0 < w.length) {
            w[i] = _tmp$6 | _p$4;
          } else {
            $oob();
          }
          _tmp = i + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      let _tmp$2 = 16;
      while (true) {
        const i = _tmp$2;
        if (i < 64) {
          const _tmp$3 = i - 15 | 0;
          const _p = _tmp$3 >>> 0 < w.length ? w[_tmp$3] : $oob();
          const _tmp$4 = _p >>> 7 | _p << 25;
          const _tmp$5 = i - 15 | 0;
          const _p$2 = _tmp$5 >>> 0 < w.length ? w[_tmp$5] : $oob();
          const _tmp$6 = _tmp$4 ^ (_p$2 >>> 18 | _p$2 << 14);
          const _tmp$7 = i - 15 | 0;
          const s0 = _tmp$6 ^ ((_tmp$7 >>> 0 < w.length ? w[_tmp$7] : $oob()) >>> 3 | 0);
          const _tmp$8 = i - 2 | 0;
          const _p$3 = _tmp$8 >>> 0 < w.length ? w[_tmp$8] : $oob();
          const _tmp$9 = _p$3 >>> 17 | _p$3 << 15;
          const _tmp$10 = i - 2 | 0;
          const _p$4 = _tmp$10 >>> 0 < w.length ? w[_tmp$10] : $oob();
          const _tmp$11 = _tmp$9 ^ (_p$4 >>> 19 | _p$4 << 13);
          const _tmp$12 = i - 2 | 0;
          const s1 = _tmp$11 ^ ((_tmp$12 >>> 0 < w.length ? w[_tmp$12] : $oob()) >>> 10 | 0);
          const _tmp$13 = i - 16 | 0;
          const _tmp$14 = ((_tmp$13 >>> 0 < w.length ? w[_tmp$13] : $oob()) >>> 0) + (s0 >>> 0) | 0;
          const _tmp$15 = i - 7 | 0;
          if (i >>> 0 < w.length) {
            w[i] = (((_tmp$14 >>> 0) + ((_tmp$15 >>> 0 < w.length ? w[_tmp$15] : $oob()) >>> 0) | 0) >>> 0) + (s1 >>> 0) | 0;
          } else {
            $oob();
          }
          _tmp$2 = i + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      let a = h0;
      let b = h1;
      let c = h2;
      let d = h3;
      let e = h4;
      let f = h5;
      let g = h6;
      let h = h7;
      let _tmp$3 = 0;
      while (true) {
        const i = _tmp$3;
        if (i < 64) {
          const _p = e;
          const _tmp$4 = _p >>> 6 | _p << 26;
          const _p$2 = e;
          const _tmp$5 = _tmp$4 ^ (_p$2 >>> 11 | _p$2 << 21);
          const _p$3 = e;
          const s1 = _tmp$5 ^ (_p$3 >>> 25 | _p$3 << 7);
          const ch = e & f ^ ~e & g;
          const temp1 = (((((((h >>> 0) + (s1 >>> 0) | 0) >>> 0) + (ch >>> 0) | 0) >>> 0) + ((i >>> 0 < _M0FP317xiang_2dning_2dzi9moonshark5bytes9sha256__k.length ? _M0FP317xiang_2dning_2dzi9moonshark5bytes9sha256__k[i] : $oob()) >>> 0) | 0) >>> 0) + ((i >>> 0 < w.length ? w[i] : $oob()) >>> 0) | 0;
          const _p$4 = a;
          const _tmp$6 = _p$4 >>> 2 | _p$4 << 30;
          const _p$5 = a;
          const _tmp$7 = _tmp$6 ^ (_p$5 >>> 13 | _p$5 << 19);
          const _p$6 = a;
          const s0 = _tmp$7 ^ (_p$6 >>> 22 | _p$6 << 10);
          const maj = a & b ^ a & c ^ b & c;
          const temp2 = (s0 >>> 0) + (maj >>> 0) | 0;
          h = g;
          g = f;
          f = e;
          e = (d >>> 0) + (temp1 >>> 0) | 0;
          d = c;
          c = b;
          b = a;
          a = (temp1 >>> 0) + (temp2 >>> 0) | 0;
          _tmp$3 = i + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      h0 = (h0 >>> 0) + (a >>> 0) | 0;
      h1 = (h1 >>> 0) + (b >>> 0) | 0;
      h2 = (h2 >>> 0) + (c >>> 0) | 0;
      h3 = (h3 >>> 0) + (d >>> 0) | 0;
      h4 = (h4 >>> 0) + (e >>> 0) | 0;
      h5 = (h5 >>> 0) + (f >>> 0) | 0;
      h6 = (h6 >>> 0) + (g >>> 0) | 0;
      h7 = (h7 >>> 0) + (h >>> 0) | 0;
      chunk = chunk + 64 | 0;
      continue;
    } else {
      break;
    }
  }
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(32);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h2);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h3);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h4);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h5);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, h7);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes11sha256__hex(data) {
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(_M0FP317xiang_2dning_2dzi9moonshark5bytes13sha256__bytes(data));
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes18sha256__ascii__hex(s) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(s.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, s);
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes11sha256__hex(_M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w));
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes17parse__ipv4__cidr(s) {
  const left = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const right = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let slash = false;
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (!slash && _decoded_char === 47) {
        slash = true;
      } else {
        if (!slash) {
          _M0IPB13StringBuilderPB6Logger11write__char(left, _decoded_char);
        } else {
          _M0IPB13StringBuilderPB6Logger11write__char(right, _decoded_char);
        }
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  if (!slash) {
    return undefined;
  }
  const ip_opt = _M0FP317xiang_2dning_2dzi9moonshark5bytes11parse__ipv4(left.val);
  const prefix_s = right.val;
  if (prefix_s.length === 0) {
    return undefined;
  }
  let prefix = 0;
  const _bind$2 = prefix_s.length;
  let _tmp$2 = 0;
  while (true) {
    const _string_index = _tmp$2;
    if (_string_index < _bind$2) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$3 = prefix_s.charCodeAt(_string_index);
        if (_bind$3 >= 55296 && _bind$3 <= 56319 && (_string_index + 1 | 0) < _bind$2) {
          const _bind$4 = prefix_s.charCodeAt(_string_index + 1 | 0);
          if (_bind$4 >= 56320 && _bind$4 <= 57343) {
            const _tmp$3 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$3 - 55296 | 0, 1024) | 0) + _bind$4 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$3;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$3 = _string_index + 1 | 0;
            const _p = _bind$3;
            _decoded_next_string_index = _tmp$3;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$3 = _string_index + 1 | 0;
          const _p = _bind$3;
          _decoded_next_string_index = _tmp$3;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char;
      if (code < 48 || code > 57) {
        return undefined;
      }
      prefix = (Math.imul(prefix, 10) | 0) + (code - 48 | 0) | 0;
      _tmp$2 = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  if (prefix < 0 || prefix > 32) {
    return undefined;
  }
  if (ip_opt === undefined) {
    return undefined;
  } else {
    const _Some = ip_opt;
    const _ip = _Some;
    const mask = prefix === 0 ? 0 : -1 << (32 - prefix | 0);
    return { _0: _ip & mask, _1: mask };
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes14ipv4__in__cidr(ip_str, cidr_str) {
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes11parse__ipv4(ip_str);
  const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark5bytes17parse__ipv4__cidr(cidr_str);
  if (_bind === undefined) {
    return false;
  } else {
    const _Some = _bind;
    const _ip = _Some;
    if (_bind$2 === undefined) {
      return false;
    } else {
      const _Some$2 = _bind$2;
      const _x = _Some$2;
      const _net = _x._0;
      const _mask = _x._1;
      return (_ip & _mask) === _net;
    }
  }
}
function _M0IP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorPB4Show6output(self, logger) {
  switch (self.$tag) {
    case 3: {
      const _UnexpectedEof = self;
      const _offset = _UnexpectedEof._0;
      const _needed = _UnexpectedEof._1;
      const _remaining = _UnexpectedEof._2;
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "UnexpectedEof(offset=";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, _offset);
      const _p$2 = ", needed=";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, _needed);
      const _p$3 = ", remaining=";
      _string_builder.val = `${_string_builder.val}${_p$3}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, _remaining);
      const _p$4 = ")";
      _string_builder.val = `${_string_builder.val}${_p$4}`;
      logger.method_table.method_0(logger.self, _string_builder.val);
      return;
    }
    case 2: {
      const _InvalidHeader = self;
      const _offset$2 = _InvalidHeader._0;
      const _reason = _InvalidHeader._1;
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$5 = "InvalidHeader(offset=";
      _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _offset$2);
      const _p$6 = ", reason=";
      _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _reason);
      const _p$7 = ")";
      _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
      logger.method_table.method_0(logger.self, _string_builder$2.val);
      return;
    }
    case 1: {
      const _UnsupportedFormat = self;
      const _reason$2 = _UnsupportedFormat._0;
      const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$8 = "UnsupportedFormat(";
      _string_builder$3.val = `${_string_builder$3.val}${_p$8}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, _reason$2);
      const _p$9 = ")";
      _string_builder$3.val = `${_string_builder$3.val}${_p$9}`;
      logger.method_table.method_0(logger.self, _string_builder$3.val);
      return;
    }
    default: {
      const _LimitExceeded = self;
      const _reason$3 = _LimitExceeded._0;
      const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$10 = "LimitExceeded(";
      _string_builder$4.val = `${_string_builder$4.val}${_p$10}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _reason$3);
      const _p$11 = ")";
      _string_builder$4.val = `${_string_builder$4.val}${_p$11}`;
      logger.method_table.method_0(logger.self, _string_builder$4.val);
      return;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader3new(data) {
  return new _M0TP317xiang_2dning_2dzi9moonshark5bytes10ByteReader(data, 0, 0, data.length);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, start, len) {
  if (start < 0 || (len < 0 || (start + len | 0) > data.length)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5bytes10ByteReaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(start, len, data.length - start | 0));
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5bytes10ByteReaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5bytes10ByteReader(data, start, start, start + len | 0));
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, n) {
  if (n < 0 || (self.end - self.pos | 0) < n) {
    return new _M0DTPC16result6ResultGuRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(self.pos, n, self.end - self.pos | 0));
  } else {
    return new _M0DTPC16result6ResultGuRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(undefined);
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(self, n) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, n);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  self.pos = self.pos + n | 0;
  return new _M0DTPC16result6ResultGuRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(undefined);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader8read__u8(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, 1);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const _tmp = self.data;
  const _tmp$2 = self.pos;
  const b = _tmp$2 >>> 0 < _tmp.length ? _tmp[_tmp$2] : $oob();
  self.pos = self.pos + 1 | 0;
  return new _M0DTPC16result6ResultGyRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(b);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader8read__u8(self);
  let _tmp;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _tmp = _ok._0;
  } else {
    return _bind;
  }
  return new _M0DTPC16result6ResultGiRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, 2);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const _tmp = self.data;
  const _tmp$2 = self.pos;
  const _p = _tmp$2 >>> 0 < _tmp.length ? _tmp[_tmp$2] : $oob();
  const b0 = _p;
  const _tmp$3 = self.data;
  const _tmp$4 = self.pos + 1 | 0;
  const _p$2 = _tmp$4 >>> 0 < _tmp$3.length ? _tmp$3[_tmp$4] : $oob();
  const b1 = _p$2;
  self.pos = self.pos + 2 | 0;
  return new _M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(b0 << 8 | b1);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__le(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, 2);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const _tmp = self.data;
  const _tmp$2 = self.pos;
  const _p = _tmp$2 >>> 0 < _tmp.length ? _tmp[_tmp$2] : $oob();
  const b0 = _p;
  const _tmp$3 = self.data;
  const _tmp$4 = self.pos + 1 | 0;
  const _p$2 = _tmp$4 >>> 0 < _tmp$3.length ? _tmp$3[_tmp$4] : $oob();
  const b1 = _p$2;
  self.pos = self.pos + 2 | 0;
  return new _M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(b0 | b1 << 8);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(self, little_endian) {
  return little_endian ? _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__le(self) : _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(self);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u24__be(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, 3);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const _tmp = self.data;
  const _tmp$2 = self.pos;
  const _p = _tmp$2 >>> 0 < _tmp.length ? _tmp[_tmp$2] : $oob();
  const b0 = _p;
  const _tmp$3 = self.data;
  const _tmp$4 = self.pos + 1 | 0;
  const _p$2 = _tmp$4 >>> 0 < _tmp$3.length ? _tmp$3[_tmp$4] : $oob();
  const b1 = _p$2;
  const _tmp$5 = self.data;
  const _tmp$6 = self.pos + 2 | 0;
  const _p$3 = _tmp$6 >>> 0 < _tmp$5.length ? _tmp$5[_tmp$6] : $oob();
  const b2 = _p$3;
  self.pos = self.pos + 3 | 0;
  return new _M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(b0 << 16 | b1 << 8 | b2);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, 4);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const _tmp = self.data;
  const _tmp$2 = self.pos;
  const _p = _tmp$2 >>> 0 < _tmp.length ? _tmp[_tmp$2] : $oob();
  const b0 = _p;
  const _tmp$3 = self.data;
  const _tmp$4 = self.pos + 1 | 0;
  const _p$2 = _tmp$4 >>> 0 < _tmp$3.length ? _tmp$3[_tmp$4] : $oob();
  const b1 = _p$2;
  const _tmp$5 = self.data;
  const _tmp$6 = self.pos + 2 | 0;
  const _p$3 = _tmp$6 >>> 0 < _tmp$5.length ? _tmp$5[_tmp$6] : $oob();
  const b2 = _p$3;
  const _tmp$7 = self.data;
  const _tmp$8 = self.pos + 3 | 0;
  const _p$4 = _tmp$8 >>> 0 < _tmp$7.length ? _tmp$7[_tmp$8] : $oob();
  const b3 = _p$4;
  self.pos = self.pos + 4 | 0;
  return new _M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(b0 << 24 | b1 << 16 | b2 << 8 | b3);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__le(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, 4);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const _tmp = self.data;
  const _tmp$2 = self.pos;
  const _p = _tmp$2 >>> 0 < _tmp.length ? _tmp[_tmp$2] : $oob();
  const b0 = _p;
  const _tmp$3 = self.data;
  const _tmp$4 = self.pos + 1 | 0;
  const _p$2 = _tmp$4 >>> 0 < _tmp$3.length ? _tmp$3[_tmp$4] : $oob();
  const b1 = _p$2;
  const _tmp$5 = self.data;
  const _tmp$6 = self.pos + 2 | 0;
  const _p$3 = _tmp$6 >>> 0 < _tmp$5.length ? _tmp$5[_tmp$6] : $oob();
  const b2 = _p$3;
  const _tmp$7 = self.data;
  const _tmp$8 = self.pos + 3 | 0;
  const _p$4 = _tmp$8 >>> 0 < _tmp$7.length ? _tmp$7[_tmp$8] : $oob();
  const b3 = _p$4;
  self.pos = self.pos + 4 | 0;
  return new _M0DTPC16result6ResultGjRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(b0 | b1 << 8 | b2 << 16 | b3 << 24);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(self, little_endian) {
  return little_endian ? _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__le(self) : _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(self);
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u64__be(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(self);
  let _tmp;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _tmp = _ok._0;
  } else {
    return _bind;
  }
  const hi = BigInt.asUintN(64, BigInt(_tmp >>> 0));
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(self);
  let _tmp$2;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _tmp$2 = _ok._0;
  } else {
    return _bind$2;
  }
  const lo = BigInt.asUintN(64, BigInt(_tmp$2 >>> 0));
  return new _M0DTPC16result6ResultGmRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(BigInt.asUintN(64, BigInt.asUintN(64, hi << BigInt(32 & 63)) | lo));
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u64__le(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__le(self);
  let _tmp;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _tmp = _ok._0;
  } else {
    return _bind;
  }
  const lo = BigInt.asUintN(64, BigInt(_tmp >>> 0));
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__le(self);
  let _tmp$2;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _tmp$2 = _ok._0;
  } else {
    return _bind$2;
  }
  const hi = BigInt.asUintN(64, BigInt(_tmp$2 >>> 0));
  return new _M0DTPC16result6ResultGmRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(BigInt.asUintN(64, BigInt.asUintN(64, hi << BigInt(32 & 63)) | lo));
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(self, n) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, n);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const buf = _M0MPC16buffer6Buffer14Buffer_2einner(n);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < n) {
      const _tmp$2 = self.data;
      const _tmp$3 = self.pos + i | 0;
      _M0MPC16buffer6Buffer11write__byte(buf, _tmp$3 >>> 0 < _tmp$2.length ? _tmp$2[_tmp$3] : $oob());
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  self.pos = self.pos + n | 0;
  return new _M0DTPC16result6ResultGzRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_M0MPC16buffer6Buffer9to__bytes(buf));
}
function _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11sub__reader(self, n) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(self, n);
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _ok._0;
  } else {
    return _bind;
  }
  const sub = new _M0TP317xiang_2dning_2dzi9moonshark5bytes10ByteReader(self.data, self.pos, self.pos, self.pos + n | 0);
  self.pos = self.pos + n | 0;
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5bytes10ByteReaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(sub);
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, start, len) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const end = (start + len | 0) > data.length ? data.length : start + len | 0;
  let _tmp = start;
  while (true) {
    const i = _tmp;
    if (i < end) {
      const b = i >>> 0 < data.length ? data[i] : $oob();
      if (b >= 32 && b <= 126) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, b);
      } else {
        if (b === 9 || (b === 10 || b === 13)) {
          _M0IPB13StringBuilderPB6Logger11write__char(sb, b);
        } else {
          _M0IPB13StringBuilderPB6Logger11write__char(sb, 46);
        }
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes10ln__approx(x) {
  if (x <= 0) {
    return 0;
  }
  let v = x;
  let k = 0;
  while (true) {
    if (v > 1.4142135623730951) {
      v = v * 0.5;
      k = k + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  while (true) {
    if (v < 0.70710678118654757) {
      v = v * 2;
      k = k - 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const y = (v - 1) / (v + 1);
  const y2 = y * y;
  let term = y;
  let sum = y;
  let _tmp = 1;
  while (true) {
    const n = _tmp;
    if (n <= 9) {
      term = term * y2;
      sum = sum + term / (((Math.imul(2, n) | 0) + 1 | 0) + 0);
      _tmp = n + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return 2 * sum + (k + 0) * 0.69314718055994529;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes24shannon__entropy__string(s) {
  const counts = _M0MPC15array5Array4makeGiE(256, 0);
  let total = 0;
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char & 255;
      if (code < 0 || code >= counts.len) {
        $panic();
      }
      const _bind$2 = counts.buf[code] + 1 | 0;
      if (code < 0 || code >= counts.len) {
        $panic();
      }
      counts.buf[code] = _bind$2;
      total = total + 1 | 0;
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  if (total <= 1) {
    return 0;
  }
  const total_f = total + 0;
  let h = 0;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < 256) {
      if (i < 0 || i >= counts.len) {
        $panic();
      }
      if (counts.buf[i] > 0) {
        if (i < 0 || i >= counts.len) {
          $panic();
        }
        const p = (counts.buf[i] + 0) / total_f;
        h = h - p * (_M0FP317xiang_2dning_2dzi9moonshark5bytes10ln__approx(p) * 1.4426950408889634);
      }
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return h;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes14fold__checksum(initial) {
  let sum = initial;
  while (true) {
    if ((sum >>> 16 | 0) !== 0) {
      sum = ((sum & 65535) >>> 0) + ((sum >>> 16 | 0) >>> 0) | 0;
      continue;
    } else {
      break;
    }
  }
  return ~sum & 65535;
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes18internet__checksum(data, start, len) {
  let sum = 0;
  const end = start + len | 0;
  let i = start;
  while (true) {
    if ((i + 1 | 0) < end) {
      const _tmp = i;
      const _p = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
      const _tmp$2 = _p << 8;
      const _tmp$3 = i + 1 | 0;
      const _p$2 = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
      const word = _tmp$2 | _p$2;
      sum = (sum >>> 0) + (word >>> 0) | 0;
      i = i + 2 | 0;
      continue;
    } else {
      break;
    }
  }
  if (i < end) {
    const _tmp = sum;
    const _tmp$2 = i;
    const _p = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
    sum = (_tmp >>> 0) + (_p << 8 >>> 0) | 0;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes14fold__checksum(sum);
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv4__pseudo__checksum(src_ip, dst_ip, proto, segment, start, len) {
  let sum = 0;
  sum = (sum >>> 0) + ((src_ip >>> 16 & 65535) >>> 0) | 0;
  sum = (sum >>> 0) + ((src_ip & 65535) >>> 0) | 0;
  sum = (sum >>> 0) + ((dst_ip >>> 16 & 65535) >>> 0) | 0;
  sum = (sum >>> 0) + ((dst_ip & 65535) >>> 0) | 0;
  sum = (sum >>> 0) + ((proto & 255) >>> 0) | 0;
  sum = (sum >>> 0) + ((len & 65535) >>> 0) | 0;
  const end = start + len | 0;
  let i = start;
  while (true) {
    if ((i + 1 | 0) < end) {
      const _tmp = i;
      const _p = _tmp >>> 0 < segment.length ? segment[_tmp] : $oob();
      const _tmp$2 = _p << 8;
      const _tmp$3 = i + 1 | 0;
      const _p$2 = _tmp$3 >>> 0 < segment.length ? segment[_tmp$3] : $oob();
      const word = _tmp$2 | _p$2;
      sum = (sum >>> 0) + (word >>> 0) | 0;
      i = i + 2 | 0;
      continue;
    } else {
      break;
    }
  }
  if (i < end) {
    const _tmp = sum;
    const _tmp$2 = i;
    const _p = _tmp$2 >>> 0 < segment.length ? segment[_tmp$2] : $oob();
    sum = (_tmp >>> 0) + (_p << 8 >>> 0) | 0;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes14fold__checksum(sum);
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv6__pseudo__checksum(src_ip, dst_ip, next_header, segment, start, len) {
  let sum = 0;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < 16) {
      const _tmp$2 = sum;
      const _p = i >>> 0 < src_ip.length ? src_ip[i] : $oob();
      const _tmp$3 = _p << 8;
      const _tmp$4 = i + 1 | 0;
      const _p$2 = _tmp$4 >>> 0 < src_ip.length ? src_ip[_tmp$4] : $oob();
      sum = (_tmp$2 >>> 0) + ((_tmp$3 | _p$2) >>> 0) | 0;
      const _tmp$5 = sum;
      const _p$3 = i >>> 0 < dst_ip.length ? dst_ip[i] : $oob();
      const _tmp$6 = _p$3 << 8;
      const _tmp$7 = i + 1 | 0;
      const _p$4 = _tmp$7 >>> 0 < dst_ip.length ? dst_ip[_tmp$7] : $oob();
      sum = (_tmp$5 >>> 0) + ((_tmp$6 | _p$4) >>> 0) | 0;
      _tmp = i + 2 | 0;
      continue;
    } else {
      break;
    }
  }
  const ulen = len;
  sum = (sum >>> 0) + ((ulen >>> 16 & 65535) >>> 0) | 0;
  sum = (sum >>> 0) + ((ulen & 65535) >>> 0) | 0;
  sum = (sum >>> 0) + ((next_header & 255) >>> 0) | 0;
  const end = start + len | 0;
  let i = start;
  while (true) {
    if ((i + 1 | 0) < end) {
      const _tmp$2 = i;
      const _p = _tmp$2 >>> 0 < segment.length ? segment[_tmp$2] : $oob();
      const _tmp$3 = _p << 8;
      const _tmp$4 = i + 1 | 0;
      const _p$2 = _tmp$4 >>> 0 < segment.length ? segment[_tmp$4] : $oob();
      const word = _tmp$3 | _p$2;
      sum = (sum >>> 0) + (word >>> 0) | 0;
      i = i + 2 | 0;
      continue;
    } else {
      break;
    }
  }
  if (i < end) {
    const _tmp$2 = sum;
    const _tmp$3 = i;
    const _p = _tmp$3 >>> 0 < segment.length ? segment[_tmp$3] : $oob();
    sum = (_tmp$2 >>> 0) + (_p << 8 >>> 0) | 0;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes14fold__checksum(sum);
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes10md5__bytes(data) {
  const msg_len = data.length;
  const bit_len = BigInt.asUintN(64, BigInt.asUintN(64, BigInt(msg_len)) * 8n);
  const rem = (msg_len + 1 | 0) % 64 | 0;
  const pad_zeros = rem <= 56 ? 56 - rem | 0 : 120 - rem | 0;
  const total_len = ((msg_len + 1 | 0) + pad_zeros | 0) + 8 | 0;
  const padded = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(total_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(padded, data);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(padded, 128);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(padded, pad_zeros);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u64__le(padded, bit_len);
  const buf = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(padded);
  let a0 = 1732584193;
  let b0 = -271733879;
  let c0 = -1732584194;
  let d0 = 271733878;
  const m = $make_array_len_and_init(16, 0);
  let chunk = 0;
  while (true) {
    if (chunk < total_len) {
      let _tmp = 0;
      while (true) {
        const j = _tmp;
        if (j < 16) {
          const off = chunk + (Math.imul(j, 4) | 0) | 0;
          const _p = off >>> 0 < buf.length ? buf[off] : $oob();
          const _tmp$2 = off + 1 | 0;
          const _p$2 = _tmp$2 >>> 0 < buf.length ? buf[_tmp$2] : $oob();
          const _tmp$3 = _p | _p$2 << 8;
          const _tmp$4 = off + 2 | 0;
          const _p$3 = _tmp$4 >>> 0 < buf.length ? buf[_tmp$4] : $oob();
          const _tmp$5 = _tmp$3 | _p$3 << 16;
          const _tmp$6 = off + 3 | 0;
          const _p$4 = _tmp$6 >>> 0 < buf.length ? buf[_tmp$6] : $oob();
          if (j >>> 0 < m.length) {
            m[j] = _tmp$5 | _p$4 << 24;
          } else {
            $oob();
          }
          _tmp = j + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      let a = a0;
      let b = b0;
      let c = c0;
      let d = d0;
      let _tmp$2 = 0;
      while (true) {
        const i = _tmp$2;
        if (i < 64) {
          let f = 0;
          let g = 0;
          if (i < 16) {
            f = b & c | ~b & d;
            g = i;
          } else {
            if (i < 32) {
              f = d & b | ~d & c;
              g = ((Math.imul(5, i) | 0) + 1 | 0) % 16 | 0;
            } else {
              if (i < 48) {
                f = b ^ c ^ d;
                g = ((Math.imul(3, i) | 0) + 5 | 0) % 16 | 0;
              } else {
                f = c ^ (b | ~d);
                g = (Math.imul(7, i) | 0) % 16 | 0;
              }
            }
          }
          const _tmp$3 = (((f >>> 0) + (a >>> 0) | 0) >>> 0) + ((i >>> 0 < _M0FP317xiang_2dning_2dzi9moonshark5bytes6md5__k.length ? _M0FP317xiang_2dning_2dzi9moonshark5bytes6md5__k[i] : $oob()) >>> 0) | 0;
          const _tmp$4 = g;
          f = (_tmp$3 >>> 0) + ((_tmp$4 >>> 0 < m.length ? m[_tmp$4] : $oob()) >>> 0) | 0;
          a = d;
          d = c;
          c = b;
          const _tmp$5 = b;
          const _p = f;
          const _p$2 = i >>> 0 < _M0FP317xiang_2dning_2dzi9moonshark5bytes6md5__s.length ? _M0FP317xiang_2dning_2dzi9moonshark5bytes6md5__s[i] : $oob();
          b = (_tmp$5 >>> 0) + ((_p << _p$2 | (_p >>> (32 - _p$2 | 0) | 0)) >>> 0) | 0;
          _tmp$2 = i + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      a0 = (a0 >>> 0) + (a >>> 0) | 0;
      b0 = (b0 >>> 0) + (b >>> 0) | 0;
      c0 = (c0 >>> 0) + (c >>> 0) | 0;
      d0 = (d0 >>> 0) + (d >>> 0) | 0;
      chunk = chunk + 64 | 0;
      continue;
    } else {
      break;
    }
  }
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(16);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(out, a0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(out, b0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(out, c0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(out, d0);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes8md5__hex(data) {
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(_M0FP317xiang_2dning_2dzi9moonshark5bytes10md5__bytes(data));
}
function _M0FP317xiang_2dning_2dzi9moonshark5bytes15md5__ascii__hex(s) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(s.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, s);
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes8md5__hex(_M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w));
}
function _M0MP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket7summary(self) {
  if (self.is_error) {
    const code = _M0MPC16option6Option10unwrap__orGiE(self.error_code, 0);
    const st = _M0MPC16option6Option10unwrap__orGsE(self.sqlstate, "HY000");
    const msg = _M0MPC16option6Option10unwrap__orGsE(self.error_message, "MySQL error");
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "MySQL ERR #";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, code);
    const _p$2 = " [";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, st);
    const _p$3 = "]: ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, msg);
    return _string_builder.val;
  } else {
    const _bind = self.server_version;
    if (_bind === undefined) {
      const _bind$2 = self.query;
      if (_bind$2 === undefined) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "MySQL ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.packet_type);
        return _string_builder.val;
      } else {
        const _Some = _bind$2;
        const _q = _Some;
        let preview;
        if (_q.length > 64) {
          const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          let n = 0;
          const _bind$3 = _q.length;
          let _tmp = 0;
          while (true) {
            const _string_index = _tmp;
            if (_string_index < _bind$3) {
              let _decoded_next_string_index;
              let _decoded_char;
              _L: {
                const _bind$4 = _q.charCodeAt(_string_index);
                if (_bind$4 >= 55296 && _bind$4 <= 56319 && (_string_index + 1 | 0) < _bind$3) {
                  const _bind$5 = _q.charCodeAt(_string_index + 1 | 0);
                  if (_bind$5 >= 56320 && _bind$5 <= 57343) {
                    const _tmp$2 = _string_index + 2 | 0;
                    const _p = (((Math.imul(_bind$4 - 55296 | 0, 1024) | 0) + _bind$5 | 0) - 56320 | 0) + 65536 | 0;
                    _decoded_next_string_index = _tmp$2;
                    _decoded_char = _p;
                    break _L;
                  } else {
                    const _tmp$2 = _string_index + 1 | 0;
                    const _p = _bind$4;
                    _decoded_next_string_index = _tmp$2;
                    _decoded_char = _p;
                    break _L;
                  }
                } else {
                  const _tmp$2 = _string_index + 1 | 0;
                  const _p = _bind$4;
                  _decoded_next_string_index = _tmp$2;
                  _decoded_char = _p;
                  break _L;
                }
              }
              if (n >= 64) {
                break;
              }
              _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
              n = n + 1 | 0;
              _tmp = _decoded_next_string_index;
              continue;
            } else {
              break;
            }
          }
          const _p = "...";
          sb.val = `${sb.val}${_p}`;
          preview = sb.val;
        } else {
          preview = _q;
        }
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "MySQL Query: ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, preview);
        return _string_builder.val;
      }
    } else {
      const _Some = _bind;
      const _v = _Some;
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "MySQL Greeting v";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _v);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud18looks__like__mysql(data, offset, len) {
  if (len < 5 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const _tmp = offset >>> 0 < data.length ? data[offset] : $oob();
  const _tmp$2 = offset + 1 | 0;
  const _tmp$3 = _tmp | (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) << 8;
  const _tmp$4 = offset + 2 | 0;
  const plen = _tmp$3 | (_tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob()) << 16;
  return plen >= 1 && (4 + plen | 0) <= len;
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud20parse__mysql_2einner(data, offset, len, is_server_port) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark5cloud18looks__like__mysql(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload does not have valid MySQL wire framing"));
  }
  const _tmp = offset >>> 0 < data.length ? data[offset] : $oob();
  const _tmp$2 = offset + 1 | 0;
  const _tmp$3 = _tmp | (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) << 8;
  const _tmp$4 = offset + 2 | 0;
  const plen = _tmp$3 | (_tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob()) << 16;
  const _tmp$5 = offset + 3 | 0;
  const seq_id = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
  const pstart = offset + 4 | 0;
  const pend = pstart + plen | 0;
  const first = pstart >>> 0 < data.length ? data[pstart] : $oob();
  if (is_server_port) {
    if (first === 255 && plen >= 3) {
      const _tmp$6 = pstart + 1 | 0;
      const _tmp$7 = _tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob();
      const _tmp$8 = pstart + 2 | 0;
      const err_code = _tmp$7 | (_tmp$8 >>> 0 < data.length ? data[_tmp$8] : $oob()) << 8;
      let sqlstate = undefined;
      let msg_start = pstart + 3 | 0;
      let _tmp$9;
      if ((msg_start + 6 | 0) <= pend) {
        const _tmp$10 = msg_start;
        _tmp$9 = (_tmp$10 >>> 0 < data.length ? data[_tmp$10] : $oob()) === 35;
      } else {
        _tmp$9 = false;
      }
      if (_tmp$9) {
        sqlstate = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, msg_start + 1 | 0, 5);
        msg_start = msg_start + 6 | 0;
      }
      const msg = msg_start < pend ? _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, msg_start, pend - msg_start | 0) : "";
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, "ERR", undefined, undefined, true, err_code, sqlstate, msg, offset, len));
    } else {
      if (first === 10 && seq_id === 0) {
        let nul = pstart + 1 | 0;
        while (true) {
          let _tmp$6;
          if (nul < pend) {
            const _tmp$7 = nul;
            _tmp$6 = (_tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob()) !== 0;
          } else {
            _tmp$6 = false;
          }
          if (_tmp$6) {
            nul = nul + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        const ver = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, pstart + 1 | 0, nul - (pstart + 1 | 0) | 0);
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, "Greeting", ver, undefined, false, undefined, undefined, undefined, offset, len));
      } else {
        if (first === 0) {
          return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, "OK", undefined, undefined, false, undefined, undefined, undefined, offset, len));
        }
      }
    }
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, "ResultSet", undefined, undefined, false, undefined, undefined, undefined, offset, len));
  } else {
    switch (first) {
      case 3: {
        const sql = (pstart + 1 | 0) < pend ? _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, pstart + 1 | 0, pend - (pstart + 1 | 0) | 0) : "";
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, "COM_QUERY", undefined, sql, false, undefined, undefined, undefined, offset, len));
      }
      case 1: {
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, "COM_QUIT", undefined, undefined, false, undefined, undefined, undefined, offset, len));
      }
      case 14: {
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, "COM_PING", undefined, undefined, false, undefined, undefined, undefined, offset, len));
      }
      default: {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "CMD(0x";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(first & 255));
        const _p$2 = ")";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket(seq_id, _string_builder.val, undefined, undefined, false, undefined, undefined, undefined, offset, len));
      }
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud19write__mysql__frame(seq_id, payload) {
  const n = payload.length;
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(4 + n | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, n & 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, n >> 8 & 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, n >> 16 & 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, seq_id & 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, payload);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud22build__mysql__greeting(version) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(version.length + 16 | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 10);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, version);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(w, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(w, 8);
  return _M0FP317xiang_2dning_2dzi9moonshark5cloud19write__mysql__frame(0, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w));
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud19build__mysql__query(sql) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(sql.length + 2 | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 3);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, sql);
  return _M0FP317xiang_2dning_2dzi9moonshark5cloud19write__mysql__frame(0, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w));
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud27build__mysql__error_2einner(error_code, sqlstate, message, seq_id) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(16 + message.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, error_code & 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, error_code >> 8 & 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 35);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, sqlstate);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, message);
  return _M0FP317xiang_2dning_2dzi9moonshark5cloud19write__mysql__frame(seq_id, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w));
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud16mqtt__type__name(t) {
  switch (t) {
    case 1: {
      return "CONNECT";
    }
    case 2: {
      return "CONNACK";
    }
    case 3: {
      return "PUBLISH";
    }
    case 4: {
      return "PUBACK";
    }
    case 8: {
      return "SUBSCRIBE";
    }
    case 9: {
      return "SUBACK";
    }
    case 10: {
      return "UNSUBSCRIBE";
    }
    case 12: {
      return "PINGREQ";
    }
    case 13: {
      return "PINGRESP";
    }
    case 14: {
      return "DISCONNECT";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "TYPE(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, t);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud21mqtt__connack__reason(code) {
  switch (code) {
    case 0: {
      return "Connection Accepted";
    }
    case 1: {
      return "Unacceptable Protocol Version";
    }
    case 2: {
      return "Identifier Rejected";
    }
    case 3: {
      return "Server Unavailable";
    }
    case 4: {
      return "Bad Username or Password";
    }
    case 5: {
      return "Not Authorized";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "Code(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, code);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark5cloud10MqttPacket7summary(self) {
  const _bind = self.packet_type;
  switch (_bind) {
    case 1: {
      const cid = _M0MPC16option6Option10unwrap__orGsE(self.client_id, "-");
      const sec = self.has_cleartext_password ? " [CLEARTEXT PWD]" : "";
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "MQTT CONNECT client=";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, cid);
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, sec);
      return _string_builder.val;
    }
    case 2: {
      const r = _M0MPC16option6Option10unwrap__orGsE(self.connack_reason, "OK");
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$2 = "MQTT CONNACK (";
      _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, r);
      const _p$3 = ")";
      _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
      return _string_builder$2.val;
    }
    case 3: {
      const tp = _M0MPC16option6Option10unwrap__orGsE(self.topic, "-");
      const _bind$2 = self.payload_preview;
      if (_bind$2 === undefined) {
        const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$4 = "MQTT PUBLISH ";
        _string_builder$3.val = `${_string_builder$3.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, tp);
        const _p$5 = " (QoS ";
        _string_builder$3.val = `${_string_builder$3.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, self.qos);
        const _p$6 = ")";
        _string_builder$3.val = `${_string_builder$3.val}${_p$6}`;
        return _string_builder$3.val;
      } else {
        const _Some = _bind$2;
        const _p$4 = _Some;
        const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$5 = "MQTT PUBLISH ";
        _string_builder$3.val = `${_string_builder$3.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, tp);
        const _p$6 = " (QoS ";
        _string_builder$3.val = `${_string_builder$3.val}${_p$6}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, self.qos);
        const _p$7 = "): ";
        _string_builder$3.val = `${_string_builder$3.val}${_p$7}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, _p$4);
        return _string_builder$3.val;
      }
    }
    case 8: {
      const tp$2 = _M0MPC16option6Option10unwrap__orGsE(self.topic, "-");
      const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$4 = "MQTT SUBSCRIBE ";
      _string_builder$3.val = `${_string_builder$3.val}${_p$4}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, tp$2);
      return _string_builder$3.val;
    }
    default: {
      const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$5 = "MQTT ";
      _string_builder$4.val = `${_string_builder$4.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, self.packet_type_name);
      return _string_builder$4.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud20decode__mqtt__varint(data, start, end) {
  let mult = 1;
  let value = 0;
  let pos = start;
  let _tmp = 0;
  while (true) {
    const _i = _tmp;
    if (_i < 4) {
      if (pos >= end) {
        return undefined;
      }
      const _tmp$2 = pos;
      const b = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
      pos = pos + 1 | 0;
      value = value + (Math.imul(b & 127, mult) | 0) | 0;
      if ((b & 128) === 0) {
        return { _0: value, _1: pos };
      }
      mult = Math.imul(mult, 128) | 0;
      _tmp = _i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return undefined;
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud15read__mqtt__str(data, pos, end) {
  if ((pos + 2 | 0) > end) {
    return undefined;
  }
  const _tmp = (pos >>> 0 < data.length ? data[pos] : $oob()) << 8;
  const _tmp$2 = pos + 1 | 0;
  const slen = _tmp | (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob());
  if (((pos + 2 | 0) + slen | 0) > end) {
    return undefined;
  }
  const s = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, pos + 2 | 0, slen);
  return { _0: s, _1: (pos + 2 | 0) + slen | 0 };
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud17looks__like__mqtt(data, offset, len) {
  if (len < 2 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const ptype = (offset >>> 0 < data.length ? data[offset] : $oob()) >> 4 & 15;
  if (ptype < 1 || ptype > 14) {
    return false;
  }
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark5cloud20decode__mqtt__varint(data, offset + 1 | 0, offset + len | 0);
  if (_bind === undefined) {
    return false;
  } else {
    const _Some = _bind;
    const _x = _Some;
    const _rem_len = _x._0;
    const _body_start = _x._1;
    return (_body_start + _rem_len | 0) <= (offset + len | 0);
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud11parse__mqtt(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark5cloud17looks__like__mqtt(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload is not a valid MQTT control packet"));
  }
  const b0 = offset >>> 0 < data.length ? data[offset] : $oob();
  const packet_type = b0 >> 4 & 15;
  const qos = b0 >> 1 & 3;
  const retain = (b0 & 1) !== 0;
  const _p = _M0FP317xiang_2dning_2dzi9moonshark5cloud20decode__mqtt__varint(data, offset + 1 | 0, offset + len | 0);
  let _bind;
  if (_p === undefined) {
    _bind = $panic();
  } else {
    const _p$2 = _p;
    _bind = _p$2;
  }
  const _rem_len = _bind._0;
  const _body_start = _bind._1;
  const body_end = _body_start + _rem_len | 0;
  let client_id = undefined;
  let username = undefined;
  let has_cleartext_password = false;
  let topic = undefined;
  let payload_preview = undefined;
  let connack_code = undefined;
  let connack_reason = undefined;
  switch (packet_type) {
    case 1: {
      const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark5cloud15read__mqtt__str(data, _body_start, body_end);
      if (_bind$2 === undefined) {
      } else {
        const _Some = _bind$2;
        const _x = _Some;
        const _p1 = _x._1;
        if ((_p1 + 4 | 0) <= body_end) {
          const _tmp = _p1 + 1 | 0;
          const flags = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
          const has_user = (flags & 128) !== 0;
          const has_pass = (flags & 64) !== 0;
          let pos = _p1 + 4 | 0;
          const _bind$3 = _M0FP317xiang_2dning_2dzi9moonshark5cloud15read__mqtt__str(data, pos, body_end);
          if (_bind$3 === undefined) {
          } else {
            const _Some$2 = _bind$3;
            const _x$2 = _Some$2;
            const _cid = _x$2._0;
            const _p2 = _x$2._1;
            client_id = _cid;
            pos = _p2;
          }
          if (has_user) {
            const _bind$4 = _M0FP317xiang_2dning_2dzi9moonshark5cloud15read__mqtt__str(data, pos, body_end);
            if (_bind$4 === undefined) {
            } else {
              const _Some$2 = _bind$4;
              const _x$2 = _Some$2;
              const _u = _x$2._0;
              const _p3 = _x$2._1;
              username = _u;
              pos = _p3;
            }
          }
          if (has_pass) {
            has_cleartext_password = true;
          }
        }
      }
      break;
    }
    case 2: {
      if ((_body_start + 2 | 0) <= body_end) {
        const _tmp = _body_start + 1 | 0;
        const rc = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
        connack_code = rc;
        connack_reason = _M0FP317xiang_2dning_2dzi9moonshark5cloud21mqtt__connack__reason(rc);
      }
      break;
    }
    case 3: {
      const _bind$3 = _M0FP317xiang_2dning_2dzi9moonshark5cloud15read__mqtt__str(data, _body_start, body_end);
      if (_bind$3 === undefined) {
      } else {
        const _Some = _bind$3;
        const _x = _Some;
        const _tp = _x._0;
        const _p1 = _x._1;
        topic = _tp;
        const pstart = qos > 0 && (_p1 + 2 | 0) <= body_end ? _p1 + 2 | 0 : _p1;
        const plen = body_end - pstart | 0;
        if (plen > 0) {
          const take = plen > 64 ? 64 : plen;
          payload_preview = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, pstart, take);
        }
      }
      break;
    }
    case 8: {
      if ((_body_start + 2 | 0) < body_end) {
        const _bind$4 = _M0FP317xiang_2dning_2dzi9moonshark5cloud15read__mqtt__str(data, _body_start + 2 | 0, body_end);
        if (_bind$4 === undefined) {
        } else {
          const _Some = _bind$4;
          const _x = _Some;
          const _tp = _x._0;
          topic = _tp;
        }
      }
      break;
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud10MqttPacket(packet_type, _M0FP317xiang_2dning_2dzi9moonshark5cloud16mqtt__type__name(packet_type), qos, retain, client_id, username, has_cleartext_password, topic, payload_preview, connack_code, connack_reason, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud19write__mqtt__varint(w, len) {
  let x = len;
  while (true) {
    let byte = x % 128 | 0;
    x = x / 128 | 0;
    if (x > 0) {
      byte = byte | 128;
    }
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, byte);
    if (x === 0) {
      return;
    }
    continue;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud16write__mqtt__str(w, s) {
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, s.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, s);
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud28build__mqtt__connect_2einner(client_id, username, password) {
  const body = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(64);
  _M0FP317xiang_2dning_2dzi9moonshark5cloud16write__mqtt__str(body, "MQTT");
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 4);
  let flags = 2;
  if (username === undefined) {
  } else {
    flags = flags | 128;
  }
  if (password === undefined) {
  } else {
    flags = flags | 64;
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, flags);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, 60);
  _M0FP317xiang_2dning_2dzi9moonshark5cloud16write__mqtt__str(body, client_id);
  if (username === undefined) {
  } else {
    const _Some = username;
    const _u = _Some;
    _M0FP317xiang_2dning_2dzi9moonshark5cloud16write__mqtt__str(body, _u);
  }
  if (password === undefined) {
  } else {
    const _Some = password;
    const _p = _Some;
    _M0FP317xiang_2dning_2dzi9moonshark5cloud16write__mqtt__str(body, _p);
  }
  const bb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(body);
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(4 + bb.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, 16);
  _M0FP317xiang_2dning_2dzi9moonshark5cloud19write__mqtt__varint(out, bb.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(out, bb);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud20build__mqtt__connack(return_code) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(4);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 32);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 2);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, return_code);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud28build__mqtt__publish_2einner(topic, payload, qos) {
  const body = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner((topic.length + payload.length | 0) + 8 | 0);
  _M0FP317xiang_2dning_2dzi9moonshark5cloud16write__mqtt__str(body, topic);
  if (qos > 0) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, 1);
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(body, payload);
  const bb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(body);
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(4 + bb.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, 48 | (qos & 3) << 1);
  _M0FP317xiang_2dning_2dzi9moonshark5cloud19write__mqtt__varint(out, bb.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(out, bb);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0MP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessage7summary(self) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "gRPC/Protobuf (";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.message_length);
  const _p$2 = "B";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  const _p$3 = _string_builder.val;
  sb.val = `${sb.val}${_p$3}`;
  if (self.compressed) {
    const _p$4 = ", gzip";
    sb.val = `${sb.val}${_p$4}`;
  }
  const _p$4 = ")";
  sb.val = `${sb.val}${_p$4}`;
  if (self.fields.len > 0) {
    const _p$5 = " { ";
    sb.val = `${sb.val}${_p$5}`;
    const limit = self.fields.len > 4 ? 4 : self.fields.len;
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < limit) {
        if (i > 0) {
          const _p$6 = ", ";
          sb.val = `${sb.val}${_p$6}`;
        }
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$6 = "#";
        _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
        const _bind = self.fields;
        if (i < 0 || i >= _bind.len) {
          $panic();
        }
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _bind.buf[i].field_number);
        const _p$7 = "=";
        _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
        const _bind$2 = self.fields;
        if (i < 0 || i >= _bind$2.len) {
          $panic();
        }
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _bind$2.buf[i].value_summary);
        const _p$8 = _string_builder$2.val;
        sb.val = `${sb.val}${_p$8}`;
        _tmp = i + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    const _p$6 = " }";
    sb.val = `${sb.val}${_p$6}`;
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud16read__pb__varint(data, start, end) {
  let result = 0n;
  let shift = 0;
  let pos = start;
  while (true) {
    if (pos < end && shift < 64) {
      const _tmp = pos;
      const b = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
      pos = pos + 1 | 0;
      const _tmp$2 = result;
      const _p = b & 127;
      result = BigInt.asUintN(64, _tmp$2 | BigInt.asUintN(64, BigInt.asUintN(64, BigInt(_p)) << BigInt(shift & 63)));
      if ((b & 128) === 0) {
        return { _0: result, _1: pos };
      }
      shift = shift + 7 | 0;
      continue;
    } else {
      break;
    }
  }
  return undefined;
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud20is__printable__ascii(data, start, len) {
  if (len === 0) {
    return false;
  }
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < len) {
      const _tmp$2 = start + i | 0;
      const b = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
      if (b < 32 || b > 126) {
        return false;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return true;
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud26looks__like__grpc__payload(data, offset, len) {
  if (len < 6 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const comp = offset >>> 0 < data.length ? data[offset] : $oob();
  if (comp !== 0 && comp !== 1) {
    return false;
  }
  const _tmp = offset + 1 | 0;
  const _tmp$2 = (_tmp >>> 0 < data.length ? data[_tmp] : $oob()) << 24;
  const _tmp$3 = offset + 2 | 0;
  const _tmp$4 = _tmp$2 | (_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) << 16;
  const _tmp$5 = offset + 3 | 0;
  const _tmp$6 = _tmp$4 | (_tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob()) << 8;
  const _tmp$7 = offset + 4 | 0;
  const mlen = _tmp$6 | (_tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob());
  return mlen > 0 && (5 + mlen | 0) <= len;
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud20parse__grpc__message(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark5cloud26looks__like__grpc__payload(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload is not a valid gRPC length-prefixed message"));
  }
  const compressed = (offset >>> 0 < data.length ? data[offset] : $oob()) === 1;
  const _tmp = offset + 1 | 0;
  const _tmp$2 = (_tmp >>> 0 < data.length ? data[_tmp] : $oob()) << 24;
  const _tmp$3 = offset + 2 | 0;
  const _tmp$4 = _tmp$2 | (_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) << 16;
  const _tmp$5 = offset + 3 | 0;
  const _tmp$6 = _tmp$4 | (_tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob()) << 8;
  const _tmp$7 = offset + 4 | 0;
  const message_length = _tmp$6 | (_tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob());
  const fields = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark5cloud10ProtoFieldE([], 0);
  if (!compressed) {
    let pos = offset + 5 | 0;
    const end = (offset + 5 | 0) + message_length | 0;
    _L: while (true) {
      if (pos < end && fields.len < 32) {
        const _bind = _M0FP317xiang_2dning_2dzi9moonshark5cloud16read__pb__varint(data, pos, end);
        if (_bind === undefined) {
          break;
        } else {
          const _Some = _bind;
          const _x = _Some;
          const _tag = _x._0;
          const _p1 = _x._1;
          const field_number = Number(BigInt.asIntN(32, BigInt.asUintN(64, BigInt.asUintN(64, _tag) >> BigInt(3 & 63)))) | 0;
          const wire_type = Number(BigInt.asIntN(32, BigInt.asUintN(64, _tag & 7n))) | 0;
          if (field_number <= 0) {
            break;
          }
          pos = _p1;
          switch (wire_type) {
            case 0: {
              const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark5cloud16read__pb__varint(data, pos, end);
              if (_bind$2 === undefined) {
                break _L;
              } else {
                const _Some$2 = _bind$2;
                const _x$2 = _Some$2;
                const _v = _x$2._0;
                const _p2 = _x$2._1;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(fields, new _M0TP317xiang_2dning_2dzi9moonshark5cloud10ProtoField(field_number, wire_type, _M0MPC16uint646UInt6418to__string_2einner(_v, 10)));
                pos = _p2;
              }
              break;
            }
            case 1: {
              if ((pos + 8 | 0) <= end) {
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(fields, new _M0TP317xiang_2dning_2dzi9moonshark5cloud10ProtoField(field_number, wire_type, "fixed64"));
                pos = pos + 8 | 0;
              } else {
                break _L;
              }
              break;
            }
            case 2: {
              const _bind$3 = _M0FP317xiang_2dning_2dzi9moonshark5cloud16read__pb__varint(data, pos, end);
              if (_bind$3 === undefined) {
                break _L;
              } else {
                const _Some$2 = _bind$3;
                const _x$2 = _Some$2;
                const _blen64 = _x$2._0;
                const _p2 = _x$2._1;
                const blen = Number(BigInt.asIntN(32, _blen64)) | 0;
                if (blen < 0 || (_p2 + blen | 0) > end) {
                  break _L;
                }
                let summary;
                if (_M0FP317xiang_2dning_2dzi9moonshark5cloud20is__printable__ascii(data, _p2, blen)) {
                  const take = blen > 48 ? 48 : blen;
                  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                  const _p = "\"";
                  _string_builder.val = `${_string_builder.val}${_p}`;
                  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, _p2, take));
                  const _p$2 = "\"";
                  _string_builder.val = `${_string_builder.val}${_p$2}`;
                  summary = _string_builder.val;
                } else {
                  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                  const _p = "bytes(";
                  _string_builder.val = `${_string_builder.val}${_p}`;
                  _M0MPB13StringBuilder13write__objectGiE(_string_builder, blen);
                  const _p$2 = "B)";
                  _string_builder.val = `${_string_builder.val}${_p$2}`;
                  summary = _string_builder.val;
                }
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(fields, new _M0TP317xiang_2dning_2dzi9moonshark5cloud10ProtoField(field_number, wire_type, summary));
                pos = _p2 + blen | 0;
              }
              break;
            }
            case 5: {
              if ((pos + 4 | 0) <= end) {
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(fields, new _M0TP317xiang_2dning_2dzi9moonshark5cloud10ProtoField(field_number, wire_type, "fixed32"));
                pos = pos + 4 | 0;
              } else {
                break _L;
              }
              break;
            }
            default: {
              break _L;
            }
          }
        }
        continue;
      } else {
        break;
      }
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessage(compressed, message_length, fields, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud17write__pb__varint(w, v) {
  let x = v;
  while (true) {
    let b = Number(BigInt.asIntN(32, BigInt.asUintN(64, x & 127n))) | 0;
    x = BigInt.asUintN(64, BigInt.asUintN(64, x) >> BigInt(7 & 63));
    if (BigInt.asUintN(64, x) !== BigInt.asUintN(64, 0n)) {
      b = b | 128;
    }
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, b);
    if (BigInt.asUintN(64, x) === BigInt.asUintN(64, 0n)) {
      return;
    }
    continue;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark5cloud21build__grpc__protobuf(str_fields, int_fields) {
  const body = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(64);
  const _bind = str_fields.len;
  const _bind$2 = str_fields.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const pair = _bind$2[_];
      const _p = pair._0;
      const tag = BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asUintN(64, BigInt(_p)) << BigInt(3 & 63)) | 2n);
      _M0FP317xiang_2dning_2dzi9moonshark5cloud17write__pb__varint(body, tag);
      const _p$2 = pair._1.length;
      _M0FP317xiang_2dning_2dzi9moonshark5cloud17write__pb__varint(body, BigInt.asUintN(64, BigInt(_p$2)));
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(body, pair._1);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$3 = int_fields.len;
  const _bind$4 = int_fields.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$3) {
      const pair = _bind$4[_];
      const _p = pair._0;
      const tag = BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asUintN(64, BigInt(_p)) << BigInt(3 & 63)) | 0n);
      _M0FP317xiang_2dning_2dzi9moonshark5cloud17write__pb__varint(body, tag);
      _M0FP317xiang_2dning_2dzi9moonshark5cloud17write__pb__varint(body, pair._1);
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const bb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(body);
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(5 + bb.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, bb.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(out, bb);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0MP317xiang_2dning_2dzi9moonshark2db9SshBanner7summary(self) {
  const warn = self.is_legacy_v1 ? " [LEGACY SSHv1]" : "";
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "SSH-";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.protocol_version);
  const _p$2 = " (";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.software);
  const _p$3 = ")";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, warn);
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark2db16looks__like__ssh(data, offset, len) {
  if (len < 8 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  if ((offset >>> 0 < data.length ? data[offset] : $oob()) === 83) {
    let _tmp;
    const _tmp$2 = offset + 1 | 0;
    if ((_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) === 83) {
      let _tmp$3;
      const _tmp$4 = offset + 2 | 0;
      if ((_tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob()) === 72) {
        const _tmp$5 = offset + 3 | 0;
        _tmp$3 = (_tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob()) === 45;
      } else {
        _tmp$3 = false;
      }
      _tmp = _tmp$3;
    } else {
      _tmp = false;
    }
    return _tmp;
  } else {
    return false;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2db18parse__ssh__banner(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark2db16looks__like__ssh(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload does not start with RFC 4253 SSH- banner"));
  }
  const end = offset + len | 0;
  let line_end = offset;
  while (true) {
    let _tmp;
    if (line_end < end) {
      let _tmp$2;
      const _tmp$3 = line_end;
      if ((_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) !== 13) {
        const _tmp$4 = line_end;
        _tmp$2 = (_tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob()) !== 10;
      } else {
        _tmp$2 = false;
      }
      _tmp = _tmp$2;
    } else {
      _tmp = false;
    }
    if (_tmp) {
      line_end = line_end + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const raw_banner = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, offset, line_end - offset | 0);
  let dash2 = offset + 4 | 0;
  while (true) {
    let _tmp;
    if (dash2 < line_end) {
      const _tmp$2 = dash2;
      _tmp = (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) !== 45;
    } else {
      _tmp = false;
    }
    if (_tmp) {
      dash2 = dash2 + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const protocol_version = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, offset + 4 | 0, dash2 - (offset + 4 | 0) | 0);
  const software = (dash2 + 1 | 0) < line_end ? _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, dash2 + 1 | 0, line_end - (dash2 + 1 | 0) | 0) : "";
  const is_legacy_v1 = _M0MPC16string6String11has__prefix(protocol_version, _M0FP317xiang_2dning_2dzi9moonshark2db18parse__ssh__bannerN6recordS2675);
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db9SshBanner(raw_banner, protocol_version, software, is_legacy_v1, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark2db18build__ssh__banner(protocol_version, software) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(32);
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "SSH-";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, protocol_version);
  const _p$2 = "-";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, software);
  const _p$3 = "\r\n";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, _string_builder.val);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0MP317xiang_2dning_2dzi9moonshark2db12RedisMessage7summary(self) {
  if (self.is_error) {
    const msg = _M0MPC16option6Option10unwrap__orGsE(self.error_message, "ERR");
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Redis ERROR: ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, msg);
    return _string_builder.val;
  } else {
    if (self.is_command) {
      const cmd = _M0MPC16option6Option10unwrap__orGsE(self.command, "CMD");
      const _bind = self.key;
      if (_bind === undefined) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "Redis ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, cmd);
        const _p$2 = " (";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.args_count);
        const _p$3 = " args)";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        return _string_builder.val;
      } else {
        const _Some = _bind;
        const _k = _Some;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "Redis ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, cmd);
        const _p$2 = " ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _k);
        const _p$3 = " (";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.args_count);
        const _p$4 = " args)";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        return _string_builder.val;
      }
    } else {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "Redis ";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.resp_type);
      const _p$2 = ": ";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.summary_text);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2db10find__crlf(data, start, end) {
  let i = start;
  while (true) {
    if ((i + 1 | 0) < end) {
      let _tmp;
      const _tmp$2 = i;
      if ((_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) === 13) {
        const _tmp$3 = i + 1 | 0;
        _tmp = (_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) === 10;
      } else {
        _tmp = false;
      }
      if (_tmp) {
        return i;
      }
      i = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return undefined;
}
function _M0FP317xiang_2dning_2dzi9moonshark2db17parse__ascii__int(data, start, end) {
  if (start >= end) {
    return undefined;
  }
  let i = start;
  let neg = false;
  const _tmp = i;
  if ((_tmp >>> 0 < data.length ? data[_tmp] : $oob()) === 45) {
    neg = true;
    i = i + 1 | 0;
  }
  if (i >= end) {
    return undefined;
  }
  let val = 0;
  while (true) {
    if (i < end) {
      const _tmp$2 = i;
      const b = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
      if (b < 48 || b > 57) {
        return undefined;
      }
      val = (Math.imul(val, 10) | 0) + (b - 48 | 0) | 0;
      i = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return neg ? -val | 0 : val;
}
function _M0FP317xiang_2dning_2dzi9moonshark2db16to__upper__ascii(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char;
      if (code >= 97 && code <= 122) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, code - 32 | 0);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark2db18looks__like__redis(data, offset, len) {
  if (len < 4 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const end = offset + len | 0;
  const first = offset >>> 0 < data.length ? data[offset] : $oob();
  if (first !== 42 && (first !== 43 && (first !== 45 && (first !== 58 && first !== 36)))) {
    return false;
  }
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark2db10find__crlf(data, offset + 1 | 0, end);
  if (_bind === undefined) {
    return false;
  } else {
    const _Some = _bind;
    const _eol = _Some;
    if (first === 42 || (first === 58 || first === 36)) {
      const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark2db17parse__ascii__int(data, offset + 1 | 0, _eol);
      return !(_bind$2 === undefined);
    } else {
      return _eol > (offset + 1 | 0);
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2db12parse__redis(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark2db18looks__like__redis(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload is not a valid Redis RESP frame"));
  }
  const end = offset + len | 0;
  const first = offset >>> 0 < data.length ? data[offset] : $oob();
  const _p = _M0FP317xiang_2dning_2dzi9moonshark2db10find__crlf(data, offset + 1 | 0, end);
  let eol;
  if (_p === undefined) {
    eol = $panic();
  } else {
    const _p$2 = _p;
    eol = _p$2;
  }
  let _tmp;
  switch (first) {
    case 43: {
      const txt = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, offset + 1 | 0, (eol - offset | 0) - 1 | 0);
      _tmp = new _M0TP317xiang_2dning_2dzi9moonshark2db12RedisMessage(false, "SimpleString", undefined, undefined, 0, false, undefined, txt, offset, len);
      break;
    }
    case 45: {
      const msg = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, offset + 1 | 0, (eol - offset | 0) - 1 | 0);
      _tmp = new _M0TP317xiang_2dning_2dzi9moonshark2db12RedisMessage(false, "Error", undefined, undefined, 0, true, msg, msg, offset, len);
      break;
    }
    case 58: {
      const num_s = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, offset + 1 | 0, (eol - offset | 0) - 1 | 0);
      _tmp = new _M0TP317xiang_2dning_2dzi9moonshark2db12RedisMessage(false, "Integer", undefined, undefined, 0, false, undefined, num_s, offset, len);
      break;
    }
    case 36: {
      const blen = _M0MPC16option6Option10unwrap__orGiE(_M0FP317xiang_2dning_2dzi9moonshark2db17parse__ascii__int(data, offset + 1 | 0, eol), -1);
      let txt$2;
      if (blen < 0) {
        txt$2 = "(nil)";
      } else {
        const bstart = eol + 2 | 0;
        const avail = (bstart + blen | 0) <= end ? blen : end - bstart | 0;
        const preview_len = avail > 64 ? 64 : avail < 0 ? 0 : avail;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$2 = "\"";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, bstart, preview_len));
        const _p$3 = "\"";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        txt$2 = _string_builder.val;
      }
      _tmp = new _M0TP317xiang_2dning_2dzi9moonshark2db12RedisMessage(false, "BulkString", undefined, undefined, 0, false, undefined, txt$2, offset, len);
      break;
    }
    default: {
      const count = _M0MPC16option6Option10unwrap__orGiE(_M0FP317xiang_2dning_2dzi9moonshark2db17parse__ascii__int(data, offset + 1 | 0, eol), 0);
      const items = new _M0TPB5ArrayGsE([], 0);
      let pos = eol + 2 | 0;
      const limit = count > 16 ? 16 : count < 0 ? 0 : count;
      let _tmp$2 = 0;
      while (true) {
        const _i = _tmp$2;
        if (_i < limit) {
          if (pos >= end) {
            break;
          }
          const _tmp$3 = pos;
          if ((_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) === 36) {
            const _bind = _M0FP317xiang_2dning_2dzi9moonshark2db10find__crlf(data, pos + 1 | 0, end);
            if (_bind === undefined) {
              break;
            } else {
              const _Some = _bind;
              const _len_eol = _Some;
              const blen$2 = _M0MPC16option6Option10unwrap__orGiE(_M0FP317xiang_2dning_2dzi9moonshark2db17parse__ascii__int(data, pos + 1 | 0, _len_eol), -1);
              pos = _len_eol + 2 | 0;
              if (blen$2 < 0) {
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(items, "(nil)");
              } else {
                if ((pos + blen$2 | 0) <= end) {
                  const take = blen$2 > 64 ? 64 : blen$2;
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(items, _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, pos, take));
                  pos = (pos + blen$2 | 0) + 2 | 0;
                } else {
                  break;
                }
              }
            }
          } else {
            break;
          }
          _tmp$2 = _i + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (items.len > 0) {
        if (0 >= items.len) {
          $panic();
        }
        const cmd = _M0FP317xiang_2dning_2dzi9moonshark2db16to__upper__ascii(items.buf[0]);
        let key;
        if (items.len >= 2) {
          if (1 >= items.len) {
            $panic();
          }
          key = items.buf[1];
        } else {
          key = undefined;
        }
        const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        let _tmp$3 = 0;
        while (true) {
          const j = _tmp$3;
          if (j < items.len) {
            if (j > 0) {
              _M0IPB13StringBuilderPB6Logger11write__char(sb, 32);
            }
            if (j < 0 || j >= items.len) {
              $panic();
            }
            const _p$2 = items.buf[j];
            sb.val = `${sb.val}${_p$2}`;
            _tmp$3 = j + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        _tmp = new _M0TP317xiang_2dning_2dzi9moonshark2db12RedisMessage(true, "Array", cmd, key, count, false, undefined, sb.val, offset, len);
      } else {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$2 = "Array(";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, count);
        const _p$3 = ")";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _tmp = new _M0TP317xiang_2dning_2dzi9moonshark2db12RedisMessage(false, "Array", undefined, undefined, count, false, undefined, _string_builder.val, offset, len);
      }
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp);
}
function _M0FP317xiang_2dning_2dzi9moonshark2db21build__redis__command(args) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(64);
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "*";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, args.len);
  const _p$2 = "\r\n";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, _string_builder.val);
  const _bind = args.len;
  const _bind$2 = args.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const a = _bind$2[_];
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$3 = "$";
      _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, a.length);
      const _p$4 = "\r\n";
      _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, _string_builder$2.val);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, a);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, "\r\n");
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark2db19build__redis__reply(prefix, content) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(content.length + 16 | 0);
  if (prefix === 36) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "$";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, content.length);
    const _p$2 = "\r\n";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, _string_builder.val);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, content);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, "\r\n");
  } else {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, prefix);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, content);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, "\r\n");
  }
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0MP317xiang_2dning_2dzi9moonshark2db15PostgresMessage7summary(self) {
  if (self.is_error) {
    const sev = _M0MPC16option6Option10unwrap__orGsE(self.severity, "ERROR");
    const code = _M0MPC16option6Option10unwrap__orGsE(self.sqlstate, "?????");
    const msg = _M0MPC16option6Option10unwrap__orGsE(self.error_message, "database error");
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "PG ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, sev);
    const _p$2 = " [";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, code);
    const _p$3 = "]: ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, msg);
    return _string_builder.val;
  } else {
    const _bind = self.query;
    if (_bind === undefined) {
      const _bind$2 = self.tag;
      if (_bind$2 === undefined) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "PG ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.msg_type);
        return _string_builder.val;
      } else {
        const _Some = _bind$2;
        const _t = _Some;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "PG ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.msg_type);
        const _p$2 = ": ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _t);
        return _string_builder.val;
      }
    } else {
      const _Some = _bind;
      const _q = _Some;
      let preview;
      if (_q.length > 64) {
        const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        let n = 0;
        const _bind$2 = _q.length;
        let _tmp = 0;
        while (true) {
          const _string_index = _tmp;
          if (_string_index < _bind$2) {
            let _decoded_next_string_index;
            let _decoded_char;
            _L: {
              const _bind$3 = _q.charCodeAt(_string_index);
              if (_bind$3 >= 55296 && _bind$3 <= 56319 && (_string_index + 1 | 0) < _bind$2) {
                const _bind$4 = _q.charCodeAt(_string_index + 1 | 0);
                if (_bind$4 >= 56320 && _bind$4 <= 57343) {
                  const _tmp$2 = _string_index + 2 | 0;
                  const _p = (((Math.imul(_bind$3 - 55296 | 0, 1024) | 0) + _bind$4 | 0) - 56320 | 0) + 65536 | 0;
                  _decoded_next_string_index = _tmp$2;
                  _decoded_char = _p;
                  break _L;
                } else {
                  const _tmp$2 = _string_index + 1 | 0;
                  const _p = _bind$3;
                  _decoded_next_string_index = _tmp$2;
                  _decoded_char = _p;
                  break _L;
                }
              } else {
                const _tmp$2 = _string_index + 1 | 0;
                const _p = _bind$3;
                _decoded_next_string_index = _tmp$2;
                _decoded_char = _p;
                break _L;
              }
            }
            if (n >= 64) {
              break;
            }
            _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
            n = n + 1 | 0;
            _tmp = _decoded_next_string_index;
            continue;
          } else {
            break;
          }
        }
        const _p = "...";
        sb.val = `${sb.val}${_p}`;
        preview = sb.val;
      } else {
        preview = _q;
      }
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "PG Query: ";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, preview);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2db10read__cstr(data, start, end) {
  let p = start;
  while (true) {
    let _tmp;
    if (p < end) {
      const _tmp$2 = p;
      _tmp = (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) !== 0;
    } else {
      _tmp = false;
    }
    if (_tmp) {
      p = p + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const s = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, start, p - start | 0);
  const next = p < end ? p + 1 | 0 : end;
  return { _0: s, _1: next };
}
function _M0FP317xiang_2dning_2dzi9moonshark2db21looks__like__postgres(data, offset, len) {
  if (len < 5 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  if (len >= 8) {
    const _tmp = (offset >>> 0 < data.length ? data[offset] : $oob()) << 24;
    const _tmp$2 = offset + 1 | 0;
    const _tmp$3 = _tmp | (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) << 16;
    const _tmp$4 = offset + 2 | 0;
    const _tmp$5 = _tmp$3 | (_tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob()) << 8;
    const _tmp$6 = offset + 3 | 0;
    const slen = _tmp$5 | (_tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob());
    const _tmp$7 = offset + 4 | 0;
    const _p = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
    const _tmp$8 = _p << 24;
    const _tmp$9 = offset + 5 | 0;
    const _p$2 = _tmp$9 >>> 0 < data.length ? data[_tmp$9] : $oob();
    const _tmp$10 = _tmp$8 | _p$2 << 16;
    const _tmp$11 = offset + 6 | 0;
    const _p$3 = _tmp$11 >>> 0 < data.length ? data[_tmp$11] : $oob();
    const _tmp$12 = _tmp$10 | _p$3 << 8;
    const _tmp$13 = offset + 7 | 0;
    const _p$4 = _tmp$13 >>> 0 < data.length ? data[_tmp$13] : $oob();
    const ver = _tmp$12 | _p$4;
    if (slen === len && ver === 196608) {
      return true;
    }
  }
  const tag = offset >>> 0 < data.length ? data[offset] : $oob();
  const valid_tag = tag === 81 || (tag === 80 || (tag === 66 || (tag === 69 || (tag === 67 || (tag === 90 || (tag === 82 || (tag === 84 || (tag === 68 || tag === 88))))))));
  if (!valid_tag) {
    return false;
  }
  const _tmp = offset + 1 | 0;
  const _tmp$2 = (_tmp >>> 0 < data.length ? data[_tmp] : $oob()) << 24;
  const _tmp$3 = offset + 2 | 0;
  const _tmp$4 = _tmp$2 | (_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) << 16;
  const _tmp$5 = offset + 3 | 0;
  const _tmp$6 = _tmp$4 | (_tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob()) << 8;
  const _tmp$7 = offset + 4 | 0;
  const mlen = _tmp$6 | (_tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob());
  return mlen >= 4 && (1 + mlen | 0) <= len;
}
function _M0FP317xiang_2dning_2dzi9moonshark2db23parse__postgres_2einner(data, offset, len, is_server_port) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark2db21looks__like__postgres(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload is not a valid PostgreSQL v3 message"));
  }
  if (len >= 8) {
    const _tmp = (offset >>> 0 < data.length ? data[offset] : $oob()) << 24;
    const _tmp$2 = offset + 1 | 0;
    const _tmp$3 = _tmp | (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) << 16;
    const _tmp$4 = offset + 2 | 0;
    const _tmp$5 = _tmp$3 | (_tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob()) << 8;
    const _tmp$6 = offset + 3 | 0;
    const slen = _tmp$5 | (_tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob());
    const _tmp$7 = offset + 4 | 0;
    const _p = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
    const _tmp$8 = _p << 24;
    const _tmp$9 = offset + 5 | 0;
    const _p$2 = _tmp$9 >>> 0 < data.length ? data[_tmp$9] : $oob();
    const _tmp$10 = _tmp$8 | _p$2 << 16;
    const _tmp$11 = offset + 6 | 0;
    const _p$3 = _tmp$11 >>> 0 < data.length ? data[_tmp$11] : $oob();
    const _tmp$12 = _tmp$10 | _p$3 << 8;
    const _tmp$13 = offset + 7 | 0;
    const _p$4 = _tmp$13 >>> 0 < data.length ? data[_tmp$13] : $oob();
    const ver = _tmp$12 | _p$4;
    if (slen === len && ver === 196608) {
      let pos = offset + 8 | 0;
      const end = offset + len | 0;
      let user_tag = undefined;
      while (true) {
        let _tmp$14;
        if (pos < end) {
          const _tmp$15 = pos;
          _tmp$14 = (_tmp$15 >>> 0 < data.length ? data[_tmp$15] : $oob()) !== 0;
        } else {
          _tmp$14 = false;
        }
        if (_tmp$14) {
          const _bind = _M0FP317xiang_2dning_2dzi9moonshark2db10read__cstr(data, pos, end);
          const _k = _bind._0;
          const _p1 = _bind._1;
          const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark2db10read__cstr(data, _p1, end);
          const _v = _bind$2._0;
          const _p2 = _bind$2._1;
          if (_k === "user") {
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$5 = "user=";
            _string_builder.val = `${_string_builder.val}${_p$5}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, _v);
            user_tag = _string_builder.val;
          }
          pos = _p2;
          continue;
        } else {
          break;
        }
      }
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Frontend", "Startup", undefined, user_tag, false, undefined, undefined, undefined, offset, len));
    }
  }
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader8read__u8(r);
  let tag_b;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    tag_b = _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let mlen;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    mlen = _ok._0;
  } else {
    return _bind$3;
  }
  const body_start = r.pos;
  const body_len = mlen - 4 | 0;
  const body_end = (body_start + body_len | 0) <= (offset + len | 0) ? body_start + body_len | 0 : offset + len | 0;
  switch (tag_b) {
    case 81: {
      const _bind$4 = _M0FP317xiang_2dning_2dzi9moonshark2db10read__cstr(data, body_start, body_end);
      const _sql = _bind$4._0;
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Frontend", "Query", _sql, undefined, false, undefined, undefined, undefined, offset, len));
    }
    case 67: {
      const _bind$5 = _M0FP317xiang_2dning_2dzi9moonshark2db10read__cstr(data, body_start, body_end);
      const _cmd_tag = _bind$5._0;
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Backend", "CommandComplete", undefined, _cmd_tag, false, undefined, undefined, undefined, offset, len));
    }
    case 69: {
      if (is_server_port || body_start < body_end && ((body_start >>> 0 < data.length ? data[body_start] : $oob()) === 83 || ((body_start >>> 0 < data.length ? data[body_start] : $oob()) === 86 || ((body_start >>> 0 < data.length ? data[body_start] : $oob()) === 67 || (body_start >>> 0 < data.length ? data[body_start] : $oob()) === 77)))) {
        let pos = body_start;
        let severity = undefined;
        let sqlstate = undefined;
        let error_message = undefined;
        while (true) {
          let _tmp;
          if (pos < body_end) {
            const _tmp$2 = pos;
            _tmp = (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) !== 0;
          } else {
            _tmp = false;
          }
          if (_tmp) {
            const _tmp$2 = pos;
            const code = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
            const _bind$6 = _M0FP317xiang_2dning_2dzi9moonshark2db10read__cstr(data, pos + 1 | 0, body_end);
            const _val = _bind$6._0;
            const _next_pos = _bind$6._1;
            _L: {
              _L$2: {
                switch (code) {
                  case 83: {
                    break _L$2;
                  }
                  case 86: {
                    break _L$2;
                  }
                  case 67: {
                    sqlstate = _val;
                    break;
                  }
                  case 77: {
                    error_message = _val;
                    break;
                  }
                }
                break _L;
              }
              const _bind$7 = severity;
              if (_bind$7 === undefined) {
                severity = _val;
              }
            }
            pos = _next_pos;
            continue;
          } else {
            break;
          }
        }
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Backend", "ErrorResponse", undefined, undefined, true, severity, sqlstate, error_message, offset, len));
      } else {
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Frontend", "Execute", undefined, undefined, false, undefined, undefined, undefined, offset, len));
      }
    }
    case 80: {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Frontend", "Parse", undefined, undefined, false, undefined, undefined, undefined, offset, len));
    }
    case 66: {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Frontend", "Bind", undefined, undefined, false, undefined, undefined, undefined, offset, len));
    }
    case 90: {
      let status;
      if (body_start < body_end) {
        const _bind$6 = body_start >>> 0 < data.length ? data[body_start] : $oob();
        switch (_bind$6) {
          case 73: {
            status = "Idle";
            break;
          }
          case 84: {
            status = "InTransaction";
            break;
          }
          case 69: {
            status = "FailedTransaction";
            break;
          }
          default: {
            status = "Ready";
          }
        }
      } else {
        status = "Ready";
      }
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Backend", "ReadyForQuery", undefined, status, false, undefined, undefined, undefined, offset, len));
    }
    case 82: {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Backend", "Authentication", undefined, undefined, false, undefined, undefined, undefined, offset, len));
    }
    case 84: {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Backend", "RowDescription", undefined, undefined, false, undefined, undefined, undefined, offset, len));
    }
    case 68: {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Backend", "DataRow", undefined, undefined, false, undefined, undefined, undefined, offset, len));
    }
    default: {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2db15PostgresMessage("Frontend", "Terminate", undefined, undefined, false, undefined, undefined, undefined, offset, len));
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2db16build__pg__query(sql) {
  const mlen = (4 + sql.length | 0) + 1 | 0;
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(6 + sql.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 81);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, mlen);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, sql);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 0);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark2db28build__pg__command__complete(tag) {
  const mlen = (4 + tag.length | 0) + 1 | 0;
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(6 + tag.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 67);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, mlen);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, tag);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 0);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark2db16build__pg__error(severity, sqlstate, message) {
  const body = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(((16 + severity.length | 0) + sqlstate.length | 0) + message.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 83);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(body, severity);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 67);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(body, sqlstate);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 77);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(body, message);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  const bb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(body);
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(5 + bb.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 69);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, 4 + bb.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, bb);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark4dhcp25dhcp__message__type__name(code) {
  switch (code) {
    case 1: {
      return "DISCOVER";
    }
    case 2: {
      return "OFFER";
    }
    case 3: {
      return "REQUEST";
    }
    case 4: {
      return "DECLINE";
    }
    case 5: {
      return "ACK";
    }
    case 6: {
      return "NAK";
    }
    case 7: {
      return "RELEASE";
    }
    case 8: {
      return "INFORM";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "TYPE(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, code);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacket7summary(self) {
  const _bind = self.hostname;
  let host_part;
  if (_bind === undefined) {
    host_part = "";
  } else {
    const _Some = _bind;
    const _h = _Some;
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = " host=";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _h);
    host_part = _string_builder.val;
  }
  let ip_part;
  const _p = self.yiaddr;
  const _p$2 = "0.0.0.0";
  if (!(_p === _p$2)) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p$3 = " yiaddr=";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.yiaddr);
    ip_part = _string_builder.val;
  } else {
    const _bind$2 = self.requested_ip;
    if (_bind$2 === undefined) {
      ip_part = "";
    } else {
      const _Some = _bind$2;
      const _rip = _Some;
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$3 = " req=";
      _string_builder.val = `${_string_builder.val}${_p$3}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _rip);
      ip_part = _string_builder.val;
    }
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$3 = "DHCP ";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.message_type_name);
  const _p$4 = " xid=0x";
  _string_builder.val = `${_string_builder.val}${_p$4}`;
  const _p$5 = self.xid >>> 24 & 255;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$5 & 255));
  const _p$6 = self.xid >>> 16 & 255;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$6 & 255));
  const _p$7 = self.xid >>> 8 & 255;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$7 & 255));
  const _p$8 = self.xid & 255;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$8 & 255));
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, ip_part);
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, host_part);
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark4dhcp17looks__like__dhcp(data, offset, len) {
  if (len < 240 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const _tmp = offset + 236 | 0;
  if ((_tmp >>> 0 < data.length ? data[_tmp] : $oob()) === 99) {
    let _tmp$2;
    const _tmp$3 = offset + 237 | 0;
    if ((_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) === 130) {
      let _tmp$4;
      const _tmp$5 = offset + 238 | 0;
      if ((_tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob()) === 83) {
        const _tmp$6 = offset + 239 | 0;
        _tmp$4 = (_tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob()) === 99;
      } else {
        _tmp$4 = false;
      }
      _tmp$2 = _tmp$4;
    } else {
      _tmp$2 = false;
    }
    return _tmp$2;
  } else {
    return false;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4dhcp13read__ip4__at(data, pos) {
  const _p = pos >>> 0 < data.length ? data[pos] : $oob();
  const _tmp = _p << 24;
  const _tmp$2 = pos + 1 | 0;
  const _p$2 = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
  const _tmp$3 = _tmp | _p$2 << 16;
  const _tmp$4 = pos + 2 | 0;
  const _p$3 = _tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob();
  const _tmp$5 = _tmp$3 | _p$3 << 8;
  const _tmp$6 = pos + 3 | 0;
  const _p$4 = _tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob();
  const v = _tmp$5 | _p$4;
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(v);
}
function _M0FP317xiang_2dning_2dzi9moonshark4dhcp11parse__dhcp(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark4dhcp17looks__like__dhcp(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "missing RFC 2131 DHCP magic cookie (0x63825363)"));
  }
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let op;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    op = _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let htype;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    htype = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let hlen;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    hlen = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let hops;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    hops = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let xid;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    xid = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 4);
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    _ok._0;
  } else {
    return _bind$7;
  }
  const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let _tmp;
  if (_bind$8.$tag === 1) {
    const _ok = _bind$8;
    _tmp = _ok._0;
  } else {
    return _bind$8;
  }
  const ciaddr = _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(_tmp);
  const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let _tmp$2;
  if (_bind$9.$tag === 1) {
    const _ok = _bind$9;
    _tmp$2 = _ok._0;
  } else {
    return _bind$9;
  }
  const yiaddr = _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(_tmp$2);
  const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let _tmp$3;
  if (_bind$10.$tag === 1) {
    const _ok = _bind$10;
    _tmp$3 = _ok._0;
  } else {
    return _bind$10;
  }
  const siaddr = _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(_tmp$3);
  const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let _tmp$4;
  if (_bind$11.$tag === 1) {
    const _ok = _bind$11;
    _tmp$4 = _ok._0;
  } else {
    return _bind$11;
  }
  const giaddr = _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(_tmp$4);
  const chaddr_off = r.pos;
  const chaddr = _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, chaddr_off);
  const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 212);
  if (_bind$12.$tag === 1) {
    const _ok = _bind$12;
    _ok._0;
  } else {
    return _bind$12;
  }
  let message_type = undefined;
  let hostname = undefined;
  let requested_ip = undefined;
  let server_id = undefined;
  let subnet_mask = undefined;
  let router = undefined;
  const dns_servers = new _M0TPB5ArrayGsE([], 0);
  let lease_time_sec = undefined;
  while (true) {
    if ((r.end - r.pos | 0) >= 1) {
      const _bind$13 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
      let code;
      if (_bind$13.$tag === 1) {
        const _ok = _bind$13;
        code = _ok._0;
      } else {
        return _bind$13;
      }
      if (code === 255) {
        break;
      } else {
        if (code === 0) {
          continue;
        }
      }
      if ((r.end - r.pos | 0) < 1) {
        break;
      }
      const _bind$14 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
      let olen;
      if (_bind$14.$tag === 1) {
        const _ok = _bind$14;
        olen = _ok._0;
      } else {
        return _bind$14;
      }
      if ((r.end - r.pos | 0) < olen) {
        break;
      }
      const val_off = r.pos;
      switch (code) {
        case 53: {
          if (olen >= 1) {
            message_type = val_off >>> 0 < data.length ? data[val_off] : $oob();
          }
          break;
        }
        case 12: {
          hostname = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, val_off, olen);
          break;
        }
        case 50: {
          if (olen === 4) {
            requested_ip = _M0FP317xiang_2dning_2dzi9moonshark4dhcp13read__ip4__at(data, val_off);
          }
          break;
        }
        case 54: {
          if (olen === 4) {
            server_id = _M0FP317xiang_2dning_2dzi9moonshark4dhcp13read__ip4__at(data, val_off);
          }
          break;
        }
        case 1: {
          if (olen === 4) {
            subnet_mask = _M0FP317xiang_2dning_2dzi9moonshark4dhcp13read__ip4__at(data, val_off);
          }
          break;
        }
        case 3: {
          if (olen >= 4) {
            router = _M0FP317xiang_2dning_2dzi9moonshark4dhcp13read__ip4__at(data, val_off);
          }
          break;
        }
        case 6: {
          let p = 0;
          while (true) {
            if ((p + 4 | 0) <= olen) {
              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dns_servers, _M0FP317xiang_2dning_2dzi9moonshark4dhcp13read__ip4__at(data, val_off + p | 0));
              p = p + 4 | 0;
              continue;
            } else {
              break;
            }
          }
          break;
        }
        case 51: {
          if (olen === 4) {
            const _p = val_off >>> 0 < data.length ? data[val_off] : $oob();
            const _tmp$5 = _p << 24;
            const _tmp$6 = val_off + 1 | 0;
            const _p$2 = _tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob();
            const _tmp$7 = _tmp$5 | _p$2 << 16;
            const _tmp$8 = val_off + 2 | 0;
            const _p$3 = _tmp$8 >>> 0 < data.length ? data[_tmp$8] : $oob();
            const _tmp$9 = _tmp$7 | _p$3 << 8;
            const _tmp$10 = val_off + 3 | 0;
            const _p$4 = _tmp$10 >>> 0 < data.length ? data[_tmp$10] : $oob();
            const lt = _tmp$9 | _p$4;
            lease_time_sec = lt;
          }
          break;
        }
      }
      const _bind$15 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, olen);
      if (_bind$15.$tag === 1) {
        const _ok = _bind$15;
        _ok._0;
      } else {
        return _bind$15;
      }
      continue;
    } else {
      break;
    }
  }
  const _bind$13 = message_type;
  let message_type_name;
  if (_bind$13 === undefined) {
    message_type_name = op === 1 ? "BOOTREQUEST" : "BOOTREPLY";
  } else {
    const _Some = _bind$13;
    const _c = _Some;
    message_type_name = _M0FP317xiang_2dning_2dzi9moonshark4dhcp25dhcp__message__type__name(_c);
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacket(op, htype, hlen, hops, xid, ciaddr, yiaddr, siaddr, giaddr, chaddr, message_type, message_type_name, hostname, requested_ip, server_id, subnet_mask, router, dns_servers, lease_time_sec, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark4dhcp27build__dhcp__packet_2einner(op, xid, chaddr, msg_type, yiaddr, requested_ip, server_id, hostname, lease_time_sec) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(300);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, op);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, xid);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(w, 4);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, yiaddr);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, chaddr);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(w, 16 - chaddr.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(w, 192);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, 1669485411);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 53);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, msg_type);
  if (requested_ip === undefined) {
  } else {
    const _Some = requested_ip;
    const _ip = _Some;
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 50);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 4);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, _ip);
  }
  if (server_id === undefined) {
  } else {
    const _Some = server_id;
    const _sid = _Some;
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 54);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 4);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, _sid);
  }
  if (hostname === undefined) {
  } else {
    const _Some = hostname;
    const _h = _Some;
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 12);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, _h.length);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, _h);
  }
  if (lease_time_sec === undefined) {
  } else {
    const _Some = lease_time_sec;
    const _lt = _Some;
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 51);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 4);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, _lt);
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 255);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark4dhcp19build__dhcp__packet(op, xid, chaddr, msg_type, yiaddr$46$opt, requested_ip$46$opt, server_id$46$opt, hostname$46$opt, lease_time_sec$46$opt) {
  let yiaddr;
  if (yiaddr$46$opt === undefined) {
    yiaddr = 0;
  } else {
    const _Some = yiaddr$46$opt;
    yiaddr = _Some;
  }
  let requested_ip;
  if (requested_ip$46$opt.$tag === 1) {
    const _Some = requested_ip$46$opt;
    requested_ip = _Some._0;
  } else {
    requested_ip = undefined;
  }
  let server_id;
  if (server_id$46$opt.$tag === 1) {
    const _Some = server_id$46$opt;
    server_id = _Some._0;
  } else {
    server_id = undefined;
  }
  let hostname;
  if (hostname$46$opt.$tag === 1) {
    const _Some = hostname$46$opt;
    hostname = _Some._0;
  } else {
    hostname = undefined;
  }
  let lease_time_sec;
  if (lease_time_sec$46$opt.$tag === 1) {
    const _Some = lease_time_sec$46$opt;
    lease_time_sec = _Some._0;
  } else {
    lease_time_sec = undefined;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark4dhcp27build__dhcp__packet_2einner(op, xid, chaddr, msg_type, yiaddr, requested_ip, server_id, hostname, lease_time_sec);
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns11rtype__name(t) {
  switch (t) {
    case 1: {
      return "A";
    }
    case 2: {
      return "NS";
    }
    case 5: {
      return "CNAME";
    }
    case 6: {
      return "SOA";
    }
    case 12: {
      return "PTR";
    }
    case 15: {
      return "MX";
    }
    case 16: {
      return "TXT";
    }
    case 28: {
      return "AAAA";
    }
    case 33: {
      return "SRV";
    }
    case 41: {
      return "OPT";
    }
    case 65: {
      return "HTTPS";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "TYPE";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, t);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns11rcode__name(code) {
  switch (code) {
    case 0: {
      return "NOERROR";
    }
    case 1: {
      return "FORMERR";
    }
    case 2: {
      return "SERVFAIL";
    }
    case 3: {
      return "NXDOMAIN";
    }
    case 4: {
      return "NOTIMP";
    }
    case 5: {
      return "REFUSED";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "RCODE(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, code);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark3dns10DnsMessage7summary(self) {
  const kind = self.is_response ? "Response" : "Query";
  let qdesc;
  if (self.questions.len > 0) {
    const _bind = self.questions;
    if (0 >= _bind.len) {
      $panic();
    }
    const q = _bind.buf[0];
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark3dns11rtype__name(q.qtype));
    const _p = " ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, q.name);
    qdesc = _string_builder.val;
  } else {
    qdesc = "(no question)";
  }
  if (self.is_response) {
    const rc = _M0FP317xiang_2dning_2dzi9moonshark3dns11rcode__name(self.rcode);
    if (self.answers.len > 0) {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "Standard ";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, kind);
      const _p$2 = " 0x";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      const _p$3 = self.tx_id >>> 8 & 255;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$3 & 255));
      const _p$4 = self.tx_id & 255;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$4 & 255));
      const _p$5 = " ";
      _string_builder.val = `${_string_builder.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, rc);
      const _p$6 = " ";
      _string_builder.val = `${_string_builder.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, qdesc);
      const _p$7 = " -> ";
      _string_builder.val = `${_string_builder.val}${_p$7}`;
      const _bind = self.answers;
      if (0 >= _bind.len) {
        $panic();
      }
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _bind.buf[0].rdata_summary);
      return _string_builder.val;
    } else {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "Standard ";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, kind);
      const _p$2 = " 0x";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      const _p$3 = self.tx_id >>> 8 & 255;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$3 & 255));
      const _p$4 = self.tx_id & 255;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$4 & 255));
      const _p$5 = " ";
      _string_builder.val = `${_string_builder.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, rc);
      const _p$6 = " ";
      _string_builder.val = `${_string_builder.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, qdesc);
      return _string_builder.val;
    }
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Standard ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, kind);
    const _p$2 = " 0x";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    const _p$3 = self.tx_id >>> 8 & 255;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$3 & 255));
    const _p$4 = self.tx_id & 255;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_p$4 & 255));
    const _p$5 = " ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, qdesc);
    return _string_builder.val;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns15read__dns__name(data, dns_base, dns_end, start_pos) {
  const labels = new _M0TPB5ArrayGsE([], 0);
  let pos = start_pos;
  let jumped = false;
  let return_pos = start_pos;
  let jumps = 0;
  while (true) {
    if (pos < dns_base || pos >= dns_end) {
      return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(pos, 1, dns_end - pos | 0));
    }
    const _tmp = pos;
    const len_byte = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
    if (len_byte === 0) {
      if (!jumped) {
        return_pos = pos + 1 | 0;
      }
      break;
    }
    if ((len_byte & 192) === 192) {
      if ((pos + 1 | 0) >= dns_end) {
        return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(pos, 2, dns_end - pos | 0));
      }
      const _tmp$2 = (len_byte & 63) << 8;
      const _tmp$3 = pos + 1 | 0;
      const ptr = _tmp$2 | (_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob());
      if (!jumped) {
        return_pos = pos + 2 | 0;
        jumped = true;
      }
      jumps = jumps + 1 | 0;
      if (jumps > 32) {
        return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eLimitExceeded("DNS compression pointer loop detected"));
      }
      const target = dns_base + ptr | 0;
      if (target < dns_base || target >= dns_end) {
        const _tmp$4 = pos;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "DNS compression pointer out of bounds: ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, ptr);
        return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(_tmp$4, _string_builder.val));
      }
      pos = target;
    } else {
      if ((len_byte & 192) !== 0) {
        const _tmp$2 = pos;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "invalid DNS label prefix bits: ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, len_byte);
        return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(_tmp$2, _string_builder.val));
      } else {
        const label_start = pos + 1 | 0;
        const label_end = label_start + len_byte | 0;
        if (label_end > dns_end) {
          return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(label_start, len_byte, dns_end - label_start | 0));
        }
        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(labels, _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, label_start, len_byte));
        pos = label_end;
        if (labels.len > 128) {
          return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eLimitExceeded("DNS name exceeds maximum label count"));
        }
      }
    }
    continue;
  }
  if (labels.len === 0) {
    return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok({ _0: ".", _1: return_pos });
  }
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < labels.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 46);
      }
      if (i < 0 || i >= labels.len) {
        $panic();
      }
      const _p = labels.buf[i];
      sb.val = `${sb.val}${_p}`;
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return new _M0DTPC16result6ResultGUsiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok({ _0: sb.val, _1: return_pos });
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns12parse__rdata(data, dns_base, dns_end, rdata_off, rdlen, rtype) {
  if ((rdata_off + rdlen | 0) > dns_end) {
    return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(rdata_off, rdlen, dns_end - rdata_off | 0));
  }
  _L: {
    switch (rtype) {
      case 1: {
        if (rdlen === 4) {
          const _p = rdata_off >>> 0 < data.length ? data[rdata_off] : $oob();
          const _tmp = _p << 24;
          const _tmp$2 = rdata_off + 1 | 0;
          const _p$2 = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
          const _tmp$3 = _tmp | _p$2 << 16;
          const _tmp$4 = rdata_off + 2 | 0;
          const _p$3 = _tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob();
          const _tmp$5 = _tmp$3 | _p$3 << 8;
          const _tmp$6 = rdata_off + 3 | 0;
          const _p$4 = _tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob();
          const ip = _tmp$5 | _p$4;
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(ip));
        } else {
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "invalid-A(";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, rdlen);
          const _p$2 = "B)";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_string_builder.val);
        }
      }
      case 28: {
        if (rdlen === 16) {
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv6(data, rdata_off));
        } else {
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "invalid-AAAA(";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, rdlen);
          const _p$2 = "B)";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_string_builder.val);
        }
      }
      case 2: {
        break _L;
      }
      case 5: {
        break _L;
      }
      case 12: {
        break _L;
      }
      case 15: {
        if (rdlen >= 3) {
          const _p = rdata_off >>> 0 < data.length ? data[rdata_off] : $oob();
          const _tmp = _p << 8;
          const _tmp$2 = rdata_off + 1 | 0;
          const _p$2 = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
          const pref = _tmp | _p$2;
          const _bind = _M0FP317xiang_2dning_2dzi9moonshark3dns15read__dns__name(data, dns_base, dns_end, rdata_off + 2 | 0);
          let _bind$2;
          if (_bind.$tag === 1) {
            const _ok = _bind;
            _bind$2 = _ok._0;
          } else {
            return _bind;
          }
          const _exch = _bind$2._0;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "pref=";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder, pref);
          const _p$4 = " ";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _exch);
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_string_builder.val);
        } else {
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok("invalid-MX");
        }
      }
      case 16: {
        const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        let p = rdata_off;
        const end = rdata_off + rdlen | 0;
        while (true) {
          if (p < end) {
            const _tmp = p;
            const slen = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
            p = p + 1 | 0;
            const take = (p + slen | 0) <= end ? slen : end - p | 0;
            const _p = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, p, take);
            sb.val = `${sb.val}${_p}`;
            p = p + take | 0;
            continue;
          } else {
            break;
          }
        }
        return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(sb.val);
      }
      case 33: {
        if (rdlen >= 7) {
          const _p = rdata_off >>> 0 < data.length ? data[rdata_off] : $oob();
          const _tmp = _p << 8;
          const _tmp$2 = rdata_off + 1 | 0;
          const _p$2 = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
          const prio = _tmp | _p$2;
          const _tmp$3 = rdata_off + 2 | 0;
          const _p$3 = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
          const _tmp$4 = _p$3 << 8;
          const _tmp$5 = rdata_off + 3 | 0;
          const _p$4 = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
          const weight = _tmp$4 | _p$4;
          const _tmp$6 = rdata_off + 4 | 0;
          const _p$5 = _tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob();
          const _tmp$7 = _p$5 << 8;
          const _tmp$8 = rdata_off + 5 | 0;
          const _p$6 = _tmp$8 >>> 0 < data.length ? data[_tmp$8] : $oob();
          const port = _tmp$7 | _p$6;
          const _bind = _M0FP317xiang_2dning_2dzi9moonshark3dns15read__dns__name(data, dns_base, dns_end, rdata_off + 6 | 0);
          let _bind$2;
          if (_bind.$tag === 1) {
            const _ok = _bind;
            _bind$2 = _ok._0;
          } else {
            return _bind;
          }
          const _target = _bind$2._0;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGjE(_string_builder, prio);
          const _p$7 = " ";
          _string_builder.val = `${_string_builder.val}${_p$7}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder, weight);
          const _p$8 = " ";
          _string_builder.val = `${_string_builder.val}${_p$8}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder, port);
          const _p$9 = " ";
          _string_builder.val = `${_string_builder.val}${_p$9}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _target);
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_string_builder.val);
        } else {
          return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok("invalid-SRV");
        }
      }
      default: {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "(";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, rdlen);
        const _p$2 = " bytes)";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_string_builder.val);
      }
    }
  }
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark3dns15read__dns__name(data, dns_base, dns_end, rdata_off);
  let _bind$2;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    _bind$2 = _ok._0;
  } else {
    return _bind;
  }
  const _target = _bind$2._0;
  return new _M0DTPC16result6ResultGsRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_target);
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns18parse__rr__section(data, dns_base, dns_end, start_pos, count) {
  const out = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordE([], 0);
  let pos = start_pos;
  let _tmp = 0;
  while (true) {
    const _i = _tmp;
    if (_i < count) {
      if (pos >= dns_end) {
        break;
      }
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark3dns15read__dns__name(data, dns_base, dns_end, pos);
      let _bind$2;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        _bind$2 = _ok._0;
      } else {
        return _bind;
      }
      const _name = _bind$2._0;
      const _after_name = _bind$2._1;
      if ((_after_name + 10 | 0) > dns_end) {
        return new _M0DTPC16result6ResultGURPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordEiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(_after_name, 10, dns_end - _after_name | 0));
      }
      const _p = _after_name >>> 0 < data.length ? data[_after_name] : $oob();
      const _tmp$2 = _p << 8;
      const _tmp$3 = _after_name + 1 | 0;
      const _p$2 = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
      const rtype = _tmp$2 | _p$2;
      const _tmp$4 = _after_name + 2 | 0;
      const _p$3 = _tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob();
      const _tmp$5 = _p$3 << 8;
      const _tmp$6 = _after_name + 3 | 0;
      const _p$4 = _tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob();
      const rclass = _tmp$5 | _p$4;
      const _tmp$7 = _after_name + 4 | 0;
      const _p$5 = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
      const _tmp$8 = _p$5 << 24;
      const _tmp$9 = _after_name + 5 | 0;
      const _p$6 = _tmp$9 >>> 0 < data.length ? data[_tmp$9] : $oob();
      const _tmp$10 = _tmp$8 | _p$6 << 16;
      const _tmp$11 = _after_name + 6 | 0;
      const _p$7 = _tmp$11 >>> 0 < data.length ? data[_tmp$11] : $oob();
      const _tmp$12 = _tmp$10 | _p$7 << 8;
      const _tmp$13 = _after_name + 7 | 0;
      const _p$8 = _tmp$13 >>> 0 < data.length ? data[_tmp$13] : $oob();
      const ttl = _tmp$12 | _p$8;
      const _tmp$14 = _after_name + 8 | 0;
      const _p$9 = _tmp$14 >>> 0 < data.length ? data[_tmp$14] : $oob();
      const _tmp$15 = _p$9 << 8;
      const _tmp$16 = _after_name + 9 | 0;
      const _p$10 = _tmp$16 >>> 0 < data.length ? data[_tmp$16] : $oob();
      const rdlen = _tmp$15 | _p$10;
      const rdata_off = _after_name + 10 | 0;
      const _bind$3 = _M0FP317xiang_2dning_2dzi9moonshark3dns12parse__rdata(data, dns_base, dns_end, rdata_off, rdlen, rtype);
      let rdata_summary;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        rdata_summary = _ok._0;
      } else {
        return _bind$3;
      }
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(out, new _M0TP317xiang_2dning_2dzi9moonshark3dns9DnsRecord(_name, rtype, rclass, ttl, rdata_summary));
      pos = rdata_off + rdlen | 0;
      _tmp = _i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return new _M0DTPC16result6ResultGURPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns9DnsRecordEiERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok({ _0: out, _1: pos });
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns10parse__dns(data, offset, len) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 12);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let tx_id;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    tx_id = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let flags;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    flags = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let qdcount;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    qdcount = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let ancount;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    ancount = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let nscount;
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    nscount = _ok._0;
  } else {
    return _bind$7;
  }
  const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let arcount;
  if (_bind$8.$tag === 1) {
    const _ok = _bind$8;
    arcount = _ok._0;
  } else {
    return _bind$8;
  }
  const dns_end = offset + len | 0;
  let pos = offset + 12 | 0;
  const questions = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark3dns11DnsQuestionE([], 0);
  let _tmp = 0;
  while (true) {
    const _i = _tmp;
    if (_i < qdcount) {
      const _bind$9 = _M0FP317xiang_2dning_2dzi9moonshark3dns15read__dns__name(data, offset, dns_end, pos);
      let _bind$10;
      if (_bind$9.$tag === 1) {
        const _ok = _bind$9;
        _bind$10 = _ok._0;
      } else {
        return _bind$9;
      }
      const _name = _bind$10._0;
      const _after_name = _bind$10._1;
      if ((_after_name + 4 | 0) > dns_end) {
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(_after_name, 4, dns_end - _after_name | 0));
      }
      const _p = _after_name >>> 0 < data.length ? data[_after_name] : $oob();
      const _tmp$2 = _p << 8;
      const _tmp$3 = _after_name + 1 | 0;
      const _p$2 = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
      const qtype = _tmp$2 | _p$2;
      const _tmp$4 = _after_name + 2 | 0;
      const _p$3 = _tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob();
      const _tmp$5 = _p$3 << 8;
      const _tmp$6 = _after_name + 3 | 0;
      const _p$4 = _tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob();
      const qclass = _tmp$5 | _p$4;
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(questions, new _M0TP317xiang_2dning_2dzi9moonshark3dns11DnsQuestion(_name, qtype, qclass));
      pos = _after_name + 4 | 0;
      _tmp = _i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$9 = _M0FP317xiang_2dning_2dzi9moonshark3dns18parse__rr__section(data, offset, dns_end, pos, ancount);
  let _bind$10;
  if (_bind$9.$tag === 1) {
    const _ok = _bind$9;
    _bind$10 = _ok._0;
  } else {
    return _bind$9;
  }
  const _answers = _bind$10._0;
  const _pos1 = _bind$10._1;
  const _bind$11 = _M0FP317xiang_2dning_2dzi9moonshark3dns18parse__rr__section(data, offset, dns_end, _pos1, nscount);
  let _bind$12;
  if (_bind$11.$tag === 1) {
    const _ok = _bind$11;
    _bind$12 = _ok._0;
  } else {
    return _bind$11;
  }
  const _authorities = _bind$12._0;
  const _pos2 = _bind$12._1;
  const _bind$13 = _M0FP317xiang_2dning_2dzi9moonshark3dns18parse__rr__section(data, offset, dns_end, _pos2, arcount);
  let _bind$14;
  if (_bind$13.$tag === 1) {
    const _ok = _bind$13;
    _bind$14 = _ok._0;
  } else {
    return _bind$13;
  }
  const _additionals = _bind$14._0;
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark3dns10DnsMessage(tx_id, (flags & 32768) !== 0, flags >> 11 & 15, (flags & 1024) !== 0, (flags & 512) !== 0, (flags & 256) !== 0, (flags & 128) !== 0, flags & 15, questions, _answers, _authorities, _additionals, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns16write__dns__nameN5flushS3074(w, label) {
  const s = label.val;
  if (s.length > 0) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, s.length);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, s);
    label.val = "";
    return;
  } else {
    return;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns16write__dns__name(w, domain) {
  const label = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = domain.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = domain.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = domain.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char === 46) {
        _M0FP317xiang_2dning_2dzi9moonshark3dns16write__dns__nameN5flushS3074(w, label);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(label, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  _M0FP317xiang_2dning_2dzi9moonshark3dns16write__dns__nameN5flushS3074(w, label);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 0);
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns17build__dns__query(tx_id, domain, qtype) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(64);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, tx_id);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 256);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 0);
  _M0FP317xiang_2dning_2dzi9moonshark3dns16write__dns__name(w, domain);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, qtype);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 1);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(tx_id, domain, rcode, answer_ip, ttl) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(96);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, tx_id);
  const flags = 33152 | rcode & 15;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, flags);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, answer_ip === undefined ? 0 : 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 0);
  _M0FP317xiang_2dning_2dzi9moonshark3dns16write__dns__name(w, domain);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 1);
  if (answer_ip === undefined) {
  } else {
    const _Some = answer_ip;
    const _ip = _Some;
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 49164);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 1);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 1);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, ttl);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 4);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, _ip);
  }
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark4http24http2__frame__type__name(t) {
  switch (t) {
    case 0: {
      return "DATA";
    }
    case 1: {
      return "HEADERS";
    }
    case 2: {
      return "PRIORITY";
    }
    case 3: {
      return "RST_STREAM";
    }
    case 4: {
      return "SETTINGS";
    }
    case 5: {
      return "PUSH_PROMISE";
    }
    case 6: {
      return "PING";
    }
    case 7: {
      return "GOAWAY";
    }
    case 8: {
      return "WINDOW_UPDATE";
    }
    case 9: {
      return "CONTINUATION";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "TYPE(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, t);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4http18http2__error__name(code) {
  switch (code) {
    case 0: {
      return "NO_ERROR";
    }
    case 1: {
      return "PROTOCOL_ERROR";
    }
    case 2: {
      return "INTERNAL_ERROR";
    }
    case 3: {
      return "FLOW_CONTROL_ERROR";
    }
    case 4: {
      return "SETTINGS_TIMEOUT";
    }
    case 5: {
      return "STREAM_CLOSED";
    }
    case 6: {
      return "FRAME_SIZE_ERROR";
    }
    case 7: {
      return "REFUSED_STREAM";
    }
    case 8: {
      return "CANCEL";
    }
    case 11: {
      return "ENHANCE_YOUR_CALM";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "ERR(0x";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, code);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark4http10Http2Frame7summary(self) {
  const pref = self.has_preface ? "Magic + " : "";
  const _bind = self.error_name;
  if (_bind === undefined) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "HTTP/2 ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, pref);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.frame_type_name);
    const _p$2 = " stream=";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGjE(_string_builder, self.stream_id);
    const _p$3 = " len=";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.payload_len);
    return _string_builder.val;
  } else {
    const _Some = _bind;
    const _en = _Some;
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "HTTP/2 ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, pref);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.frame_type_name);
    const _p$2 = " stream=";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGjE(_string_builder, self.stream_id);
    const _p$3 = " ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _en);
    return _string_builder.val;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, prefix) {
  if (len < prefix.length) {
    return false;
  }
  let i = 0;
  const _bind = prefix.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = prefix.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = prefix.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const _tmp$2 = offset + i | 0;
      if ((_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) !== _decoded_char) {
        return false;
      }
      i = i + 1 | 0;
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return true;
}
function _M0FP317xiang_2dning_2dzi9moonshark4http28starts__with__http2__preface(data, offset, len) {
  if (len < 24 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n");
}
function _M0FP317xiang_2dning_2dzi9moonshark4http18looks__like__http2(data, offset, len) {
  if (_M0FP317xiang_2dning_2dzi9moonshark4http28starts__with__http2__preface(data, offset, len)) {
    return true;
  }
  if (len < 9 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const _tmp = (offset >>> 0 < data.length ? data[offset] : $oob()) << 16;
  const _tmp$2 = offset + 1 | 0;
  const _tmp$3 = _tmp | (_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) << 8;
  const _tmp$4 = offset + 2 | 0;
  const flen = _tmp$3 | (_tmp$4 >>> 0 < data.length ? data[_tmp$4] : $oob());
  const _tmp$5 = offset + 3 | 0;
  const ftype = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
  const _tmp$6 = offset + 5 | 0;
  const r_bit = ((_tmp$6 >>> 0 < data.length ? data[_tmp$6] : $oob()) & 128) !== 0;
  if (r_bit || (ftype < 0 || ftype > 9)) {
    return false;
  }
  if ((9 + flen | 0) > len) {
    return false;
  }
  switch (ftype) {
    case 4: {
      if ((flen % 6 | 0) === 0) {
        let _tmp$7;
        const _tmp$8 = offset + 5 | 0;
        if ((_tmp$8 >>> 0 < data.length ? data[_tmp$8] : $oob()) === 0) {
          let _tmp$9;
          const _tmp$10 = offset + 6 | 0;
          if ((_tmp$10 >>> 0 < data.length ? data[_tmp$10] : $oob()) === 0) {
            let _tmp$11;
            const _tmp$12 = offset + 7 | 0;
            if ((_tmp$12 >>> 0 < data.length ? data[_tmp$12] : $oob()) === 0) {
              const _tmp$13 = offset + 8 | 0;
              _tmp$11 = (_tmp$13 >>> 0 < data.length ? data[_tmp$13] : $oob()) === 0;
            } else {
              _tmp$11 = false;
            }
            _tmp$9 = _tmp$11;
          } else {
            _tmp$9 = false;
          }
          _tmp$7 = _tmp$9;
        } else {
          _tmp$7 = false;
        }
        return _tmp$7;
      } else {
        return false;
      }
    }
    case 6: {
      return flen === 8;
    }
    case 7: {
      return flen >= 8;
    }
    case 3: {
      return flen === 4;
    }
    case 8: {
      return flen === 4;
    }
    default: {
      return (9 + flen | 0) === len;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4http19parse__http2__frame(data, offset, len) {
  const has_preface = _M0FP317xiang_2dning_2dzi9moonshark4http28starts__with__http2__preface(data, offset, len);
  const frame_off = has_preface ? offset + 24 | 0 : offset;
  const frame_avail = has_preface ? len - 24 | 0 : len;
  if (frame_avail < 9) {
    if (has_preface) {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark4http10Http2Frame(true, -1, "PREFACE", 0, 0, 0, undefined, undefined, offset, len));
    }
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(frame_off, 9, frame_avail));
  }
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, frame_off, frame_avail);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u24__be(r);
  let payload_len;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    payload_len = _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let frame_type;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    frame_type = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let flags;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    flags = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let _tmp;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    _tmp = _ok._0;
  } else {
    return _bind$5;
  }
  const stream_id = _tmp & 2147483647;
  let error_code = undefined;
  let error_name = undefined;
  if (frame_type === 3 && (r.end - r.pos | 0) >= 4) {
    const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
    let ec;
    if (_bind$6.$tag === 1) {
      const _ok = _bind$6;
      ec = _ok._0;
    } else {
      return _bind$6;
    }
    error_code = ec;
    error_name = _M0FP317xiang_2dning_2dzi9moonshark4http18http2__error__name(ec);
  } else {
    if (frame_type === 7 && (r.end - r.pos | 0) >= 8) {
      const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 4);
      if (_bind$6.$tag === 1) {
        const _ok = _bind$6;
        _ok._0;
      } else {
        return _bind$6;
      }
      const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
      let ec;
      if (_bind$7.$tag === 1) {
        const _ok = _bind$7;
        ec = _ok._0;
      } else {
        return _bind$7;
      }
      error_code = ec;
      error_name = _M0FP317xiang_2dning_2dzi9moonshark4http18http2__error__name(ec);
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark4http10Http2Frame(has_preface, frame_type, _M0FP317xiang_2dning_2dzi9moonshark4http24http2__frame__type__name(frame_type), flags, stream_id, payload_len, error_code, error_name, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(frame_type, flags, stream_id, payload, with_preface) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(32 + payload.length | 0);
  if (with_preface) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, "PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n");
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u24__be(w, payload.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, frame_type);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, flags);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, stream_id & 2147483647);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, payload);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0MP317xiang_2dning_2dzi9moonshark4http11HttpMessage7summary(self) {
  if (self.is_request) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.method_name);
    const _p = " ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.uri);
    const _p$2 = " ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.version);
    return _string_builder.val;
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.version);
    const _p = " ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.status_code);
    const _p$2 = " ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.reason);
    return _string_builder.val;
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark4http14WebSocketFrame12opcode__name(self) {
  const _bind = self.opcode;
  switch (_bind) {
    case 0: {
      return "Continuation";
    }
    case 1: {
      return "Text";
    }
    case 2: {
      return "Binary";
    }
    case 8: {
      return "Close";
    }
    case 9: {
      return "Ping";
    }
    case 10: {
      return "Pong";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "Opcode(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, _bind);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4http17looks__like__http(data, offset, len) {
  if (len < 12 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "HTTP/1.") || (_M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "GET ") || (_M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "POST ") || (_M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "PUT ") || (_M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "DELETE ") || (_M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "PATCH ") || (_M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "HEAD ") || _M0FP317xiang_2dning_2dzi9moonshark4http19ascii__starts__with(data, offset, len, "OPTIONS ")))))));
}
function _M0FP317xiang_2dning_2dzi9moonshark4http10find__crlf(data, start, end) {
  let i = start;
  while (true) {
    if ((i + 1 | 0) < end) {
      let _tmp;
      const _tmp$2 = i;
      if ((_tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob()) === 13) {
        const _tmp$3 = i + 1 | 0;
        _tmp = (_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()) === 10;
      } else {
        _tmp = false;
      }
      if (_tmp) {
        return i;
      }
      i = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return -1;
}
function _M0FP317xiang_2dning_2dzi9moonshark4http11trim__ascii(s) {
  const chars = new _M0TPB5ArrayGcE([], 0);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      _M0MPC15array5Array4pushGcE(chars, _decoded_char);
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  let lo = 0;
  let hi = chars.len;
  while (true) {
    let _tmp$2;
    if (lo < hi) {
      let _tmp$3;
      const _bind$2 = lo;
      if (_bind$2 < 0 || _bind$2 >= chars.len) {
        $panic();
      }
      if (chars.buf[_bind$2] === 32) {
        _tmp$3 = true;
      } else {
        const _bind$3 = lo;
        if (_bind$3 < 0 || _bind$3 >= chars.len) {
          $panic();
        }
        _tmp$3 = chars.buf[_bind$3] === 9;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    if (_tmp$2) {
      lo = lo + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  while (true) {
    let _tmp$2;
    if (hi > lo) {
      let _tmp$3;
      const _bind$2 = hi - 1 | 0;
      if (_bind$2 < 0 || _bind$2 >= chars.len) {
        $panic();
      }
      if (chars.buf[_bind$2] === 32) {
        _tmp$3 = true;
      } else {
        const _bind$3 = hi - 1 | 0;
        if (_bind$3 < 0 || _bind$3 >= chars.len) {
          $panic();
        }
        _tmp$3 = chars.buf[_bind$3] === 9;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    if (_tmp$2) {
      hi = hi - 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp$2 = lo;
  while (true) {
    const i = _tmp$2;
    if (i < hi) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      _M0IPB13StringBuilderPB6Logger11write__char(sb, chars.buf[i]);
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark4http16to__lower__ascii(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char;
      if (code >= 65 && code <= 90) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, code + 32 | 0);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark4http18parse__uint__ascii(s) {
  const t = _M0FP317xiang_2dning_2dzi9moonshark4http11trim__ascii(s);
  if (t.length === 0) {
    return undefined;
  }
  let v = 0;
  const _bind = t.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = t.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = t.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char;
      if (code < 48 || code > 57) {
        return undefined;
      }
      v = (Math.imul(v, 10) | 0) + (code - 48 | 0) | 0;
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return v;
}
function _M0FP317xiang_2dning_2dzi9moonshark4http18split__first__char(s, sep) {
  const left = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const right = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let found = false;
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (!found && _decoded_char === sep) {
        found = true;
      } else {
        if (!found) {
          _M0IPB13StringBuilderPB6Logger11write__char(left, _decoded_char);
        } else {
          _M0IPB13StringBuilderPB6Logger11write__char(right, _decoded_char);
        }
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return found ? { _0: left.val, _1: right.val } : undefined;
}
function _M0FP317xiang_2dning_2dzi9moonshark4http11parse__http(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark4http17looks__like__http(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload does not start with HTTP/1.x request or status line"));
  }
  const end = offset + len | 0;
  const first_end = _M0FP317xiang_2dning_2dzi9moonshark4http10find__crlf(data, offset, end);
  const line_end = first_end >= 0 ? first_end : end;
  const start_line = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, offset, line_end - offset | 0);
  const is_request = !_M0MPC16string6String11has__prefix(start_line, _M0FP317xiang_2dning_2dzi9moonshark4http11parse__httpN6recordS3227);
  let method_name = "";
  let uri = "";
  let version = "HTTP/1.1";
  let status_code = 0;
  let reason = "";
  if (is_request) {
    const _bind = _M0FP317xiang_2dning_2dzi9moonshark4http18split__first__char(start_line, 32);
    if (_bind === undefined) {
      method_name = start_line;
    } else {
      const _Some = _bind;
      const _x = _Some;
      const _m = _x._0;
      const _rest = _x._1;
      method_name = _m;
      const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark4http18split__first__char(_rest, 32);
      if (_bind$2 === undefined) {
        uri = _M0FP317xiang_2dning_2dzi9moonshark4http11trim__ascii(_rest);
      } else {
        const _Some$2 = _bind$2;
        const _x$2 = _Some$2;
        const _u = _x$2._0;
        const _v = _x$2._1;
        uri = _u;
        version = _M0FP317xiang_2dning_2dzi9moonshark4http11trim__ascii(_v);
      }
    }
  } else {
    const _bind = _M0FP317xiang_2dning_2dzi9moonshark4http18split__first__char(start_line, 32);
    if (_bind === undefined) {
      version = start_line;
    } else {
      const _Some = _bind;
      const _x = _Some;
      const _v = _x._0;
      const _rest = _x._1;
      version = _v;
      const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark4http18split__first__char(_rest, 32);
      if (_bind$2 === undefined) {
        status_code = _M0MPC16option6Option10unwrap__orGiE(_M0FP317xiang_2dning_2dzi9moonshark4http18parse__uint__ascii(_rest), 0);
      } else {
        const _Some$2 = _bind$2;
        const _x$2 = _Some$2;
        const _code_s = _x$2._0;
        const _rsn = _x$2._1;
        status_code = _M0MPC16option6Option10unwrap__orGiE(_M0FP317xiang_2dning_2dzi9moonshark4http18parse__uint__ascii(_code_s), 0);
        reason = _M0FP317xiang_2dning_2dzi9moonshark4http11trim__ascii(_rsn);
      }
    }
  }
  const headers = new _M0TPB5ArrayGUssEE([], 0);
  let host = undefined;
  let content_type = undefined;
  let user_agent = undefined;
  let content_length = undefined;
  let is_chunked = false;
  let pos = first_end >= 0 ? first_end + 2 | 0 : end;
  let body_start = end;
  while (true) {
    if (pos < end) {
      const crlf = _M0FP317xiang_2dning_2dzi9moonshark4http10find__crlf(data, pos, end);
      if (crlf === pos) {
        body_start = pos + 2 | 0;
        break;
      }
      const next_end = crlf >= 0 ? crlf : end;
      const line = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, pos, next_end - pos | 0);
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark4http18split__first__char(line, 58);
      if (_bind === undefined) {
      } else {
        const _Some = _bind;
        const _x = _Some;
        const _k = _x._0;
        const _v = _x._1;
        const key = _M0FP317xiang_2dning_2dzi9moonshark4http11trim__ascii(_k);
        const val = _M0FP317xiang_2dning_2dzi9moonshark4http11trim__ascii(_v);
        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(headers, { _0: key, _1: val });
        const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark4http16to__lower__ascii(key);
        switch (_bind$2) {
          case "host": {
            host = val;
            break;
          }
          case "content-type": {
            content_type = val;
            break;
          }
          case "user-agent": {
            user_agent = val;
            break;
          }
          case "content-length": {
            content_length = _M0FP317xiang_2dning_2dzi9moonshark4http18parse__uint__ascii(val);
            break;
          }
          case "transfer-encoding": {
            if (_M0MPC16string6String8contains(_M0FP317xiang_2dning_2dzi9moonshark4http16to__lower__ascii(val), _M0FP317xiang_2dning_2dzi9moonshark4http11parse__httpN6recordS3228)) {
              is_chunked = true;
            }
            break;
          }
        }
      }
      pos = crlf >= 0 ? crlf + 2 | 0 : end;
      continue;
    } else {
      break;
    }
  }
  const body_len = body_start < end ? end - body_start | 0 : 0;
  const preview_len = body_len > 256 ? 256 : body_len;
  const body_preview = preview_len > 0 ? _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, body_start, preview_len) : "";
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark4http11HttpMessage(is_request, method_name, uri, version, status_code, reason, headers, host, content_type, user_agent, content_length, is_chunked, body_preview, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark4http23parse__websocket__frame(data, offset, len) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 2);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let b0;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    b0 = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let b1;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    b1 = _ok._0;
  } else {
    return _bind$4;
  }
  const fin = (b0 & 128) !== 0;
  const opcode = b0 & 15;
  const masked = (b1 & 128) !== 0;
  const len7 = b1 & 127;
  let payload_len;
  if (len7 < 126) {
    payload_len = len7;
  } else {
    if (len7 === 126) {
      const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      if (_bind$5.$tag === 1) {
        const _ok = _bind$5;
        payload_len = _ok._0;
      } else {
        return _bind$5;
      }
    } else {
      const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u64__be(r);
      let _tmp;
      if (_bind$5.$tag === 1) {
        const _ok = _bind$5;
        _tmp = _ok._0;
      } else {
        return _bind$5;
      }
      payload_len = Number(BigInt.asIntN(32, _tmp)) | 0;
    }
  }
  const mask = [0, 0, 0, 0];
  if (masked) {
    const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 4);
    if (_bind$5.$tag === 1) {
      const _ok = _bind$5;
      _ok._0;
    } else {
      return _bind$5;
    }
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < 4) {
        const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
        let _tmp$2;
        if (_bind$6.$tag === 1) {
          const _ok = _bind$6;
          _tmp$2 = _ok._0;
        } else {
          return _bind$6;
        }
        if (i >>> 0 < mask.length) {
          mask[i] = _tmp$2;
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        break;
      }
    }
  }
  const avail = r.end - r.pos | 0;
  const take = payload_len < avail ? payload_len : avail;
  const pay_off = r.pos;
  const unmasked = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(take);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < take) {
      const _tmp$2 = pay_off + i | 0;
      const raw_b = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
      let b;
      if (masked) {
        const _tmp$3 = i % 4 | 0;
        b = raw_b ^ (_tmp$3 >>> 0 < mask.length ? mask[_tmp$3] : $oob());
      } else {
        b = raw_b;
      }
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(unmasked, b);
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const payload_bytes = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(unmasked);
  const preview_len = take > 256 ? 256 : take;
  const payload_text = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(payload_bytes, 0, preview_len);
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark4http14WebSocketFrame(fin, opcode, masked, payload_len, payload_text, offset, len));
}
function _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType9from__u32(v) {
  switch (v) {
    case 0: {
      return _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType12NullLoopback__;
    }
    case 1: {
      return _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__;
    }
    case 101: {
      return _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType5RawIp__;
    }
    case 113: {
      return _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8LinuxSll__;
    }
    case 276: {
      return _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9LinuxSll2__;
    }
    case 105: {
      return _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType9Ieee80211__;
    }
    default: {
      return new _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType7Unknown(v);
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType7to__u32(self) {
  switch (self.$tag) {
    case 0: {
      return 0;
    }
    case 1: {
      return 1;
    }
    case 2: {
      return 101;
    }
    case 3: {
      return 113;
    }
    case 4: {
      return 276;
    }
    case 5: {
      return 105;
    }
    default: {
      const _Unknown = self;
      return _Unknown._0;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType4name(self) {
  switch (self.$tag) {
    case 0: {
      return "LINKTYPE_NULL";
    }
    case 1: {
      return "LINKTYPE_ETHERNET";
    }
    case 2: {
      return "LINKTYPE_RAW";
    }
    case 3: {
      return "LINKTYPE_LINUX_SLL";
    }
    case 4: {
      return "LINKTYPE_LINUX_SLL2";
    }
    case 5: {
      return "LINKTYPE_IEEE802_11";
    }
    default: {
      const _Unknown = self;
      const _v = _Unknown._0;
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "LINKTYPE_";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, _v);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap17is__classic__pcap(data) {
  if (data.length < 4) {
    return false;
  }
  const _p = 0 >>> 0 < data.length ? data[0] : $oob();
  const _tmp = _p << 24;
  const _p$2 = 1 >>> 0 < data.length ? data[1] : $oob();
  const _tmp$2 = _tmp | _p$2 << 16;
  const _p$3 = 2 >>> 0 < data.length ? data[2] : $oob();
  const _tmp$3 = _tmp$2 | _p$3 << 8;
  const _p$4 = 3 >>> 0 < data.length ? data[3] : $oob();
  const m = _tmp$3 | _p$4;
  return m === -1582119980 || (m === -725372255 || (m === -1582154675 || m === 1295823521));
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap11parse__pcap(data) {
  const r = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader3new(data);
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let magic;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    magic = _ok._0;
  } else {
    return _bind;
  }
  let little_endian;
  let nanosecond_precision;
  _L: {
    switch (magic) {
      case -1582119980: {
        little_endian = false;
        nanosecond_precision = false;
        break _L;
      }
      case -725372255: {
        little_endian = true;
        nanosecond_precision = false;
        break _L;
      }
      case -1582154675: {
        little_endian = false;
        nanosecond_precision = true;
        break _L;
      }
      case 1295823521: {
        little_endian = true;
        nanosecond_precision = true;
        break _L;
      }
      default: {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "unrecognized PCAP magic number: 0x";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder, magic);
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(0, _string_builder.val));
      }
    }
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(r, little_endian);
  let version_major;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    version_major = _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(r, little_endian);
  let version_minor;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    version_minor = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
  let snaplen;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    snaplen = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
  let network;
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    network = _ok._0;
  } else {
    return _bind$7;
  }
  const link_type = _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType9from__u32(network);
  const header = new _M0TP317xiang_2dning_2dzi9moonshark4pcap10PcapHeader(little_endian, nanosecond_precision, version_major, version_minor, snaplen, link_type);
  const packets = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([], 0);
  let idx = 1;
  while (true) {
    if ((r.end - r.pos | 0) > 0) {
      if ((r.end - r.pos | 0) < 16) {
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(r.pos, 16, r.end - r.pos | 0));
      }
      const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
      let _tmp;
      if (_bind$8.$tag === 1) {
        const _ok = _bind$8;
        _tmp = _ok._0;
      } else {
        return _bind$8;
      }
      const ts_sec = BigInt.asUintN(64, BigInt(_tmp >>> 0));
      const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
      let ts_sub;
      if (_bind$9.$tag === 1) {
        const _ok = _bind$9;
        ts_sub = _ok._0;
      } else {
        return _bind$9;
      }
      const ts_nsec = nanosecond_precision ? ts_sub : Math.imul(ts_sub, 1000) | 0;
      const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
      let incl_len;
      if (_bind$10.$tag === 1) {
        const _ok = _bind$10;
        incl_len = _ok._0;
      } else {
        return _bind$10;
      }
      const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, little_endian);
      let orig_len;
      if (_bind$11.$tag === 1) {
        const _ok = _bind$11;
        orig_len = _ok._0;
      } else {
        return _bind$11;
      }
      const incl_int = incl_len;
      if (incl_int < 0 || incl_int > 67108864) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "PCAP packet #";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, idx);
        const _p$2 = " captured length out of range: ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder, incl_len);
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eLimitExceeded(_string_builder.val));
      }
      const payload_offset = r.pos;
      const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(r, incl_int);
      let payload;
      if (_bind$12.$tag === 1) {
        const _ok = _bind$12;
        payload = _ok._0;
      } else {
        return _bind$12;
      }
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(packets, new _M0TP317xiang_2dning_2dzi9moonshark4pcap9RawPacket(idx, ts_sec, ts_nsec, 0, link_type, incl_len, orig_len, payload_offset, undefined, payload));
      idx = idx + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark4pcap11PcapCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark4pcap11PcapCapture(header, packets));
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u16(w, v, le) {
  if (le) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(w, v);
    return;
  } else {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, v);
    return;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, v, le) {
  if (le) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(w, v);
    return;
  } else {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, v);
    return;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap19write__pcap_2einner(packets, link_type, little_endian, nanosecond_precision, snaplen) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(24 + (Math.imul(packets.len, 96) | 0) | 0);
  let magic;
  if (little_endian === false) {
    if (nanosecond_precision === false) {
      magic = -1582119980;
    } else {
      magic = -1582154675;
    }
  } else {
    if (nanosecond_precision === false) {
      magic = -725372255;
    } else {
      magic = 1295823521;
    }
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w, magic);
  _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u16(w, 2, little_endian);
  _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u16(w, 4, little_endian);
  _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, 0, little_endian);
  _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, 0, little_endian);
  _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, snaplen, little_endian);
  _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType7to__u32(link_type), little_endian);
  const _bind = packets.len;
  const _bind$2 = packets.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const pkt = _bind$2[_];
      const sec32 = Number(BigInt.asUintN(32, BigInt.asUintN(64, pkt.ts_sec & 4294967295n))) | 0;
      const sub = nanosecond_precision ? pkt.ts_nsec : (pkt.ts_nsec >>> 0) / (1000 >>> 0) | 0;
      const cap_len = pkt.data.length;
      const orig_len = pkt.original_len >>> 0 > cap_len >>> 0 ? pkt.original_len : cap_len;
      _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, sec32, little_endian);
      _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, sub, little_endian);
      _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, cap_len, little_endian);
      _M0FP317xiang_2dning_2dzi9moonshark4pcap10write__u32(w, orig_len, little_endian);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, pkt.data);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap11write__pcap(packets, link_type$46$opt, little_endian$46$opt, nanosecond_precision$46$opt, snaplen$46$opt) {
  let link_type;
  if (link_type$46$opt === undefined) {
    link_type = _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__;
  } else {
    const _Some = link_type$46$opt;
    link_type = _Some;
  }
  const little_endian = little_endian$46$opt === -1 ? true : little_endian$46$opt;
  const nanosecond_precision = nanosecond_precision$46$opt === -1 ? false : nanosecond_precision$46$opt;
  let snaplen;
  if (snaplen$46$opt === undefined) {
    snaplen = 65535;
  } else {
    const _Some = snaplen$46$opt;
    snaplen = _Some;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark4pcap19write__pcap_2einner(packets, link_type, little_endian, nanosecond_precision, snaplen);
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap25make__raw__packet_2einner(index, ts_sec, ts_nsec, data, link_type, comment) {
  const len = data.length;
  return new _M0TP317xiang_2dning_2dzi9moonshark4pcap9RawPacket(index, ts_sec, ts_nsec, 0, link_type, len, len, 0, comment, data);
}
function _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(index, ts_sec, ts_nsec, data, link_type$46$opt, comment$46$opt) {
  let link_type;
  if (link_type$46$opt === undefined) {
    link_type = _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__;
  } else {
    const _Some = link_type$46$opt;
    link_type = _Some;
  }
  let comment;
  if (comment$46$opt.$tag === 1) {
    const _Some = comment$46$opt;
    comment = _Some._0;
  } else {
    comment = undefined;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark4pcap25make__raw__packet_2einner(index, ts_sec, ts_nsec, data, link_type, comment);
}
function _M0MP317xiang_2dning_2dzi9moonshark2l29ArpPacket12opcode__name(self) {
  const _bind = self.opcode;
  switch (_bind) {
    case 1: {
      return "Request";
    }
    case 2: {
      return "Reply";
    }
    case 3: {
      return "RARP Request";
    }
    case 4: {
      return "RARP Reply";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "Opcode(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, _bind);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2l215ethertype__name(ethertype) {
  switch (ethertype) {
    case 2048: {
      return "IPv4";
    }
    case 2054: {
      return "ARP";
    }
    case 34525: {
      return "IPv6";
    }
    case 33024: {
      return "802.1Q";
    }
    case 34984: {
      return "802.1ad";
    }
    case 35020: {
      return "LLDP";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "0x";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, ethertype);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2l218parse__link__frame(data, link_type) {
  const r = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader3new(data);
  switch (link_type.$tag) {
    case 1: {
      const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 14);
      if (_bind.$tag === 1) {
        const _ok = _bind;
        _ok._0;
      } else {
        return _bind;
      }
      const dst_mac = _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, 0);
      const src_mac = _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, 6);
      const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 12);
      if (_bind$2.$tag === 1) {
        const _ok = _bind$2;
        _ok._0;
      } else {
        return _bind$2;
      }
      const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      let etype;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        etype = _ok._0;
      } else {
        return _bind$3;
      }
      const vlans = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l27VlanTagE([], 0);
      while (true) {
        if ((etype === 33024 || (etype === 34984 || etype === 37120)) && vlans.len < 4) {
          const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
          let tci;
          if (_bind$4.$tag === 1) {
            const _ok = _bind$4;
            tci = _ok._0;
          } else {
            return _bind$4;
          }
          const pcp = tci >> 13 & 7;
          const dei = (tci >> 12 & 1) !== 0;
          const vid = tci & 4095;
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(vlans, new _M0TP317xiang_2dning_2dzi9moonshark2l27VlanTag(etype, pcp, dei, vid));
          const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
          let _tmp;
          if (_bind$5.$tag === 1) {
            const _ok = _bind$5;
            _tmp = _ok._0;
          } else {
            return _bind$5;
          }
          etype = _tmp;
          continue;
        } else {
          break;
        }
      }
      const hdr_len = r.pos;
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l29LinkFrame(link_type, src_mac, dst_mac, vlans, etype, 0, hdr_len, hdr_len, data.length - hdr_len | 0));
    }
    case 3: {
      const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 16);
      if (_bind$4.$tag === 1) {
        const _ok = _bind$4;
        _ok._0;
      } else {
        return _bind$4;
      }
      const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      if (_bind$5.$tag === 1) {
        const _ok = _bind$5;
        _ok._0;
      } else {
        return _bind$5;
      }
      const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      if (_bind$6.$tag === 1) {
        const _ok = _bind$6;
        _ok._0;
      } else {
        return _bind$6;
      }
      const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      let addr_len;
      if (_bind$7.$tag === 1) {
        const _ok = _bind$7;
        addr_len = _ok._0;
      } else {
        return _bind$7;
      }
      const src_mac$2 = addr_len >= 6 ? _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, 6) : "00:00:00:00:00:00";
      const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 8);
      if (_bind$8.$tag === 1) {
        const _ok = _bind$8;
        _ok._0;
      } else {
        return _bind$8;
      }
      const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      let etype$2;
      if (_bind$9.$tag === 1) {
        const _ok = _bind$9;
        etype$2 = _ok._0;
      } else {
        return _bind$9;
      }
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l29LinkFrame(link_type, src_mac$2, "00:00:00:00:00:00", new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l27VlanTagE([], 0), etype$2, 0, 16, 16, data.length - 16 | 0));
    }
    case 4: {
      const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 20);
      if (_bind$10.$tag === 1) {
        const _ok = _bind$10;
        _ok._0;
      } else {
        return _bind$10;
      }
      const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      let etype$3;
      if (_bind$11.$tag === 1) {
        const _ok = _bind$11;
        etype$3 = _ok._0;
      } else {
        return _bind$11;
      }
      const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 9);
      if (_bind$12.$tag === 1) {
        const _ok = _bind$12;
        _ok._0;
      } else {
        return _bind$12;
      }
      const _bind$13 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
      let addr_len$2;
      if (_bind$13.$tag === 1) {
        const _ok = _bind$13;
        addr_len$2 = _ok._0;
      } else {
        return _bind$13;
      }
      const src_mac$3 = addr_len$2 >= 6 ? _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, 12) : "00:00:00:00:00:00";
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l29LinkFrame(link_type, src_mac$3, "00:00:00:00:00:00", new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l27VlanTagE([], 0), etype$3, 0, 20, 20, data.length - 20 | 0));
    }
    case 0: {
      const _bind$14 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 4);
      if (_bind$14.$tag === 1) {
        const _ok = _bind$14;
        _ok._0;
      } else {
        return _bind$14;
      }
      const _bind$15 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__le(r);
      let af_le;
      if (_bind$15.$tag === 1) {
        const _ok = _bind$15;
        af_le = _ok._0;
      } else {
        return _bind$15;
      }
      let etype$4;
      switch (af_le) {
        case 2: {
          etype$4 = 2048;
          break;
        }
        case 24: {
          etype$4 = 34525;
          break;
        }
        case 28: {
          etype$4 = 34525;
          break;
        }
        case 30: {
          etype$4 = 34525;
          break;
        }
        case 10: {
          etype$4 = 34525;
          break;
        }
        default: {
          etype$4 = 2048;
        }
      }
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l29LinkFrame(link_type, "lo0", "lo0", new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l27VlanTagE([], 0), etype$4, 0, 4, 4, data.length - 4 | 0));
    }
    case 2: {
      const _bind$16 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 1);
      if (_bind$16.$tag === 1) {
        const _ok = _bind$16;
        _ok._0;
      } else {
        return _bind$16;
      }
      const ver = (0 >>> 0 < data.length ? data[0] : $oob()) >> 4 & 15;
      const etype$5 = ver === 6 ? 34525 : 2048;
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l29LinkFrame(link_type, "raw", "raw", new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l27VlanTagE([], 0), etype$5, 0, 0, 0, data.length));
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "unsupported link-layer type: ";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType4name(link_type));
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error70xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnsupportedFormat(_string_builder.val));
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2l210parse__arp(data, offset, len) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 28);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let hw_type;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    hw_type = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let proto_type;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    proto_type = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let hw_len;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    hw_len = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let proto_len;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    proto_len = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let opcode;
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    opcode = _ok._0;
  } else {
    return _bind$7;
  }
  if (hw_len !== 6 || proto_len !== 4) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "non-Ethernet/IPv4 ARP lengths: hw=";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, hw_len);
    const _p$2 = ", proto=";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, proto_len);
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error70xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnsupportedFormat(_string_builder.val));
  }
  const smac_off = r.pos;
  const sender_mac = _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, smac_off);
  const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 6);
  if (_bind$8.$tag === 1) {
    const _ok = _bind$8;
    _ok._0;
  } else {
    return _bind$8;
  }
  const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let _tmp;
  if (_bind$9.$tag === 1) {
    const _ok = _bind$9;
    _tmp = _ok._0;
  } else {
    return _bind$9;
  }
  const sender_ip = _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(_tmp);
  const tmac_off = r.pos;
  const target_mac = _M0FP317xiang_2dning_2dzi9moonshark5bytes11format__mac(data, tmac_off);
  const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 6);
  if (_bind$10.$tag === 1) {
    const _ok = _bind$10;
    _ok._0;
  } else {
    return _bind$10;
  }
  const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let _tmp$2;
  if (_bind$11.$tag === 1) {
    const _ok = _bind$11;
    _tmp$2 = _ok._0;
  } else {
    return _bind$11;
  }
  const target_ip = _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(_tmp$2);
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l29ArpPacket(hw_type, proto_type, hw_len, proto_len, opcode, sender_mac, sender_ip, target_mac, target_ip, offset, 28));
}
function _M0FP317xiang_2dning_2dzi9moonshark2l222build__ethernet__frame(dst_mac, src_mac, ethertype, payload) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(14 + payload.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, dst_mac);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, src_mac);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, ethertype);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, payload);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark2l318ip__protocol__name(proto) {
  switch (proto) {
    case 1: {
      return "ICMP";
    }
    case 2: {
      return "IGMP";
    }
    case 6: {
      return "TCP";
    }
    case 17: {
      return "UDP";
    }
    case 47: {
      return "GRE";
    }
    case 50: {
      return "ESP";
    }
    case 58: {
      return "ICMPv6";
    }
    case 89: {
      return "OSPF";
    }
    case 132: {
      return "SCTP";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "Proto(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, proto);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark2l310IcmpPacket7summary(self) {
  if (!self.is_v6) {
    let t;
    let c;
    _L: {
      const _bind = self.icmp_type;
      const _bind$2 = self.code;
      switch (_bind) {
        case 8: {
          if (_bind$2 === 0) {
            const _bind$3 = self.identifier;
            const _bind$4 = self.sequence;
            if (_bind$3 === undefined) {
              return "Echo (ping) request";
            } else {
              const _Some = _bind$3;
              const _id = _Some;
              if (_bind$4 === undefined) {
                return "Echo (ping) request";
              } else {
                const _Some$2 = _bind$4;
                const _seq = _Some$2;
                const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                const _p = "Echo (ping) request id=";
                _string_builder.val = `${_string_builder.val}${_p}`;
                _M0MPB13StringBuilder13write__objectGjE(_string_builder, _id);
                const _p$2 = " seq=";
                _string_builder.val = `${_string_builder.val}${_p$2}`;
                _M0MPB13StringBuilder13write__objectGjE(_string_builder, _seq);
                return _string_builder.val;
              }
            }
          } else {
            t = _bind;
            c = _bind$2;
            break _L;
          }
        }
        case 0: {
          if (_bind$2 === 0) {
            const _bind$3 = self.identifier;
            const _bind$4 = self.sequence;
            if (_bind$3 === undefined) {
              return "Echo (ping) reply";
            } else {
              const _Some = _bind$3;
              const _id = _Some;
              if (_bind$4 === undefined) {
                return "Echo (ping) reply";
              } else {
                const _Some$2 = _bind$4;
                const _seq = _Some$2;
                const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                const _p = "Echo (ping) reply id=";
                _string_builder.val = `${_string_builder.val}${_p}`;
                _M0MPB13StringBuilder13write__objectGjE(_string_builder, _id);
                const _p$2 = " seq=";
                _string_builder.val = `${_string_builder.val}${_p$2}`;
                _M0MPB13StringBuilder13write__objectGjE(_string_builder, _seq);
                return _string_builder.val;
              }
            }
          } else {
            t = _bind;
            c = _bind$2;
            break _L;
          }
        }
        case 3: {
          switch (_bind$2) {
            case 0: {
              return "Destination unreachable (Network unreachable)";
            }
            case 1: {
              return "Destination unreachable (Host unreachable)";
            }
            case 3: {
              return "Destination unreachable (Port unreachable)";
            }
            case 4: {
              return "Destination unreachable (Fragmentation needed)";
            }
            default: {
              t = _bind;
              c = _bind$2;
              break _L;
            }
          }
        }
        case 11: {
          if (_bind$2 === 0) {
            return "Time-to-live exceeded in transit";
          } else {
            t = _bind;
            c = _bind$2;
            break _L;
          }
        }
        default: {
          t = _bind;
          c = _bind$2;
          break _L;
        }
      }
    }
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "ICMP type=";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, t);
    const _p$2 = " code=";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, c);
    return _string_builder.val;
  } else {
    let t;
    let c;
    _L: {
      const _bind = self.icmp_type;
      const _bind$2 = self.code;
      switch (_bind) {
        case 128: {
          if (_bind$2 === 0) {
            return "ICMPv6 Echo Request";
          } else {
            t = _bind;
            c = _bind$2;
            break _L;
          }
        }
        case 129: {
          if (_bind$2 === 0) {
            return "ICMPv6 Echo Reply";
          } else {
            t = _bind;
            c = _bind$2;
            break _L;
          }
        }
        case 135: {
          if (_bind$2 === 0) {
            return "ICMPv6 Neighbor Solicitation";
          } else {
            t = _bind;
            c = _bind$2;
            break _L;
          }
        }
        case 136: {
          if (_bind$2 === 0) {
            return "ICMPv6 Neighbor Advertisement";
          } else {
            t = _bind;
            c = _bind$2;
            break _L;
          }
        }
        case 1: {
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "ICMPv6 Destination Unreachable (code=";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.code);
          const _p$2 = ")";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          return _string_builder.val;
        }
        case 3: {
          return "ICMPv6 Time Exceeded";
        }
        default: {
          t = _bind;
          c = _bind$2;
          break _L;
        }
      }
    }
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "ICMPv6 type=";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, t);
    const _p$2 = " code=";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, c);
    return _string_builder.val;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark2l311parse__ipv4(data, offset, len) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 20);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let ver_ihl;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    ver_ihl = _ok._0;
  } else {
    return _bind$3;
  }
  const version = ver_ihl >> 4 & 15;
  const ihl = ver_ihl & 15;
  if (version !== 4) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "expected IPv4 version 4, got ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, version);
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, _string_builder.val));
  }
  const hdr_len = Math.imul(ihl, 4) | 0;
  if (hdr_len < 20 || hdr_len > len) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "invalid IPv4 IHL header length: ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, hdr_len);
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, _string_builder.val));
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let tos;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    tos = _ok._0;
  } else {
    return _bind$4;
  }
  const dscp = tos >> 2 & 63;
  const ecn = tos & 3;
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let total_length;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    total_length = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let identification;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    identification = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let flags_frag;
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    flags_frag = _ok._0;
  } else {
    return _bind$7;
  }
  const dont_fragment = (flags_frag & 16384) !== 0;
  const more_fragments = (flags_frag & 8192) !== 0;
  const fragment_offset = Math.imul(flags_frag & 8191, 8) | 0;
  const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let ttl;
  if (_bind$8.$tag === 1) {
    const _ok = _bind$8;
    ttl = _ok._0;
  } else {
    return _bind$8;
  }
  const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let protocol;
  if (_bind$9.$tag === 1) {
    const _ok = _bind$9;
    protocol = _ok._0;
  } else {
    return _bind$9;
  }
  const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let header_checksum;
  if (_bind$10.$tag === 1) {
    const _ok = _bind$10;
    header_checksum = _ok._0;
  } else {
    return _bind$10;
  }
  const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let src_ip_raw;
  if (_bind$11.$tag === 1) {
    const _ok = _bind$11;
    src_ip_raw = _ok._0;
  } else {
    return _bind$11;
  }
  const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let dst_ip_raw;
  if (_bind$12.$tag === 1) {
    const _ok = _bind$12;
    dst_ip_raw = _ok._0;
  } else {
    return _bind$12;
  }
  const checksum_valid = _M0FP317xiang_2dning_2dzi9moonshark5bytes18internet__checksum(data, offset, hdr_len) === 0;
  const effective_total = total_length >= hdr_len && total_length <= len ? total_length : len;
  const payload_len = effective_total - hdr_len | 0;
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l310Ipv4Packet(version, ihl, dscp, ecn, total_length, identification, dont_fragment, more_fragments, fragment_offset, ttl, protocol, header_checksum, checksum_valid, src_ip_raw, dst_ip_raw, _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(src_ip_raw), _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv4(dst_ip_raw), offset, hdr_len, offset + hdr_len | 0, payload_len));
}
function _M0FP317xiang_2dning_2dzi9moonshark2l311parse__ipv6(data, offset, len) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 40);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let vtf;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    vtf = _ok._0;
  } else {
    return _bind$3;
  }
  const version = vtf >>> 28 & 15;
  if (version !== 6) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "expected IPv6 version 6, got ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, version);
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, _string_builder.val));
  }
  const traffic_class = vtf >>> 20 & 255;
  const flow_label = vtf & 1048575;
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let payload_length;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    payload_length = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let next_header;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    next_header = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let hop_limit;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    hop_limit = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(r, 16);
  let src_ip_bytes;
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    src_ip_bytes = _ok._0;
  } else {
    return _bind$7;
  }
  const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(r, 16);
  let dst_ip_bytes;
  if (_bind$8.$tag === 1) {
    const _ok = _bind$8;
    dst_ip_bytes = _ok._0;
  } else {
    return _bind$8;
  }
  const extension_headers = new _M0TPB5ArrayGiE([], 0);
  let ext_bytes = 0;
  while (true) {
    if ((next_header === 0 || (next_header === 43 || (next_header === 44 || next_header === 60))) && extension_headers.len < 8) {
      _M0MPC15array5Array4pushGiE(extension_headers, next_header);
      if (next_header === 44) {
        if ((r.end - r.pos | 0) < 8) {
          break;
        }
        const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
        let _tmp;
        if (_bind$9.$tag === 1) {
          const _ok = _bind$9;
          _tmp = _ok._0;
        } else {
          return _bind$9;
        }
        next_header = _tmp;
        const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, 7);
        if (_bind$10.$tag === 1) {
          const _ok = _bind$10;
          _ok._0;
        } else {
          return _bind$10;
        }
        ext_bytes = ext_bytes + 8 | 0;
      } else {
        if ((r.end - r.pos | 0) < 2) {
          break;
        }
        const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
        let nh;
        if (_bind$9.$tag === 1) {
          const _ok = _bind$9;
          nh = _ok._0;
        } else {
          return _bind$9;
        }
        const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
        let _tmp;
        if (_bind$10.$tag === 1) {
          const _ok = _bind$10;
          _tmp = _ok._0;
        } else {
          return _bind$10;
        }
        const hdr_ext_len = Math.imul(_tmp + 1 | 0, 8) | 0;
        if ((r.end - r.pos | 0) < (hdr_ext_len - 2 | 0)) {
          break;
        }
        const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, hdr_ext_len - 2 | 0);
        if (_bind$11.$tag === 1) {
          const _ok = _bind$11;
          _ok._0;
        } else {
          return _bind$11;
        }
        next_header = nh;
        ext_bytes = ext_bytes + hdr_ext_len | 0;
      }
      continue;
    } else {
      break;
    }
  }
  const total_hdr = 40 + ext_bytes | 0;
  const avail_payload = len - total_hdr | 0;
  const declared_rem = payload_length - ext_bytes | 0;
  const payload_len = declared_rem >= 0 && declared_rem <= avail_payload ? declared_rem : avail_payload > 0 ? avail_payload : 0;
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l310Ipv6Packet(version, traffic_class, flow_label, payload_length, next_header, hop_limit, src_ip_bytes, dst_ip_bytes, _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv6(src_ip_bytes, 0), _M0FP317xiang_2dning_2dzi9moonshark5bytes12format__ipv6(dst_ip_bytes, 0), extension_headers, offset, total_hdr, offset + total_hdr | 0, payload_len));
}
function _M0FP317xiang_2dning_2dzi9moonshark2l319parse__icmp_2einner(data, offset, len, is_v6, v6_src, v6_dst) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 4);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let icmp_type;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    icmp_type = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let code;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    code = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let checksum;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    checksum = _ok._0;
  } else {
    return _bind$5;
  }
  let checksum_valid;
  if (!is_v6) {
    checksum_valid = _M0FP317xiang_2dning_2dzi9moonshark5bytes18internet__checksum(data, offset, len) === 0;
  } else {
    if (v6_src === undefined) {
      checksum_valid = true;
    } else {
      const _Some = v6_src;
      const _s = _Some;
      if (v6_dst === undefined) {
        checksum_valid = true;
      } else {
        const _Some$2 = v6_dst;
        const _d = _Some$2;
        checksum_valid = _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv6__pseudo__checksum(_s, _d, 58, data, offset, len) === 0;
      }
    }
  }
  let identifier;
  let sequence;
  _L: {
    if ((r.end - r.pos | 0) >= 4 && (!is_v6 && (icmp_type === 0 || icmp_type === 8) || is_v6 && (icmp_type === 128 || icmp_type === 129))) {
      const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      let _tmp;
      if (_bind$6.$tag === 1) {
        const _ok = _bind$6;
        _tmp = _ok._0;
      } else {
        return _bind$6;
      }
      const _tmp$2 = _tmp;
      const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
      let _tmp$3;
      if (_bind$7.$tag === 1) {
        const _ok = _bind$7;
        _tmp$3 = _ok._0;
      } else {
        return _bind$7;
      }
      identifier = _tmp$2;
      sequence = _tmp$3;
      break _L;
    } else {
      identifier = undefined;
      sequence = undefined;
      break _L;
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l310IcmpPacket(is_v6, icmp_type, code, checksum, checksum_valid, identifier, sequence, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark2l327build__ipv4__packet_2einner(src_ip, dst_ip, protocol, payload, ttl, identification, dont_fragment) {
  const total_len = 20 + payload.length | 0;
  const w0 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(20);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w0, 69);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w0, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, total_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, identification);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, dont_fragment ? 16384 : 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w0, ttl);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w0, protocol);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w0, src_ip);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w0, dst_ip);
  const hdr_zero = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w0);
  const csum = _M0FP317xiang_2dning_2dzi9moonshark5bytes18internet__checksum(hdr_zero, 0, 20);
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(20 + payload.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, 69);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, total_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, identification);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, dont_fragment ? 16384 : 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, ttl);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(out, protocol);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, csum);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, src_ip);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, dst_ip);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(out, payload);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0MP317xiang_2dning_2dzi9moonshark2l48TcpFlags9from__u16(bits) {
  const raw = bits & 511;
  return new _M0TP317xiang_2dning_2dzi9moonshark2l48TcpFlags(raw, (raw & 256) !== 0, (raw & 128) !== 0, (raw & 64) !== 0, (raw & 32) !== 0, (raw & 16) !== 0, (raw & 8) !== 0, (raw & 4) !== 0, (raw & 2) !== 0, (raw & 1) !== 0);
}
function _M0MP317xiang_2dning_2dzi9moonshark2l48TcpFlags5label(self) {
  const names = new _M0TPB5ArrayGsE([], 0);
  if (self.syn) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "SYN");
  }
  if (self.ack) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "ACK");
  }
  if (self.psh) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "PSH");
  }
  if (self.fin) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "FIN");
  }
  if (self.rst) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "RST");
  }
  if (self.urg) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "URG");
  }
  if (self.ece) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "ECE");
  }
  if (self.cwr) {
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(names, "CWR");
  }
  if (names.len === 0) {
    return "[]";
  }
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 91);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < names.len) {
      if (i > 0) {
        const _p = ", ";
        sb.val = `${sb.val}${_p}`;
      }
      if (i < 0 || i >= names.len) {
        $panic();
      }
      const _p = names.buf[i];
      sb.val = `${sb.val}${_p}`;
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 93);
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark2l419parse__tcp__options(data, offset, len) {
  const opts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l49TcpOptionE([], 0);
  const end = offset + len | 0;
  let i = offset;
  while (true) {
    if (i < end) {
      const _tmp = i;
      const kind = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
      if (kind === 0) {
        break;
      } else {
        if (kind === 1) {
          i = i + 1 | 0;
          continue;
        }
      }
      if ((i + 1 | 0) >= end) {
        break;
      }
      const _tmp$2 = i + 1 | 0;
      const opt_len = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
      if (opt_len < 2 || (i + opt_len | 0) > end) {
        break;
      }
      switch (kind) {
        case 2: {
          if (opt_len === 4) {
            const _tmp$3 = i + 2 | 0;
            const _p = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
            const _tmp$4 = _p << 8;
            const _tmp$5 = i + 3 | 0;
            const _p$2 = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
            const mss = _tmp$4 | _p$2;
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(opts, new _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption3Mss(mss));
          }
          break;
        }
        case 3: {
          if (opt_len === 3) {
            const _tmp$3 = i + 2 | 0;
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(opts, new _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption11WindowScale(_tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob()));
          }
          break;
        }
        case 4: {
          if (opt_len === 2) {
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(opts, _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption13SackPermitted__);
          }
          break;
        }
        case 5: {
          const blocks = new _M0TPB5ArrayGUjjEE([], 0);
          let p = i + 2 | 0;
          while (true) {
            if ((p + 8 | 0) <= (i + opt_len | 0)) {
              const _tmp$3 = p;
              const _p = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
              const _tmp$4 = _p << 24;
              const _tmp$5 = p + 1 | 0;
              const _p$2 = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
              const _tmp$6 = _tmp$4 | _p$2 << 16;
              const _tmp$7 = p + 2 | 0;
              const _p$3 = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
              const _tmp$8 = _tmp$6 | _p$3 << 8;
              const _tmp$9 = p + 3 | 0;
              const _p$4 = _tmp$9 >>> 0 < data.length ? data[_tmp$9] : $oob();
              const left = _tmp$8 | _p$4;
              const _tmp$10 = p + 4 | 0;
              const _p$5 = _tmp$10 >>> 0 < data.length ? data[_tmp$10] : $oob();
              const _tmp$11 = _p$5 << 24;
              const _tmp$12 = p + 5 | 0;
              const _p$6 = _tmp$12 >>> 0 < data.length ? data[_tmp$12] : $oob();
              const _tmp$13 = _tmp$11 | _p$6 << 16;
              const _tmp$14 = p + 6 | 0;
              const _p$7 = _tmp$14 >>> 0 < data.length ? data[_tmp$14] : $oob();
              const _tmp$15 = _tmp$13 | _p$7 << 8;
              const _tmp$16 = p + 7 | 0;
              const _p$8 = _tmp$16 >>> 0 < data.length ? data[_tmp$16] : $oob();
              const right = _tmp$15 | _p$8;
              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(blocks, { _0: left, _1: right });
              p = p + 8 | 0;
              continue;
            } else {
              break;
            }
          }
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(opts, new _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption4Sack(blocks));
          break;
        }
        case 8: {
          if (opt_len === 10) {
            const _tmp$3 = i + 2 | 0;
            const _p = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
            const _tmp$4 = _p << 24;
            const _tmp$5 = i + 3 | 0;
            const _p$2 = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
            const _tmp$6 = _tmp$4 | _p$2 << 16;
            const _tmp$7 = i + 4 | 0;
            const _p$3 = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
            const _tmp$8 = _tmp$6 | _p$3 << 8;
            const _tmp$9 = i + 5 | 0;
            const _p$4 = _tmp$9 >>> 0 < data.length ? data[_tmp$9] : $oob();
            const tsval = _tmp$8 | _p$4;
            const _tmp$10 = i + 6 | 0;
            const _p$5 = _tmp$10 >>> 0 < data.length ? data[_tmp$10] : $oob();
            const _tmp$11 = _p$5 << 24;
            const _tmp$12 = i + 7 | 0;
            const _p$6 = _tmp$12 >>> 0 < data.length ? data[_tmp$12] : $oob();
            const _tmp$13 = _tmp$11 | _p$6 << 16;
            const _tmp$14 = i + 8 | 0;
            const _p$7 = _tmp$14 >>> 0 < data.length ? data[_tmp$14] : $oob();
            const _tmp$15 = _tmp$13 | _p$7 << 8;
            const _tmp$16 = i + 9 | 0;
            const _p$8 = _tmp$16 >>> 0 < data.length ? data[_tmp$16] : $oob();
            const tsecr = _tmp$15 | _p$8;
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(opts, new _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption9Timestamp(tsval, tsecr));
          }
          break;
        }
        default: {
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(opts, new _M0DTP317xiang_2dning_2dzi9moonshark2l49TcpOption7Unknown(kind, opt_len));
        }
      }
      i = i + opt_len | 0;
      continue;
    } else {
      break;
    }
  }
  return opts;
}
function _M0FP317xiang_2dning_2dzi9moonshark2l418parse__tcp_2einner(data, offset, len, v4_src, v4_dst) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 20);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let src_port;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    src_port = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let dst_port;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    dst_port = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let seq;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    seq = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let ack;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    ack = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let off_flags;
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    off_flags = _ok._0;
  } else {
    return _bind$7;
  }
  const data_offset = off_flags >>> 12 & 15;
  const hdr_len = Math.imul(data_offset, 4) | 0;
  if (hdr_len < 20 || hdr_len > len) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "invalid TCP data offset header length: ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, hdr_len);
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, _string_builder.val));
  }
  const flags = _M0MP317xiang_2dning_2dzi9moonshark2l48TcpFlags9from__u16(off_flags);
  const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let window;
  if (_bind$8.$tag === 1) {
    const _ok = _bind$8;
    window = _ok._0;
  } else {
    return _bind$8;
  }
  const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let checksum;
  if (_bind$9.$tag === 1) {
    const _ok = _bind$9;
    checksum = _ok._0;
  } else {
    return _bind$9;
  }
  const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let urgent_ptr;
  if (_bind$10.$tag === 1) {
    const _ok = _bind$10;
    urgent_ptr = _ok._0;
  } else {
    return _bind$10;
  }
  const options = hdr_len > 20 ? _M0FP317xiang_2dning_2dzi9moonshark2l419parse__tcp__options(data, offset + 20 | 0, hdr_len - 20 | 0) : new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark2l49TcpOptionE([], 0);
  let checksum_valid;
  _L: {
    _L$2: {
      if (v4_src === undefined) {
        break _L$2;
      } else {
        const _Some = v4_src;
        const _s = _Some;
        if (v4_dst === undefined) {
          break _L$2;
        } else {
          const _Some$2 = v4_dst;
          const _d = _Some$2;
          checksum_valid = _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv4__pseudo__checksum(_s, _d, 6, data, offset, len) === 0;
        }
      }
      break _L;
    }
    checksum_valid = -1;
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l410TcpSegment(src_port, dst_port, seq, ack, data_offset, flags, window, checksum, checksum_valid, urgent_ptr, options, offset, hdr_len, offset + hdr_len | 0, len - hdr_len | 0));
}
function _M0FP317xiang_2dning_2dzi9moonshark2l418parse__udp_2einner(data, offset, len, v4_src, v4_dst) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader6ensure(r, 8);
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let src_port;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    src_port = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let dst_port;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    dst_port = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let udp_len;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    udp_len = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let checksum;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    checksum = _ok._0;
  } else {
    return _bind$6;
  }
  const eff_len = udp_len >= 8 && udp_len <= len ? udp_len : len;
  let checksum_valid;
  if (checksum === 0) {
    checksum_valid = -1;
  } else {
    _L: {
      _L$2: {
        if (v4_src === undefined) {
          break _L$2;
        } else {
          const _Some = v4_src;
          const _s = _Some;
          if (v4_dst === undefined) {
            break _L$2;
          } else {
            const _Some$2 = v4_dst;
            const _d = _Some$2;
            checksum_valid = _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv4__pseudo__checksum(_s, _d, 17, data, offset, eff_len) === 0;
          }
        }
        break _L;
      }
      checksum_valid = -1;
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark2l411UdpDatagram(src_port, dst_port, udp_len, checksum, checksum_valid, offset, 8, offset + 8 | 0, eff_len - 8 | 0));
}
function _M0FP317xiang_2dning_2dzi9moonshark2l427build__tcp__segment_2einner(src_ip, dst_ip, src_port, dst_port, seq, ack, flags, window, payload, options) {
  const opt_pad = (4 - (options.length % 4 | 0) | 0) % 4 | 0;
  const hdr_len = (20 + options.length | 0) + opt_pad | 0;
  const data_off = hdr_len / 4 | 0;
  const off_flags = data_off << 12 | flags & 511;
  const w0 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(hdr_len + payload.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, src_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, dst_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w0, seq);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(w0, ack);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, off_flags);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, window);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w0, options);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(w0, opt_pad);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w0, payload);
  const zero_seg = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w0);
  const csum = _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv4__pseudo__checksum(src_ip, dst_ip, 6, zero_seg, 0, zero_seg.length);
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(zero_seg.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, src_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, dst_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, seq);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(out, ack);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, off_flags);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, window);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, csum);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(out, options);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(out, opt_pad);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(out, payload);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0FP317xiang_2dning_2dzi9moonshark2l420build__udp__datagram(src_ip, dst_ip, src_port, dst_port, payload) {
  const total_len = 8 + payload.length | 0;
  const w0 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(8 + payload.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, src_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, dst_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, total_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w0, payload);
  const zero = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w0);
  const raw_csum = _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv4__pseudo__checksum(src_ip, dst_ip, 17, zero, 0, zero.length);
  const csum = raw_csum === 0 ? 65535 : raw_csum;
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(zero.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, src_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, dst_port);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, total_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(out, csum);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(out, payload);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls18tls__version__name(v) {
  switch (v) {
    case 768: {
      return "SSL 3.0";
    }
    case 769: {
      return "TLS 1.0";
    }
    case 770: {
      return "TLS 1.1";
    }
    case 771: {
      return "TLS 1.2";
    }
    case 772: {
      return "TLS 1.3";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "0x";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, v);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls19cipher__suite__name(id) {
  switch (id) {
    case 4865: {
      return "TLS_AES_128_GCM_SHA256";
    }
    case 4866: {
      return "TLS_AES_256_GCM_SHA384";
    }
    case 4867: {
      return "TLS_CHACHA20_POLY1305_SHA256";
    }
    case 49199: {
      return "TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256";
    }
    case 49200: {
      return "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384";
    }
    case 49195: {
      return "TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256";
    }
    case 49196: {
      return "TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384";
    }
    case 52392: {
      return "TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256";
    }
    case 52393: {
      return "TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256";
    }
    case 47: {
      return "TLS_RSA_WITH_AES_128_CBC_SHA";
    }
    case 156: {
      return "TLS_RSA_WITH_AES_128_GCM_SHA256";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "0x";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, id);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls10is__grease(v) {
  return (v & 3855) === 2570 && (v >>> 8 & 255) === (v & 255);
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls16looks__like__tls(data, offset, len) {
  if (len < 5 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const ct = offset >>> 0 < data.length ? data[offset] : $oob();
  const _tmp = offset + 1 | 0;
  const maj = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
  const _tmp$2 = offset + 2 | 0;
  const min = _tmp$2 >>> 0 < data.length ? data[_tmp$2] : $oob();
  return ct >= 20 && ct <= 23 && (maj === 3 && (min >= 0 && min <= 4));
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls19join__u16__filtered(vals) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let first = true;
  const _bind = vals.len;
  const _bind$2 = vals.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const v = _bind$2[_];
      _L: {
        if (_M0FP317xiang_2dning_2dzi9moonshark3tls10is__grease(v)) {
          break _L;
        }
        if (!first) {
          _M0IPB13StringBuilderPB6Logger11write__char(sb, 45);
        }
        first = false;
        const _p = _M0MPC14uint4UInt18to__string_2einner(v, 10);
        sb.val = `${sb.val}${_p}`;
        break _L;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls10join__ints(vals) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < vals.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 45);
      }
      if (i < 0 || i >= vals.len) {
        $panic();
      }
      const _p = _M0MPC13int3Int18to__string_2einner(vals.buf[i], 10);
      sb.val = `${sb.val}${_p}`;
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0MP317xiang_2dning_2dzi9moonshark3tls9TlsRecord7summary(self) {
  const _bind = self.handshake_type;
  if (_bind === undefined) {
    const _bind$2 = self.content_type;
    switch (_bind$2) {
      case 20: {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.effective_version);
        const _p = " ChangeCipherSpec";
        _string_builder.val = `${_string_builder.val}${_p}`;
        return _string_builder.val;
      }
      case 21: {
        _L: {
          const _bind$3 = self.alert_level;
          const _bind$4 = self.alert_description;
          if (_bind$3 === undefined) {
            break _L;
          } else {
            const _Some = _bind$3;
            const _lvl = _Some;
            if (_bind$4 === undefined) {
              break _L;
            } else {
              const _Some$2 = _bind$4;
              const _desc = _Some$2;
              const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, self.effective_version);
              const _p$2 = " Alert (";
              _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _lvl);
              const _p$3 = ": ";
              _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _desc);
              const _p$4 = ")";
              _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
              return _string_builder$2.val;
            }
          }
        }
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, self.effective_version);
        const _p$2 = " Alert";
        _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
        return _string_builder$2.val;
      }
      case 23: {
        const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, self.effective_version);
        const _p$3 = " Application Data (";
        _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, self.record_length);
        const _p$4 = "B)";
        _string_builder$3.val = `${_string_builder$3.val}${_p$4}`;
        return _string_builder$3.val;
      }
      default: {
        const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, self.effective_version);
        const _p$5 = " Record(";
        _string_builder$4.val = `${_string_builder$4.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$4, self.content_type);
        const _p$6 = ")";
        _string_builder$4.val = `${_string_builder$4.val}${_p$6}`;
        return _string_builder$4.val;
      }
    }
  } else {
    const _Some = _bind;
    const _x = _Some;
    switch (_x) {
      case 1: {
        const _bind$2 = self.sni;
        let sni_part;
        if (_bind$2 === undefined) {
          sni_part = "";
        } else {
          const _Some$2 = _bind$2;
          const _host = _Some$2;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = " SNI=";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _host);
          sni_part = _string_builder.val;
        }
        const _bind$3 = self.ja3_hash;
        let ja3_part;
        if (_bind$3 === undefined) {
          ja3_part = "";
        } else {
          const _Some$2 = _bind$3;
          const _h = _Some$2;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = " JA3=";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _h);
          ja3_part = _string_builder.val;
        }
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, self.effective_version);
        const _p = " ClientHello";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, sni_part);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, ja3_part);
        return _string_builder.val;
      }
      case 2: {
        const _bind$4 = self.selected_cipher;
        let c_part;
        if (_bind$4 === undefined) {
          c_part = "";
        } else {
          const _Some$2 = _bind$4;
          const _c = _Some$2;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$2 = " ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0FP317xiang_2dning_2dzi9moonshark3tls19cipher__suite__name(_c));
          c_part = _string_builder$2.val;
        }
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, self.effective_version);
        const _p$2 = " ServerHello";
        _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, c_part);
        return _string_builder$2.val;
      }
      case 11: {
        const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, self.effective_version);
        const _p$3 = " Certificate";
        _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
        return _string_builder$3.val;
      }
      case 14: {
        const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, self.effective_version);
        const _p$4 = " ServerHelloDone";
        _string_builder$4.val = `${_string_builder$4.val}${_p$4}`;
        return _string_builder$4.val;
      }
      case 16: {
        const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$5, self.effective_version);
        const _p$5 = " ClientKeyExchange";
        _string_builder$5.val = `${_string_builder$5.val}${_p$5}`;
        return _string_builder$5.val;
      }
      case 20: {
        const _string_builder$6 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$6, self.effective_version);
        const _p$6 = " Finished";
        _string_builder$6.val = `${_string_builder$6.val}${_p$6}`;
        return _string_builder$6.val;
      }
      default: {
        const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, self.effective_version);
        const _p$7 = " Handshake(";
        _string_builder$7.val = `${_string_builder$7.val}${_p$7}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$7, _x);
        const _p$8 = ")";
        _string_builder$7.val = `${_string_builder$7.val}${_p$8}`;
        return _string_builder$7.val;
      }
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls29tls__alert__description__name(code) {
  switch (code) {
    case 0: {
      return "close_notify";
    }
    case 10: {
      return "unexpected_message";
    }
    case 20: {
      return "bad_record_mac";
    }
    case 40: {
      return "handshake_failure";
    }
    case 42: {
      return "bad_certificate";
    }
    case 43: {
      return "unsupported_certificate";
    }
    case 44: {
      return "certificate_revoked";
    }
    case 45: {
      return "certificate_expired";
    }
    case 46: {
      return "certificate_unknown";
    }
    case 47: {
      return "illegal_parameter";
    }
    case 48: {
      return "unknown_ca";
    }
    case 49: {
      return "access_denied";
    }
    case 50: {
      return "decode_error";
    }
    case 70: {
      return "protocol_version";
    }
    case 71: {
      return "insufficient_security";
    }
    case 80: {
      return "internal_error";
    }
    case 112: {
      return "unrecognized_name";
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "alert_";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, code);
      return _string_builder.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls11two__digits(n) {
  const clamped = n > 99 ? 99 : n < 0 ? 0 : n;
  if (clamped < 10) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "0";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, clamped);
    return _string_builder.val;
  } else {
    return _M0MPC13int3Int18to__string_2einner(clamped, 10);
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls4hex4(v) {
  const _p = v >>> 8 & 255;
  const hi = _p & 255;
  const _p$2 = v & 255;
  const lo = _p$2 & 255;
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(hi));
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(lo));
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls15first__n__chars(s, n) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let count = 0;
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (count >= n) {
        break;
      }
      _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
      count = count + 1 | 0;
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls12compute__ja4(effective_version, sni, ciphers, exts, alpn) {
  let ver_code;
  switch (effective_version) {
    case "TLS 1.3": {
      ver_code = "13";
      break;
    }
    case "TLS 1.2": {
      ver_code = "12";
      break;
    }
    case "TLS 1.1": {
      ver_code = "11";
      break;
    }
    case "TLS 1.0": {
      ver_code = "10";
      break;
    }
    case "SSL 3.0": {
      ver_code = "s3";
      break;
    }
    default: {
      ver_code = "00";
    }
  }
  const sni_flag = sni === undefined ? "i" : "d";
  const clean_ciphers = new _M0TPB5ArrayGjE([], 0);
  const _bind = ciphers.len;
  const _bind$2 = ciphers.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const c = _bind$2[_];
      if (!_M0FP317xiang_2dning_2dzi9moonshark3tls10is__grease(c)) {
        _M0MPC15array5Array4pushGjE(clean_ciphers, c);
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const clean_exts = new _M0TPB5ArrayGjE([], 0);
  const hash_exts = new _M0TPB5ArrayGjE([], 0);
  const _bind$3 = exts.len;
  const _bind$4 = exts.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$3) {
      const e = _bind$4[_];
      if (!_M0FP317xiang_2dning_2dzi9moonshark3tls10is__grease(e)) {
        _M0MPC15array5Array4pushGjE(clean_exts, e);
        if (e !== 0 && e !== 16) {
          _M0MPC15array5Array4pushGjE(hash_exts, e);
        }
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  let alpn_tag;
  let _tmp$3;
  if (alpn.len > 0) {
    if (0 >= alpn.len) {
      $panic();
    }
    _tmp$3 = alpn.buf[0].length > 0;
  } else {
    _tmp$3 = false;
  }
  if (_tmp$3) {
    const chars = new _M0TPB5ArrayGcE([], 0);
    if (0 >= alpn.len) {
      $panic();
    }
    const _bind$5 = alpn.buf[0];
    const _bind$6 = _bind$5.length;
    let _tmp$4 = 0;
    while (true) {
      const _string_index = _tmp$4;
      if (_string_index < _bind$6) {
        let _decoded_next_string_index;
        let _decoded_char;
        _L: {
          const _bind$7 = _bind$5.charCodeAt(_string_index);
          if (_bind$7 >= 55296 && _bind$7 <= 56319 && (_string_index + 1 | 0) < _bind$6) {
            const _bind$8 = _bind$5.charCodeAt(_string_index + 1 | 0);
            if (_bind$8 >= 56320 && _bind$8 <= 57343) {
              const _tmp$5 = _string_index + 2 | 0;
              const _p = (((Math.imul(_bind$7 - 55296 | 0, 1024) | 0) + _bind$8 | 0) - 56320 | 0) + 65536 | 0;
              _decoded_next_string_index = _tmp$5;
              _decoded_char = _p;
              break _L;
            } else {
              const _tmp$5 = _string_index + 1 | 0;
              const _p = _bind$7;
              _decoded_next_string_index = _tmp$5;
              _decoded_char = _p;
              break _L;
            }
          } else {
            const _tmp$5 = _string_index + 1 | 0;
            const _p = _bind$7;
            _decoded_next_string_index = _tmp$5;
            _decoded_char = _p;
            break _L;
          }
        }
        _M0MPC15array5Array4pushGcE(chars, _decoded_char);
        _tmp$4 = _decoded_next_string_index;
        continue;
      } else {
        break;
      }
    }
    if (0 >= chars.len) {
      $panic();
    }
    const first = chars.buf[0];
    const _bind$7 = chars.len - 1 | 0;
    if (_bind$7 < 0 || _bind$7 >= chars.len) {
      $panic();
    }
    const last = chars.buf[_bind$7];
    const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0IPB13StringBuilderPB6Logger11write__char(sb, first);
    _M0IPB13StringBuilderPB6Logger11write__char(sb, last);
    alpn_tag = sb.val;
  } else {
    alpn_tag = "00";
  }
  _M0MPC15array5Array4sortGjE(clean_ciphers);
  _M0MPC15array5Array4sortGjE(hash_exts);
  const cs_sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp$4 = 0;
  while (true) {
    const i = _tmp$4;
    if (i < clean_ciphers.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(cs_sb, 44);
      }
      if (i < 0 || i >= clean_ciphers.len) {
        $panic();
      }
      const _p = _M0FP317xiang_2dning_2dzi9moonshark3tls4hex4(clean_ciphers.buf[i]);
      cs_sb.val = `${cs_sb.val}${_p}`;
      _tmp$4 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const ex_sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp$5 = 0;
  while (true) {
    const i = _tmp$5;
    if (i < hash_exts.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(ex_sb, 44);
      }
      if (i < 0 || i >= hash_exts.len) {
        $panic();
      }
      const _p = _M0FP317xiang_2dning_2dzi9moonshark3tls4hex4(hash_exts.buf[i]);
      ex_sb.val = `${ex_sb.val}${_p}`;
      _tmp$5 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  let cs_hash;
  if (clean_ciphers.len === 0) {
    cs_hash = "000000000000";
  } else {
    const h = _M0FP317xiang_2dning_2dzi9moonshark5bytes18sha256__ascii__hex(cs_sb.val);
    cs_hash = _M0FP317xiang_2dning_2dzi9moonshark3tls15first__n__chars(h, 12);
  }
  let ex_hash;
  if (hash_exts.len === 0) {
    ex_hash = "000000000000";
  } else {
    const h = _M0FP317xiang_2dning_2dzi9moonshark5bytes18sha256__ascii__hex(ex_sb.val);
    ex_hash = _M0FP317xiang_2dning_2dzi9moonshark3tls15first__n__chars(h, 12);
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "t";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, ver_code);
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, sni_flag);
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark3tls11two__digits(clean_ciphers.len));
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark3tls11two__digits(clean_exts.len));
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, alpn_tag);
  const _p$2 = "_";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, cs_hash);
  const _p$3 = "_";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, ex_hash);
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls18parse__tls__record(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark3tls16looks__like__tls(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload is not a valid TLS record"));
  }
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let content_type;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    content_type = _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let record_version;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    record_version = _ok._0;
  } else {
    return _bind$3;
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(r);
  let record_length;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    record_length = _ok._0;
  } else {
    return _bind$4;
  }
  let effective_version = _M0FP317xiang_2dning_2dzi9moonshark3tls18tls__version__name(record_version);
  let handshake_type = undefined;
  let handshake_version = undefined;
  let sni = undefined;
  const alpn = new _M0TPB5ArrayGsE([], 0);
  const cipher_suites = new _M0TPB5ArrayGjE([], 0);
  let selected_cipher = undefined;
  const extensions = new _M0TPB5ArrayGjE([], 0);
  const supported_groups = new _M0TPB5ArrayGjE([], 0);
  const ec_point_formats = new _M0TPB5ArrayGiE([], 0);
  let ja3_string = undefined;
  let ja3_hash = undefined;
  let ja4_fingerprint = undefined;
  let alert_level = undefined;
  let alert_description = undefined;
  if (content_type === 21 && (r.end - r.pos | 0) >= 2) {
    const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
    let lvl;
    if (_bind$5.$tag === 1) {
      const _ok = _bind$5;
      lvl = _ok._0;
    } else {
      return _bind$5;
    }
    const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
    let desc;
    if (_bind$6.$tag === 1) {
      const _ok = _bind$6;
      desc = _ok._0;
    } else {
      return _bind$6;
    }
    let _tmp;
    if (lvl === 2) {
      _tmp = "Fatal";
    } else {
      if (lvl === 1) {
        _tmp = "Warning";
      } else {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "Level(";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, lvl);
        const _p$2 = ")";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _tmp = _string_builder.val;
      }
    }
    alert_level = _tmp;
    alert_description = _M0FP317xiang_2dning_2dzi9moonshark3tls29tls__alert__description__name(desc);
  } else {
    if (content_type === 22 && (r.end - r.pos | 0) >= 4) {
      const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
      let hs_type;
      if (_bind$5.$tag === 1) {
        const _ok = _bind$5;
        hs_type = _ok._0;
      } else {
        return _bind$5;
      }
      const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u24__be(r);
      let hs_len;
      if (_bind$6.$tag === 1) {
        const _ok = _bind$6;
        hs_len = _ok._0;
      } else {
        return _bind$6;
      }
      handshake_type = hs_type;
      const hs_avail = hs_len < (r.end - r.pos | 0) ? hs_len : r.end - r.pos | 0;
      const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11sub__reader(r, hs_avail);
      let hs;
      if (_bind$7.$tag === 1) {
        const _ok = _bind$7;
        hs = _ok._0;
      } else {
        return _bind$7;
      }
      if (hs_type === 1 && (hs.end - hs.pos | 0) >= 38) {
        const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(hs);
        let client_ver;
        if (_bind$8.$tag === 1) {
          const _ok = _bind$8;
          client_ver = _ok._0;
        } else {
          return _bind$8;
        }
        handshake_version = client_ver;
        effective_version = _M0FP317xiang_2dning_2dzi9moonshark3tls18tls__version__name(client_ver);
        const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(hs, 32);
        if (_bind$9.$tag === 1) {
          const _ok = _bind$9;
          _ok._0;
        } else {
          return _bind$9;
        }
        const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(hs);
        let sid_len;
        if (_bind$10.$tag === 1) {
          const _ok = _bind$10;
          sid_len = _ok._0;
        } else {
          return _bind$10;
        }
        if ((hs.end - hs.pos | 0) >= sid_len) {
          const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(hs, sid_len);
          if (_bind$11.$tag === 1) {
            const _ok = _bind$11;
            _ok._0;
          } else {
            return _bind$11;
          }
        }
        if ((hs.end - hs.pos | 0) >= 2) {
          const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(hs);
          let cs_len;
          if (_bind$11.$tag === 1) {
            const _ok = _bind$11;
            cs_len = _ok._0;
          } else {
            return _bind$11;
          }
          const cs_count = cs_len / 2 | 0;
          let _tmp = 0;
          while (true) {
            const _i = _tmp;
            if (_i < cs_count) {
              if ((hs.end - hs.pos | 0) < 2) {
                break;
              }
              const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(hs);
              let _tmp$2;
              if (_bind$12.$tag === 1) {
                const _ok = _bind$12;
                _tmp$2 = _ok._0;
              } else {
                return _bind$12;
              }
              _M0MPC15array5Array4pushGjE(cipher_suites, _tmp$2);
              _tmp = _i + 1 | 0;
              continue;
            } else {
              break;
            }
          }
        }
        if ((hs.end - hs.pos | 0) >= 1) {
          const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(hs);
          let comp_len;
          if (_bind$11.$tag === 1) {
            const _ok = _bind$11;
            comp_len = _ok._0;
          } else {
            return _bind$11;
          }
          if ((hs.end - hs.pos | 0) >= comp_len) {
            const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(hs, comp_len);
            if (_bind$12.$tag === 1) {
              const _ok = _bind$12;
              _ok._0;
            } else {
              return _bind$12;
            }
          }
        }
        if ((hs.end - hs.pos | 0) >= 2) {
          const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(hs);
          let ext_total;
          if (_bind$11.$tag === 1) {
            const _ok = _bind$11;
            ext_total = _ok._0;
          } else {
            return _bind$11;
          }
          const ext_avail = ext_total < (hs.end - hs.pos | 0) ? ext_total : hs.end - hs.pos | 0;
          const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11sub__reader(hs, ext_avail);
          let exts;
          if (_bind$12.$tag === 1) {
            const _ok = _bind$12;
            exts = _ok._0;
          } else {
            return _bind$12;
          }
          while (true) {
            if ((exts.end - exts.pos | 0) >= 4) {
              const _bind$13 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(exts);
              let ext_type;
              if (_bind$13.$tag === 1) {
                const _ok = _bind$13;
                ext_type = _ok._0;
              } else {
                return _bind$13;
              }
              const _bind$14 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(exts);
              let ext_len;
              if (_bind$14.$tag === 1) {
                const _ok = _bind$14;
                ext_len = _ok._0;
              } else {
                return _bind$14;
              }
              _M0MPC15array5Array4pushGjE(extensions, ext_type);
              if ((exts.end - exts.pos | 0) < ext_len) {
                break;
              }
              const _bind$15 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11sub__reader(exts, ext_len);
              let body;
              if (_bind$15.$tag === 1) {
                const _ok = _bind$15;
                body = _ok._0;
              } else {
                return _bind$15;
              }
              switch (ext_type) {
                case 0: {
                  if ((body.end - body.pos | 0) >= 5) {
                    const _bind$16 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(body);
                    if (_bind$16.$tag === 1) {
                      const _ok = _bind$16;
                      _ok._0;
                    } else {
                      return _bind$16;
                    }
                    const _bind$17 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(body);
                    let name_type;
                    if (_bind$17.$tag === 1) {
                      const _ok = _bind$17;
                      name_type = _ok._0;
                    } else {
                      return _bind$17;
                    }
                    const _bind$18 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(body);
                    let name_len;
                    if (_bind$18.$tag === 1) {
                      const _ok = _bind$18;
                      name_len = _ok._0;
                    } else {
                      return _bind$18;
                    }
                    if (name_type === 0 && (body.end - body.pos | 0) >= name_len) {
                      const off = body.pos;
                      sni = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, off, name_len);
                    }
                  }
                  break;
                }
                case 10: {
                  if ((body.end - body.pos | 0) >= 2) {
                    const _bind$16 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(body);
                    let g_len;
                    if (_bind$16.$tag === 1) {
                      const _ok = _bind$16;
                      g_len = _ok._0;
                    } else {
                      return _bind$16;
                    }
                    const g_cnt = g_len / 2 | 0;
                    let _tmp = 0;
                    while (true) {
                      const _i = _tmp;
                      if (_i < g_cnt) {
                        if ((body.end - body.pos | 0) < 2) {
                          break;
                        }
                        const _bind$17 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(body);
                        let _tmp$2;
                        if (_bind$17.$tag === 1) {
                          const _ok = _bind$17;
                          _tmp$2 = _ok._0;
                        } else {
                          return _bind$17;
                        }
                        _M0MPC15array5Array4pushGjE(supported_groups, _tmp$2);
                        _tmp = _i + 1 | 0;
                        continue;
                      } else {
                        break;
                      }
                    }
                  }
                  break;
                }
                case 11: {
                  if ((body.end - body.pos | 0) >= 1) {
                    const _bind$16 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(body);
                    let f_len;
                    if (_bind$16.$tag === 1) {
                      const _ok = _bind$16;
                      f_len = _ok._0;
                    } else {
                      return _bind$16;
                    }
                    let _tmp = 0;
                    while (true) {
                      const _i = _tmp;
                      if (_i < f_len) {
                        if ((body.end - body.pos | 0) < 1) {
                          break;
                        }
                        const _bind$17 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(body);
                        let _tmp$2;
                        if (_bind$17.$tag === 1) {
                          const _ok = _bind$17;
                          _tmp$2 = _ok._0;
                        } else {
                          return _bind$17;
                        }
                        _M0MPC15array5Array4pushGiE(ec_point_formats, _tmp$2);
                        _tmp = _i + 1 | 0;
                        continue;
                      } else {
                        break;
                      }
                    }
                  }
                  break;
                }
                case 16: {
                  if ((body.end - body.pos | 0) >= 2) {
                    const _bind$16 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(body);
                    if (_bind$16.$tag === 1) {
                      const _ok = _bind$16;
                      _ok._0;
                    } else {
                      return _bind$16;
                    }
                    while (true) {
                      if ((body.end - body.pos | 0) >= 1) {
                        const _bind$17 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(body);
                        let plen;
                        if (_bind$17.$tag === 1) {
                          const _ok = _bind$17;
                          plen = _ok._0;
                        } else {
                          return _bind$17;
                        }
                        if ((body.end - body.pos | 0) < plen) {
                          break;
                        }
                        const off = body.pos;
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(alpn, _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(data, off, plen));
                        const _bind$18 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(body, plen);
                        if (_bind$18.$tag === 1) {
                          const _ok = _bind$18;
                          _ok._0;
                        } else {
                          return _bind$18;
                        }
                        continue;
                      } else {
                        break;
                      }
                    }
                  }
                  break;
                }
                case 43: {
                  if ((body.end - body.pos | 0) >= 1) {
                    const _bind$16 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(body);
                    let v_len;
                    if (_bind$16.$tag === 1) {
                      const _ok = _bind$16;
                      v_len = _ok._0;
                    } else {
                      return _bind$16;
                    }
                    const v_cnt = v_len / 2 | 0;
                    let _tmp = 0;
                    while (true) {
                      const _i = _tmp;
                      if (_i < v_cnt) {
                        if ((body.end - body.pos | 0) < 2) {
                          break;
                        }
                        const _bind$17 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(body);
                        let v;
                        if (_bind$17.$tag === 1) {
                          const _ok = _bind$17;
                          v = _ok._0;
                        } else {
                          return _bind$17;
                        }
                        if (v === 772) {
                          effective_version = "TLS 1.3";
                        }
                        _tmp = _i + 1 | 0;
                        continue;
                      } else {
                        break;
                      }
                    }
                  }
                  break;
                }
              }
              continue;
            } else {
              break;
            }
          }
        }
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGjE(_string_builder, client_ver);
        const _p = ",";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark3tls19join__u16__filtered(cipher_suites));
        const _p$2 = ",";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark3tls19join__u16__filtered(extensions));
        const _p$3 = ",";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark3tls19join__u16__filtered(supported_groups));
        const _p$4 = ",";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark3tls10join__ints(ec_point_formats));
        const j_str = _string_builder.val;
        ja3_string = j_str;
        ja3_hash = _M0FP317xiang_2dning_2dzi9moonshark5bytes15md5__ascii__hex(j_str);
        ja4_fingerprint = _M0FP317xiang_2dning_2dzi9moonshark3tls12compute__ja4(effective_version, sni, cipher_suites, extensions, alpn);
      } else {
        if (hs_type === 2 && (hs.end - hs.pos | 0) >= 38) {
          const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(hs);
          let srv_ver;
          if (_bind$8.$tag === 1) {
            const _ok = _bind$8;
            srv_ver = _ok._0;
          } else {
            return _bind$8;
          }
          handshake_version = srv_ver;
          effective_version = _M0FP317xiang_2dning_2dzi9moonshark3tls18tls__version__name(srv_ver);
          const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(hs, 32);
          if (_bind$9.$tag === 1) {
            const _ok = _bind$9;
            _ok._0;
          } else {
            return _bind$9;
          }
          const _bind$10 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(hs);
          let sid_len;
          if (_bind$10.$tag === 1) {
            const _ok = _bind$10;
            sid_len = _ok._0;
          } else {
            return _bind$10;
          }
          if ((hs.end - hs.pos | 0) >= sid_len) {
            const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(hs, sid_len);
            if (_bind$11.$tag === 1) {
              const _ok = _bind$11;
              _ok._0;
            } else {
              return _bind$11;
            }
          }
          if ((hs.end - hs.pos | 0) >= 2) {
            const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(hs);
            let _tmp;
            if (_bind$11.$tag === 1) {
              const _ok = _bind$11;
              _tmp = _ok._0;
            } else {
              return _bind$11;
            }
            selected_cipher = _tmp;
          }
          if ((hs.end - hs.pos | 0) >= 1) {
            const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(hs, 1);
            if (_bind$11.$tag === 1) {
              const _ok = _bind$11;
              _ok._0;
            } else {
              return _bind$11;
            }
          }
          if ((hs.end - hs.pos | 0) >= 2) {
            const _bind$11 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(hs);
            let ext_total;
            if (_bind$11.$tag === 1) {
              const _ok = _bind$11;
              ext_total = _ok._0;
            } else {
              return _bind$11;
            }
            const ext_avail = ext_total < (hs.end - hs.pos | 0) ? ext_total : hs.end - hs.pos | 0;
            const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11sub__reader(hs, ext_avail);
            let exts;
            if (_bind$12.$tag === 1) {
              const _ok = _bind$12;
              exts = _ok._0;
            } else {
              return _bind$12;
            }
            while (true) {
              if ((exts.end - exts.pos | 0) >= 4) {
                const _bind$13 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(exts);
                let ext_type;
                if (_bind$13.$tag === 1) {
                  const _ok = _bind$13;
                  ext_type = _ok._0;
                } else {
                  return _bind$13;
                }
                const _bind$14 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(exts);
                let ext_len;
                if (_bind$14.$tag === 1) {
                  const _ok = _bind$14;
                  ext_len = _ok._0;
                } else {
                  return _bind$14;
                }
                _M0MPC15array5Array4pushGjE(extensions, ext_type);
                if ((exts.end - exts.pos | 0) < ext_len) {
                  break;
                }
                const _bind$15 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11sub__reader(exts, ext_len);
                let body;
                if (_bind$15.$tag === 1) {
                  const _ok = _bind$15;
                  body = _ok._0;
                } else {
                  return _bind$15;
                }
                if (ext_type === 43 && (body.end - body.pos | 0) >= 2) {
                  const _bind$16 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u16__be(body);
                  let v;
                  if (_bind$16.$tag === 1) {
                    const _ok = _bind$16;
                    v = _ok._0;
                  } else {
                    return _bind$16;
                  }
                  if (v === 772) {
                    effective_version = "TLS 1.3";
                  }
                }
                continue;
              } else {
                break;
              }
            }
          }
        }
      }
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark3tls9TlsRecord(content_type, record_version, record_length, handshake_type, handshake_version, effective_version, sni, alpn, cipher_suites, selected_cipher, extensions, supported_groups, ec_point_formats, ja3_string, ja3_hash, ja4_fingerprint, alert_level, alert_description, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls17build__tls__alert(level, description) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(7);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, 21);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 771);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 2);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, level);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w, description);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls23looks__like__quic__long(data, offset, len) {
  if (len < 7 || (offset < 0 || (offset + len | 0) > data.length)) {
    return false;
  }
  const first = offset >>> 0 < data.length ? data[offset] : $oob();
  if ((first & 192) !== 192) {
    return false;
  }
  const _tmp = offset + 1 | 0;
  const _p = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
  const _tmp$2 = _p << 24;
  const _tmp$3 = offset + 2 | 0;
  const _p$2 = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
  const _tmp$4 = _tmp$2 | _p$2 << 16;
  const _tmp$5 = offset + 3 | 0;
  const _p$3 = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
  const _tmp$6 = _tmp$4 | _p$3 << 8;
  const _tmp$7 = offset + 4 | 0;
  const _p$4 = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
  const ver = _tmp$6 | _p$4;
  return ver === 1 || ver === 1798521807;
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls25parse__quic__long__header(data, offset, len) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark3tls23looks__like__quic__long(data, offset, len)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(offset, "payload is not a valid QUIC v1/v2 long header"));
  }
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11from__range(data, offset, len);
  let r;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    r = _ok._0;
  } else {
    return _bind;
  }
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let first;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    first = _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
  let version;
  if (_bind$3.$tag === 1) {
    const _ok = _bind$3;
    version = _ok._0;
  } else {
    return _bind$3;
  }
  let version_name;
  switch (version) {
    case 1: {
      version_name = "QUIC v1";
      break;
    }
    case 1798521807: {
      version_name = "QUIC v2";
      break;
    }
    default: {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "QUIC(0x";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGjE(_string_builder, version);
      const _p$2 = ")";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      version_name = _string_builder.val;
    }
  }
  const ptype_bits = first >> 4 & 3;
  let packet_type;
  switch (ptype_bits) {
    case 0: {
      packet_type = "Initial";
      break;
    }
    case 1: {
      packet_type = "0-RTT";
      break;
    }
    case 2: {
      packet_type = "Handshake";
      break;
    }
    default: {
      packet_type = "Retry";
    }
  }
  const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let dcid_len;
  if (_bind$4.$tag === 1) {
    const _ok = _bind$4;
    dcid_len = _ok._0;
  } else {
    return _bind$4;
  }
  const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(r, dcid_len);
  let dcid;
  if (_bind$5.$tag === 1) {
    const _ok = _bind$5;
    dcid = _ok._0;
  } else {
    return _bind$5;
  }
  const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
  let scid_len;
  if (_bind$6.$tag === 1) {
    const _ok = _bind$6;
    scid_len = _ok._0;
  } else {
    return _bind$6;
  }
  const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(r, scid_len);
  let scid;
  if (_bind$7.$tag === 1) {
    const _ok = _bind$7;
    scid = _ok._0;
  } else {
    return _bind$7;
  }
  let token_len = 0;
  if (ptype_bits === 0 && (r.end - r.pos | 0) >= 1) {
    const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
    let b0;
    if (_bind$8.$tag === 1) {
      const _ok = _bind$8;
      b0 = _ok._0;
    } else {
      return _bind$8;
    }
    const prefix = b0 >> 6 & 3;
    let _tmp;
    switch (prefix) {
      case 0: {
        _tmp = b0 & 63;
        break;
      }
      case 1: {
        if ((r.end - r.pos | 0) >= 1) {
          const _tmp$2 = (b0 & 63) << 8;
          const _bind$9 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u8__int(r);
          let _tmp$3;
          if (_bind$9.$tag === 1) {
            const _ok = _bind$9;
            _tmp$3 = _ok._0;
          } else {
            return _bind$9;
          }
          _tmp = _tmp$2 | _tmp$3;
        } else {
          _tmp = 0;
        }
        break;
      }
      default: {
        _tmp = 0;
      }
    }
    token_len = _tmp;
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeader(packet_type, version, version_name, _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(dcid), _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(scid), token_len, offset, len));
}
function _M0FP317xiang_2dning_2dzi9moonshark3tls33build__tls__client__hello_2einner(sni, alpn_protos, ciphers, groups, include_grease) {
  const exts = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(128);
  if (include_grease) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 2570);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 0);
  }
  const sni_len = sni.length;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, sni_len + 5 | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, sni_len + 3 | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(exts, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, sni_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(exts, sni);
  const grp_body_len = (Math.imul(groups.len, 2) | 0) + (include_grease ? 2 : 0) | 0;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 10);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, grp_body_len + 2 | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, grp_body_len);
  if (include_grease) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 6682);
  }
  const _bind = groups.len;
  const _bind$2 = groups.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const g = _bind$2[_];
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, g);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 11);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 2);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(exts, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(exts, 0);
  if (alpn_protos.len > 0) {
    const alpn_buf = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(256);
    const _bind$3 = alpn_protos.len;
    const _bind$4 = alpn_protos.buf;
    let _tmp$2 = 0;
    while (true) {
      const _ = _tmp$2;
      if (_ < _bind$3) {
        const p = _bind$4[_];
        _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(alpn_buf, p.length);
        _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(alpn_buf, p);
        _tmp$2 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    const ab = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(alpn_buf);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 16);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, ab.length + 2 | 0);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, ab.length);
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(exts, ab);
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 43);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 5);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(exts, 4);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 772);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 771);
  const ext_bytes = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(exts);
  const body = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(128 + ext_bytes.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, 771);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(body, 32);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  const cs_count = ciphers.len + (include_grease ? 1 : 0) | 0;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, Math.imul(cs_count, 2) | 0);
  if (include_grease) {
    _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, 10794);
  }
  const _bind$3 = ciphers.len;
  const _bind$4 = ciphers.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$3) {
      const c = _bind$4[_];
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, c);
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, ext_bytes.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(body, ext_bytes);
  const body_bytes = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(body);
  const rec = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(9 + body_bytes.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(rec, 22);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(rec, 769);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(rec, 4 + body_bytes.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(rec, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u24__be(rec, body_bytes.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(rec, body_bytes);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(rec);
}
function _M0FP317xiang_2dning_2dzi9moonshark6packet20format__tcp__options(opts) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < opts.len) {
      if (i > 0) {
        const _p = ", ";
        sb.val = `${sb.val}${_p}`;
      }
      if (i < 0 || i >= opts.len) {
        $panic();
      }
      const _bind = opts.buf[i];
      switch (_bind.$tag) {
        case 0: {
          const _Mss = _bind;
          const _v = _Mss._0;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "MSS=";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder, _v);
          const _p$2 = _string_builder.val;
          sb.val = `${sb.val}${_p$2}`;
          break;
        }
        case 1: {
          const _WindowScale = _bind;
          const _s = _WindowScale._0;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "WS=";
          _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _s);
          const _p$4 = _string_builder$2.val;
          sb.val = `${sb.val}${_p$4}`;
          break;
        }
        case 2: {
          const _p$5 = "SACK_PERM";
          sb.val = `${sb.val}${_p$5}`;
          break;
        }
        case 3: {
          const _Sack = _bind;
          const _blocks = _Sack._0;
          const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$6 = "SACK(";
          _string_builder$3.val = `${_string_builder$3.val}${_p$6}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, _blocks.len);
          const _p$7 = " blocks)";
          _string_builder$3.val = `${_string_builder$3.val}${_p$7}`;
          const _p$8 = _string_builder$3.val;
          sb.val = `${sb.val}${_p$8}`;
          break;
        }
        case 4: {
          const _Timestamp = _bind;
          const _tsval = _Timestamp._0;
          const _tsecr = _Timestamp._1;
          const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$9 = "TSval=";
          _string_builder$4.val = `${_string_builder$4.val}${_p$9}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$4, _tsval);
          const _p$10 = " TSecr=";
          _string_builder$4.val = `${_string_builder$4.val}${_p$10}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$4, _tsecr);
          const _p$11 = _string_builder$4.val;
          sb.val = `${sb.val}${_p$11}`;
          break;
        }
        default: {
          const _Unknown = _bind;
          const _kind = _Unknown._0;
          const _len = _Unknown._1;
          const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$12 = "Opt(";
          _string_builder$5.val = `${_string_builder$5.val}${_p$12}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$5, _kind);
          const _p$13 = ", ";
          _string_builder$5.val = `${_string_builder$5.val}${_p$13}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$5, _len);
          const _p$14 = "B)";
          _string_builder$5.val = `${_string_builder$5.val}${_p$14}`;
          const _p$15 = _string_builder$5.val;
          sb.val = `${sb.val}${_p$15}`;
        }
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark6packet11dissect__l4(data, proto, offset, len, v4_src, v4_dst, v6_src, v6_dst, layers, on_result) {
  if (proto === 1 || proto === 58) {
    const is_v6 = proto === 58;
    let res;
    let _try_err;
    _L: {
      _L$2: {
        const _bind = _M0FP317xiang_2dning_2dzi9moonshark2l319parse__icmp_2einner(data, offset, len, is_v6, v6_src, v6_dst);
        let _tmp;
        if (_bind.$tag === 1) {
          const _ok = _bind;
          _tmp = _ok._0;
        } else {
          const _err = _bind;
          _try_err = _err._0;
          break _L$2;
        }
        res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp);
        break _L;
      }
      res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310IcmpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err);
    }
    if (res.$tag === 1) {
      const _Ok = res;
      const _ic = _Ok._0;
      const pname = is_v6 ? "ICMPv6" : "ICMP";
      const _tmp = _M0MP317xiang_2dning_2dzi9moonshark2l310IcmpPacket7summary(_ic);
      const _tmp$2 = _ic.offset;
      const _tmp$3 = _ic.length;
      const _tmp$4 = { _0: "Type", _1: _M0MPC13int3Int18to__string_2einner(_ic.icmp_type, 10) };
      const _tmp$5 = { _0: "Code", _1: _M0MPC13int3Int18to__string_2einner(_ic.code, 10) };
      let _tmp$6;
      if (_ic.checksum_valid) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "0x";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder, _ic.checksum);
        const _p$2 = " [valid]";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _tmp$6 = _string_builder.val;
      } else {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "0x";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder, _ic.checksum);
        const _p$2 = " [INVALID]";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _tmp$6 = _string_builder.val;
      }
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer(pname, _tmp, _tmp$2, _tmp$3, new _M0TPB5ArrayGUssEE([_tmp$4, _tmp$5, { _0: "Checksum", _1: _tmp$6 }, { _0: "Summary", _1: _M0MP317xiang_2dning_2dzi9moonshark2l310IcmpPacket7summary(_ic) }], 4)));
      on_result(pname, _M0MP317xiang_2dning_2dzi9moonshark2l310IcmpPacket7summary(_ic), _ic, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined);
      return;
    } else {
      return;
    }
  } else {
    if (proto === 6) {
      let res;
      let _try_err;
      _L: {
        _L$2: {
          const _bind = _M0FP317xiang_2dning_2dzi9moonshark2l418parse__tcp_2einner(data, offset, len, v4_src, v4_dst);
          let _tmp;
          if (_bind.$tag === 1) {
            const _ok = _bind;
            _tmp = _ok._0;
          } else {
            const _err = _bind;
            _try_err = _err._0;
            break _L$2;
          }
          res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp);
          break _L;
        }
        res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l410TcpSegmentRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err);
      }
      if (res.$tag === 1) {
        const _Ok = res;
        const _tcp = _Ok._0;
        const _tmp = { _0: "Source Port", _1: _M0MPC14uint4UInt18to__string_2einner(_tcp.src_port, 10) };
        const _tmp$2 = { _0: "Destination Port", _1: _M0MPC14uint4UInt18to__string_2einner(_tcp.dst_port, 10) };
        const _tmp$3 = { _0: "Sequence Number", _1: _M0MPC14uint4UInt18to__string_2einner(_tcp.seq, 10) };
        const _tmp$4 = { _0: "Acknowledgment Number", _1: _M0MPC14uint4UInt18to__string_2einner(_tcp.ack, 10) };
        const _tmp$5 = { _0: "Flags", _1: _M0MP317xiang_2dning_2dzi9moonshark2l48TcpFlags5label(_tcp.flags) };
        const _tmp$6 = { _0: "Window Size", _1: _M0MPC14uint4UInt18to__string_2einner(_tcp.window, 10) };
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, _tcp.payload_len);
        const _p = " bytes";
        _string_builder.val = `${_string_builder.val}${_p}`;
        const tcp_fields = new _M0TPB5ArrayGUssEE([_tmp, _tmp$2, _tmp$3, _tmp$4, _tmp$5, _tmp$6, { _0: "Payload Length", _1: _string_builder.val }], 7);
        const _bind = _tcp.checksum_valid;
        if (_bind === -1) {
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$2 = "0x";
          _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.checksum);
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tcp_fields, { _0: "Checksum", _1: _string_builder$2.val });
        } else {
          const _Some = _bind;
          const _x = _Some;
          if (_x === true) {
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$2 = "0x";
            _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.checksum);
            const _p$3 = " [valid]";
            _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tcp_fields, { _0: "Checksum", _1: _string_builder$2.val });
          } else {
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$2 = "0x";
            _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.checksum);
            const _p$3 = " [INVALID]";
            _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tcp_fields, { _0: "Checksum", _1: _string_builder$2.val });
          }
        }
        if (_tcp.options.len > 0) {
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tcp_fields, { _0: "Options", _1: _M0FP317xiang_2dning_2dzi9moonshark6packet20format__tcp__options(_tcp.options) });
        }
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.src_port);
        const _p$2 = " -> ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.dst_port);
        const _p$3 = " ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0MP317xiang_2dning_2dzi9moonshark2l48TcpFlags5label(_tcp.flags));
        const _p$4 = " Seq=";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.seq);
        const _p$5 = " Ack=";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.ack);
        const _p$6 = " Win=";
        _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, _tcp.window);
        const _p$7 = " Len=";
        _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _tcp.payload_len);
        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("TCP", _string_builder$2.val, _tcp.header_offset, _tcp.header_len, tcp_fields));
        let top_proto = "TCP";
        const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _tcp.src_port);
        const _p$8 = " -> ";
        _string_builder$3.val = `${_string_builder$3.val}${_p$8}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _tcp.dst_port);
        const _p$9 = " ";
        _string_builder$3.val = `${_string_builder$3.val}${_p$9}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, _M0MP317xiang_2dning_2dzi9moonshark2l48TcpFlags5label(_tcp.flags));
        const _p$10 = " Seq=";
        _string_builder$3.val = `${_string_builder$3.val}${_p$10}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _tcp.seq);
        const _p$11 = " Ack=";
        _string_builder$3.val = `${_string_builder$3.val}${_p$11}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _tcp.ack);
        const _p$12 = " Win=";
        _string_builder$3.val = `${_string_builder$3.val}${_p$12}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _tcp.window);
        const _p$13 = " Len=";
        _string_builder$3.val = `${_string_builder$3.val}${_p$13}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, _tcp.payload_len);
        let top_info = _string_builder$3.val;
        let http_opt = undefined;
        let http2_opt = undefined;
        let ws_opt = undefined;
        let tls_opt = undefined;
        let redis_opt = undefined;
        let postgres_opt = undefined;
        let ssh_opt = undefined;
        let mysql_opt = undefined;
        let mqtt_opt = undefined;
        let grpc_opt = undefined;
        if (_tcp.payload_len > 0) {
          if (_M0FP317xiang_2dning_2dzi9moonshark3tls16looks__like__tls(data, _tcp.payload_offset, _tcp.payload_len)) {
            let tls_res;
            let _try_err$2;
            _L$2: {
              _L$3: {
                const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark3tls18parse__tls__record(data, _tcp.payload_offset, _tcp.payload_len);
                let _tmp$7;
                if (_bind$2.$tag === 1) {
                  const _ok = _bind$2;
                  _tmp$7 = _ok._0;
                } else {
                  const _err = _bind$2;
                  _try_err$2 = _err._0;
                  break _L$3;
                }
                tls_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                break _L$2;
              }
              tls_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls9TlsRecordRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
            }
            if (tls_res.$tag === 1) {
              const _Ok$2 = tls_res;
              const _tl = _Ok$2._0;
              tls_opt = _tl;
              top_proto = "TLS";
              top_info = _M0MP317xiang_2dning_2dzi9moonshark3tls9TlsRecord7summary(_tl);
              const _tmp$7 = { _0: "Version", _1: _tl.effective_version };
              const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              _M0MPB13StringBuilder13write__objectGiE(_string_builder$4, _tl.record_length);
              const _p$14 = " bytes";
              _string_builder$4.val = `${_string_builder$4.val}${_p$14}`;
              const tfields = new _M0TPB5ArrayGUssEE([_tmp$7, { _0: "Record Length", _1: _string_builder$4.val }], 2);
              const _bind$2 = _tl.sni;
              if (_bind$2 === undefined) {
              } else {
                const _Some = _bind$2;
                const _s = _Some;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "SNI", _1: _s });
              }
              if (_tl.alpn.len > 0) {
                const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                let _tmp$8 = 0;
                while (true) {
                  const i = _tmp$8;
                  if (i < _tl.alpn.len) {
                    if (i > 0) {
                      const _p$15 = ", ";
                      sb.val = `${sb.val}${_p$15}`;
                    }
                    const _bind$3 = _tl.alpn;
                    if (i < 0 || i >= _bind$3.len) {
                      $panic();
                    }
                    const _p$15 = _bind$3.buf[i];
                    sb.val = `${sb.val}${_p$15}`;
                    _tmp$8 = i + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "ALPN", _1: sb.val });
              }
              const _bind$3 = _tl.selected_cipher;
              if (_bind$3 === undefined) {
              } else {
                const _Some = _bind$3;
                const _c = _Some;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "Selected Cipher", _1: _M0FP317xiang_2dning_2dzi9moonshark3tls19cipher__suite__name(_c) });
              }
              const _bind$4 = _tl.ja3_hash;
              if (_bind$4 === undefined) {
              } else {
                const _Some = _bind$4;
                const _h = _Some;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "JA3 Fingerprint", _1: _h });
              }
              const _bind$5 = _tl.ja3_string;
              if (_bind$5 === undefined) {
              } else {
                const _Some = _bind$5;
                const _js = _Some;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "JA3 String", _1: _js });
              }
              const _bind$6 = _tl.ja4_fingerprint;
              if (_bind$6 === undefined) {
              } else {
                const _Some = _bind$6;
                const _j4 = _Some;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "JA4 Fingerprint", _1: _j4 });
              }
              const _bind$7 = _tl.alert_level;
              if (_bind$7 === undefined) {
              } else {
                const _Some = _bind$7;
                const _al = _Some;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "Alert Level", _1: _al });
              }
              const _bind$8 = _tl.alert_description;
              if (_bind$8 === undefined) {
              } else {
                const _Some = _bind$8;
                const _ad = _Some;
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tfields, { _0: "Alert Description", _1: _ad });
              }
              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("TLS", _M0MP317xiang_2dning_2dzi9moonshark3tls9TlsRecord7summary(_tl), _tl.offset, _tl.length, tfields));
            }
          } else {
            if (_M0FP317xiang_2dning_2dzi9moonshark4http17looks__like__http(data, _tcp.payload_offset, _tcp.payload_len)) {
              let http_res;
              let _try_err$2;
              _L$2: {
                _L$3: {
                  const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark4http11parse__http(data, _tcp.payload_offset, _tcp.payload_len);
                  let _tmp$7;
                  if (_bind$2.$tag === 1) {
                    const _ok = _bind$2;
                    _tmp$7 = _ok._0;
                  } else {
                    const _err = _bind$2;
                    _try_err$2 = _err._0;
                    break _L$3;
                  }
                  http_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                  break _L$2;
                }
                http_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http11HttpMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
              }
              if (http_res.$tag === 1) {
                const _Ok$2 = http_res;
                const _h = _Ok$2._0;
                http_opt = _h;
                top_proto = "HTTP";
                top_info = _M0MP317xiang_2dning_2dzi9moonshark4http11HttpMessage7summary(_h);
                const hfields = new _M0TPB5ArrayGUssEE([], 0);
                if (_h.is_request) {
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(hfields, { _0: "Method", _1: _h.method_name });
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(hfields, { _0: "URI", _1: _h.uri });
                } else {
                  const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                  _M0MPB13StringBuilder13write__objectGiE(_string_builder$4, _h.status_code);
                  const _p$14 = " ";
                  _string_builder$4.val = `${_string_builder$4.val}${_p$14}`;
                  _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _h.reason);
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(hfields, { _0: "Status", _1: _string_builder$4.val });
                }
                const _bind$2 = _h.headers;
                const _bind$3 = _bind$2.len;
                const _bind$4 = _bind$2.buf;
                let _tmp$7 = 0;
                while (true) {
                  const _ = _tmp$7;
                  if (_ < _bind$3) {
                    const kv = _bind$4[_];
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(hfields, { _0: kv._0, _1: kv._1 });
                    _tmp$7 = _ + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                if (_h.body_preview.length > 0) {
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(hfields, { _0: "Body Preview", _1: _h.body_preview });
                }
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("HTTP", _M0MP317xiang_2dning_2dzi9moonshark4http11HttpMessage7summary(_h), _h.offset, _h.length, hfields));
              }
            } else {
              if (_M0FP317xiang_2dning_2dzi9moonshark4http18looks__like__http2(data, _tcp.payload_offset, _tcp.payload_len)) {
                let h2_res;
                let _try_err$2;
                _L$2: {
                  _L$3: {
                    const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark4http19parse__http2__frame(data, _tcp.payload_offset, _tcp.payload_len);
                    let _tmp$7;
                    if (_bind$2.$tag === 1) {
                      const _ok = _bind$2;
                      _tmp$7 = _ok._0;
                    } else {
                      const _err = _bind$2;
                      _try_err$2 = _err._0;
                      break _L$3;
                    }
                    h2_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                    break _L$2;
                  }
                  h2_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http10Http2FrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                }
                if (h2_res.$tag === 1) {
                  const _Ok$2 = h2_res;
                  const _h2 = _Ok$2._0;
                  http2_opt = _h2;
                  top_proto = "HTTP2";
                  top_info = _M0MP317xiang_2dning_2dzi9moonshark4http10Http2Frame7summary(_h2);
                  const _tmp$7 = { _0: "Frame Type", _1: _h2.frame_type_name };
                  const _tmp$8 = { _0: "Stream ID", _1: _M0MPC14uint4UInt18to__string_2einner(_h2.stream_id, 10) };
                  const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                  const _p$14 = "0x";
                  _string_builder$4.val = `${_string_builder$4.val}${_p$14}`;
                  _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(_h2.flags & 255));
                  const _tmp$9 = { _0: "Flags", _1: _string_builder$4.val };
                  const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                  _M0MPB13StringBuilder13write__objectGiE(_string_builder$5, _h2.payload_len);
                  const _p$15 = " bytes";
                  _string_builder$5.val = `${_string_builder$5.val}${_p$15}`;
                  const _tmp$10 = { _0: "Payload Length", _1: _string_builder$5.val };
                  const _p$16 = _h2.has_preface;
                  const h2fields = new _M0TPB5ArrayGUssEE([_tmp$7, _tmp$8, _tmp$9, _tmp$10, { _0: "Connection Preface", _1: _p$16 ? "true" : "false" }], 5);
                  const _bind$2 = _h2.error_name;
                  if (_bind$2 === undefined) {
                  } else {
                    const _Some = _bind$2;
                    const _en = _Some;
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(h2fields, { _0: "Error Code", _1: _en });
                  }
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("HTTP/2", _M0MP317xiang_2dning_2dzi9moonshark4http10Http2Frame7summary(_h2), _h2.offset, _h2.length, h2fields));
                  if (_h2.frame_type === 0 && _h2.payload_len >= 6) {
                    const grpc_off = (_h2.has_preface ? _tcp.payload_offset + 24 | 0 : _tcp.payload_offset) + 9 | 0;
                    if (_M0FP317xiang_2dning_2dzi9moonshark5cloud26looks__like__grpc__payload(data, grpc_off, _h2.payload_len)) {
                      let g_res;
                      let _try_err$3;
                      _L$3: {
                        _L$4: {
                          const _bind$3 = _M0FP317xiang_2dning_2dzi9moonshark5cloud20parse__grpc__message(data, grpc_off, _h2.payload_len);
                          let _tmp$11;
                          if (_bind$3.$tag === 1) {
                            const _ok = _bind$3;
                            _tmp$11 = _ok._0;
                          } else {
                            const _err = _bind$3;
                            _try_err$3 = _err._0;
                            break _L$4;
                          }
                          g_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$11);
                          break _L$3;
                        }
                        g_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$3);
                      }
                      if (g_res.$tag === 1) {
                        const _Ok$3 = g_res;
                        const _g = _Ok$3._0;
                        grpc_opt = _g;
                        top_proto = "gRPC";
                        top_info = _M0MP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessage7summary(_g);
                        const _p$17 = _g.compressed;
                        const _tmp$11 = { _0: "Compressed", _1: _p$17 ? "true" : "false" };
                        const _string_builder$6 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                        _M0MPB13StringBuilder13write__objectGiE(_string_builder$6, _g.message_length);
                        const _p$18 = " bytes";
                        _string_builder$6.val = `${_string_builder$6.val}${_p$18}`;
                        const gfields = new _M0TPB5ArrayGUssEE([_tmp$11, { _0: "Message Length", _1: _string_builder$6.val }], 2);
                        const _bind$3 = _g.fields;
                        const _bind$4 = _bind$3.len;
                        const _bind$5 = _bind$3.buf;
                        let _tmp$12 = 0;
                        while (true) {
                          const _ = _tmp$12;
                          if (_ < _bind$4) {
                            const pf = _bind$5[_];
                            const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                            const _p$19 = "Protobuf #";
                            _string_builder$7.val = `${_string_builder$7.val}${_p$19}`;
                            _M0MPB13StringBuilder13write__objectGiE(_string_builder$7, pf.field_number);
                            const _p$20 = " (wire ";
                            _string_builder$7.val = `${_string_builder$7.val}${_p$20}`;
                            _M0MPB13StringBuilder13write__objectGiE(_string_builder$7, pf.wire_type);
                            const _p$21 = ")";
                            _string_builder$7.val = `${_string_builder$7.val}${_p$21}`;
                            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(gfields, { _0: _string_builder$7.val, _1: pf.value_summary });
                            _tmp$12 = _ + 1 | 0;
                            continue;
                          } else {
                            break;
                          }
                        }
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("gRPC / Protobuf", _M0MP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessage7summary(_g), _g.offset, _g.length, gfields));
                      }
                    }
                  }
                }
              } else {
                if ((_tcp.src_port === 3306 || _tcp.dst_port === 3306) && _M0FP317xiang_2dning_2dzi9moonshark5cloud18looks__like__mysql(data, _tcp.payload_offset, _tcp.payload_len)) {
                  let my_res;
                  let _try_err$2;
                  _L$2: {
                    _L$3: {
                      const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark5cloud20parse__mysql_2einner(data, _tcp.payload_offset, _tcp.payload_len, _tcp.src_port === 3306);
                      let _tmp$7;
                      if (_bind$2.$tag === 1) {
                        const _ok = _bind$2;
                        _tmp$7 = _ok._0;
                      } else {
                        const _err = _bind$2;
                        _try_err$2 = _err._0;
                        break _L$3;
                      }
                      my_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                      break _L$2;
                    }
                    my_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                  }
                  if (my_res.$tag === 1) {
                    const _Ok$2 = my_res;
                    const _my = _Ok$2._0;
                    mysql_opt = _my;
                    top_proto = "MySQL";
                    top_info = _M0MP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket7summary(_my);
                    const mfields = new _M0TPB5ArrayGUssEE([{ _0: "Packet Type", _1: _my.packet_type }, { _0: "Sequence ID", _1: _M0MPC13int3Int18to__string_2einner(_my.seq_id, 10) }], 2);
                    const _bind$2 = _my.server_version;
                    if (_bind$2 === undefined) {
                    } else {
                      const _Some = _bind$2;
                      const _v = _Some;
                      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(mfields, { _0: "Server Version", _1: _v });
                    }
                    const _bind$3 = _my.query;
                    if (_bind$3 === undefined) {
                    } else {
                      const _Some = _bind$3;
                      const _q = _Some;
                      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(mfields, { _0: "SQL Query", _1: _q });
                    }
                    const _bind$4 = _my.error_code;
                    if (_bind$4 === undefined) {
                    } else {
                      const _Some = _bind$4;
                      const _ec = _Some;
                      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(mfields, { _0: "Error Code", _1: _M0MPC13int3Int18to__string_2einner(_ec, 10) });
                    }
                    const _bind$5 = _my.sqlstate;
                    if (_bind$5 === undefined) {
                    } else {
                      const _Some = _bind$5;
                      const _st = _Some;
                      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(mfields, { _0: "SQLSTATE", _1: _st });
                    }
                    const _bind$6 = _my.error_message;
                    if (_bind$6 === undefined) {
                    } else {
                      const _Some = _bind$6;
                      const _em = _Some;
                      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(mfields, { _0: "Error Message", _1: _em });
                    }
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("MySQL", _M0MP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacket7summary(_my), _my.offset, _my.length, mfields));
                  }
                } else {
                  if ((_tcp.src_port === 1883 || _tcp.dst_port === 1883) && _M0FP317xiang_2dning_2dzi9moonshark5cloud17looks__like__mqtt(data, _tcp.payload_offset, _tcp.payload_len)) {
                    let mq_res;
                    let _try_err$2;
                    _L$2: {
                      _L$3: {
                        const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark5cloud11parse__mqtt(data, _tcp.payload_offset, _tcp.payload_len);
                        let _tmp$7;
                        if (_bind$2.$tag === 1) {
                          const _ok = _bind$2;
                          _tmp$7 = _ok._0;
                        } else {
                          const _err = _bind$2;
                          _try_err$2 = _err._0;
                          break _L$3;
                        }
                        mq_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                        break _L$2;
                      }
                      mq_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                    }
                    if (mq_res.$tag === 1) {
                      const _Ok$2 = mq_res;
                      const _mq = _Ok$2._0;
                      mqtt_opt = _mq;
                      top_proto = "MQTT";
                      top_info = _M0MP317xiang_2dning_2dzi9moonshark5cloud10MqttPacket7summary(_mq);
                      const _tmp$7 = { _0: "Packet Type", _1: _mq.packet_type_name };
                      const _tmp$8 = { _0: "QoS", _1: _M0MPC13int3Int18to__string_2einner(_mq.qos, 10) };
                      const _p$14 = _mq.retain;
                      const qfields = new _M0TPB5ArrayGUssEE([_tmp$7, _tmp$8, { _0: "Retain", _1: _p$14 ? "true" : "false" }], 3);
                      const _bind$2 = _mq.client_id;
                      if (_bind$2 === undefined) {
                      } else {
                        const _Some = _bind$2;
                        const _cid = _Some;
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(qfields, { _0: "Client ID", _1: _cid });
                      }
                      const _bind$3 = _mq.username;
                      if (_bind$3 === undefined) {
                      } else {
                        const _Some = _bind$3;
                        const _u = _Some;
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(qfields, { _0: "Username", _1: _u });
                      }
                      if (_mq.has_cleartext_password) {
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(qfields, _M0FP317xiang_2dning_2dzi9moonshark6packet11dissect__l4N5tupleS3932);
                      }
                      const _bind$4 = _mq.topic;
                      if (_bind$4 === undefined) {
                      } else {
                        const _Some = _bind$4;
                        const _tp = _Some;
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(qfields, { _0: "Topic", _1: _tp });
                      }
                      const _bind$5 = _mq.payload_preview;
                      if (_bind$5 === undefined) {
                      } else {
                        const _Some = _bind$5;
                        const _pp = _Some;
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(qfields, { _0: "Payload", _1: _pp });
                      }
                      const _bind$6 = _mq.connack_reason;
                      if (_bind$6 === undefined) {
                      } else {
                        const _Some = _bind$6;
                        const _cr = _Some;
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(qfields, { _0: "CONNACK Reason", _1: _cr });
                      }
                      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("MQTT", _M0MP317xiang_2dning_2dzi9moonshark5cloud10MqttPacket7summary(_mq), _mq.offset, _mq.length, qfields));
                    }
                  } else {
                    if (_M0FP317xiang_2dning_2dzi9moonshark2db16looks__like__ssh(data, _tcp.payload_offset, _tcp.payload_len)) {
                      let ssh_res;
                      let _try_err$2;
                      _L$2: {
                        _L$3: {
                          const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark2db18parse__ssh__banner(data, _tcp.payload_offset, _tcp.payload_len);
                          let _tmp$7;
                          if (_bind$2.$tag === 1) {
                            const _ok = _bind$2;
                            _tmp$7 = _ok._0;
                          } else {
                            const _err = _bind$2;
                            _try_err$2 = _err._0;
                            break _L$3;
                          }
                          ssh_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                          break _L$2;
                        }
                        ssh_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db9SshBannerRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                      }
                      if (ssh_res.$tag === 1) {
                        const _Ok$2 = ssh_res;
                        const _sh = _Ok$2._0;
                        ssh_opt = _sh;
                        top_proto = "SSH";
                        top_info = _M0MP317xiang_2dning_2dzi9moonshark2db9SshBanner7summary(_sh);
                        const _tmp$7 = _M0MP317xiang_2dning_2dzi9moonshark2db9SshBanner7summary(_sh);
                        const _tmp$8 = _sh.offset;
                        const _tmp$9 = _sh.length;
                        const _tmp$10 = { _0: "Protocol Version", _1: _sh.protocol_version };
                        const _tmp$11 = { _0: "Software", _1: _sh.software };
                        const _p$14 = _sh.is_legacy_v1;
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("SSH", _tmp$7, _tmp$8, _tmp$9, new _M0TPB5ArrayGUssEE([_tmp$10, _tmp$11, { _0: "Legacy SSHv1", _1: _p$14 ? "true" : "false" }, { _0: "Raw Banner", _1: _sh.raw_banner }], 4)));
                      }
                    } else {
                      if ((_tcp.src_port === 6379 || (_tcp.dst_port === 6379 || (_tcp.src_port === 6380 || _tcp.dst_port === 6380))) && _M0FP317xiang_2dning_2dzi9moonshark2db18looks__like__redis(data, _tcp.payload_offset, _tcp.payload_len)) {
                        let rd_res;
                        let _try_err$2;
                        _L$2: {
                          _L$3: {
                            const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark2db12parse__redis(data, _tcp.payload_offset, _tcp.payload_len);
                            let _tmp$7;
                            if (_bind$2.$tag === 1) {
                              const _ok = _bind$2;
                              _tmp$7 = _ok._0;
                            } else {
                              const _err = _bind$2;
                              _try_err$2 = _err._0;
                              break _L$3;
                            }
                            rd_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                            break _L$2;
                          }
                          rd_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db12RedisMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                        }
                        if (rd_res.$tag === 1) {
                          const _Ok$2 = rd_res;
                          const _rd = _Ok$2._0;
                          redis_opt = _rd;
                          top_proto = "Redis";
                          top_info = _M0MP317xiang_2dning_2dzi9moonshark2db12RedisMessage7summary(_rd);
                          const _tmp$7 = { _0: "RESP Type", _1: _rd.resp_type };
                          const _p$14 = _rd.is_command;
                          const rfields = new _M0TPB5ArrayGUssEE([_tmp$7, { _0: "Is Command", _1: _p$14 ? "true" : "false" }], 2);
                          const _bind$2 = _rd.command;
                          if (_bind$2 === undefined) {
                          } else {
                            const _Some = _bind$2;
                            const _c = _Some;
                            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(rfields, { _0: "Command", _1: _c });
                          }
                          const _bind$3 = _rd.key;
                          if (_bind$3 === undefined) {
                          } else {
                            const _Some = _bind$3;
                            const _k = _Some;
                            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(rfields, { _0: "Key", _1: _k });
                          }
                          const _bind$4 = _rd.error_message;
                          if (_bind$4 === undefined) {
                          } else {
                            const _Some = _bind$4;
                            const _em = _Some;
                            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(rfields, { _0: "Error", _1: _em });
                          }
                          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(rfields, { _0: "Summary", _1: _rd.summary_text });
                          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("Redis", _M0MP317xiang_2dning_2dzi9moonshark2db12RedisMessage7summary(_rd), _rd.offset, _rd.length, rfields));
                        }
                      } else {
                        if ((_tcp.src_port === 5432 || (_tcp.dst_port === 5432 || (_tcp.src_port === 6432 || _tcp.dst_port === 6432))) && _M0FP317xiang_2dning_2dzi9moonshark2db21looks__like__postgres(data, _tcp.payload_offset, _tcp.payload_len)) {
                          const is_srv = _tcp.src_port === 5432 || _tcp.src_port === 6432;
                          let pg_res;
                          let _try_err$2;
                          _L$2: {
                            _L$3: {
                              const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark2db23parse__postgres_2einner(data, _tcp.payload_offset, _tcp.payload_len, is_srv);
                              let _tmp$7;
                              if (_bind$2.$tag === 1) {
                                const _ok = _bind$2;
                                _tmp$7 = _ok._0;
                              } else {
                                const _err = _bind$2;
                                _try_err$2 = _err._0;
                                break _L$3;
                              }
                              pg_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
                              break _L$2;
                            }
                            pg_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2db15PostgresMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                          }
                          if (pg_res.$tag === 1) {
                            const _Ok$2 = pg_res;
                            const _pg = _Ok$2._0;
                            postgres_opt = _pg;
                            top_proto = "PostgreSQL";
                            top_info = _M0MP317xiang_2dning_2dzi9moonshark2db15PostgresMessage7summary(_pg);
                            const pfields = new _M0TPB5ArrayGUssEE([{ _0: "Direction", _1: _pg.direction }, { _0: "Message Type", _1: _pg.msg_type }], 2);
                            const _bind$2 = _pg.query;
                            if (_bind$2 === undefined) {
                            } else {
                              const _Some = _bind$2;
                              const _q = _Some;
                              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pfields, { _0: "SQL Query", _1: _q });
                            }
                            const _bind$3 = _pg.tag;
                            if (_bind$3 === undefined) {
                            } else {
                              const _Some = _bind$3;
                              const _tg = _Some;
                              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pfields, { _0: "Tag", _1: _tg });
                            }
                            const _bind$4 = _pg.severity;
                            if (_bind$4 === undefined) {
                            } else {
                              const _Some = _bind$4;
                              const _sv = _Some;
                              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pfields, { _0: "Severity", _1: _sv });
                            }
                            const _bind$5 = _pg.sqlstate;
                            if (_bind$5 === undefined) {
                            } else {
                              const _Some = _bind$5;
                              const _st = _Some;
                              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pfields, { _0: "SQLSTATE", _1: _st });
                            }
                            const _bind$6 = _pg.error_message;
                            if (_bind$6 === undefined) {
                            } else {
                              const _Some = _bind$6;
                              const _em = _Some;
                              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pfields, { _0: "Error Message", _1: _em });
                            }
                            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("PostgreSQL", _M0MP317xiang_2dning_2dzi9moonshark2db15PostgresMessage7summary(_pg), _pg.offset, _pg.length, pfields));
                          }
                        } else {
                          if (_tcp.src_port === 8080 || (_tcp.dst_port === 8080 || (_tcp.src_port === 8765 || _tcp.dst_port === 8765))) {
                            const _tmp$7 = _tcp.payload_offset;
                            const b0 = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
                            const op = b0 & 15;
                            if ((b0 & 112) === 0 && (op === 1 || (op === 2 || (op === 8 || (op === 9 || op === 10))))) {
                              let ws_res;
                              let _try_err$2;
                              _L$2: {
                                _L$3: {
                                  const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark4http23parse__websocket__frame(data, _tcp.payload_offset, _tcp.payload_len);
                                  let _tmp$8;
                                  if (_bind$2.$tag === 1) {
                                    const _ok = _bind$2;
                                    _tmp$8 = _ok._0;
                                  } else {
                                    const _err = _bind$2;
                                    _try_err$2 = _err._0;
                                    break _L$3;
                                  }
                                  ws_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$8);
                                  break _L$2;
                                }
                                ws_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                              }
                              if (ws_res.$tag === 1) {
                                const _Ok$2 = ws_res;
                                const _w = _Ok$2._0;
                                ws_opt = _w;
                                top_proto = "WebSocket";
                                const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                                const _p$14 = "WS ";
                                _string_builder$4.val = `${_string_builder$4.val}${_p$14}`;
                                _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _M0MP317xiang_2dning_2dzi9moonshark4http14WebSocketFrame12opcode__name(_w));
                                const _p$15 = " (";
                                _string_builder$4.val = `${_string_builder$4.val}${_p$15}`;
                                _M0MPB13StringBuilder13write__objectGiE(_string_builder$4, _w.payload_len);
                                const _p$16 = "B) ";
                                _string_builder$4.val = `${_string_builder$4.val}${_p$16}`;
                                _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _w.payload_text);
                                top_info = _string_builder$4.val;
                                const _tmp$8 = top_info;
                                const _tmp$9 = _w.offset;
                                const _tmp$10 = _w.length;
                                const _p$17 = _w.fin;
                                const _tmp$11 = { _0: "FIN", _1: _p$17 ? "true" : "false" };
                                const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                                _M0MPB13StringBuilder13write__objectGsE(_string_builder$5, _M0MP317xiang_2dning_2dzi9moonshark4http14WebSocketFrame12opcode__name(_w));
                                const _p$18 = " (";
                                _string_builder$5.val = `${_string_builder$5.val}${_p$18}`;
                                _M0MPB13StringBuilder13write__objectGiE(_string_builder$5, _w.opcode);
                                const _p$19 = ")";
                                _string_builder$5.val = `${_string_builder$5.val}${_p$19}`;
                                const _tmp$12 = { _0: "Opcode", _1: _string_builder$5.val };
                                const _p$20 = _w.masked;
                                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("WebSocket", _tmp$8, _tmp$9, _tmp$10, new _M0TPB5ArrayGUssEE([_tmp$11, _tmp$12, { _0: "Masked", _1: _p$20 ? "true" : "false" }, { _0: "Payload Length", _1: _M0MPC13int3Int18to__string_2einner(_w.payload_len, 10) }, { _0: "Payload", _1: _w.payload_text }], 5)));
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
        on_result(top_proto, top_info, undefined, _tcp, undefined, undefined, undefined, http_opt, http2_opt, ws_opt, tls_opt, undefined, redis_opt, postgres_opt, ssh_opt, mysql_opt, mqtt_opt, grpc_opt);
        return;
      } else {
        return;
      }
    } else {
      if (proto === 17) {
        let res;
        let _try_err;
        _L: {
          _L$2: {
            const _bind = _M0FP317xiang_2dning_2dzi9moonshark2l418parse__udp_2einner(data, offset, len, v4_src, v4_dst);
            let _tmp;
            if (_bind.$tag === 1) {
              const _ok = _bind;
              _tmp = _ok._0;
            } else {
              const _err = _bind;
              _try_err = _err._0;
              break _L$2;
            }
            res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp);
            break _L;
          }
          res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l411UdpDatagramRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err);
        }
        if (res.$tag === 1) {
          const _Ok = res;
          const _udp = _Ok._0;
          const _tmp = { _0: "Source Port", _1: _M0MPC14uint4UInt18to__string_2einner(_udp.src_port, 10) };
          const _tmp$2 = { _0: "Destination Port", _1: _M0MPC14uint4UInt18to__string_2einner(_udp.dst_port, 10) };
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, _udp.length);
          const _p = " bytes";
          _string_builder.val = `${_string_builder.val}${_p}`;
          const _tmp$3 = { _0: "Length", _1: _string_builder.val };
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _udp.payload_len);
          const _p$2 = " bytes";
          _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
          const ufields = new _M0TPB5ArrayGUssEE([_tmp, _tmp$2, _tmp$3, { _0: "Payload Length", _1: _string_builder$2.val }], 4);
          const _bind = _udp.checksum_valid;
          if (_bind === -1) {
            const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$3 = "0x";
            _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _udp.checksum);
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(ufields, { _0: "Checksum", _1: _string_builder$3.val });
          } else {
            const _Some = _bind;
            const _x = _Some;
            if (_x === true) {
              const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p$3 = "0x";
              _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
              _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _udp.checksum);
              const _p$4 = " [valid]";
              _string_builder$3.val = `${_string_builder$3.val}${_p$4}`;
              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(ufields, { _0: "Checksum", _1: _string_builder$3.val });
            } else {
              const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p$3 = "0x";
              _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
              _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _udp.checksum);
              const _p$4 = " [INVALID]";
              _string_builder$3.val = `${_string_builder$3.val}${_p$4}`;
              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(ufields, { _0: "Checksum", _1: _string_builder$3.val });
            }
          }
          const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _udp.src_port);
          const _p$3 = " -> ";
          _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$3, _udp.dst_port);
          const _p$4 = " Len=";
          _string_builder$3.val = `${_string_builder$3.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, _udp.payload_len);
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("UDP", _string_builder$3.val, _udp.header_offset, _udp.header_len, ufields));
          let top_proto = "UDP";
          const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$4, _udp.src_port);
          const _p$5 = " -> ";
          _string_builder$4.val = `${_string_builder$4.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$4, _udp.dst_port);
          const _p$6 = " Len=";
          _string_builder$4.val = `${_string_builder$4.val}${_p$6}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$4, _udp.payload_len);
          let top_info = _string_builder$4.val;
          let dns_opt = undefined;
          let dhcp_opt = undefined;
          let quic_opt = undefined;
          if (_udp.payload_len > 0) {
            if (_udp.src_port === 53 || (_udp.dst_port === 53 || (_udp.src_port === 5353 || _udp.dst_port === 5353))) {
              let dns_res;
              let _try_err$2;
              _L$2: {
                _L$3: {
                  const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark3dns10parse__dns(data, _udp.payload_offset, _udp.payload_len);
                  let _tmp$4;
                  if (_bind$2.$tag === 1) {
                    const _ok = _bind$2;
                    _tmp$4 = _ok._0;
                  } else {
                    const _err = _bind$2;
                    _try_err$2 = _err._0;
                    break _L$3;
                  }
                  dns_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$4);
                  break _L$2;
                }
                dns_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3dns10DnsMessageRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
              }
              if (dns_res.$tag === 1) {
                const _Ok$2 = dns_res;
                const _d = _Ok$2._0;
                dns_opt = _d;
                top_proto = "DNS";
                top_info = _M0MP317xiang_2dning_2dzi9moonshark3dns10DnsMessage7summary(_d);
                const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                const _p$7 = "0x";
                _string_builder$5.val = `${_string_builder$5.val}${_p$7}`;
                _M0MPB13StringBuilder13write__objectGjE(_string_builder$5, _d.tx_id);
                const _tmp$4 = { _0: "Transaction ID", _1: _string_builder$5.val };
                const _tmp$5 = { _0: "Kind", _1: _d.is_response ? "Response" : "Query" };
                const _string_builder$6 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                _M0MPB13StringBuilder13write__objectGsE(_string_builder$6, _M0FP317xiang_2dning_2dzi9moonshark3dns11rcode__name(_d.rcode));
                const _p$8 = " (";
                _string_builder$6.val = `${_string_builder$6.val}${_p$8}`;
                _M0MPB13StringBuilder13write__objectGiE(_string_builder$6, _d.rcode);
                const _p$9 = ")";
                _string_builder$6.val = `${_string_builder$6.val}${_p$9}`;
                const dfields = new _M0TPB5ArrayGUssEE([_tmp$4, _tmp$5, { _0: "RCODE", _1: _string_builder$6.val }], 3);
                const _bind$2 = _d.questions;
                const _bind$3 = _bind$2.len;
                const _bind$4 = _bind$2.buf;
                let _tmp$6 = 0;
                while (true) {
                  const _ = _tmp$6;
                  if (_ < _bind$3) {
                    const q = _bind$4[_];
                    const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _M0FP317xiang_2dning_2dzi9moonshark3dns11rtype__name(q.qtype));
                    const _p$10 = " ";
                    _string_builder$7.val = `${_string_builder$7.val}${_p$10}`;
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, q.name);
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dfields, { _0: "Question", _1: _string_builder$7.val });
                    _tmp$6 = _ + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                const _bind$5 = _d.answers;
                const _bind$6 = _bind$5.len;
                const _bind$7 = _bind$5.buf;
                let _tmp$7 = 0;
                while (true) {
                  const _ = _tmp$7;
                  if (_ < _bind$6) {
                    const a = _bind$7[_];
                    const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, a.name);
                    const _p$10 = " ";
                    _string_builder$7.val = `${_string_builder$7.val}${_p$10}`;
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _M0FP317xiang_2dning_2dzi9moonshark3dns11rtype__name(a.rtype));
                    const _p$11 = " TTL=";
                    _string_builder$7.val = `${_string_builder$7.val}${_p$11}`;
                    _M0MPB13StringBuilder13write__objectGjE(_string_builder$7, a.ttl);
                    const _p$12 = " -> ";
                    _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, a.rdata_summary);
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dfields, { _0: "Answer", _1: _string_builder$7.val });
                    _tmp$7 = _ + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("DNS", _M0MP317xiang_2dning_2dzi9moonshark3dns10DnsMessage7summary(_d), _d.offset, _d.length, dfields));
              }
            } else {
              if ((_udp.src_port === 67 || (_udp.dst_port === 67 || (_udp.src_port === 68 || _udp.dst_port === 68))) && _M0FP317xiang_2dning_2dzi9moonshark4dhcp17looks__like__dhcp(data, _udp.payload_offset, _udp.payload_len)) {
                let dh_res;
                let _try_err$2;
                _L$2: {
                  _L$3: {
                    const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark4dhcp11parse__dhcp(data, _udp.payload_offset, _udp.payload_len);
                    let _tmp$4;
                    if (_bind$2.$tag === 1) {
                      const _ok = _bind$2;
                      _tmp$4 = _ok._0;
                    } else {
                      const _err = _bind$2;
                      _try_err$2 = _err._0;
                      break _L$3;
                    }
                    dh_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$4);
                    break _L$2;
                  }
                  dh_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                }
                if (dh_res.$tag === 1) {
                  const _Ok$2 = dh_res;
                  const _dh = _Ok$2._0;
                  dhcp_opt = _dh;
                  top_proto = "DHCP";
                  top_info = _M0MP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacket7summary(_dh);
                  const _tmp$4 = { _0: "Message Type", _1: _dh.message_type_name };
                  const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                  const _p$7 = "0x";
                  _string_builder$5.val = `${_string_builder$5.val}${_p$7}`;
                  _M0MPB13StringBuilder13write__objectGjE(_string_builder$5, _dh.xid);
                  const dhfields = new _M0TPB5ArrayGUssEE([_tmp$4, { _0: "Transaction ID", _1: _string_builder$5.val }, { _0: "Client MAC", _1: _dh.chaddr }, { _0: "Your IP (yiaddr)", _1: _dh.yiaddr }], 4);
                  const _bind$2 = _dh.hostname;
                  if (_bind$2 === undefined) {
                  } else {
                    const _Some = _bind$2;
                    const _h = _Some;
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dhfields, { _0: "Hostname", _1: _h });
                  }
                  const _bind$3 = _dh.requested_ip;
                  if (_bind$3 === undefined) {
                  } else {
                    const _Some = _bind$3;
                    const _rip = _Some;
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dhfields, { _0: "Requested IP", _1: _rip });
                  }
                  const _bind$4 = _dh.server_id;
                  if (_bind$4 === undefined) {
                  } else {
                    const _Some = _bind$4;
                    const _sid = _Some;
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dhfields, { _0: "Server ID", _1: _sid });
                  }
                  const _bind$5 = _dh.lease_time_sec;
                  if (_bind$5 === undefined) {
                  } else {
                    const _Some = _bind$5;
                    const _lt = _Some;
                    const _string_builder$6 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                    _M0MPB13StringBuilder13write__objectGjE(_string_builder$6, _lt);
                    const _p$8 = " s";
                    _string_builder$6.val = `${_string_builder$6.val}${_p$8}`;
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(dhfields, { _0: "Lease Time", _1: _string_builder$6.val });
                  }
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("DHCP", _M0MP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacket7summary(_dh), _dh.offset, _dh.length, dhfields));
                }
              } else {
                if (_M0FP317xiang_2dning_2dzi9moonshark3tls23looks__like__quic__long(data, _udp.payload_offset, _udp.payload_len)) {
                  let q_res;
                  let _try_err$2;
                  _L$2: {
                    _L$3: {
                      const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark3tls25parse__quic__long__header(data, _udp.payload_offset, _udp.payload_len);
                      let _tmp$4;
                      if (_bind$2.$tag === 1) {
                        const _ok = _bind$2;
                        _tmp$4 = _ok._0;
                      } else {
                        const _err = _bind$2;
                        _try_err$2 = _err._0;
                        break _L$3;
                      }
                      q_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$4);
                      break _L$2;
                    }
                    q_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
                  }
                  if (q_res.$tag === 1) {
                    const _Ok$2 = q_res;
                    const _q = _Ok$2._0;
                    quic_opt = _q;
                    top_proto = "QUIC";
                    const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$5, _q.version_name);
                    const _p$7 = " ";
                    _string_builder$5.val = `${_string_builder$5.val}${_p$7}`;
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$5, _q.packet_type);
                    const _p$8 = " DCID=";
                    _string_builder$5.val = `${_string_builder$5.val}${_p$8}`;
                    _M0MPB13StringBuilder13write__objectGsE(_string_builder$5, _q.dcid_hex);
                    top_info = _string_builder$5.val;
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("QUIC", top_info, _q.offset, _q.length, new _M0TPB5ArrayGUssEE([{ _0: "Version", _1: _q.version_name }, { _0: "Packet Type", _1: _q.packet_type }, { _0: "DCID", _1: _q.dcid_hex }, { _0: "SCID", _1: _q.scid_hex }, { _0: "Token Length", _1: _M0MPC13int3Int18to__string_2einner(_q.token_len, 10) }], 5)));
                  }
                }
              }
            }
          }
          on_result(top_proto, top_info, undefined, undefined, _udp, dns_opt, dhcp_opt, undefined, undefined, undefined, undefined, quic_opt, undefined, undefined, undefined, undefined, undefined, undefined);
          return;
        } else {
          return;
        }
      } else {
        return;
      }
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6packet23dissect__packet_2einner(raw, base_ts_us) {
  const data = raw.data;
  const ts_us = BigInt.asUintN(64, BigInt.asUintN(64, raw.ts_sec * 1000000n) + BigInt.asUintN(64, BigInt(((raw.ts_nsec >>> 0) / (1000 >>> 0) | 0) >>> 0)));
  const rel_us = BigInt.asUintN(64, base_ts_us) > BigInt.asUintN(64, 0n) && BigInt.asUintN(64, ts_us) >= BigInt.asUintN(64, base_ts_us) ? BigInt.asUintN(64, ts_us - base_ts_us) : 0n;
  const relative_ms = $f64_convert_i64_u(BigInt.asUintN(64, rel_us)) / 1000;
  const layers = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayerE([], 0);
  let src = "unknown";
  let dst = "unknown";
  const protocol = new _M0TPB8MutLocalGsE(_M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType4name(raw.link_type));
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "Raw frame (";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, data.length);
  const _p$2 = " bytes)";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  const info = new _M0TPB8MutLocalGsE(_string_builder.val);
  let link_opt = undefined;
  let arp_opt = undefined;
  let ipv4_opt = undefined;
  let ipv6_opt = undefined;
  const icmp_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2l310IcmpPacketE(undefined);
  const tcp_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2l410TcpSegmentE(undefined);
  const udp_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2l411UdpDatagramE(undefined);
  const dns_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark3dns10DnsMessageE(undefined);
  const dhcp_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4dhcp10DhcpPacketE(undefined);
  const http_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4http11HttpMessageE(undefined);
  const http2_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4http10Http2FrameE(undefined);
  const ws_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark4http14WebSocketFrameE(undefined);
  const tls_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark3tls9TlsRecordE(undefined);
  const quic_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark3tls14QuicLongHeaderE(undefined);
  const redis_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2db12RedisMessageE(undefined);
  const postgres_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2db15PostgresMessageE(undefined);
  const ssh_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark2db9SshBannerE(undefined);
  const mysql_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark5cloud11MysqlPacketE(undefined);
  const mqtt_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark5cloud10MqttPacketE(undefined);
  const grpc_opt = new _M0TPB8MutLocalGORP317xiang_2dning_2dzi9moonshark5cloud11GrpcMessageE(undefined);
  const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$3 = "Frame #";
  _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, raw.index);
  const _p$4 = ": ";
  _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, data.length);
  const _p$5 = " bytes on wire (";
  _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
  _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, raw.original_len);
  const _p$6 = " bytes)";
  _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
  const _tmp = _string_builder$2.val;
  const _tmp$2 = data.length;
  const _tmp$3 = { _0: "Frame Number", _1: _M0MPC13int3Int18to__string_2einner(raw.index, 10) };
  const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, data.length);
  const _p$7 = " bytes";
  _string_builder$3.val = `${_string_builder$3.val}${_p$7}`;
  const _tmp$4 = { _0: "Captured Length", _1: _string_builder$3.val };
  const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGjE(_string_builder$4, raw.original_len);
  const _p$8 = " bytes";
  _string_builder$4.val = `${_string_builder$4.val}${_p$8}`;
  const _tmp$5 = { _0: "Original Length", _1: _string_builder$4.val };
  const _tmp$6 = { _0: "Link Type", _1: _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType4name(raw.link_type) };
  const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGmE(_string_builder$5, raw.ts_sec);
  const _p$9 = ".";
  _string_builder$5.val = `${_string_builder$5.val}${_p$9}`;
  _M0MPB13StringBuilder13write__objectGjE(_string_builder$5, raw.ts_nsec);
  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("Frame", _tmp, 0, _tmp$2, new _M0TPB5ArrayGUssEE([_tmp$3, _tmp$4, _tmp$5, _tmp$6, { _0: "Timestamp (epoch sec)", _1: _string_builder$5.val }], 5)));
  let link_res;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark2l218parse__link__frame(data, raw.link_type);
      let _tmp$7;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        _tmp$7 = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      link_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$7);
      break _L;
    }
    link_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29LinkFrameRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err);
  }
  if (link_res.$tag === 0) {
    const _Err = link_res;
    const _e = _Err._0;
    const _string_builder$6 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p$10 = "L2 parse error: ";
    _string_builder$6.val = `${_string_builder$6.val}${_p$10}`;
    _M0MPB13StringBuilder13write__objectGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE(_string_builder$6, _e);
    info.val = _string_builder$6.val;
  } else {
    const _Ok = link_res;
    const _lf = _Ok._0;
    link_opt = _lf;
    src = _lf.src_mac;
    dst = _lf.dst_mac;
    protocol.val = _M0FP317xiang_2dning_2dzi9moonshark2l215ethertype__name(_lf.ethertype);
    const _tmp$7 = { _0: "Source MAC", _1: _lf.src_mac };
    const _tmp$8 = { _0: "Destination MAC", _1: _lf.dst_mac };
    const _string_builder$6 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder$6, _M0FP317xiang_2dning_2dzi9moonshark2l215ethertype__name(_lf.ethertype));
    const _p$10 = " (0x";
    _string_builder$6.val = `${_string_builder$6.val}${_p$10}`;
    _M0MPB13StringBuilder13write__objectGjE(_string_builder$6, _lf.ethertype);
    const _p$11 = ")";
    _string_builder$6.val = `${_string_builder$6.val}${_p$11}`;
    const l2_fields = new _M0TPB5ArrayGUssEE([_tmp$7, _tmp$8, { _0: "EtherType", _1: _string_builder$6.val }], 3);
    const _bind = _lf.vlans;
    const _bind$2 = _bind.len;
    const _bind$3 = _bind.buf;
    let _tmp$9 = 0;
    while (true) {
      const _ = _tmp$9;
      if (_ < _bind$2) {
        const v = _bind$3[_];
        const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$12 = "VID=";
        _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$7, v.vid);
        const _p$13 = ", PCP=";
        _string_builder$7.val = `${_string_builder$7.val}${_p$13}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$7, v.pcp);
        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(l2_fields, { _0: "802.1Q VLAN", _1: _string_builder$7.val });
        _tmp$9 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    if (_lf.header_len > 0) {
      const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$12 = "Src: ";
      _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _lf.src_mac);
      const _p$13 = ", Dst: ";
      _string_builder$7.val = `${_string_builder$7.val}${_p$13}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _lf.dst_mac);
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("Ethernet II", _string_builder$7.val, _lf.header_offset, _lf.header_len, l2_fields));
    }
    const _bind$4 = _lf.ethertype;
    switch (_bind$4) {
      case 2054: {
        let arp_res;
        let _try_err$2;
        _L$2: {
          _L$3: {
            const _bind$5 = _M0FP317xiang_2dning_2dzi9moonshark2l210parse__arp(data, _lf.payload_offset, _lf.payload_len);
            let _tmp$10;
            if (_bind$5.$tag === 1) {
              const _ok = _bind$5;
              _tmp$10 = _ok._0;
            } else {
              const _err = _bind$5;
              _try_err$2 = _err._0;
              break _L$3;
            }
            arp_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$10);
            break _L$2;
          }
          arp_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l29ArpPacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$2);
        }
        if (arp_res.$tag === 1) {
          const _Ok$2 = arp_res;
          const _a = _Ok$2._0;
          arp_opt = _a;
          src = _a.sender_ip;
          dst = _a.target_ip;
          protocol.val = "ARP";
          let _tmp$10;
          if (_a.opcode === 1) {
            const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$12 = "Who has ";
            _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _a.target_ip);
            const _p$13 = "? Tell ";
            _string_builder$7.val = `${_string_builder$7.val}${_p$13}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _a.sender_ip);
            _tmp$10 = _string_builder$7.val;
          } else {
            const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _a.sender_ip);
            const _p$12 = " is at ";
            _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _a.sender_mac);
            _tmp$10 = _string_builder$7.val;
          }
          info.val = _tmp$10;
          const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$12 = "ARP ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _M0MP317xiang_2dning_2dzi9moonshark2l29ArpPacket12opcode__name(_a));
          const _tmp$11 = _string_builder$7.val;
          const _tmp$12 = _a.offset;
          const _tmp$13 = _a.length;
          const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _M0MP317xiang_2dning_2dzi9moonshark2l29ArpPacket12opcode__name(_a));
          const _p$13 = " (";
          _string_builder$8.val = `${_string_builder$8.val}${_p$13}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$8, _a.opcode);
          const _p$14 = ")";
          _string_builder$8.val = `${_string_builder$8.val}${_p$14}`;
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("ARP", _tmp$11, _tmp$12, _tmp$13, new _M0TPB5ArrayGUssEE([{ _0: "Opcode", _1: _string_builder$8.val }, { _0: "Sender MAC", _1: _a.sender_mac }, { _0: "Sender IP", _1: _a.sender_ip }, { _0: "Target MAC", _1: _a.target_mac }, { _0: "Target IP", _1: _a.target_ip }], 5)));
        } else {
          const _Err = arp_res;
          const _e = _Err._0;
          const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$12 = "Malformed ARP: ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
          _M0MPB13StringBuilder13write__objectGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE(_string_builder$7, _e);
          info.val = _string_builder$7.val;
        }
        break;
      }
      case 2048: {
        let ip_res;
        let _try_err$3;
        _L$3: {
          _L$4: {
            const _bind$5 = _M0FP317xiang_2dning_2dzi9moonshark2l311parse__ipv4(data, _lf.payload_offset, _lf.payload_len);
            let _tmp$10;
            if (_bind$5.$tag === 1) {
              const _ok = _bind$5;
              _tmp$10 = _ok._0;
            } else {
              const _err = _bind$5;
              _try_err$3 = _err._0;
              break _L$4;
            }
            ip_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$10);
            break _L$3;
          }
          ip_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv4PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$3);
        }
        if (ip_res.$tag === 1) {
          const _Ok$2 = ip_res;
          const _ip = _Ok$2._0;
          ipv4_opt = _ip;
          src = _ip.src_ip;
          dst = _ip.dst_ip;
          protocol.val = _M0FP317xiang_2dning_2dzi9moonshark2l318ip__protocol__name(_ip.protocol);
          const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$12 = "IPv4 ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _ip.src_ip);
          const _p$13 = " -> ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$13}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _ip.dst_ip);
          const _p$14 = " proto=";
          _string_builder$7.val = `${_string_builder$7.val}${_p$14}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, protocol.val);
          info.val = _string_builder$7.val;
          const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$15 = "Src: ";
          _string_builder$8.val = `${_string_builder$8.val}${_p$15}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _ip.src_ip);
          const _p$16 = ", Dst: ";
          _string_builder$8.val = `${_string_builder$8.val}${_p$16}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _ip.dst_ip);
          const _p$17 = ", TTL: ";
          _string_builder$8.val = `${_string_builder$8.val}${_p$17}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, _ip.ttl);
          const _tmp$10 = _string_builder$8.val;
          const _tmp$11 = _ip.header_offset;
          const _tmp$12 = _ip.header_len;
          const _tmp$13 = { _0: "Source Address", _1: _ip.src_ip };
          const _tmp$14 = { _0: "Destination Address", _1: _ip.dst_ip };
          const _string_builder$9 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$9, _ip.header_len);
          const _p$18 = " bytes (IHL=";
          _string_builder$9.val = `${_string_builder$9.val}${_p$18}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$9, _ip.ihl);
          const _p$19 = ")";
          _string_builder$9.val = `${_string_builder$9.val}${_p$19}`;
          const _tmp$15 = { _0: "Header Length", _1: _string_builder$9.val };
          const _string_builder$10 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$10, _ip.total_length);
          const _p$20 = " bytes";
          _string_builder$10.val = `${_string_builder$10.val}${_p$20}`;
          const _tmp$16 = { _0: "Total Length", _1: _string_builder$10.val };
          const _tmp$17 = { _0: "TTL", _1: _M0MPC13int3Int18to__string_2einner(_ip.ttl, 10) };
          const _string_builder$11 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$11, _M0FP317xiang_2dning_2dzi9moonshark2l318ip__protocol__name(_ip.protocol));
          const _p$21 = " (";
          _string_builder$11.val = `${_string_builder$11.val}${_p$21}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$11, _ip.protocol);
          const _p$22 = ")";
          _string_builder$11.val = `${_string_builder$11.val}${_p$22}`;
          const _tmp$18 = { _0: "Protocol", _1: _string_builder$11.val };
          let _tmp$19;
          if (_ip.checksum_valid) {
            const _string_builder$12 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$23 = "0x";
            _string_builder$12.val = `${_string_builder$12.val}${_p$23}`;
            _M0MPB13StringBuilder13write__objectGjE(_string_builder$12, _ip.header_checksum);
            const _p$24 = " [valid]";
            _string_builder$12.val = `${_string_builder$12.val}${_p$24}`;
            _tmp$19 = _string_builder$12.val;
          } else {
            const _string_builder$12 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$23 = "0x";
            _string_builder$12.val = `${_string_builder$12.val}${_p$23}`;
            _M0MPB13StringBuilder13write__objectGjE(_string_builder$12, _ip.header_checksum);
            const _p$24 = " [INVALID]";
            _string_builder$12.val = `${_string_builder$12.val}${_p$24}`;
            _tmp$19 = _string_builder$12.val;
          }
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("IPv4", _tmp$10, _tmp$11, _tmp$12, new _M0TPB5ArrayGUssEE([_tmp$13, _tmp$14, _tmp$15, _tmp$16, _tmp$17, _tmp$18, { _0: "Header Checksum", _1: _tmp$19 }], 7)));
          _M0FP317xiang_2dning_2dzi9moonshark6packet11dissect__l4(data, _ip.protocol, _ip.payload_offset, _ip.payload_len, _ip.src_ip_raw, _ip.dst_ip_raw, undefined, undefined, layers, (p, i, ic, t, u, d, dh, h, h2, w, tl, q, rd, pg, sh, my, mq, gr) => {
            protocol.val = p;
            info.val = i;
            icmp_opt.val = ic;
            tcp_opt.val = t;
            udp_opt.val = u;
            dns_opt.val = d;
            dhcp_opt.val = dh;
            http_opt.val = h;
            http2_opt.val = h2;
            ws_opt.val = w;
            tls_opt.val = tl;
            quic_opt.val = q;
            redis_opt.val = rd;
            postgres_opt.val = pg;
            ssh_opt.val = sh;
            mysql_opt.val = my;
            mqtt_opt.val = mq;
            grpc_opt.val = gr;
          });
        } else {
          const _Err = ip_res;
          const _e = _Err._0;
          const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$12 = "Malformed IPv4: ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
          _M0MPB13StringBuilder13write__objectGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE(_string_builder$7, _e);
          info.val = _string_builder$7.val;
        }
        break;
      }
      case 34525: {
        let ip6_res;
        let _try_err$4;
        _L$4: {
          _L$5: {
            const _bind$5 = _M0FP317xiang_2dning_2dzi9moonshark2l311parse__ipv6(data, _lf.payload_offset, _lf.payload_len);
            let _tmp$10;
            if (_bind$5.$tag === 1) {
              const _ok = _bind$5;
              _tmp$10 = _ok._0;
            } else {
              const _err = _bind$5;
              _try_err$4 = _err._0;
              break _L$5;
            }
            ip6_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(_tmp$10);
            break _L$4;
          }
          ip6_res = new _M0DTPB6ResultGRP317xiang_2dning_2dzi9moonshark2l310Ipv6PacketRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(_try_err$4);
        }
        if (ip6_res.$tag === 1) {
          const _Ok$2 = ip6_res;
          const _ip6 = _Ok$2._0;
          ipv6_opt = _ip6;
          src = _ip6.src_ip;
          dst = _ip6.dst_ip;
          protocol.val = _M0FP317xiang_2dning_2dzi9moonshark2l318ip__protocol__name(_ip6.next_header);
          const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$12 = "IPv6 ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _ip6.src_ip);
          const _p$13 = " -> ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$13}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, _ip6.dst_ip);
          const _p$14 = " next=";
          _string_builder$7.val = `${_string_builder$7.val}${_p$14}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, protocol.val);
          info.val = _string_builder$7.val;
          const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$15 = "Src: ";
          _string_builder$8.val = `${_string_builder$8.val}${_p$15}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _ip6.src_ip);
          const _p$16 = ", Dst: ";
          _string_builder$8.val = `${_string_builder$8.val}${_p$16}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _ip6.dst_ip);
          const _p$17 = ", Hop Limit: ";
          _string_builder$8.val = `${_string_builder$8.val}${_p$17}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, _ip6.hop_limit);
          const _tmp$10 = _string_builder$8.val;
          const _tmp$11 = _ip6.header_offset;
          const _tmp$12 = _ip6.header_len;
          const _tmp$13 = { _0: "Source Address", _1: _ip6.src_ip };
          const _tmp$14 = { _0: "Destination Address", _1: _ip6.dst_ip };
          const _string_builder$9 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$9, _ip6.payload_length);
          const _p$18 = " bytes";
          _string_builder$9.val = `${_string_builder$9.val}${_p$18}`;
          const _tmp$15 = { _0: "Payload Length", _1: _string_builder$9.val };
          const _string_builder$10 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$10, _M0FP317xiang_2dning_2dzi9moonshark2l318ip__protocol__name(_ip6.next_header));
          const _p$19 = " (";
          _string_builder$10.val = `${_string_builder$10.val}${_p$19}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$10, _ip6.next_header);
          const _p$20 = ")";
          _string_builder$10.val = `${_string_builder$10.val}${_p$20}`;
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(layers, new _M0TP317xiang_2dning_2dzi9moonshark6packet13ProtocolLayer("IPv6", _tmp$10, _tmp$11, _tmp$12, new _M0TPB5ArrayGUssEE([_tmp$13, _tmp$14, _tmp$15, { _0: "Next Header", _1: _string_builder$10.val }, { _0: "Hop Limit", _1: _M0MPC13int3Int18to__string_2einner(_ip6.hop_limit, 10) }], 5)));
          _M0FP317xiang_2dning_2dzi9moonshark6packet11dissect__l4(data, _ip6.next_header, _ip6.payload_offset, _ip6.payload_len, undefined, undefined, _ip6.src_ip_bytes, _ip6.dst_ip_bytes, layers, (p, i, ic, t, u, d, dh, h, h2, w, tl, q, rd, pg, sh, my, mq, gr) => {
            protocol.val = p;
            info.val = i;
            icmp_opt.val = ic;
            tcp_opt.val = t;
            udp_opt.val = u;
            dns_opt.val = d;
            dhcp_opt.val = dh;
            http_opt.val = h;
            http2_opt.val = h2;
            ws_opt.val = w;
            tls_opt.val = tl;
            quic_opt.val = q;
            redis_opt.val = rd;
            postgres_opt.val = pg;
            ssh_opt.val = sh;
            mysql_opt.val = my;
            mqtt_opt.val = mq;
            grpc_opt.val = gr;
          });
        } else {
          const _Err = ip6_res;
          const _e = _Err._0;
          const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$12 = "Malformed IPv6: ";
          _string_builder$7.val = `${_string_builder$7.val}${_p$12}`;
          _M0MPB13StringBuilder13write__objectGRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE(_string_builder$7, _e);
          info.val = _string_builder$7.val;
        }
        break;
      }
    }
  }
  return new _M0TP317xiang_2dning_2dzi9moonshark6packet15DissectedPacket(raw.index, raw.ts_sec, raw.ts_nsec, ts_us, relative_ms, data.length, raw.original_len, raw.file_offset, src, dst, protocol.val, info.val, layers, link_opt, arp_opt, ipv4_opt, ipv6_opt, icmp_opt.val, tcp_opt.val, udp_opt.val, dns_opt.val, dhcp_opt.val, http_opt.val, http2_opt.val, ws_opt.val, tls_opt.val, quic_opt.val, redis_opt.val, postgres_opt.val, ssh_opt.val, mysql_opt.val, mqtt_opt.val, grpc_opt.val, data, undefined, false, false, false);
}
function _M0IP317xiang_2dning_2dzi9moonshark6filter11FilterErrorPB4Show6output(self, logger) {
  if (self.$tag === 5) {
    const _LexError = self;
    const _pos = _LexError._0;
    const _message = _LexError._1;
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Filter lex error at col ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, _pos);
    const _p$2 = ": ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _message);
    logger.method_table.method_0(logger.self, _string_builder.val);
    return;
  } else {
    const _ParseError = self;
    const _pos = _ParseError._0;
    const _message = _ParseError._1;
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Filter parse error at col ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, _pos);
    const _p$2 = ": ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _message);
    logger.method_table.method_0(logger.self, _string_builder.val);
    return;
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter5CmpOp6symbol(self) {
  switch (self) {
    case 0: {
      return "==";
    }
    case 1: {
      return "!=";
    }
    case 2: {
      return ">";
    }
    case 3: {
      return ">=";
    }
    case 4: {
      return "<";
    }
    case 5: {
      return "<=";
    }
    case 6: {
      return "contains";
    }
    default: {
      return "startswith";
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter7Literal11to__display(self) {
  switch (self.$tag) {
    case 0: {
      const _Str = self;
      const _s = _Str._0;
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "\"";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _s);
      const _p$2 = "\"";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      return _string_builder.val;
    }
    case 1: {
      const _Num = self;
      const _n = _Num._0;
      return _M0MPC13int3Int18to__string_2einner(_n, 10);
    }
    default: {
      const _Bool = self;
      const _b = _Bool._0;
      return _b ? "true" : "false";
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter4Expr13to__canonical(self) {
  switch (self.$tag) {
    case 0: {
      const _Or = self;
      const _a = _Or._0;
      const _b = _Or._1;
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "(";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0MP317xiang_2dning_2dzi9moonshark6filter4Expr13to__canonical(_a));
      const _p$2 = " || ";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0MP317xiang_2dning_2dzi9moonshark6filter4Expr13to__canonical(_b));
      const _p$3 = ")";
      _string_builder.val = `${_string_builder.val}${_p$3}`;
      return _string_builder.val;
    }
    case 1: {
      const _And = self;
      const _a$2 = _And._0;
      const _b$2 = _And._1;
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$4 = "(";
      _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0MP317xiang_2dning_2dzi9moonshark6filter4Expr13to__canonical(_a$2));
      const _p$5 = " && ";
      _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0MP317xiang_2dning_2dzi9moonshark6filter4Expr13to__canonical(_b$2));
      const _p$6 = ")";
      _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
      return _string_builder$2.val;
    }
    case 2: {
      const _Not = self;
      const _x = _Not._0;
      const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$7 = "(!";
      _string_builder$3.val = `${_string_builder$3.val}${_p$7}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, _M0MP317xiang_2dning_2dzi9moonshark6filter4Expr13to__canonical(_x));
      const _p$8 = ")";
      _string_builder$3.val = `${_string_builder$3.val}${_p$8}`;
      return _string_builder$3.val;
    }
    case 3: {
      const _HasField = self;
      return _HasField._0;
    }
    case 4: {
      const _Compare = self;
      const _field = _Compare._0;
      const _op = _Compare._1;
      const _value = _Compare._2;
      const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _field);
      const _p$9 = " ";
      _string_builder$4.val = `${_string_builder$4.val}${_p$9}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _M0MP317xiang_2dning_2dzi9moonshark6filter5CmpOp6symbol(_op));
      const _p$10 = " ";
      _string_builder$4.val = `${_string_builder$4.val}${_p$10}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, _M0MP317xiang_2dning_2dzi9moonshark6filter7Literal11to__display(_value));
      return _string_builder$4.val;
    }
    default: {
      const _InSet = self;
      const _field$2 = _InSet._0;
      const _values = _InSet._1;
      const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$5, _field$2);
      const _p$11 = " in {";
      _string_builder$5.val = `${_string_builder$5.val}${_p$11}`;
      const _p$12 = _string_builder$5.val;
      sb.val = `${sb.val}${_p$12}`;
      let _tmp = 0;
      while (true) {
        const i = _tmp;
        if (i < _values.len) {
          if (i > 0) {
            const _p$13 = ", ";
            sb.val = `${sb.val}${_p$13}`;
          }
          if (i < 0 || i >= _values.len) {
            $panic();
          }
          const _p$13 = _M0MP317xiang_2dning_2dzi9moonshark6filter7Literal11to__display(_values.buf[i]);
          sb.val = `${sb.val}${_p$13}`;
          _tmp = i + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _M0IPB13StringBuilderPB6Logger11write__char(sb, 125);
      return sb.val;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter16is__ident__start(c) {
  return c >= 97 && c <= 122 || (c >= 65 && c <= 90 || c === 95);
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter15is__ident__char(c) {
  return _M0FP317xiang_2dning_2dzi9moonshark6filter16is__ident__start(c) || (c >= 48 && c <= 57 || (c === 46 || c === 45));
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter9to__lower(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char;
      if (code >= 65 && code <= 90) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, code + 32 | 0);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter8tokenize(input) {
  const chars = new _M0TPB5ArrayGcE([], 0);
  const _bind = input.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = input.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = input.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      _M0MPC15array5Array4pushGcE(chars, _decoded_char);
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  const n = chars.len;
  const tokens = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenE([], 0);
  let i = 0;
  while (true) {
    if (i < n) {
      const _bind$2 = i;
      if (_bind$2 < 0 || _bind$2 >= chars.len) {
        $panic();
      }
      const c = chars.buf[_bind$2];
      if (c === 32 || (c === 9 || (c === 13 || c === 10))) {
        i = i + 1 | 0;
        continue;
      }
      const start = i;
      if (c === 40) {
        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LParen__, start));
        i = i + 1 | 0;
      } else {
        if (c === 41) {
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RParen__, start));
          i = i + 1 | 0;
        } else {
          if (c === 123) {
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6LBrace__, start));
            i = i + 1 | 0;
          } else {
            if (c === 125) {
              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind6RBrace__, start));
              i = i + 1 | 0;
            } else {
              if (c === 44) {
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Comma__, start));
                i = i + 1 | 0;
              } else {
                let _tmp$2;
                if (c === 38) {
                  let _tmp$3;
                  if ((i + 1 | 0) < n) {
                    const _bind$3 = i + 1 | 0;
                    if (_bind$3 < 0 || _bind$3 >= chars.len) {
                      $panic();
                    }
                    _tmp$3 = chars.buf[_bind$3] === 38;
                  } else {
                    _tmp$3 = false;
                  }
                  _tmp$2 = _tmp$3;
                } else {
                  _tmp$2 = false;
                }
                if (_tmp$2) {
                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3And__, start));
                  i = i + 2 | 0;
                } else {
                  let _tmp$3;
                  if (c === 124) {
                    let _tmp$4;
                    if ((i + 1 | 0) < n) {
                      const _bind$3 = i + 1 | 0;
                      if (_bind$3 < 0 || _bind$3 >= chars.len) {
                        $panic();
                      }
                      _tmp$4 = chars.buf[_bind$3] === 124;
                    } else {
                      _tmp$4 = false;
                    }
                    _tmp$3 = _tmp$4;
                  } else {
                    _tmp$3 = false;
                  }
                  if (_tmp$3) {
                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Or__, start));
                    i = i + 2 | 0;
                  } else {
                    let _tmp$4;
                    if (c === 61) {
                      let _tmp$5;
                      if ((i + 1 | 0) < n) {
                        const _bind$3 = i + 1 | 0;
                        if (_bind$3 < 0 || _bind$3 >= chars.len) {
                          $panic();
                        }
                        _tmp$5 = chars.buf[_bind$3] === 61;
                      } else {
                        _tmp$5 = false;
                      }
                      _tmp$4 = _tmp$5;
                    } else {
                      _tmp$4 = false;
                    }
                    if (_tmp$4) {
                      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Eq__, start));
                      i = i + 2 | 0;
                    } else {
                      let _tmp$5;
                      if (c === 33) {
                        let _tmp$6;
                        if ((i + 1 | 0) < n) {
                          const _bind$3 = i + 1 | 0;
                          if (_bind$3 < 0 || _bind$3 >= chars.len) {
                            $panic();
                          }
                          _tmp$6 = chars.buf[_bind$3] === 61;
                        } else {
                          _tmp$6 = false;
                        }
                        _tmp$5 = _tmp$6;
                      } else {
                        _tmp$5 = false;
                      }
                      if (_tmp$5) {
                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ne__, start));
                        i = i + 2 | 0;
                      } else {
                        if (c === 33) {
                          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Not__, start));
                          i = i + 1 | 0;
                        } else {
                          let _tmp$6;
                          if (c === 62) {
                            let _tmp$7;
                            if ((i + 1 | 0) < n) {
                              const _bind$3 = i + 1 | 0;
                              if (_bind$3 < 0 || _bind$3 >= chars.len) {
                                $panic();
                              }
                              _tmp$7 = chars.buf[_bind$3] === 61;
                            } else {
                              _tmp$7 = false;
                            }
                            _tmp$6 = _tmp$7;
                          } else {
                            _tmp$6 = false;
                          }
                          if (_tmp$6) {
                            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ge__, start));
                            i = i + 2 | 0;
                          } else {
                            if (c === 62) {
                              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Gt__, start));
                              i = i + 1 | 0;
                            } else {
                              let _tmp$7;
                              if (c === 60) {
                                let _tmp$8;
                                if ((i + 1 | 0) < n) {
                                  const _bind$3 = i + 1 | 0;
                                  if (_bind$3 < 0 || _bind$3 >= chars.len) {
                                    $panic();
                                  }
                                  _tmp$8 = chars.buf[_bind$3] === 61;
                                } else {
                                  _tmp$8 = false;
                                }
                                _tmp$7 = _tmp$8;
                              } else {
                                _tmp$7 = false;
                              }
                              if (_tmp$7) {
                                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Le__, start));
                                i = i + 2 | 0;
                              } else {
                                if (c === 60) {
                                  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Lt__, start));
                                  i = i + 1 | 0;
                                } else {
                                  if (c === 34 || c === 39) {
                                    i = i + 1 | 0;
                                    const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                                    let closed = false;
                                    while (true) {
                                      if (i < n) {
                                        let _tmp$8;
                                        const _bind$3 = i;
                                        if (_bind$3 < 0 || _bind$3 >= chars.len) {
                                          $panic();
                                        }
                                        if (chars.buf[_bind$3] === 92) {
                                          _tmp$8 = (i + 1 | 0) < n;
                                        } else {
                                          _tmp$8 = false;
                                        }
                                        if (_tmp$8) {
                                          const _bind$4 = i + 1 | 0;
                                          if (_bind$4 < 0 || _bind$4 >= chars.len) {
                                            $panic();
                                          }
                                          _M0IPB13StringBuilderPB6Logger11write__char(sb, chars.buf[_bind$4]);
                                          i = i + 2 | 0;
                                        } else {
                                          const _bind$4 = i;
                                          if (_bind$4 < 0 || _bind$4 >= chars.len) {
                                            $panic();
                                          }
                                          if (chars.buf[_bind$4] === c) {
                                            i = i + 1 | 0;
                                            closed = true;
                                            break;
                                          } else {
                                            const _bind$5 = i;
                                            if (_bind$5 < 0 || _bind$5 >= chars.len) {
                                              $panic();
                                            }
                                            _M0IPB13StringBuilderPB6Logger11write__char(sb, chars.buf[_bind$5]);
                                            i = i + 1 | 0;
                                          }
                                        }
                                        continue;
                                      } else {
                                        break;
                                      }
                                    }
                                    if (!closed) {
                                      return new _M0DTPC16result6ResultGRPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenERP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error63xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eLexError(start, "unterminated string literal"));
                                    }
                                    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind9StringLit(sb.val), start));
                                  } else {
                                    if (c >= 48 && c <= 57) {
                                      const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                                      let has_addr_char = false;
                                      while (true) {
                                        let _tmp$8;
                                        if (i < n) {
                                          let _tmp$9;
                                          let _tmp$10;
                                          const _bind$3 = i;
                                          if (_bind$3 < 0 || _bind$3 >= chars.len) {
                                            $panic();
                                          }
                                          if (chars.buf[_bind$3] >= 48) {
                                            const _bind$4 = i;
                                            if (_bind$4 < 0 || _bind$4 >= chars.len) {
                                              $panic();
                                            }
                                            _tmp$10 = chars.buf[_bind$4] <= 57;
                                          } else {
                                            _tmp$10 = false;
                                          }
                                          if (_tmp$10) {
                                            _tmp$9 = true;
                                          } else {
                                            let _tmp$11;
                                            const _bind$4 = i;
                                            if (_bind$4 < 0 || _bind$4 >= chars.len) {
                                              $panic();
                                            }
                                            if (chars.buf[_bind$4] === 46) {
                                              _tmp$11 = true;
                                            } else {
                                              let _tmp$12;
                                              const _bind$5 = i;
                                              if (_bind$5 < 0 || _bind$5 >= chars.len) {
                                                $panic();
                                              }
                                              if (chars.buf[_bind$5] === 58) {
                                                _tmp$12 = true;
                                              } else {
                                                const _bind$6 = i;
                                                if (_bind$6 < 0 || _bind$6 >= chars.len) {
                                                  $panic();
                                                }
                                                _tmp$12 = chars.buf[_bind$6] === 47;
                                              }
                                              _tmp$11 = _tmp$12;
                                            }
                                            _tmp$9 = _tmp$11;
                                          }
                                          _tmp$8 = _tmp$9;
                                        } else {
                                          _tmp$8 = false;
                                        }
                                        if (_tmp$8) {
                                          let _tmp$9;
                                          const _bind$3 = i;
                                          if (_bind$3 < 0 || _bind$3 >= chars.len) {
                                            $panic();
                                          }
                                          if (chars.buf[_bind$3] === 46) {
                                            _tmp$9 = true;
                                          } else {
                                            let _tmp$10;
                                            const _bind$4 = i;
                                            if (_bind$4 < 0 || _bind$4 >= chars.len) {
                                              $panic();
                                            }
                                            if (chars.buf[_bind$4] === 58) {
                                              _tmp$10 = true;
                                            } else {
                                              const _bind$5 = i;
                                              if (_bind$5 < 0 || _bind$5 >= chars.len) {
                                                $panic();
                                              }
                                              _tmp$10 = chars.buf[_bind$5] === 47;
                                            }
                                            _tmp$9 = _tmp$10;
                                          }
                                          if (_tmp$9) {
                                            has_addr_char = true;
                                          }
                                          const _bind$4 = i;
                                          if (_bind$4 < 0 || _bind$4 >= chars.len) {
                                            $panic();
                                          }
                                          _M0IPB13StringBuilderPB6Logger11write__char(sb, chars.buf[_bind$4]);
                                          i = i + 1 | 0;
                                          continue;
                                        } else {
                                          break;
                                        }
                                      }
                                      const raw = sb.val;
                                      if (has_addr_char) {
                                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind9StringLit(raw), start));
                                      } else {
                                        let val = 0;
                                        const _bind$3 = raw.length;
                                        let _tmp$8 = 0;
                                        while (true) {
                                          const _string_index = _tmp$8;
                                          if (_string_index < _bind$3) {
                                            let _decoded_next_string_index;
                                            let _decoded_char;
                                            _L: {
                                              const _bind$4 = raw.charCodeAt(_string_index);
                                              if (_bind$4 >= 55296 && _bind$4 <= 56319 && (_string_index + 1 | 0) < _bind$3) {
                                                const _bind$5 = raw.charCodeAt(_string_index + 1 | 0);
                                                if (_bind$5 >= 56320 && _bind$5 <= 57343) {
                                                  const _tmp$9 = _string_index + 2 | 0;
                                                  const _p = (((Math.imul(_bind$4 - 55296 | 0, 1024) | 0) + _bind$5 | 0) - 56320 | 0) + 65536 | 0;
                                                  _decoded_next_string_index = _tmp$9;
                                                  _decoded_char = _p;
                                                  break _L;
                                                } else {
                                                  const _tmp$9 = _string_index + 1 | 0;
                                                  const _p = _bind$4;
                                                  _decoded_next_string_index = _tmp$9;
                                                  _decoded_char = _p;
                                                  break _L;
                                                }
                                              } else {
                                                const _tmp$9 = _string_index + 1 | 0;
                                                const _p = _bind$4;
                                                _decoded_next_string_index = _tmp$9;
                                                _decoded_char = _p;
                                                break _L;
                                              }
                                            }
                                            val = (Math.imul(val, 10) | 0) + (_decoded_char - 48 | 0) | 0;
                                            _tmp$8 = _decoded_next_string_index;
                                            continue;
                                          } else {
                                            break;
                                          }
                                        }
                                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind9NumberLit(val), start));
                                      }
                                    } else {
                                      if (_M0FP317xiang_2dning_2dzi9moonshark6filter16is__ident__start(c)) {
                                        const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                                        while (true) {
                                          let _tmp$8;
                                          if (i < n) {
                                            const _bind$3 = i;
                                            if (_bind$3 < 0 || _bind$3 >= chars.len) {
                                              $panic();
                                            }
                                            _tmp$8 = _M0FP317xiang_2dning_2dzi9moonshark6filter15is__ident__char(chars.buf[_bind$3]);
                                          } else {
                                            _tmp$8 = false;
                                          }
                                          if (_tmp$8) {
                                            const _bind$3 = i;
                                            if (_bind$3 < 0 || _bind$3 >= chars.len) {
                                              $panic();
                                            }
                                            _M0IPB13StringBuilderPB6Logger11write__char(sb, chars.buf[_bind$3]);
                                            i = i + 1 | 0;
                                            continue;
                                          } else {
                                            break;
                                          }
                                        }
                                        const word = sb.val;
                                        const lw = _M0FP317xiang_2dning_2dzi9moonshark6filter9to__lower(word);
                                        let kind;
                                        switch (lw) {
                                          case "and": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3And__;
                                            break;
                                          }
                                          case "or": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Or__;
                                            break;
                                          }
                                          case "not": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Not__;
                                            break;
                                          }
                                          case "contains": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind8Contains__;
                                            break;
                                          }
                                          case "startswith": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind10StartsWith__;
                                            break;
                                          }
                                          case "in": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2In__;
                                            break;
                                          }
                                          case "eq": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Eq__;
                                            break;
                                          }
                                          case "ne": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ne__;
                                            break;
                                          }
                                          case "gt": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Gt__;
                                            break;
                                          }
                                          case "ge": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Ge__;
                                            break;
                                          }
                                          case "lt": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Lt__;
                                            break;
                                          }
                                          case "le": {
                                            kind = _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind2Le__;
                                            break;
                                          }
                                          default: {
                                            kind = new _M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind5Ident(lw);
                                          }
                                        }
                                        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(kind, start));
                                      } else {
                                        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                                        const _p = "unexpected character '";
                                        _string_builder.val = `${_string_builder.val}${_p}`;
                                        _M0MPB13StringBuilder13write__objectGcE(_string_builder, c);
                                        const _p$2 = "'";
                                        _string_builder.val = `${_string_builder.val}${_p$2}`;
                                        return new _M0DTPC16result6ResultGRPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenERP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error63xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eLexError(start, _string_builder.val));
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
      continue;
    } else {
      break;
    }
  }
  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tokens, new _M0TP317xiang_2dning_2dzi9moonshark6filter5Token(_M0DTP317xiang_2dning_2dzi9moonshark6filter9TokenKind3Eof__, n));
  return new _M0DTPC16result6ResultGRPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter5TokenERP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(tokens);
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self) {
  const _bind = self.tokens;
  const _bind$2 = self.pos;
  if (_bind$2 < 0 || _bind$2 >= _bind.len) {
    $panic();
  }
  return _bind.buf[_bind$2];
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self) {
  const _bind = self.tokens;
  const _bind$2 = self.pos;
  if (_bind$2 < 0 || _bind$2 >= _bind.len) {
    $panic();
  }
  const t = _bind.buf[_bind$2];
  if ((self.pos + 1 | 0) < self.tokens.len) {
    self.pos = self.pos + 1 | 0;
  }
  return t;
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser9parse__or(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser10parse__and(self);
  let left;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    left = _ok._0;
  } else {
    return _bind;
  }
  while (true) {
    const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
    if (_bind$2.$tag === 4) {
      _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
      const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser10parse__and(self);
      let right;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        right = _ok._0;
      } else {
        return _bind$3;
      }
      left = new _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr2Or(left, right);
    } else {
      break;
    }
    continue;
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(left);
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser10parse__and(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser12parse__unary(self);
  let left;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    left = _ok._0;
  } else {
    return _bind;
  }
  while (true) {
    const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
    if (_bind$2.$tag === 3) {
      _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
      const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser12parse__unary(self);
      let right;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        right = _ok._0;
      } else {
        return _bind$3;
      }
      left = new _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr3And(left, right);
    } else {
      break;
    }
    continue;
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(left);
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser12parse__unary(self) {
  const _bind = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
  if (_bind.$tag === 5) {
    _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
    const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser12parse__unary(self);
    let _tmp;
    if (_bind$2.$tag === 1) {
      const _ok = _bind$2;
      _tmp = _ok._0;
    } else {
      return _bind$2;
    }
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(new _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr3Not(_tmp));
  } else {
    return _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primary(self);
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primary(self) {
  const tok = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self);
  const _bind = tok.kind;
  switch (_bind.$tag) {
    case 15: {
      _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
      const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser9parse__or(self);
      let inner;
      if (_bind$2.$tag === 1) {
        const _ok = _bind$2;
        inner = _ok._0;
      } else {
        return _bind$2;
      }
      const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
      if (_bind$3.$tag === 16) {
        _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(inner);
      } else {
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(_M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).pos, "expected closing ')'"));
      }
    }
    case 0: {
      const _Ident = _bind;
      const _field = _Ident._0;
      _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
      const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
      if (_bind$4.$tag === 14) {
        _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
        const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
        if (_bind$5.$tag === 17) {
          _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
          const values = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6filter7LiteralE([], 0);
          _L: while (true) {
            const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
            switch (_bind$6.$tag) {
              case 18: {
                _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
                break _L;
              }
              case 19: {
                _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
                continue _L;
              }
              case 20: {
                return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(_M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).pos, "unterminated set literal; expected '}'"));
              }
              default: {
                const item = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
                const _bind$7 = item.kind;
                let lit;
                switch (_bind$7.$tag) {
                  case 1: {
                    const _StringLit = _bind$7;
                    const _s = _StringLit._0;
                    lit = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Str(_s);
                    break;
                  }
                  case 2: {
                    const _NumberLit = _bind$7;
                    const _n = _NumberLit._0;
                    lit = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Num(_n);
                    break;
                  }
                  case 0: {
                    const _Ident$2 = _bind$7;
                    const _x = _Ident$2._0;
                    switch (_x) {
                      case "true": {
                        lit = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4478;
                        break;
                      }
                      case "false": {
                        lit = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4479;
                        break;
                      }
                      default: {
                        lit = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Str(_x);
                      }
                    }
                    break;
                  }
                  default: {
                    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(item.pos, "expected literal inside '{...}' set"));
                  }
                }
                _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(values, lit);
              }
            }
            continue;
          }
          return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(new _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr5InSet(_field, values));
        } else {
          return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(_M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).pos, "expected '{' after 'in' operator"));
        }
      }
      const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(self).kind;
      let op_opt;
      switch (_bind$5.$tag) {
        case 6: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4480;
          break;
        }
        case 7: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4481;
          break;
        }
        case 8: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4482;
          break;
        }
        case 9: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4483;
          break;
        }
        case 10: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4484;
          break;
        }
        case 11: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4485;
          break;
        }
        case 12: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4486;
          break;
        }
        case 13: {
          op_opt = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4487;
          break;
        }
        default: {
          op_opt = undefined;
        }
      }
      if (op_opt === undefined) {
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(new _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr8HasField(_field));
      } else {
        const _Some = op_opt;
        const _op = _Some;
        _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
        const rhs = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser7advance(self);
        const _bind$6 = rhs.kind;
        let lit;
        switch (_bind$6.$tag) {
          case 1: {
            const _StringLit = _bind$6;
            const _s = _StringLit._0;
            lit = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Str(_s);
            break;
          }
          case 2: {
            const _NumberLit = _bind$6;
            const _n = _NumberLit._0;
            lit = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Num(_n);
            break;
          }
          case 0: {
            const _Ident$2 = _bind$6;
            const _x = _Ident$2._0;
            switch (_x) {
              case "true": {
                lit = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4488;
                break;
              }
              case "false": {
                lit = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser14parse__primaryN6constrS4489;
                break;
              }
              default: {
                lit = new _M0DTP317xiang_2dning_2dzi9moonshark6filter7Literal3Str(_x);
              }
            }
            break;
          }
          default: {
            return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(rhs.pos, "expected literal value after comparison operator"));
          }
        }
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(new _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr7Compare(_field, _op, lit));
      }
    }
    default: {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(tok.pos, "expected field name, protocol name, or '('"));
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter13parse__filter(input) {
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark6filter8tokenize(input);
  let tokens;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    tokens = _ok._0;
  } else {
    return _bind;
  }
  const p = new _M0TP317xiang_2dning_2dzi9moonshark6filter6Parser(tokens, 0);
  const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser9parse__or(p);
  let expr;
  if (_bind$2.$tag === 1) {
    const _ok = _bind$2;
    expr = _ok._0;
  } else {
    return _bind$2;
  }
  const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(p).kind;
  if (_bind$3.$tag === 20) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE2Ok(expr);
  } else {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6filter4ExprRP317xiang_2dning_2dzi9moonshark6filter11FilterErrorE3Err(new _M0DTPC15error5Error65xiang_2dning_2dzi_2fmoonshark_2ffilter_2eFilterError_2eParseError(_M0MP317xiang_2dning_2dzi9moonshark6filter6Parser4peek(p).pos, "unexpected trailing token in filter expression"));
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter14extract__field(pkt, field) {
  _L: {
    _L$2: {
      _L$3: {
        _L$4: {
          _L$5: {
            _L$6: {
              _L$7: {
                _L$8: {
                  switch (field) {
                    case "arp": {
                      const _bind = pkt.arp;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind === undefined));
                    }
                    case "ip": {
                      break _L$8;
                    }
                    case "ipv4": {
                      break _L$8;
                    }
                    case "ipv6": {
                      const _bind$2 = pkt.ipv6;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$2 === undefined));
                    }
                    case "icmp": {
                      const _bind$3 = pkt.icmp;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$3 === undefined));
                    }
                    case "tcp": {
                      const _bind$4 = pkt.tcp;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$4 === undefined));
                    }
                    case "udp": {
                      const _bind$5 = pkt.udp;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$5 === undefined));
                    }
                    case "dns": {
                      const _bind$6 = pkt.dns;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$6 === undefined));
                    }
                    case "dhcp": {
                      const _bind$7 = pkt.dhcp;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$7 === undefined));
                    }
                    case "http": {
                      const _bind$8 = pkt.http;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$8 === undefined));
                    }
                    case "http2": {
                      const _bind$9 = pkt.http2;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$9 === undefined));
                    }
                    case "ws": {
                      break _L$7;
                    }
                    case "websocket": {
                      break _L$7;
                    }
                    case "tls": {
                      const _bind$10 = pkt.tls;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$10 === undefined));
                    }
                    case "quic": {
                      const _bind$11 = pkt.quic;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$11 === undefined));
                    }
                    case "redis": {
                      const _bind$12 = pkt.redis;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$12 === undefined));
                    }
                    case "pg": {
                      break _L$6;
                    }
                    case "postgres": {
                      break _L$6;
                    }
                    case "postgresql": {
                      break _L$6;
                    }
                    case "ssh": {
                      const _bind$13 = pkt.ssh;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$13 === undefined));
                    }
                    case "mysql": {
                      const _bind$14 = pkt.mysql;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$14 === undefined));
                    }
                    case "mqtt": {
                      const _bind$15 = pkt.mqtt;
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind$15 === undefined));
                    }
                    case "grpc": {
                      break _L$5;
                    }
                    case "protobuf": {
                      break _L$5;
                    }
                    case "frame.number": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(pkt.index);
                    }
                    case "frame.len": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(pkt.captured_len);
                    }
                    case "frame.protocol": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_M0FP317xiang_2dning_2dzi9moonshark6filter9to__lower(pkt.protocol));
                    }
                    case "frame.info": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(pkt.info);
                    }
                    case "ip.src": {
                      break _L$4;
                    }
                    case "ipv4.src": {
                      break _L$4;
                    }
                    case "ipv6.src": {
                      break _L$4;
                    }
                    case "ip.dst": {
                      break _L$3;
                    }
                    case "ipv4.dst": {
                      break _L$3;
                    }
                    case "ipv6.dst": {
                      break _L$3;
                    }
                    case "ip.addr": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue9VMultiStr(new _M0TPB5ArrayGsE([pkt.src, pkt.dst], 2));
                    }
                    case "ip.ttl": {
                      const _bind$16 = pkt.ipv4;
                      if (_bind$16 === undefined) {
                        const _bind$17 = pkt.ipv6;
                        if (_bind$17 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some = _bind$17;
                          const _ip6 = _Some;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_ip6.hop_limit);
                        }
                      } else {
                        const _Some = _bind$16;
                        const _ip = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_ip.ttl);
                      }
                    }
                    case "ip.proto": {
                      const _bind$17 = pkt.ipv4;
                      if (_bind$17 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$17;
                        const _ip = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_ip.protocol);
                      }
                    }
                    case "tcp.srcport": {
                      const _bind$18 = pkt.tcp;
                      if (_bind$18 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$18;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_t.src_port);
                      }
                    }
                    case "tcp.dstport": {
                      const _bind$19 = pkt.tcp;
                      if (_bind$19 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$19;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_t.dst_port);
                      }
                    }
                    case "tcp.port": {
                      const _bind$20 = pkt.tcp;
                      if (_bind$20 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$20;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue9VMultiInt(new _M0TPB5ArrayGiE([_t.src_port, _t.dst_port], 2));
                      }
                    }
                    case "tcp.len": {
                      const _bind$21 = pkt.tcp;
                      if (_bind$21 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$21;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_t.payload_len);
                      }
                    }
                    case "tcp.window": {
                      const _bind$22 = pkt.tcp;
                      if (_bind$22 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$22;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_t.window);
                      }
                    }
                    case "tcp.stream": {
                      const _bind$23 = pkt.flow_id;
                      if (_bind$23 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$23;
                        const _fid = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_fid);
                      }
                    }
                    case "tcp.flags.syn": {
                      const _bind$24 = pkt.tcp;
                      if (_bind$24 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$24;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_t.flags.syn);
                      }
                    }
                    case "tcp.flags.ack": {
                      const _bind$25 = pkt.tcp;
                      if (_bind$25 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$25;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_t.flags.ack);
                      }
                    }
                    case "tcp.flags.rst": {
                      const _bind$26 = pkt.tcp;
                      if (_bind$26 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$26;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_t.flags.rst);
                      }
                    }
                    case "tcp.flags.fin": {
                      const _bind$27 = pkt.tcp;
                      if (_bind$27 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$27;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_t.flags.fin);
                      }
                    }
                    case "tcp.flags.psh": {
                      const _bind$28 = pkt.tcp;
                      if (_bind$28 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$28;
                        const _t = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_t.flags.psh);
                      }
                    }
                    case "tcp.retrans": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(pkt.is_retransmission);
                    }
                    case "tcp.ooo": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(pkt.is_out_of_order);
                    }
                    case "tcp.zero_window": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(pkt.is_zero_window);
                    }
                    case "udp.srcport": {
                      const _bind$29 = pkt.udp;
                      if (_bind$29 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$29;
                        const _u = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_u.src_port);
                      }
                    }
                    case "udp.dstport": {
                      const _bind$30 = pkt.udp;
                      if (_bind$30 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$30;
                        const _u = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_u.dst_port);
                      }
                    }
                    case "udp.port": {
                      const _bind$31 = pkt.udp;
                      if (_bind$31 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$31;
                        const _u = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue9VMultiInt(new _M0TPB5ArrayGiE([_u.src_port, _u.dst_port], 2));
                      }
                    }
                    case "dns.qry.name": {
                      const _bind$32 = pkt.dns;
                      if (_bind$32 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$32;
                        const _d = _Some;
                        if (_d.questions.len > 0) {
                          const _bind$33 = _d.questions;
                          if (0 >= _bind$33.len) {
                            $panic();
                          }
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_bind$33.buf[0].name);
                        } else {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        }
                      }
                    }
                    case "dns.rcode": {
                      const _bind$33 = pkt.dns;
                      if (_bind$33 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$33;
                        const _d = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_d.rcode);
                      }
                    }
                    case "dns.is_response": {
                      const _bind$34 = pkt.dns;
                      if (_bind$34 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$34;
                        const _d = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_d.is_response);
                      }
                    }
                    case "http.method": {
                      const _bind$35 = pkt.http;
                      if (_bind$35 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$35;
                        const _h = _Some;
                        return _h.is_request ? new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_h.method_name) : _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      }
                    }
                    case "http.uri": {
                      const _bind$36 = pkt.http;
                      if (_bind$36 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$36;
                        const _h = _Some;
                        return _h.is_request ? new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_h.uri) : _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      }
                    }
                    case "http.host": {
                      const _bind$37 = pkt.http;
                      if (_bind$37 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$37;
                        const _h = _Some;
                        const _bind$38 = _h.host;
                        if (_bind$38 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$38;
                          const _host = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_host);
                        }
                      }
                    }
                    case "http.status": {
                      break _L$2;
                    }
                    case "http.response.code": {
                      break _L$2;
                    }
                    case "tls.sni": {
                      break _L;
                    }
                    case "tls.handshake.extensions_server_name": {
                      break _L;
                    }
                    case "tls.ja3": {
                      const _bind$38 = pkt.tls;
                      if (_bind$38 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$38;
                        const _tl = _Some;
                        const _bind$39 = _tl.ja3_hash;
                        if (_bind$39 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$39;
                          const _h = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_h);
                        }
                      }
                    }
                    case "tls.ja4": {
                      const _bind$39 = pkt.tls;
                      if (_bind$39 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$39;
                        const _tl = _Some;
                        const _bind$40 = _tl.ja4_fingerprint;
                        if (_bind$40 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$40;
                          const _h = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_h);
                        }
                      }
                    }
                    case "tls.alert": {
                      const _bind$40 = pkt.tls;
                      if (_bind$40 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$40;
                        const _tl = _Some;
                        const _bind$41 = _tl.alert_description;
                        if (_bind$41 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$41;
                          const _d = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_d);
                        }
                      }
                    }
                    case "tls.alert.level": {
                      const _bind$41 = pkt.tls;
                      if (_bind$41 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$41;
                        const _tl = _Some;
                        const _bind$42 = _tl.alert_level;
                        if (_bind$42 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$42;
                          const _l = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_l);
                        }
                      }
                    }
                    case "tls.version": {
                      const _bind$42 = pkt.tls;
                      if (_bind$42 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$42;
                        const _tl = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_tl.effective_version);
                      }
                    }
                    case "dhcp.type": {
                      const _bind$43 = pkt.dhcp;
                      if (_bind$43 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$43;
                        const _d = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_d.message_type_name);
                      }
                    }
                    case "dhcp.hostname": {
                      const _bind$44 = pkt.dhcp;
                      if (_bind$44 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$44;
                        const _d = _Some;
                        const _bind$45 = _d.hostname;
                        if (_bind$45 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$45;
                          const _h = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_h);
                        }
                      }
                    }
                    case "http2.type": {
                      const _bind$45 = pkt.http2;
                      if (_bind$45 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$45;
                        const _h2 = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_h2.frame_type_name);
                      }
                    }
                    case "http2.stream": {
                      const _bind$46 = pkt.http2;
                      if (_bind$46 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$46;
                        const _h2 = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_h2.stream_id);
                      }
                    }
                    case "http2.error": {
                      const _bind$47 = pkt.http2;
                      if (_bind$47 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$47;
                        const _h2 = _Some;
                        const _bind$48 = _h2.error_name;
                        if (_bind$48 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$48;
                          const _e = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_e);
                        }
                      }
                    }
                    case "redis.cmd": {
                      const _bind$48 = pkt.redis;
                      if (_bind$48 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$48;
                        const _r = _Some;
                        const _bind$49 = _r.command;
                        if (_bind$49 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$49;
                          const _c = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_c);
                        }
                      }
                    }
                    case "redis.key": {
                      const _bind$49 = pkt.redis;
                      if (_bind$49 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$49;
                        const _r = _Some;
                        const _bind$50 = _r.key;
                        if (_bind$50 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$50;
                          const _k = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_k);
                        }
                      }
                    }
                    case "redis.is_error": {
                      const _bind$50 = pkt.redis;
                      if (_bind$50 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$50;
                        const _r = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_r.is_error);
                      }
                    }
                    case "redis.error": {
                      const _bind$51 = pkt.redis;
                      if (_bind$51 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$51;
                        const _r = _Some;
                        const _bind$52 = _r.error_message;
                        if (_bind$52 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$52;
                          const _em = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_em);
                        }
                      }
                    }
                    case "pg.type": {
                      const _bind$52 = pkt.postgres;
                      if (_bind$52 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$52;
                        const _p = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_p.msg_type);
                      }
                    }
                    case "pg.query": {
                      const _bind$53 = pkt.postgres;
                      if (_bind$53 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$53;
                        const _p = _Some;
                        const _bind$54 = _p.query;
                        if (_bind$54 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$54;
                          const _q = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_q);
                        }
                      }
                    }
                    case "pg.sqlstate": {
                      const _bind$54 = pkt.postgres;
                      if (_bind$54 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$54;
                        const _p = _Some;
                        const _bind$55 = _p.sqlstate;
                        if (_bind$55 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$55;
                          const _s = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_s);
                        }
                      }
                    }
                    case "pg.is_error": {
                      const _bind$55 = pkt.postgres;
                      if (_bind$55 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$55;
                        const _p = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_p.is_error);
                      }
                    }
                    case "pg.error": {
                      const _bind$56 = pkt.postgres;
                      if (_bind$56 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$56;
                        const _p = _Some;
                        const _bind$57 = _p.error_message;
                        if (_bind$57 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$57;
                          const _em = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_em);
                        }
                      }
                    }
                    case "ssh.version": {
                      const _bind$57 = pkt.ssh;
                      if (_bind$57 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$57;
                        const _s = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_s.protocol_version);
                      }
                    }
                    case "ssh.software": {
                      const _bind$58 = pkt.ssh;
                      if (_bind$58 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$58;
                        const _s = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_s.software);
                      }
                    }
                    case "ssh.legacy": {
                      const _bind$59 = pkt.ssh;
                      if (_bind$59 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$59;
                        const _s = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_s.is_legacy_v1);
                      }
                    }
                    case "mysql.type": {
                      const _bind$60 = pkt.mysql;
                      if (_bind$60 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$60;
                        const _m = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_m.packet_type);
                      }
                    }
                    case "mysql.query": {
                      const _bind$61 = pkt.mysql;
                      if (_bind$61 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$61;
                        const _m = _Some;
                        const _bind$62 = _m.query;
                        if (_bind$62 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$62;
                          const _q = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_q);
                        }
                      }
                    }
                    case "mysql.is_error": {
                      const _bind$62 = pkt.mysql;
                      if (_bind$62 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$62;
                        const _m = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_m.is_error);
                      }
                    }
                    case "mysql.error": {
                      const _bind$63 = pkt.mysql;
                      if (_bind$63 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$63;
                        const _m = _Some;
                        const _bind$64 = _m.error_message;
                        if (_bind$64 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$64;
                          const _em = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_em);
                        }
                      }
                    }
                    case "mysql.sqlstate": {
                      const _bind$64 = pkt.mysql;
                      if (_bind$64 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$64;
                        const _m = _Some;
                        const _bind$65 = _m.sqlstate;
                        if (_bind$65 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$65;
                          const _st = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_st);
                        }
                      }
                    }
                    case "mqtt.type": {
                      const _bind$65 = pkt.mqtt;
                      if (_bind$65 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$65;
                        const _m = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_m.packet_type_name);
                      }
                    }
                    case "mqtt.topic": {
                      const _bind$66 = pkt.mqtt;
                      if (_bind$66 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$66;
                        const _m = _Some;
                        const _bind$67 = _m.topic;
                        if (_bind$67 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$67;
                          const _t = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_t);
                        }
                      }
                    }
                    case "mqtt.client_id": {
                      const _bind$67 = pkt.mqtt;
                      if (_bind$67 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$67;
                        const _m = _Some;
                        const _bind$68 = _m.client_id;
                        if (_bind$68 === undefined) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$68;
                          const _c = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_c);
                        }
                      }
                    }
                    case "mqtt.cleartext_pwd": {
                      const _bind$68 = pkt.mqtt;
                      if (_bind$68 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$68;
                        const _m = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_m.has_cleartext_password);
                      }
                    }
                    case "grpc.fields": {
                      const _bind$69 = pkt.grpc;
                      if (_bind$69 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$69;
                        const _g = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_g.fields.len);
                      }
                    }
                    case "grpc.len": {
                      const _bind$70 = pkt.grpc;
                      if (_bind$70 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$70;
                        const _g = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_g.message_length);
                      }
                    }
                    case "dns.high_entropy": {
                      const _bind$71 = pkt.dns;
                      if (_bind$71 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$71;
                        const _d = _Some;
                        let hit = false;
                        const _bind$72 = _d.questions;
                        const _bind$73 = _bind$72.len;
                        const _bind$74 = _bind$72.buf;
                        let _tmp = 0;
                        while (true) {
                          const _ = _tmp;
                          if (_ < _bind$73) {
                            const q = _bind$74[_];
                            const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                            const _bind$75 = q.name;
                            const _bind$76 = _bind$75.length;
                            let _tmp$2 = 0;
                            while (true) {
                              const _string_index = _tmp$2;
                              if (_string_index < _bind$76) {
                                let _decoded_next_string_index;
                                let _decoded_char;
                                _L$9: {
                                  const _bind$77 = _bind$75.charCodeAt(_string_index);
                                  if (_bind$77 >= 55296 && _bind$77 <= 56319 && (_string_index + 1 | 0) < _bind$76) {
                                    const _bind$78 = _bind$75.charCodeAt(_string_index + 1 | 0);
                                    if (_bind$78 >= 56320 && _bind$78 <= 57343) {
                                      const _tmp$3 = _string_index + 2 | 0;
                                      const _p = (((Math.imul(_bind$77 - 55296 | 0, 1024) | 0) + _bind$78 | 0) - 56320 | 0) + 65536 | 0;
                                      _decoded_next_string_index = _tmp$3;
                                      _decoded_char = _p;
                                      break _L$9;
                                    } else {
                                      const _tmp$3 = _string_index + 1 | 0;
                                      const _p = _bind$77;
                                      _decoded_next_string_index = _tmp$3;
                                      _decoded_char = _p;
                                      break _L$9;
                                    }
                                  } else {
                                    const _tmp$3 = _string_index + 1 | 0;
                                    const _p = _bind$77;
                                    _decoded_next_string_index = _tmp$3;
                                    _decoded_char = _p;
                                    break _L$9;
                                  }
                                }
                                if (_decoded_char === 46) {
                                  break;
                                }
                                _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
                                _tmp$2 = _decoded_next_string_index;
                                continue;
                              } else {
                                break;
                              }
                            }
                            const lbl = sb.val;
                            if (lbl.length >= 24 && _M0FP317xiang_2dning_2dzi9moonshark5bytes24shannon__entropy__string(lbl) >= 3.5) {
                              hit = true;
                            }
                            _tmp = _ + 1 | 0;
                            continue;
                          } else {
                            break;
                          }
                        }
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(hit);
                      }
                    }
                    case "frame.anomaly": {
                      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(pkt.is_retransmission || (pkt.is_out_of_order || pkt.is_zero_window));
                    }
                    case "ip.checksum_valid": {
                      const _bind$72 = pkt.ipv4;
                      if (_bind$72 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$72;
                        const _ip = _Some;
                        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_ip.checksum_valid);
                      }
                    }
                    case "tcp.checksum_valid": {
                      const _bind$73 = pkt.tcp;
                      if (_bind$73 === undefined) {
                        return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                      } else {
                        const _Some = _bind$73;
                        const _t = _Some;
                        const _bind$74 = _t.checksum_valid;
                        if (_bind$74 === -1) {
                          return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                        } else {
                          const _Some$2 = _bind$74;
                          const _v = _Some$2;
                          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(_v);
                        }
                      }
                    }
                    default: {
                      return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
                    }
                  }
                }
                const _bind = pkt.ipv4;
                return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind === undefined));
              }
              const _bind = pkt.ws;
              return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind === undefined));
            }
            const _bind = pkt.postgres;
            return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind === undefined));
          }
          const _bind = pkt.grpc;
          return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VBool(!(_bind === undefined));
        }
        return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(pkt.src);
      }
      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(pkt.dst);
    }
    const _bind = pkt.http;
    if (_bind === undefined) {
      return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
    } else {
      const _Some = _bind;
      const _h = _Some;
      return !_h.is_request ? new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VInt(_h.status_code) : _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
    }
  }
  const _bind = pkt.tls;
  if (_bind === undefined) {
    return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
  } else {
    const _Some = _bind;
    const _tl = _Some;
    const _bind$2 = _tl.sni;
    if (_bind$2 === undefined) {
      return _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue5VNone__;
    } else {
      const _Some$2 = _bind$2;
      const _s = _Some$2;
      return new _M0DTP317xiang_2dning_2dzi9moonshark6filter10FieldValue4VStr(_s);
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter14eval__int__cmp(a, op, b) {
  switch (op) {
    case 0: {
      return a === b;
    }
    case 1: {
      return a !== b;
    }
    case 2: {
      return a > b;
    }
    case 3: {
      return a >= b;
    }
    case 4: {
      return a < b;
    }
    case 5: {
      return a <= b;
    }
    case 6: {
      return false;
    }
    default: {
      return false;
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter14eval__str__cmp(a, op, b) {
  if (_M0MPC16string6String8contains(b, _M0FP317xiang_2dning_2dzi9moonshark6filter14eval__str__cmpN6recordS4823)) {
    const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes17parse__ipv4__cidr(b);
    if (_bind === undefined) {
    } else {
      const in_net = _M0FP317xiang_2dning_2dzi9moonshark5bytes14ipv4__in__cidr(a, b);
      switch (op) {
        case 0: {
          return in_net;
        }
        case 1: {
          return !in_net;
        }
      }
    }
  }
  const la = _M0FP317xiang_2dning_2dzi9moonshark6filter9to__lower(a);
  const lb = _M0FP317xiang_2dning_2dzi9moonshark6filter9to__lower(b);
  switch (op) {
    case 0: {
      return la === lb;
    }
    case 1: {
      return !(la === lb);
    }
    case 6: {
      return _M0MPC16string6String8contains(la, new _M0TPC16string10StringView(lb, 0, lb.length));
    }
    case 7: {
      return _M0MPC16string6String11has__prefix(la, new _M0TPC16string10StringView(lb, 0, lb.length));
    }
    case 2: {
      return _M0IP016_24default__implPB7Compare2gtGsE(la, lb);
    }
    case 3: {
      return _M0IP016_24default__implPB7Compare2geGsE(la, lb);
    }
    case 4: {
      return _M0IP016_24default__implPB7Compare2ltGsE(la, lb);
    }
    default: {
      return _M0IP016_24default__implPB7Compare2leGsE(la, lb);
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6filter12eval__filter(expr, pkt) {
  let _tmp = expr;
  _L: while (true) {
    const expr$2 = _tmp;
    switch (expr$2.$tag) {
      case 0: {
        const _Or = expr$2;
        const _a = _Or._0;
        const _b = _Or._1;
        if (_M0FP317xiang_2dning_2dzi9moonshark6filter12eval__filter(_a, pkt)) {
          return true;
        } else {
          _tmp = _b;
          continue _L;
        }
      }
      case 1: {
        const _And = expr$2;
        const _a$2 = _And._0;
        const _b$2 = _And._1;
        if (_M0FP317xiang_2dning_2dzi9moonshark6filter12eval__filter(_a$2, pkt)) {
          _tmp = _b$2;
          continue _L;
        } else {
          return false;
        }
      }
      case 2: {
        const _Not = expr$2;
        const _inner = _Not._0;
        return !_M0FP317xiang_2dning_2dzi9moonshark6filter12eval__filter(_inner, pkt);
      }
      case 3: {
        const _HasField = expr$2;
        const _field = _HasField._0;
        const _bind = _M0FP317xiang_2dning_2dzi9moonshark6filter14extract__field(pkt, _field);
        switch (_bind.$tag) {
          case 0: {
            const _VBool = _bind;
            return _VBool._0;
          }
          case 1: {
            return true;
          }
          case 2: {
            return true;
          }
          case 3: {
            return true;
          }
          case 4: {
            return true;
          }
          default: {
            return false;
          }
        }
      }
      case 4: {
        const _Compare = expr$2;
        const _field$2 = _Compare._0;
        const _op = _Compare._1;
        const _value = _Compare._2;
        const _bind$2 = _M0FP317xiang_2dning_2dzi9moonshark6filter14extract__field(pkt, _field$2);
        switch (_bind$2.$tag) {
          case 1: {
            const _VInt = _bind$2;
            const _a$3 = _VInt._0;
            if (_value.$tag === 1) {
              const _Num = _value;
              const _b$3 = _Num._0;
              return _M0FP317xiang_2dning_2dzi9moonshark6filter14eval__int__cmp(_a$3, _op, _b$3);
            } else {
              return false;
            }
          }
          case 4: {
            const _VMultiInt = _bind$2;
            const _arr = _VMultiInt._0;
            if (_value.$tag === 1) {
              const _Num = _value;
              const _b$3 = _Num._0;
              if (_op === 1) {
                let all_ne = true;
                const _bind$3 = _arr.len;
                const _bind$4 = _arr.buf;
                let _tmp$2 = 0;
                while (true) {
                  const _ = _tmp$2;
                  if (_ < _bind$3) {
                    const x = _bind$4[_];
                    if (x === _b$3) {
                      all_ne = false;
                    }
                    _tmp$2 = _ + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                return all_ne;
              } else {
                let matched = false;
                const _bind$3 = _arr.len;
                const _bind$4 = _arr.buf;
                let _tmp$2 = 0;
                while (true) {
                  const _ = _tmp$2;
                  if (_ < _bind$3) {
                    const x = _bind$4[_];
                    if (_M0FP317xiang_2dning_2dzi9moonshark6filter14eval__int__cmp(x, _op, _b$3)) {
                      matched = true;
                    }
                    _tmp$2 = _ + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                return matched;
              }
            } else {
              return false;
            }
          }
          case 2: {
            const _VStr = _bind$2;
            const _a$4 = _VStr._0;
            if (_value.$tag === 0) {
              const _Str = _value;
              const _b$3 = _Str._0;
              return _M0FP317xiang_2dning_2dzi9moonshark6filter14eval__str__cmp(_a$4, _op, _b$3);
            } else {
              return false;
            }
          }
          case 3: {
            const _VMultiStr = _bind$2;
            const _arr$2 = _VMultiStr._0;
            if (_value.$tag === 0) {
              const _Str = _value;
              const _b$3 = _Str._0;
              if (_op === 1) {
                let all_ne = true;
                const _bind$3 = _arr$2.len;
                const _bind$4 = _arr$2.buf;
                let _tmp$2 = 0;
                while (true) {
                  const _ = _tmp$2;
                  if (_ < _bind$3) {
                    const s = _bind$4[_];
                    if (_M0FP317xiang_2dning_2dzi9moonshark6filter14eval__str__cmp(s, 0, _b$3)) {
                      all_ne = false;
                    }
                    _tmp$2 = _ + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                return all_ne;
              } else {
                let matched = false;
                const _bind$3 = _arr$2.len;
                const _bind$4 = _arr$2.buf;
                let _tmp$2 = 0;
                while (true) {
                  const _ = _tmp$2;
                  if (_ < _bind$3) {
                    const s = _bind$4[_];
                    if (_M0FP317xiang_2dning_2dzi9moonshark6filter14eval__str__cmp(s, _op, _b$3)) {
                      matched = true;
                    }
                    _tmp$2 = _ + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
                return matched;
              }
            } else {
              return false;
            }
          }
          case 0: {
            const _VBool$2 = _bind$2;
            const _a$5 = _VBool$2._0;
            switch (_value.$tag) {
              case 2: {
                const _Bool = _value;
                const _b$3 = _Bool._0;
                switch (_op) {
                  case 0: {
                    return _a$5 === _b$3;
                  }
                  case 1: {
                    return !(_a$5 === _b$3);
                  }
                  default: {
                    return false;
                  }
                }
              }
              case 1: {
                const _Num = _value;
                const _b$4 = _Num._0;
                switch (_op) {
                  case 0: {
                    return _a$5 === (_b$4 !== 0);
                  }
                  case 1: {
                    const _p = _b$4 !== 0;
                    return !(_a$5 === _p);
                  }
                  default: {
                    return false;
                  }
                }
              }
              default: {
                return false;
              }
            }
          }
          default: {
            return false;
          }
        }
      }
      default: {
        const _InSet = expr$2;
        const _field$3 = _InSet._0;
        const _values = _InSet._1;
        const _bind$3 = _values.len;
        const _bind$4 = _values.buf;
        let _tmp$2 = 0;
        while (true) {
          const _ = _tmp$2;
          if (_ < _bind$3) {
            const v = _bind$4[_];
            if (_M0FP317xiang_2dning_2dzi9moonshark6filter12eval__filter(new _M0DTP317xiang_2dning_2dzi9moonshark6filter4Expr7Compare(_field$3, 0, v), pkt)) {
              return true;
            }
            _tmp$2 = _ + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        return false;
      }
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark4flow8Severity5label(self) {
  switch (self) {
    case 0: {
      return "CRITICAL";
    }
    case 1: {
      return "WARNING";
    }
    default: {
      return "INFO";
    }
  }
}
function _M0MP317xiang_2dning_2dzi9moonshark4flow10DirTracker3new() {
  const _bind = [];
  return new _M0TP317xiang_2dning_2dzi9moonshark4flow10DirTracker(false, 0, _M0MPB3Map3MapGjiE(new _M0TPB9ArrayViewGUjiEE(_bind, 0, 0), undefined), new _M0TPB5ArrayGUjzEE([], 0), 0);
}
function _M0FP317xiang_2dning_2dzi9moonshark4flow19canonical__tcp__key(src_ip, src_port, dst_ip, dst_port) {
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, src_ip);
  const _p = ":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGjE(_string_builder, src_port);
  const a = _string_builder.val;
  const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, dst_ip);
  const _p$2 = ":";
  _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, dst_port);
  const b = _string_builder$2.val;
  if (_M0IP016_24default__implPB7Compare2leGsE(a, b)) {
    const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, a);
    const _p$3 = "<->";
    _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, b);
    return _string_builder$3.val;
  } else {
    const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, b);
    const _p$3 = "<->";
    _string_builder$3.val = `${_string_builder$3.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, a);
    return _string_builder$3.val;
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark4flow19reassemble__preview(chunks, max_chars) {
  if (chunks.len === 0) {
    return "";
  }
  const sorted = _M0MPC15array5Array4copyGUjzEE(chunks);
  let _tmp = 1;
  while (true) {
    const i = _tmp;
    if (i < sorted.len) {
      if (i < 0 || i >= sorted.len) {
        $panic();
      }
      const cur = sorted.buf[i];
      let j = i - 1 | 0;
      while (true) {
        let _tmp$2;
        if (j >= 0) {
          const _p = cur._0;
          const _bind = j;
          if (_bind < 0 || _bind >= sorted.len) {
            $panic();
          }
          const _p$2 = sorted.buf[_bind]._0;
          _tmp$2 = ((_p >>> 0) - (_p$2 >>> 0) | 0) < 0;
        } else {
          _tmp$2 = false;
        }
        if (_tmp$2) {
          const _bind = j + 1 | 0;
          const _bind$2 = j;
          if (_bind$2 < 0 || _bind$2 >= sorted.len) {
            $panic();
          }
          const _bind$3 = sorted.buf[_bind$2];
          if (_bind < 0 || _bind >= sorted.len) {
            $panic();
          }
          sorted.buf[_bind] = _bind$3;
          j = j - 1 | 0;
          continue;
        } else {
          break;
        }
      }
      const _bind = j + 1 | 0;
      if (_bind < 0 || _bind >= sorted.len) {
        $panic();
      }
      sorted.buf[_bind] = cur;
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(max_chars);
  let written = 0;
  const _bind = sorted.len;
  const _bind$2 = sorted.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind) {
      const item = _bind$2[_];
      const chunk = item._1;
      let _tmp$3 = 0;
      while (true) {
        const k = _tmp$3;
        if (k < chunk.length) {
          if (written >= max_chars) {
            break;
          }
          _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11write__byte(w, k >>> 0 < chunk.length ? chunk[k] : $oob());
          written = written + 1 | 0;
          _tmp$3 = k + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (written >= max_chars) {
        break;
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const combined = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
  return _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(combined, 0, combined.length);
}
function _M0FP317xiang_2dning_2dzi9moonshark4flow12lower__ascii(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const code = _decoded_char;
      if (code >= 65 && code <= 90) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, code + 32 | 0);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark4flow17first__dns__label(name) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = name.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = name.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = name.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char === 46) {
        break;
      }
      _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flows(packets) {
  const _bind = [];
  const flow_map = _M0MPB3Map3MapGsiE(new _M0TPB9ArrayViewGUsiEE(_bind, 0, 0), undefined);
  const builders = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow11FlowBuilderE([], 0);
  const diagnostics = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow10DiagnosticE([], 0);
  const _bind$2 = [];
  const proto_map = _M0MPB3Map3MapGsiE(new _M0TPB9ArrayViewGUsiEE(_bind$2, 0, 0), undefined);
  const retrans_pkts = new _M0TPB5ArrayGiE([], 0);
  const ooo_pkts = new _M0TPB5ArrayGiE([], 0);
  const zero_win_pkts = new _M0TPB5ArrayGiE([], 0);
  const rst_pkts = new _M0TPB5ArrayGiE([], 0);
  const bad_csum_pkts = new _M0TPB5ArrayGiE([], 0);
  const http_5xx_pkts = new _M0TPB5ArrayGiE([], 0);
  const http2_err_pkts = new _M0TPB5ArrayGiE([], 0);
  const tls_fatal_pkts = new _M0TPB5ArrayGiE([], 0);
  const dhcp_nak_pkts = new _M0TPB5ArrayGiE([], 0);
  const redis_err_pkts = new _M0TPB5ArrayGiE([], 0);
  const pg_err_pkts = new _M0TPB5ArrayGiE([], 0);
  const mysql_err_pkts = new _M0TPB5ArrayGiE([], 0);
  const mqtt_refuse_pkts = new _M0TPB5ArrayGiE([], 0);
  const legacy_ssh_pkts = new _M0TPB5ArrayGiE([], 0);
  const secret_leak_pkts = new _M0TPB5ArrayGiE([], 0);
  const dns_tunnel_pkts = new _M0TPB5ArrayGiE([], 0);
  const dns_nx_pkts = new _M0TPB5ArrayGiE([], 0);
  const _bind$3 = [];
  const syn_targets = _M0MPB3Map3MapGsRPB5ArrayGiEE(new _M0TPB9ArrayViewGUsRPB5ArrayGiEEE(_bind$3, 0, 0), undefined);
  const _bind$4 = [];
  const scan_ports = _M0MPB3Map3MapGsRPB3MapGjiEE(new _M0TPB9ArrayViewGUsRPB3MapGjiEEE(_bind$4, 0, 0), undefined);
  const _bind$5 = packets.len;
  const _bind$6 = packets.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$5) {
      const pkt = _bind$6[_];
      const cur_cnt = _M0MPC16option6Option10unwrap__orGiE(_M0MPB3Map3getGsiE(proto_map, pkt.protocol), 0);
      _M0MPB3Map3setGsiE(proto_map, pkt.protocol, cur_cnt + 1 | 0);
      const _bind$7 = pkt.ipv4;
      if (_bind$7 === undefined) {
      } else {
        const _Some = _bind$7;
        const _ip = _Some;
        if (!_ip.checksum_valid) {
          _M0MPC15array5Array4pushGiE(bad_csum_pkts, pkt.index);
        }
      }
      const _bind$8 = pkt.tcp;
      if (_bind$8 === undefined) {
      } else {
        const _Some = _bind$8;
        const _t = _Some;
        if (_M0IPC16option6OptionPB2Eq5equalGbE(_t.checksum_valid, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4965)) {
          _M0MPC15array5Array4pushGiE(bad_csum_pkts, pkt.index);
        }
      }
      const _bind$9 = pkt.udp;
      if (_bind$9 === undefined) {
      } else {
        const _Some = _bind$9;
        const _u = _Some;
        if (_M0IPC16option6OptionPB2Eq5equalGbE(_u.checksum_valid, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4966)) {
          _M0MPC15array5Array4pushGiE(bad_csum_pkts, pkt.index);
        }
      }
      const _bind$10 = pkt.dns;
      if (_bind$10 === undefined) {
      } else {
        const _Some = _bind$10;
        const _d = _Some;
        if (_d.is_response && (_d.rcode === 2 || (_d.rcode === 3 || _d.rcode === 5))) {
          _M0MPC15array5Array4pushGiE(dns_nx_pkts, pkt.index);
        }
        const _bind$11 = _d.questions;
        const _bind$12 = _bind$11.len;
        const _bind$13 = _bind$11.buf;
        let _tmp$2 = 0;
        while (true) {
          const _$2 = _tmp$2;
          if (_$2 < _bind$12) {
            const q = _bind$13[_$2];
            const lbl = _M0FP317xiang_2dning_2dzi9moonshark4flow17first__dns__label(q.name);
            if (lbl.length >= 24 && _M0FP317xiang_2dning_2dzi9moonshark5bytes24shannon__entropy__string(lbl) >= 3.5) {
              _M0MPC15array5Array4pushGiE(dns_tunnel_pkts, pkt.index);
              break;
            }
            _tmp$2 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
      }
      const _bind$11 = pkt.http;
      if (_bind$11 === undefined) {
      } else {
        const _Some = _bind$11;
        const _h = _Some;
        if (!_h.is_request && (_h.status_code >= 500 && _h.status_code < 600)) {
          _M0MPC15array5Array4pushGiE(http_5xx_pkts, pkt.index);
        }
        let leaked = false;
        const luri = _M0FP317xiang_2dning_2dzi9moonshark4flow12lower__ascii(_h.uri);
        if (_M0MPC16string6String8contains(luri, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4967) || (_M0MPC16string6String8contains(luri, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4968) || (_M0MPC16string6String8contains(luri, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4969) || _M0MPC16string6String8contains(luri, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4970)))) {
          leaked = true;
        }
        const _bind$12 = _h.headers;
        const _bind$13 = _bind$12.len;
        const _bind$14 = _bind$12.buf;
        let _tmp$2 = 0;
        while (true) {
          const _$2 = _tmp$2;
          if (_$2 < _bind$13) {
            const kv = _bind$14[_$2];
            const lk = _M0FP317xiang_2dning_2dzi9moonshark4flow12lower__ascii(kv._0);
            const lv = _M0FP317xiang_2dning_2dzi9moonshark4flow12lower__ascii(kv._1);
            if (lk === "authorization" && (_M0MPC16string6String11has__prefix(lv, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4971) || _M0MPC16string6String11has__prefix(lv, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6recordS4972))) {
              leaked = true;
            } else {
              if (lk === "x-api-key") {
                leaked = true;
              }
            }
            _tmp$2 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        if (leaked) {
          _M0MPC15array5Array4pushGiE(secret_leak_pkts, pkt.index);
        }
      }
      const _bind$12 = pkt.http2;
      if (_bind$12 === undefined) {
      } else {
        const _Some = _bind$12;
        const _h2 = _Some;
        const _bind$13 = _h2.error_code;
        if (_bind$13 === undefined) {
        } else {
          const _Some$2 = _bind$13;
          const _ec = _Some$2;
          if (_ec !== 0) {
            _M0MPC15array5Array4pushGiE(http2_err_pkts, pkt.index);
          }
        }
      }
      const _bind$13 = pkt.tls;
      if (_bind$13 === undefined) {
      } else {
        const _Some = _bind$13;
        const _tl = _Some;
        if (_M0IPC16option6OptionPB2Eq5equalGsE(_tl.alert_level, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4973)) {
          _M0MPC15array5Array4pushGiE(tls_fatal_pkts, pkt.index);
        }
      }
      const _bind$14 = pkt.dhcp;
      if (_bind$14 === undefined) {
      } else {
        const _Some = _bind$14;
        const _dh = _Some;
        if (_M0IPC16option6OptionPB2Eq5equalGiE(_dh.message_type, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4974)) {
          _M0MPC15array5Array4pushGiE(dhcp_nak_pkts, pkt.index);
        }
      }
      const _bind$15 = pkt.redis;
      if (_bind$15 === undefined) {
      } else {
        const _Some = _bind$15;
        const _rd = _Some;
        if (_rd.is_error) {
          _M0MPC15array5Array4pushGiE(redis_err_pkts, pkt.index);
        }
        if (_M0IPC16option6OptionPB2Eq5equalGsE(_rd.command, _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flowsN6constrS4975)) {
          _M0MPC15array5Array4pushGiE(secret_leak_pkts, pkt.index);
        }
      }
      const _bind$16 = pkt.postgres;
      if (_bind$16 === undefined) {
      } else {
        const _Some = _bind$16;
        const _pg = _Some;
        if (_pg.is_error) {
          _M0MPC15array5Array4pushGiE(pg_err_pkts, pkt.index);
        }
      }
      const _bind$17 = pkt.mysql;
      if (_bind$17 === undefined) {
      } else {
        const _Some = _bind$17;
        const _my = _Some;
        if (_my.is_error) {
          _M0MPC15array5Array4pushGiE(mysql_err_pkts, pkt.index);
        }
      }
      const _bind$18 = pkt.mqtt;
      if (_bind$18 === undefined) {
      } else {
        const _Some = _bind$18;
        const _mq = _Some;
        const _bind$19 = _mq.connack_code;
        if (_bind$19 === undefined) {
        } else {
          const _Some$2 = _bind$19;
          const _rc = _Some$2;
          if (_rc !== 0) {
            _M0MPC15array5Array4pushGiE(mqtt_refuse_pkts, pkt.index);
          }
        }
        if (_mq.has_cleartext_password) {
          _M0MPC15array5Array4pushGiE(secret_leak_pkts, pkt.index);
        }
      }
      const _bind$19 = pkt.ssh;
      if (_bind$19 === undefined) {
      } else {
        const _Some = _bind$19;
        const _sh = _Some;
        if (_sh.is_legacy_v1) {
          _M0MPC15array5Array4pushGiE(legacy_ssh_pkts, pkt.index);
        }
      }
      const _bind$20 = pkt.tcp;
      if (_bind$20 === undefined) {
      } else {
        const _Some = _bind$20;
        const _tcp = _Some;
        const key = _M0FP317xiang_2dning_2dzi9moonshark4flow19canonical__tcp__key(pkt.src, _tcp.src_port, pkt.dst, _tcp.dst_port);
        const _bind$21 = _M0MPB3Map3getGsiE(flow_map, key);
        let fid;
        if (_bind$21 === undefined) {
          const new_id = builders.len;
          _M0MPB3Map3setGsiE(flow_map, key, new_id);
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(builders, new _M0TP317xiang_2dning_2dzi9moonshark4flow11FlowBuilder(new_id, pkt.src, _tcp.src_port, pkt.dst, _tcp.dst_port, undefined, undefined, false, false, false, false, false, new _M0TPB5ArrayGiE([], 0), _M0MP317xiang_2dning_2dzi9moonshark4flow10DirTracker3new(), _M0MP317xiang_2dning_2dzi9moonshark4flow10DirTracker3new(), 0, 0, 0, 0, undefined, undefined, new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow10StreamTurnE([], 0)));
          fid = new_id;
        } else {
          const _Some$2 = _bind$21;
          fid = _Some$2;
        }
        pkt.flow_id = fid;
        if (fid < 0 || fid >= builders.len) {
          $panic();
        }
        const fb = builders.buf[fid];
        _M0MPC15array5Array4pushGiE(fb.packet_indices, pkt.index);
        const _bind$22 = pkt.tls;
        if (_bind$22 === undefined) {
        } else {
          const _Some$2 = _bind$22;
          const _tl = _Some$2;
          const _bind$23 = _tl.sni;
          if (_bind$23 === undefined) {
          } else {
            const _Some$3 = _bind$23;
            const _s = _Some$3;
            fb.sni = _s;
          }
        }
        const _bind$23 = pkt.http;
        if (_bind$23 === undefined) {
        } else {
          const _Some$2 = _bind$23;
          const _h = _Some$2;
          const _bind$24 = _h.host;
          if (_bind$24 === undefined) {
          } else {
            const _Some$3 = _bind$24;
            const _host = _Some$3;
            fb.http_host = _host;
          }
        }
        if (_tcp.flags.syn && !_tcp.flags.ack) {
          if (!fb.has_syn) {
            fb.has_syn = true;
            fb.syn_ts_us = pkt.ts_us;
          }
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, pkt.dst);
          const _p = ":";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder, _tcp.dst_port);
          const tkey = _string_builder.val;
          const _bind$24 = _M0MPB3Map3getGsRPB5ArrayGiEE(syn_targets, tkey);
          if (_bind$24 === undefined) {
            _M0MPB3Map3setGsRPB5ArrayGiEE(syn_targets, tkey, new _M0TPB5ArrayGiE([pkt.index], 1));
          } else {
            const _Some$2 = _bind$24;
            const _arr = _Some$2;
            _M0MPC15array5Array4pushGiE(_arr, pkt.index);
          }
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, pkt.src);
          const _p$2 = "->";
          _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, pkt.dst);
          const skey = _string_builder$2.val;
          const _bind$25 = _M0MPB3Map3getGsRPB3MapGjiEE(scan_ports, skey);
          if (_bind$25 === undefined) {
            const _bind$26 = [];
            const pmap = _M0MPB3Map3MapGjiE(new _M0TPB9ArrayViewGUjiEE(_bind$26, 0, 0), undefined);
            _M0MPB3Map3setGjiE(pmap, _tcp.dst_port, pkt.index);
            _M0MPB3Map3setGsRPB3MapGjiEE(scan_ports, skey, pmap);
          } else {
            const _Some$2 = _bind$25;
            const _pmap = _Some$2;
            _M0MPB3Map3setGjiE(_pmap, _tcp.dst_port, pkt.index);
          }
        } else {
          if (_tcp.flags.syn && _tcp.flags.ack) {
            if (!fb.has_syn_ack) {
              fb.has_syn_ack = true;
              fb.syn_ack_ts_us = pkt.ts_us;
            }
          } else {
            if (_tcp.flags.ack && (fb.has_syn_ack && !fb.has_established)) {
              fb.has_established = true;
            }
          }
        }
        if (_tcp.flags.fin) {
          fb.has_fin = true;
        }
        if (_tcp.flags.rst) {
          fb.has_rst = true;
          fb.rst_count = fb.rst_count + 1 | 0;
          _M0MPC15array5Array4pushGiE(rst_pkts, pkt.index);
        }
        if (_tcp.window === 0 && (!_tcp.flags.rst && (!_tcp.flags.syn && !_tcp.flags.fin))) {
          pkt.is_zero_window = true;
          fb.zero_windows = fb.zero_windows + 1 | 0;
          _M0MPC15array5Array4pushGiE(zero_win_pkts, pkt.index);
        }
        const is_c2s = pkt.src === fb.client_ip && _tcp.src_port === fb.client_port;
        const tracker = is_c2s ? fb.c2s : fb.s2c;
        const seg_len = _tcp.payload_len;
        const syn_fin_advance = ((_tcp.flags.syn ? 1 : 0) >>> 0) + ((_tcp.flags.fin ? 1 : 0) >>> 0) | 0;
        const seq_end = (((_tcp.seq >>> 0) + (seg_len >>> 0) | 0) >>> 0) + (syn_fin_advance >>> 0) | 0;
        if (_tcp.payload_len > 0) {
          if (_M0MPB3Map8containsGjiE(tracker.seen_seqs, _tcp.seq)) {
            pkt.is_retransmission = true;
            fb.retransmissions = fb.retransmissions + 1 | 0;
            _M0MPC15array5Array4pushGiE(retrans_pkts, pkt.index);
          } else {
            let _tmp$2;
            if (tracker.initialized) {
              const _p = _tcp.seq;
              const _p$2 = tracker.highest_end_seq;
              _tmp$2 = ((_p >>> 0) - (_p$2 >>> 0) | 0) < 0;
            } else {
              _tmp$2 = false;
            }
            if (_tmp$2) {
              pkt.is_out_of_order = true;
              fb.out_of_order = fb.out_of_order + 1 | 0;
              _M0MPC15array5Array4pushGiE(ooo_pkts, pkt.index);
            }
            _M0MPB3Map3setGjiE(tracker.seen_seqs, _tcp.seq, pkt.index);
            const chunk_w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(_tcp.payload_len);
            let _tmp$3 = 0;
            while (true) {
              const k = _tmp$3;
              if (k < _tcp.payload_len) {
                const _tmp$4 = pkt.raw_data;
                const _tmp$5 = _tcp.payload_offset + k | 0;
                _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11write__byte(chunk_w, _tmp$5 >>> 0 < _tmp$4.length ? _tmp$4[_tmp$5] : $oob());
                _tmp$3 = k + 1 | 0;
                continue;
              } else {
                break;
              }
            }
            const chunk_bytes = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(chunk_w);
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(tracker.chunks, { _0: _tcp.seq, _1: chunk_bytes });
            tracker.bytes = tracker.bytes + _tcp.payload_len | 0;
            if (fb.stream_turns.len < 40) {
              const preview_len = chunk_bytes.length > 256 ? 256 : chunk_bytes.length;
              const hex_w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(preview_len);
              let _tmp$4 = 0;
              while (true) {
                const k = _tmp$4;
                if (k < preview_len) {
                  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11write__byte(hex_w, k >>> 0 < chunk_bytes.length ? chunk_bytes[k] : $oob());
                  _tmp$4 = k + 1 | 0;
                  continue;
                } else {
                  break;
                }
              }
              const slice_bytes = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(hex_w);
              _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(fb.stream_turns, new _M0TP317xiang_2dning_2dzi9moonshark4flow10StreamTurn(pkt.index, is_c2s, _tcp.seq, _tcp.payload_len, _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(slice_bytes, 0, slice_bytes.length), _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(slice_bytes)));
            }
          }
        }
        let _tmp$2;
        if (!tracker.initialized) {
          _tmp$2 = true;
        } else {
          const _p = tracker.highest_end_seq;
          _tmp$2 = ((_p >>> 0) - (seq_end >>> 0) | 0) < 0;
        }
        if (_tmp$2) {
          tracker.initialized = true;
          tracker.highest_end_seq = seq_end;
        }
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const flows = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE([], 0);
  const _bind$7 = builders.len;
  const _bind$8 = builders.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$7) {
      const fb = _bind$8[_];
      let rtt_ms;
      _L: {
        _L$2: {
          const _bind$9 = fb.syn_ts_us;
          const _bind$10 = fb.syn_ack_ts_us;
          if (_bind$9 === undefined) {
            break _L$2;
          } else {
            const _Some = _bind$9;
            const _t1 = _Some;
            if (_bind$10 === undefined) {
              break _L$2;
            } else {
              const _Some$2 = _bind$10;
              const _t2 = _Some$2;
              rtt_ms = BigInt.asUintN(64, _t2) >= BigInt.asUintN(64, _t1) ? new _M0DTPC16option6OptionGdE4Some($f64_convert_i64_u(BigInt.asUintN(64, BigInt.asUintN(64, _t2 - _t1))) / 1000) : _M0DTPC16option6OptionGdE4None__;
            }
          }
          break _L;
        }
        rtt_ms = _M0DTPC16option6OptionGdE4None__;
      }
      const state = fb.has_rst ? "RESET" : fb.has_fin ? "CLOSED" : fb.has_established ? "ESTABLISHED" : fb.has_syn_ack ? "SYN_RECEIVED" : fb.has_syn ? "SYN_ONLY" : "MIDSTREAM";
      if (rtt_ms.$tag === 1) {
        const _Some = rtt_ms;
        const _rtt = _Some._0;
        if (_rtt >= 150) {
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "Slow TCP Handshake (RTT ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGdE(_string_builder, _rtt);
          const _p$2 = " ms)";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          const _tmp$3 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "Flow #";
          _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, fb.id);
          const _p$4 = " (";
          _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, fb.client_ip);
          const _p$5 = ":";
          _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, fb.client_port);
          const _p$6 = " -> ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, fb.server_ip);
          const _p$7 = ":";
          _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
          _M0MPB13StringBuilder13write__objectGjE(_string_builder$2, fb.server_port);
          const _p$8 = ") SYN/SYN-ACK latency reached ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
          _M0MPB13StringBuilder13write__objectGdE(_string_builder$2, _rtt);
          const _p$9 = " ms.";
          _string_builder$2.val = `${_string_builder$2.val}${_p$9}`;
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "Latency", _tmp$3, _string_builder$2.val, _M0MPC15array5Array4copyGiE(fb.packet_indices), fb.id));
        }
      }
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(flows, new _M0TP317xiang_2dning_2dzi9moonshark4flow7TcpFlow(fb.id, fb.client_ip, fb.client_port, fb.server_ip, fb.server_port, state, fb.packet_indices, fb.packet_indices.len, fb.c2s.bytes, fb.s2c.bytes, rtt_ms, fb.retransmissions, fb.out_of_order, fb.zero_windows, fb.rst_count, fb.sni, fb.http_host, _M0FP317xiang_2dning_2dzi9moonshark4flow19reassemble__preview(fb.c2s.chunks, 400), _M0FP317xiang_2dning_2dzi9moonshark4flow19reassemble__preview(fb.s2c.chunks, 400), fb.stream_turns));
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (retrans_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "TCP Retransmissions Detected (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, retrans_pkts.len);
    const _p$2 = " segments)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "TCP Reliability", _string_builder.val, "Duplicate TCP sequence numbers observed on payload segments, indicating packet loss or path congestion.", retrans_pkts, undefined));
  }
  if (ooo_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Out-of-Order TCP Segments (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, ooo_pkts.len);
    const _p$2 = " segments)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "TCP Ordering", _string_builder.val, "Segments arrived with sequence numbers below the highest previously observed byte, suggesting ECMP multipath jitter.", ooo_pkts, undefined));
  }
  if (zero_win_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "TCP Zero-Window Stall (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, zero_win_pkts.len);
    const _p$2 = " frames)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Flow Control", _string_builder.val, "Receiver advertised a 0-byte receive window, halting sender transmission due to application backpressure.", zero_win_pkts, undefined));
  }
  if (rst_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "TCP Abrupt Resets (RST) (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, rst_pkts.len);
    const _p$2 = " frames)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "Connection Health", _string_builder.val, "Connections terminated abruptly via RST flag (upstream crash, firewall drop, or closed service port).", rst_pkts, undefined));
  }
  if (http_5xx_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "HTTP 5xx Server Errors (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, http_5xx_pkts.len);
    const _p$2 = " responses)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Application Error", _string_builder.val, "Upstream HTTP server returned 5xx failure status codes.", http_5xx_pkts, undefined));
  }
  if (http2_err_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "HTTP/2 GOAWAY / RST_STREAM Faults (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, http2_err_pkts.len);
    const _p$2 = " frames)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "HTTP/2 Error", _string_builder.val, "HTTP/2 peer emitted non-zero error codes (rate limit ENHANCE_YOUR_CALM, protocol error, or stream reset).", http2_err_pkts, undefined));
  }
  if (tls_fatal_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "TLS Fatal Alerts Detected (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, tls_fatal_pkts.len);
    const _p$2 = " alerts)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "TLS Security", _string_builder.val, "TLS handshake or session aborted with a Fatal Alert (e.g. certificate_expired, bad_certificate, or handshake_failure).", tls_fatal_pkts, undefined));
  }
  if (dhcp_nak_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "DHCP NAK Lease Rejections (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dhcp_nak_pkts.len);
    const _p$2 = " frames)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "DHCP Provisioning", _string_builder.val, "DHCP server rejected a client's IP lease request (stale lease, subnet mismatch, or rogue server).", dhcp_nak_pkts, undefined));
  }
  if (redis_err_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Redis Server Errors (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, redis_err_pkts.len);
    const _p$2 = " replies)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Redis Health", _string_builder.val, "Redis returned RESP error replies (e.g. OOM maxmemory exhaustion, WRONGTYPE, or NOAUTH).", redis_err_pkts, undefined));
  }
  if (pg_err_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "PostgreSQL Error Responses (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, pg_err_pkts.len);
    const _p$2 = " errors)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Database Health", _string_builder.val, "PostgreSQL backend emitted ErrorResponse frames (e.g. deadlock 40P01, connection saturation 53300, or fatal query failure).", pg_err_pkts, undefined));
  }
  if (legacy_ssh_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Legacy SSHv1 Protocol Banner Detected (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, legacy_ssh_pkts.len);
    const _p$2 = " frames)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "SSH Security", _string_builder.val, "Endpoint advertised deprecated SSH-1.x compatibility (vulnerable to MITM and weak ciphers); enforce SSH-2.0 only.", legacy_ssh_pkts, undefined));
  }
  if (mysql_err_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "MySQL Error Responses (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, mysql_err_pkts.len);
    const _p$2 = " errors)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Database Health", _string_builder.val, "MySQL server returned ERR_Packet faults (e.g. Lock wait timeout 1205, access denied, or constraint violation).", mysql_err_pkts, undefined));
  }
  if (mqtt_refuse_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "MQTT Broker Refused Connections (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, mqtt_refuse_pkts.len);
    const _p$2 = " CONNACK errors)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "IoT Security", _string_builder.val, "MQTT broker rejected device authentication or authorization (Not Authorized / Bad Credentials).", mqtt_refuse_pkts, undefined));
  }
  if (secret_leak_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Cleartext Credentials or API Tokens Exposed (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, secret_leak_pkts.len);
    const _p$2 = " frames)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Data Leak", _string_builder.val, "Unencrypted Authorization Basic/Bearer tokens, API keys, Redis AUTH, or MQTT passwords detected on the wire.", secret_leak_pkts, undefined));
  }
  if (dns_tunnel_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "High-Entropy DNS Exfiltration / DGA Tunneling (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dns_tunnel_pkts.len);
    const _p$2 = " queries)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Threat Intel", _string_builder.val, "DNS query contains long (>=24 char) subdomain label with Shannon entropy >= 3.5 bits/char, indicative of data exfiltration or DGA C2.", dns_tunnel_pkts, undefined));
  }
  let _tmp$3 = scan_ports.head;
  while (true) {
    const _p = _tmp$3;
    if (_p === undefined) {
      break;
    } else {
      const _p$2 = _p;
      const _p$3 = _p$2;
      const _p$4 = _p$3.key;
      const _p$5 = _p$3.value;
      const _p$6 = _p$3.next;
      if (_p$5.size >= 5) {
        const _p$7 = new _M0TPB5ArrayGiE([], 0);
        let _tmp$4 = _p$5.head;
        while (true) {
          const _p$8 = _tmp$4;
          if (_p$8 === undefined) {
            break;
          } else {
            const _p$9 = _p$8;
            const _p$10 = _p$9;
            const _p$11 = _p$10.value;
            const _p$12 = _p$10.next;
            _M0MPC15array5Array4pushGiE(_p$7, _p$11);
            _tmp$4 = _p$12;
            continue;
          }
        }
        const _p$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$9 = "TCP Port Scan Reconnaissance (";
        _p$8.val = `${_p$8.val}${_p$9}`;
        _M0MPB13StringBuilder13write__objectGsE(_p$8, _p$4);
        const _p$10 = ", ";
        _p$8.val = `${_p$8.val}${_p$10}`;
        _M0MPB13StringBuilder13write__objectGiE(_p$8, _p$5.size);
        const _p$11 = " ports)";
        _p$8.val = `${_p$8.val}${_p$11}`;
        const _tmp$5 = _p$8.val;
        const _p$12 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$13 = "Single host sent SYN probes to ";
        _p$12.val = `${_p$12.val}${_p$13}`;
        _M0MPB13StringBuilder13write__objectGiE(_p$12, _p$5.size);
        const _p$14 = " distinct destination ports on the same target (Nmap-style port scan).";
        _p$12.val = `${_p$12.val}${_p$14}`;
        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Threat Intel", _tmp$5, _p$12.val, _p$7, undefined));
      }
      _tmp$3 = _p$6;
      continue;
    }
  }
  if (dns_nx_pkts.len >= 3) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "DNS Error Storm (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dns_nx_pkts.len);
    const _p$2 = " NXDOMAIN/SERVFAIL responses)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(1, "DNS Health", _string_builder.val, "Multiple failed DNS lookups detected; inspect for misconfigured service discovery or DGA probing.", dns_nx_pkts, undefined));
  }
  if (bad_csum_pkts.len > 0) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "Invalid Checksums (";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, bad_csum_pkts.len);
    const _p$2 = " frames)";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(2, "Checksums", _string_builder.val, "Header or transport checksum mismatch (may indicate NIC checksum offloading or wire corruption).", bad_csum_pkts, undefined));
  }
  let _tmp$4 = syn_targets.head;
  while (true) {
    const _p = _tmp$4;
    if (_p === undefined) {
      break;
    } else {
      const _p$2 = _p;
      const _p$3 = _p$2;
      const _p$4 = _p$3.key;
      const _p$5 = _p$3.value;
      const _p$6 = _p$3.next;
      if (_p$5.len >= 5) {
        let _p$7 = 0;
        const _p$8 = flows.len;
        const _p$9 = flows.buf;
        let _tmp$5 = 0;
        while (true) {
          const _p$10 = _tmp$5;
          if (_p$10 < _p$8) {
            const _p$11 = _p$9[_p$10];
            let _tmp$6;
            const _p$12 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            _M0MPB13StringBuilder13write__objectGsE(_p$12, _p$11.server_ip);
            const _p$13 = ":";
            _p$12.val = `${_p$12.val}${_p$13}`;
            _M0MPB13StringBuilder13write__objectGjE(_p$12, _p$11.server_port);
            if (_p$12.val === _p$4) {
              _tmp$6 = _p$11.state === "SYN_ONLY";
            } else {
              _tmp$6 = false;
            }
            if (_tmp$6) {
              _p$7 = _p$7 + 1 | 0;
            }
            _tmp$5 = _p$10 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        if (_p$7 >= 4) {
          const _p$10 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$11 = "Possible TCP SYN Flood against ";
          _p$10.val = `${_p$10.val}${_p$11}`;
          _M0MPB13StringBuilder13write__objectGsE(_p$10, _p$4);
          const _tmp$6 = _p$10.val;
          const _p$12 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$13 = "Detected ";
          _p$12.val = `${_p$12.val}${_p$13}`;
          _M0MPB13StringBuilder13write__objectGiE(_p$12, _p$7);
          const _p$14 = " half-open SYN-only flows (";
          _p$12.val = `${_p$12.val}${_p$14}`;
          _M0MPB13StringBuilder13write__objectGiE(_p$12, _p$5.len);
          const _p$15 = " SYN frames) targeting ";
          _p$12.val = `${_p$12.val}${_p$15}`;
          _M0MPB13StringBuilder13write__objectGsE(_p$12, _p$4);
          const _p$16 = " without completing handshakes.";
          _p$12.val = `${_p$12.val}${_p$16}`;
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(diagnostics, new _M0TP317xiang_2dning_2dzi9moonshark4flow10Diagnostic(0, "Security", _tmp$6, _p$12.val, _p$5, undefined));
        }
      }
      _tmp$4 = _p$6;
      continue;
    }
  }
  const protocol_counts = new _M0TPB5ArrayGUsiEE([], 0);
  let _tmp$5 = proto_map.head;
  while (true) {
    const _p = _tmp$5;
    if (_p === undefined) {
      break;
    } else {
      const _p$2 = _p;
      const _p$3 = _p$2;
      const _p$4 = _p$3.key;
      const _p$5 = _p$3.value;
      const _p$6 = _p$3.next;
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(protocol_counts, { _0: _p$4, _1: _p$5 });
      _tmp$5 = _p$6;
      continue;
    }
  }
  let score = 100;
  const _bind$9 = diagnostics.len;
  const _bind$10 = diagnostics.buf;
  let _tmp$6 = 0;
  while (true) {
    const _ = _tmp$6;
    if (_ < _bind$9) {
      const d = _bind$10[_];
      const _bind$11 = d.severity;
      switch (_bind$11) {
        case 0: {
          score = score - 20 | 0;
          break;
        }
        case 1: {
          score = score - 10 | 0;
          break;
        }
        default: {
          score = score - 3 | 0;
        }
      }
      _tmp$6 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (score < 0) {
    score = 0;
  }
  const health_grade = score >= 95 ? "A+" : score >= 85 ? "A" : score >= 70 ? "B" : score >= 50 ? "C" : score >= 30 ? "D" : "F";
  return new _M0TP317xiang_2dning_2dzi9moonshark4flow12FlowAnalysis(flows, diagnostics, protocol_counts, score, health_grade);
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng10is__pcapng(data) {
  if (data.length < 12) {
    return false;
  }
  return (0 >>> 0 < data.length ? data[0] : $oob()) === 10 && ((1 >>> 0 < data.length ? data[1] : $oob()) === 13 && ((2 >>> 0 < data.length ? data[2] : $oob()) === 13 && (3 >>> 0 < data.length ? data[3] : $oob()) === 10));
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng6align4(n) {
  const rem = n % 4 | 0;
  return rem === 0 ? n : n + (4 - rem | 0) | 0;
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng14parse__options(r, le) {
  const opts = new _M0TPB5ArrayGUjzEE([], 0);
  while (true) {
    if ((r.end - r.pos | 0) >= 4) {
      const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(r, le);
      let code;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        code = _ok._0;
      } else {
        return _bind;
      }
      const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(r, le);
      let len;
      if (_bind$2.$tag === 1) {
        const _ok = _bind$2;
        len = _ok._0;
      } else {
        return _bind$2;
      }
      if (code === 0) {
        break;
      }
      const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(r, len);
      let val;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        val = _ok._0;
      } else {
        return _bind$3;
      }
      const pad = _M0FP317xiang_2dning_2dzi9moonshark6pcapng6align4(len) - len | 0;
      if (pad > 0 && (r.end - r.pos | 0) >= pad) {
        const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(r, pad);
        if (_bind$4.$tag === 1) {
          const _ok = _bind$4;
          _ok._0;
        } else {
          return _bind$4;
        }
      }
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(opts, { _0: code, _1: val });
      continue;
    } else {
      break;
    }
  }
  return new _M0DTPC16result6ResultGRPB5ArrayGUjzEERP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(opts);
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng19convert__pcapng__ts(ts_raw, ts_resol) {
  const is_binary = (ts_resol & 128) !== 0;
  const exp = ts_resol & 127;
  if (!is_binary) {
    if (exp === 6) {
      if (1000000n === 0n) {
        $panic();
      }
      const sec = BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) / BigInt.asUintN(64, 1000000n));
      if (1000000n === 0n) {
        $panic();
      }
      const rem_us = Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) % BigInt.asUintN(64, 1000000n)))) | 0;
      return { _0: sec, _1: Math.imul(rem_us, 1000) | 0 };
    } else {
      if (exp === 9) {
        if (1000000000n === 0n) {
          $panic();
        }
        const sec = BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) / BigInt.asUintN(64, 1000000000n));
        if (1000000000n === 0n) {
          $panic();
        }
        const rem_ns = Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) % BigInt.asUintN(64, 1000000000n)))) | 0;
        return { _0: sec, _1: rem_ns };
      } else {
        if (exp === 3) {
          if (1000n === 0n) {
            $panic();
          }
          const sec = BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) / BigInt.asUintN(64, 1000n));
          if (1000n === 0n) {
            $panic();
          }
          const rem_ms = Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) % BigInt.asUintN(64, 1000n)))) | 0;
          return { _0: sec, _1: Math.imul(rem_ms, 1000000) | 0 };
        } else {
          if (exp === 0) {
            return { _0: ts_raw, _1: 0 };
          } else {
            let scale = 1n;
            const clamped = exp > 12 ? 12 : exp;
            let _tmp = 0;
            while (true) {
              const _i = _tmp;
              if (_i < clamped) {
                scale = BigInt.asUintN(64, scale * 10n);
                _tmp = _i + 1 | 0;
                continue;
              } else {
                break;
              }
            }
            const _tmp$2 = scale;
            if (_tmp$2 === 0n) {
              $panic();
            }
            const sec = BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) / BigInt.asUintN(64, _tmp$2));
            const _tmp$3 = scale;
            if (_tmp$3 === 0n) {
              $panic();
            }
            const frac = BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) % BigInt.asUintN(64, _tmp$3));
            let nsec;
            if (clamped < 9) {
              let mul = 1n;
              let _tmp$4 = 0;
              while (true) {
                const _i = _tmp$4;
                if (_i < (9 - clamped | 0)) {
                  mul = BigInt.asUintN(64, mul * 10n);
                  _tmp$4 = _i + 1 | 0;
                  continue;
                } else {
                  break;
                }
              }
              nsec = Number(BigInt.asUintN(32, BigInt.asUintN(64, frac * mul))) | 0;
            } else {
              let div = 1n;
              let _tmp$4 = 0;
              while (true) {
                const _i = _tmp$4;
                if (_i < (clamped - 9 | 0)) {
                  div = BigInt.asUintN(64, div * 10n);
                  _tmp$4 = _i + 1 | 0;
                  continue;
                } else {
                  break;
                }
              }
              const _tmp$5 = div;
              if (_tmp$5 === 0n) {
                $panic();
              }
              nsec = Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, frac) / BigInt.asUintN(64, _tmp$5)))) | 0;
            }
            return { _0: sec, _1: nsec };
          }
        }
      }
    }
  } else {
    const shift = exp > 30 ? 30 : exp;
    const sec = BigInt.asUintN(64, BigInt.asUintN(64, ts_raw) >> BigInt(shift & 63));
    const mask = BigInt.asUintN(64, BigInt.asUintN(64, 1n << BigInt(shift & 63)) - 1n);
    const frac = BigInt.asUintN(64, ts_raw & mask);
    const nsec = Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asUintN(64, frac * 1000000000n)) >> BigInt(shift & 63)))) | 0;
    return { _0: sec, _1: nsec };
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng13parse__pcapng(data) {
  if (!_M0FP317xiang_2dning_2dzi9moonshark6pcapng10is__pcapng(data)) {
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(0, "missing PCAPNG Section Header Block magic (0x0A0D0D0A)"));
  }
  const r = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader3new(data);
  const sections = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6pcapng11SectionInfoE([], 0);
  const interfaces = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6pcapng13InterfaceInfoE([], 0);
  const packets = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([], 0);
  let le = true;
  let pkt_idx = 1;
  while (true) {
    if ((r.end - r.pos | 0) >= 12) {
      const block_start = r.pos;
      const _bind = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u32__be(r);
      let raw_type_be;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        raw_type_be = _ok._0;
      } else {
        return _bind;
      }
      const is_shb = raw_type_be === 168627466;
      if (is_shb) {
        if ((block_start + 12 | 0) > data.length) {
          return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnexpectedEof(block_start, 12, data.length - block_start | 0));
        }
        const _tmp = block_start + 8 | 0;
        const _p = _tmp >>> 0 < data.length ? data[_tmp] : $oob();
        const _tmp$2 = _p << 24;
        const _tmp$3 = block_start + 9 | 0;
        const _p$2 = _tmp$3 >>> 0 < data.length ? data[_tmp$3] : $oob();
        const _tmp$4 = _tmp$2 | _p$2 << 16;
        const _tmp$5 = block_start + 10 | 0;
        const _p$3 = _tmp$5 >>> 0 < data.length ? data[_tmp$5] : $oob();
        const _tmp$6 = _tmp$4 | _p$3 << 8;
        const _tmp$7 = block_start + 11 | 0;
        const _p$4 = _tmp$7 >>> 0 < data.length ? data[_tmp$7] : $oob();
        const bom_be = _tmp$6 | _p$4;
        if (bom_be === 1295788826) {
          le = true;
        } else {
          if (bom_be === 439041101) {
            le = false;
          } else {
            const _tmp$8 = block_start + 8 | 0;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$5 = "invalid PCAPNG byte-order magic: 0x";
            _string_builder.val = `${_string_builder.val}${_p$5}`;
            _M0MPB13StringBuilder13write__objectGjE(_string_builder, bom_be);
            return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(_tmp$8, _string_builder.val));
          }
        }
      }
      const block_type = is_shb ? 168627466 : le ? (raw_type_be & 255) << 24 | (raw_type_be >>> 8 & 255) << 16 | (raw_type_be >>> 16 & 255) << 8 | raw_type_be >>> 24 & 255 : raw_type_be;
      const _bind$2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, le);
      let block_len;
      if (_bind$2.$tag === 1) {
        const _ok = _bind$2;
        block_len = _ok._0;
      } else {
        return _bind$2;
      }
      if (block_len < 12 || (block_len % 4 | 0) !== 0) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "invalid PCAPNG block length: ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, block_len);
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(block_start, _string_builder.val));
      }
      const body_len = block_len - 12 | 0;
      const _bind$3 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11sub__reader(r, body_len);
      let body;
      if (_bind$3.$tag === 1) {
        const _ok = _bind$3;
        body = _ok._0;
      } else {
        return _bind$3;
      }
      const _bind$4 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(r, le);
      let trailing_len;
      if (_bind$4.$tag === 1) {
        const _ok = _bind$4;
        trailing_len = _ok._0;
      } else {
        return _bind$4;
      }
      if (trailing_len !== block_len) {
        const _tmp = (block_start + block_len | 0) - 4 | 0;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "PCAPNG trailing length mismatch: ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, trailing_len);
        const _p$2 = " != ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, block_len);
        return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error66xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eInvalidHeader(_tmp, _string_builder.val));
      }
      switch (block_type) {
        case 168627466: {
          const _bind$5 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          if (_bind$5.$tag === 1) {
            const _ok = _bind$5;
            _ok._0;
          } else {
            return _bind$5;
          }
          const _bind$6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(body, le);
          let major_version;
          if (_bind$6.$tag === 1) {
            const _ok = _bind$6;
            major_version = _ok._0;
          } else {
            return _bind$6;
          }
          const _bind$7 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(body, le);
          let minor_version;
          if (_bind$7.$tag === 1) {
            const _ok = _bind$7;
            minor_version = _ok._0;
          } else {
            return _bind$7;
          }
          const _bind$8 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader13read__u64__le(body);
          if (_bind$8.$tag === 1) {
            const _ok = _bind$8;
            _ok._0;
          } else {
            return _bind$8;
          }
          const _bind$9 = _M0FP317xiang_2dning_2dzi9moonshark6pcapng14parse__options(body, le);
          let opts;
          if (_bind$9.$tag === 1) {
            const _ok = _bind$9;
            opts = _ok._0;
          } else {
            return _bind$9;
          }
          let hardware = undefined;
          let os = undefined;
          let user_appl = undefined;
          let comment = undefined;
          const _bind$10 = opts.len;
          const _bind$11 = opts.buf;
          let _tmp = 0;
          while (true) {
            const _ = _tmp;
            if (_ < _bind$10) {
              const opt = _bind$11[_];
              const _code = opt._0;
              const _val = opt._1;
              const text = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(_val, 0, _val.length);
              switch (_code) {
                case 1: {
                  comment = text;
                  break;
                }
                case 2: {
                  hardware = text;
                  break;
                }
                case 3: {
                  os = text;
                  break;
                }
                case 4: {
                  user_appl = text;
                  break;
                }
              }
              _tmp = _ + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(sections, new _M0TP317xiang_2dning_2dzi9moonshark6pcapng11SectionInfo(le, major_version, minor_version, hardware, os, user_appl, comment));
          break;
        }
        case 1: {
          const _bind$12 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(body, le);
          let link_u16;
          if (_bind$12.$tag === 1) {
            const _ok = _bind$12;
            link_u16 = _ok._0;
          } else {
            return _bind$12;
          }
          const _bind$13 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u16(body, le);
          if (_bind$13.$tag === 1) {
            const _ok = _bind$13;
            _ok._0;
          } else {
            return _bind$13;
          }
          const _bind$14 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          let snaplen;
          if (_bind$14.$tag === 1) {
            const _ok = _bind$14;
            snaplen = _ok._0;
          } else {
            return _bind$14;
          }
          const _bind$15 = _M0FP317xiang_2dning_2dzi9moonshark6pcapng14parse__options(body, le);
          let opts$2;
          if (_bind$15.$tag === 1) {
            const _ok = _bind$15;
            opts$2 = _ok._0;
          } else {
            return _bind$15;
          }
          let name = undefined;
          let description = undefined;
          let ts_resol = 6;
          const _bind$16 = opts$2.len;
          const _bind$17 = opts$2.buf;
          let _tmp$2 = 0;
          while (true) {
            const _ = _tmp$2;
            if (_ < _bind$16) {
              const opt = _bind$17[_];
              const _code = opt._0;
              const _val = opt._1;
              switch (_code) {
                case 2: {
                  name = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(_val, 0, _val.length);
                  break;
                }
                case 3: {
                  description = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(_val, 0, _val.length);
                  break;
                }
                case 9: {
                  if (_val.length >= 1) {
                    ts_resol = 0 >>> 0 < _val.length ? _val[0] : $oob();
                  }
                  break;
                }
              }
              _tmp$2 = _ + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          const id = interfaces.len;
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(interfaces, new _M0TP317xiang_2dning_2dzi9moonshark6pcapng13InterfaceInfo(id, _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType9from__u32(link_u16), snaplen, name, description, ts_resol));
          break;
        }
        case 6: {
          const _bind$18 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          let iface_id;
          if (_bind$18.$tag === 1) {
            const _ok = _bind$18;
            iface_id = _ok._0;
          } else {
            return _bind$18;
          }
          const _bind$19 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          let _tmp$3;
          if (_bind$19.$tag === 1) {
            const _ok = _bind$19;
            _tmp$3 = _ok._0;
          } else {
            return _bind$19;
          }
          const ts_high = BigInt.asUintN(64, BigInt(_tmp$3 >>> 0));
          const _bind$20 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          let _tmp$4;
          if (_bind$20.$tag === 1) {
            const _ok = _bind$20;
            _tmp$4 = _ok._0;
          } else {
            return _bind$20;
          }
          const ts_low = BigInt.asUintN(64, BigInt(_tmp$4 >>> 0));
          const _bind$21 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          let captured_len;
          if (_bind$21.$tag === 1) {
            const _ok = _bind$21;
            captured_len = _ok._0;
          } else {
            return _bind$21;
          }
          const _bind$22 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          let original_len;
          if (_bind$22.$tag === 1) {
            const _ok = _bind$22;
            original_len = _ok._0;
          } else {
            return _bind$22;
          }
          const cap_int = captured_len;
          const payload_offset = body.pos;
          const _bind$23 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(body, cap_int);
          let payload;
          if (_bind$23.$tag === 1) {
            const _ok = _bind$23;
            payload = _ok._0;
          } else {
            return _bind$23;
          }
          const pad = _M0FP317xiang_2dning_2dzi9moonshark6pcapng6align4(cap_int) - cap_int | 0;
          if (pad > 0 && (body.end - body.pos | 0) >= pad) {
            const _bind$24 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader4skip(body, pad);
            if (_bind$24.$tag === 1) {
              const _ok = _bind$24;
              _ok._0;
            } else {
              return _bind$24;
            }
          }
          const _bind$24 = _M0FP317xiang_2dning_2dzi9moonshark6pcapng14parse__options(body, le);
          let opts$3;
          if (_bind$24.$tag === 1) {
            const _ok = _bind$24;
            opts$3 = _ok._0;
          } else {
            return _bind$24;
          }
          let comment$2 = undefined;
          const _bind$25 = opts$3.len;
          const _bind$26 = opts$3.buf;
          let _tmp$5 = 0;
          while (true) {
            const _ = _tmp$5;
            if (_ < _bind$25) {
              const opt = _bind$26[_];
              if (opt._0 === 1) {
                comment$2 = _M0FP317xiang_2dning_2dzi9moonshark5bytes23bytes__to__ascii__lossy(opt._1, 0, opt._1.length);
              }
              _tmp$5 = _ + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          const iface_idx = iface_id;
          let link_type;
          let ts_resol$2;
          _L: {
            if (iface_idx >= 0 && iface_idx < interfaces.len) {
              if (iface_idx < 0 || iface_idx >= interfaces.len) {
                $panic();
              }
              const _tmp$6 = interfaces.buf[iface_idx].link_type;
              if (iface_idx < 0 || iface_idx >= interfaces.len) {
                $panic();
              }
              link_type = _tmp$6;
              ts_resol$2 = interfaces.buf[iface_idx].ts_resol;
              break _L;
            } else {
              link_type = _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__;
              ts_resol$2 = 6;
              break _L;
            }
          }
          const ts_raw = BigInt.asUintN(64, BigInt.asUintN(64, ts_high << BigInt(32 & 63)) | ts_low);
          const _bind$27 = _M0FP317xiang_2dning_2dzi9moonshark6pcapng19convert__pcapng__ts(ts_raw, ts_resol$2);
          const _ts_sec = _bind$27._0;
          const _ts_nsec = _bind$27._1;
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(packets, new _M0TP317xiang_2dning_2dzi9moonshark4pcap9RawPacket(pkt_idx, _ts_sec, _ts_nsec, iface_id, link_type, captured_len, original_len, payload_offset, comment$2, payload));
          pkt_idx = pkt_idx + 1 | 0;
          break;
        }
        case 3: {
          const _bind$28 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader9read__u32(body, le);
          let original_len$2;
          if (_bind$28.$tag === 1) {
            const _ok = _bind$28;
            original_len$2 = _ok._0;
          } else {
            return _bind$28;
          }
          const payload_offset$2 = body.pos;
          const avail = body.end - body.pos | 0;
          const orig_int = original_len$2;
          const cap_int$2 = orig_int < avail ? orig_int : avail;
          const _bind$29 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteReader11read__bytes(body, cap_int$2);
          let payload$2;
          if (_bind$29.$tag === 1) {
            const _ok = _bind$29;
            payload$2 = _ok._0;
          } else {
            return _bind$29;
          }
          let link_type$2;
          if (interfaces.len > 0) {
            if (0 >= interfaces.len) {
              $panic();
            }
            link_type$2 = interfaces.buf[0].link_type;
          } else {
            link_type$2 = _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__;
          }
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(packets, new _M0TP317xiang_2dning_2dzi9moonshark4pcap9RawPacket(pkt_idx, 0n, 0, 0, link_type$2, cap_int$2, original_len$2, payload_offset$2, undefined, payload$2));
          pkt_idx = pkt_idx + 1 | 0;
          break;
        }
      }
      continue;
    } else {
      break;
    }
  }
  return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark6pcapng13PcapngCapture(sections, interfaces, packets));
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng12write__block(w, block_type, body) {
  const pad = _M0FP317xiang_2dning_2dzi9moonshark6pcapng6align4(body.length) - body.length | 0;
  const total_len = (12 + body.length | 0) + pad | 0;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(w, block_type);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(w, total_len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, body);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(w, pad);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(w, total_len);
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__str(w, code, s) {
  const len = s.length;
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(w, code);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(w, len);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, s);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(w, _M0FP317xiang_2dning_2dzi9moonshark6pcapng6align4(len) - len | 0);
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__end(w) {
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(w, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(w, 0);
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng21write__pcapng_2einner(packets, link_type, if_name, user_appl) {
  const out = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(256 + (Math.imul(packets.len, 128) | 0) | 0);
  const shb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(64);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(shb, 439041101);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(shb, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(shb, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u64__le(shb, 18446744073709551615n);
  _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__str(shb, 4, user_appl);
  _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__end(shb);
  _M0FP317xiang_2dning_2dzi9moonshark6pcapng12write__block(out, 168627466, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(shb));
  const idb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(64);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(idb, _M0MP317xiang_2dning_2dzi9moonshark4pcap8LinkType7to__u32(link_type));
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(idb, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(idb, 65535);
  _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__str(idb, 2, if_name);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(idb, 9);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__le(idb, 1);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(idb, 9);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(idb, 3);
  _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__end(idb);
  _M0FP317xiang_2dning_2dzi9moonshark6pcapng12write__block(out, 1, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(idb));
  const _bind = packets.len;
  const _bind$2 = packets.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const pkt = _bind$2[_];
      const epb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(32 + pkt.data.length | 0);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(epb, pkt.interface_id);
      const ts_ns = BigInt.asUintN(64, BigInt.asUintN(64, pkt.ts_sec * 1000000000n) + BigInt.asUintN(64, BigInt(pkt.ts_nsec >>> 0)));
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(epb, Number(BigInt.asUintN(32, BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asUintN(64, ts_ns) >> BigInt(32 & 63)) & 4294967295n))) | 0);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(epb, Number(BigInt.asUintN(32, BigInt.asUintN(64, ts_ns & 4294967295n))) | 0);
      const cap_len = pkt.data.length;
      const orig_len = pkt.original_len >>> 0 > cap_len >>> 0 ? pkt.original_len : cap_len;
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(epb, cap_len);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__le(epb, orig_len);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(epb, pkt.data);
      _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(epb, _M0FP317xiang_2dning_2dzi9moonshark6pcapng6align4(pkt.data.length) - pkt.data.length | 0);
      const _bind$3 = pkt.comment;
      if (_bind$3 === undefined) {
      } else {
        const _Some = _bind$3;
        const _c = _Some;
        _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__str(epb, 1, _c);
        _M0FP317xiang_2dning_2dzi9moonshark6pcapng15write__opt__end(epb);
      }
      _M0FP317xiang_2dning_2dzi9moonshark6pcapng12write__block(out, 6, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(epb));
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(out);
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(packets, link_type$46$opt, if_name$46$opt, user_appl$46$opt) {
  let link_type;
  if (link_type$46$opt === undefined) {
    link_type = _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__;
  } else {
    const _Some = link_type$46$opt;
    link_type = _Some;
  }
  let if_name;
  if (if_name$46$opt === undefined) {
    if_name = "eth0";
  } else {
    const _Some = if_name$46$opt;
    if_name = _Some;
  }
  let user_appl;
  if (user_appl$46$opt === undefined) {
    user_appl = "MoonShark/0.1";
  } else {
    const _Some = user_appl$46$opt;
    user_appl = _Some;
  }
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng21write__pcapng_2einner(packets, link_type, if_name, user_appl);
}
function _M0FP317xiang_2dning_2dzi9moonshark6pcapng19parse__any__capture(data) {
  if (_M0FP317xiang_2dning_2dzi9moonshark6pcapng10is__pcapng(data)) {
    const _bind = _M0FP317xiang_2dning_2dzi9moonshark6pcapng13parse__pcapng(data);
    let ng;
    if (_bind.$tag === 1) {
      const _ok = _bind;
      ng = _ok._0;
    } else {
      return _bind;
    }
    return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCapture(1, ng.sections, ng.interfaces, ng.packets));
  } else {
    if (_M0FP317xiang_2dning_2dzi9moonshark4pcap17is__classic__pcap(data)) {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark4pcap11parse__pcap(data);
      let classic;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        classic = _ok._0;
      } else {
        return _bind;
      }
      const iface = new _M0TP317xiang_2dning_2dzi9moonshark6pcapng13InterfaceInfo(0, classic.header.link_type, classic.header.snaplen, _M0FP317xiang_2dning_2dzi9moonshark6pcapng19parse__any__captureN6constrS5342, undefined, classic.header.nanosecond_precision ? 9 : 6);
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE2Ok(new _M0TP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCapture(0, new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6pcapng11SectionInfoE([], 0), new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6pcapng13InterfaceInfoE([iface], 1), classic.packets));
    } else {
      return new _M0DTPC16result6ResultGRP317xiang_2dning_2dzi9moonshark6pcapng14UnifiedCaptureRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error70xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnsupportedFormat("input is neither classic PCAP nor PCAPNG"));
    }
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samples() {
  return new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark7samples10SampleInfoE([_M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5347, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5348, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5349, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5350, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5351, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5352, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5353, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5354, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5355, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5356, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5357, _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samplesN6recordS5358], 12);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples3mac(hex) {
  let _try_err;
  _L: {
    const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex(hex);
    if (_bind.$tag === 1) {
      const _ok = _bind;
      return _ok._0;
    } else {
      const _err = _bind;
      _try_err = _err._0;
      break _L;
    }
  }
  return $bytes_literal$1;
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(s) {
  return _M0MPC16option6Option10unwrap__orGjE(_M0FP317xiang_2dning_2dzi9moonshark5bytes11parse__ipv4(s), 2130706433);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes(s) {
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(s.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w, s);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner(src_ip, dst_ip, sport, dport, seq, ack, flags, win, payload, options) {
  const s = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(src_ip);
  const d = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(dst_ip);
  const seg = _M0FP317xiang_2dning_2dzi9moonshark2l427build__tcp__segment_2einner(s, d, sport, dport, seq, ack, flags, win, payload, options);
  const ip = _M0FP317xiang_2dning_2dzi9moonshark2l327build__ipv4__packet_2einner(s, d, 6, seg, 64, 4660, true);
  return _M0FP317xiang_2dning_2dzi9moonshark2l222build__ethernet__frame(_M0FP317xiang_2dning_2dzi9moonshark7samples3mac("aabbccddeeff"), _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("001122334455"), 2048, ip);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth(src_ip, dst_ip, sport, dport, payload) {
  const s = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(src_ip);
  const d = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(dst_ip);
  const dg = _M0FP317xiang_2dning_2dzi9moonshark2l420build__udp__datagram(s, d, sport, dport, payload);
  const ip = _M0FP317xiang_2dning_2dzi9moonshark2l327build__ipv4__packet_2einner(s, d, 17, dg, 64, 4660, true);
  return _M0FP317xiang_2dning_2dzi9moonshark2l222build__ethernet__frame(_M0FP317xiang_2dning_2dzi9moonshark7samples3mac("aabbccddeeff"), _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("001122334455"), 2048, ip);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples15icmp__echo__eth(src_ip, dst_ip, icmp_type, id, seq) {
  const w0 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(20);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w0, icmp_type);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w0, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, id);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w0, seq);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w0, "moonshark!");
  const z = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w0);
  const cs = _M0FP317xiang_2dning_2dzi9moonshark5bytes18internet__checksum(z, 0, z.length);
  const w1 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(20);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w1, icmp_type);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(w1, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w1, cs);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w1, id);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w1, seq);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(w1, "moonshark!");
  const ip = _M0FP317xiang_2dning_2dzi9moonshark2l327build__ipv4__packet_2einner(_M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(src_ip), _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(dst_ip), 1, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w1), 64, 4660, true);
  return _M0FP317xiang_2dning_2dzi9moonshark2l222build__ethernet__frame(_M0FP317xiang_2dning_2dzi9moonshark7samples3mac("aabbccddeeff"), _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("001122334455"), 2048, ip);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples25build__tls__server__hello(selected_cipher) {
  const exts = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(16);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 43);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 2);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(exts, 772);
  const eb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(exts);
  const body = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(64);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, 771);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__zeros(body, 32);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, selected_cipher);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(body, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(body, eb.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(body, eb);
  const bb = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(body);
  const rec = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(9 + bb.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(rec, 22);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(rec, 771);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(rec, 4 + bb.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(rec, 2);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u24__be(rec, bb.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(rec, bb);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(rec);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502() {
  const req = _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes("POST /v1/checkout HTTP/1.1\r\nHost: checkout.shop.internal\r\nContent-Type: application/json\r\nContent-Length: 29\r\nUser-Agent: OrderGateway/2.4\r\n\r\n{\"order_id\":98412,\"usd\":49.9}");
  const resp = _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes("HTTP/1.1 502 Bad Gateway\r\nContent-Type: application/json\r\nContent-Length: 42\r\n\r\n{\"error\":\"upstream payment pool timeout\"}");
  let syn_opts;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("020405b4040201030307");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        syn_opts = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    syn_opts = $bytes_literal$0;
  }
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("10.12.0.21", "10.12.0.2", 53100, 53, _M0FP317xiang_2dning_2dzi9moonshark3dns17build__dns__query(31233, "checkout.shop.internal", 1)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 4500000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("10.12.0.2", "10.12.0.21", 53, 53100, _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(31233, "checkout.shop.internal", 0, _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4("10.12.4.88"), 60)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 10000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.0.21", "10.12.4.88", 48210, 80, 10000, 0, 2, 64240, $bytes_literal$0, syn_opts), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 245000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.4.88", "10.12.0.21", 80, 48210, 50000, 10001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5405), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 248000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.0.21", "10.12.4.88", 48210, 80, 10001, 50001, 16, 64240, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 252000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.0.21", "10.12.4.88", 48210, 80, 10001, 50001, 24, 64240, req, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 480000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.0.21", "10.12.4.88", 48210, 80, 10001, 50001, 24, 64240, req, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5407), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 510000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.4.88", "10.12.0.21", 80, 48210, 50001, (10001 >>> 0) + (req.length >>> 0) | 0, 16, 0, $bytes_literal$0, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5409), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(9, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 620000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.4.88", "10.12.0.21", 80, 48210, 50001, (10001 >>> 0) + (req.length >>> 0) | 0, 24, 16384, resp, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(10, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N2t0S5412, 625000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.12.4.88", "10.12.0.21", 80, 48210, (50001 >>> 0) + (resp.length >>> 0) | 0, (10001 >>> 0) + (req.length >>> 0) | 0, 4, 0, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 10);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5410, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502N6constrS5411);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshake() {
  const ch = _M0FP317xiang_2dning_2dzi9moonshark3tls33build__tls__client__hello_2einner("api.moonbitlang.cn", new _M0TPB5ArrayGsE(["h2", "http/1.1"], 2), new _M0TPB5ArrayGjE([4865, 4866, 4867, 49199, 49195], 5), new _M0TPB5ArrayGjE([29, 23, 24], 3), true);
  const sh = _M0FP317xiang_2dning_2dzi9moonshark7samples25build__tls__server__hello(4865);
  let app_data;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("17 0303 0010 0102030405060708090a0b0c0d0e0f10");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        app_data = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    app_data = $bytes_literal$0;
  }
  let syn_opts;
  let _try_err$2;
  _L$2: {
    _L$3: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("020405b40402080a001122330000000001030307");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        syn_opts = _ok._0;
      } else {
        const _err = _bind;
        _try_err$2 = _err._0;
        break _L$3;
      }
      break _L$2;
    }
    syn_opts = $bytes_literal$0;
  }
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("192.168.1.42", "1.1.1.1", 55123, 53, _M0FP317xiang_2dning_2dzi9moonshark3dns17build__dns__query(45313, "api.moonbitlang.cn", 1)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 11200000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("1.1.1.1", "192.168.1.42", 53, 55123, _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(45313, "api.moonbitlang.cn", 0, _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4("47.110.88.24"), 300)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 14000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("192.168.1.42", "47.110.88.24", 59400, 443, 20000, 0, 2, 65535, $bytes_literal$0, syn_opts), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 36500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("47.110.88.24", "192.168.1.42", 443, 59400, 80000, 20001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 37000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("192.168.1.42", "47.110.88.24", 59400, 443, 20001, 80001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 38500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("192.168.1.42", "47.110.88.24", 59400, 443, 20001, 80001, 24, 65535, ch, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 62000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("47.110.88.24", "192.168.1.42", 443, 59400, 80001, (20001 >>> 0) + (ch.length >>> 0) | 0, 24, 65535, sh, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 85000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("192.168.1.42", "47.110.88.24", 59400, 443, (20001 >>> 0) + (ch.length >>> 0) | 0, (80001 >>> 0) + (sh.length >>> 0) | 0, 24, 65535, app_data, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(9, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshakeN2t0S5419, 110000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("192.168.1.42", "47.110.88.24", 59400, 443, (((20001 >>> 0) + (ch.length >>> 0) | 0) >>> 0) + (app_data.length >>> 0) | 0, (80001 >>> 0) + (sh.length >>> 0) | 0, 17, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 9);
  return _M0FP317xiang_2dning_2dzi9moonshark4pcap11write__pcap(pkts, undefined, -1, -1, undefined);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__security() {
  let arp_req;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("ffffffffffff 001122334455 0806 0001 0800 06 04 0001 001122334455 0a000a01 000000000000 0a000a50");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        arp_req = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    arp_req = $bytes_literal$0;
  }
  let arp_rep;
  let _try_err$2;
  _L$2: {
    _L$3: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("001122334455 aabbccddeeff 0806 0001 0800 06 04 0002 aabbccddeeff 0a000a50 001122334455 0a000a01");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        arp_rep = _ok._0;
      } else {
        const _err = _bind;
        _try_err$2 = _err._0;
        break _L$3;
      }
      break _L$2;
    }
    arp_rep = $bytes_literal$0;
  }
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 0, arp_req, undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 800000, arp_rep, undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 2000000, _M0FP317xiang_2dning_2dzi9moonshark7samples15icmp__echo__eth("10.0.10.1", "10.0.10.80", 8, 101, 1), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 3100000, _M0FP317xiang_2dning_2dzi9moonshark7samples15icmp__echo__eth("10.0.10.80", "10.0.10.1", 0, 101, 1), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 10000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("203.0.113.11", "10.0.10.80", 40001, 443, 1111, 0, 2, 1024, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 10400000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("203.0.113.12", "10.0.10.80", 40002, 443, 2222, 0, 2, 1024, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 10800000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("203.0.113.13", "10.0.10.80", 40003, 443, 3333, 0, 2, 1024, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 11200000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("203.0.113.14", "10.0.10.80", 40004, 443, 4444, 0, 2, 1024, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(9, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 11600000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("203.0.113.15", "10.0.10.80", 40005, 443, 5555, 0, 2, 1024, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(10, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__securityN2t0S5429, 12000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("203.0.113.16", "10.0.10.80", 40006, 443, 6666, 0, 2, 1024, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 10);
  return _M0FP317xiang_2dning_2dzi9moonshark4pcap11write__pcap(pkts, undefined, -1, -1, undefined);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__storm() {
  let quic_init;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("c3 00000001 08 1122334455667788 04 deadbeef 00 4020 00010203");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        quic_init = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    quic_init = $bytes_literal$0;
  }
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.9", "172.16.0.53", 51001, 53, _M0FP317xiang_2dning_2dzi9moonshark3dns17build__dns__query(12289, "mooncakes.io", 1)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 3000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.53", "172.16.0.9", 53, 51001, _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(12289, "mooncakes.io", 0, _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4("104.26.10.99"), 300)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 8000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.9", "172.16.0.53", 51002, 53, _M0FP317xiang_2dning_2dzi9moonshark3dns17build__dns__query(12290, "db-shard-9.default.svc.cluster.local", 1)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 10000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.53", "172.16.0.9", 53, 51002, _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(12290, "db-shard-9.default.svc.cluster.local", 3, undefined, 300)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 14000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.53", "172.16.0.9", 53, 51003, _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(12291, "x9k2m1p0.suspicious-dga.invalid", 3, undefined, 300)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 18000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.53", "172.16.0.9", 53, 51004, _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(12292, "z4q8w2n1.suspicious-dga.invalid", 3, undefined, 300)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 22000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.53", "172.16.0.9", 53, 51005, _M0FP317xiang_2dning_2dzi9moonshark3dns31build__dns__response__a_2einner(12293, "redis-primary.prod.local", 2, undefined, 300)), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN2t0S5439, 30000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("172.16.0.9", "104.26.10.99", 54443, 443, quic_init), undefined, _M0DTPC16option6OptionGOsE4None__)], 8);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN6constrS5437, _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__stormN6constrS5438);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtime() {
  const upgrade_req = _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes("GET /ws/ticks HTTP/1.1\r\nHost: stream.exchange.io\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n\r\n");
  const upgrade_resp = _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes("HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n\r\n");
  let ws_hello;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("81 85 37fa213d 7f9f4d5158");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        ws_hello = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    ws_hello = $bytes_literal$0;
  }
  const ws_tick_w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(32);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(ws_tick_w, 129);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(ws_tick_w, 12);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(ws_tick_w, "{\"px\":102.4}");
  const ws_tick = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(ws_tick_w);
  const ws_tick2_w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(32);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(ws_tick2_w, 129);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(ws_tick2_w, 12);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__ascii(ws_tick2_w, "{\"px\":102.9}");
  const ws_tick2 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(ws_tick2_w);
  const c1 = (10001 >>> 0) + (upgrade_req.length >>> 0) | 0;
  const s1 = (30001 >>> 0) + (upgrade_resp.length >>> 0) | 0;
  const s2 = (s1 >>> 0) + (ws_tick.length >>> 0) | 0;
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.8", "10.5.0.99", 61000, 8080, 10000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 5000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.99", "10.5.0.8", 8080, 61000, 30000, 10001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 5500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.8", "10.5.0.99", 61000, 8080, 10001, 30001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 6000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.8", "10.5.0.99", 61000, 8080, 10001, 30001, 24, 65535, upgrade_req, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 12000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.99", "10.5.0.8", 8080, 61000, 30001, c1, 24, 65535, upgrade_resp, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 20000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.8", "10.5.0.99", 61000, 8080, c1, s1, 24, 65535, ws_hello, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 28000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.99", "10.5.0.8", 8080, 61000, s2, (c1 >>> 0) + (11 >>> 0) | 0, 24, 65535, ws_tick2, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtimeN2t0S5444, 31000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.5.0.99", "10.5.0.8", 8080, 61000, s1, (c1 >>> 0) + (11 >>> 0) | 0, 24, 65535, ws_tick, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 8);
  return _M0FP317xiang_2dning_2dzi9moonshark4pcap11write__pcap(pkts, undefined, -1, -1, undefined);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expired() {
  const ch = _M0FP317xiang_2dning_2dzi9moonshark3tls33build__tls__client__hello_2einner("expired-api.corp.internal", new _M0TPB5ArrayGsE(["h2", "http/1.1"], 2), new _M0TPB5ArrayGjE([4865, 4866, 49199], 3), new _M0TPB5ArrayGjE([29, 23], 2), true);
  const alert_fatal = _M0FP317xiang_2dning_2dzi9moonshark3tls17build__tls__alert(2, 45);
  const c1 = (40001 >>> 0) + (ch.length >>> 0) | 0;
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN2t0S5462, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.30.1.14", "10.30.9.50", 52100, 443, 40000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN2t0S5462, 14000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.30.9.50", "10.30.1.14", 443, 52100, 90000, 40001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN2t0S5462, 14500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.30.1.14", "10.30.9.50", 52100, 443, 40001, 90001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN2t0S5462, 16000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.30.1.14", "10.30.9.50", 52100, 443, 40001, 90001, 24, 65535, ch, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN2t0S5462, 32000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.30.9.50", "10.30.1.14", 443, 52100, 90001, c1, 24, 65535, alert_fatal, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5459), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN2t0S5462, 33000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.30.9.50", "10.30.1.14", 443, 52100, (90001 >>> 0) + (alert_fatal.length >>> 0) | 0, c1, 4, 0, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 6);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5460, _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expiredN6constrS5461);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterprise() {
  const cmac = _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("001122334455");
  const srv = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4("10.20.0.1");
  const assigned = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4("10.20.0.77");
  const d_disc = _M0FP317xiang_2dning_2dzi9moonshark4dhcp19build__dhcp__packet(1, -889323519, cmac, 1, undefined, _M0DTPC16option6OptionGOjE4None__, _M0DTPC16option6OptionGOjE4None__, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5468, _M0DTPC16option6OptionGOjE4None__);
  const d_offer = _M0FP317xiang_2dning_2dzi9moonshark4dhcp19build__dhcp__packet(2, -889323519, cmac, 2, assigned, _M0DTPC16option6OptionGOjE4None__, new _M0DTPC16option6OptionGOjE4Some(srv), _M0DTPC16option6OptionGOsE4None__, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5470);
  const d_req = _M0FP317xiang_2dning_2dzi9moonshark4dhcp19build__dhcp__packet(1, -889323519, cmac, 3, undefined, new _M0DTPC16option6OptionGOjE4Some(assigned), new _M0DTPC16option6OptionGOjE4Some(srv), _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5472, _M0DTPC16option6OptionGOjE4None__);
  const d_ack = _M0FP317xiang_2dning_2dzi9moonshark4dhcp19build__dhcp__packet(2, -889323519, cmac, 5, assigned, _M0DTPC16option6OptionGOjE4None__, new _M0DTPC16option6OptionGOjE4Some(srv), _M0DTPC16option6OptionGOsE4None__, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5474);
  const d_nak = _M0FP317xiang_2dning_2dzi9moonshark4dhcp19build__dhcp__packet(2, -889323518, _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("66778899aabb"), 6, undefined, _M0DTPC16option6OptionGOjE4None__, new _M0DTPC16option6OptionGOjE4Some(srv), _M0DTPC16option6OptionGOsE4None__, _M0DTPC16option6OptionGOjE4None__);
  const h2_settings = _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(4, 0, 0, $bytes_literal$0, true);
  let gw_body;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("00000007 0000000b");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        gw_body = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    gw_body = $bytes_literal$0;
  }
  const h2_goaway = _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(7, 0, 0, gw_body, false);
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("0.0.0.0", "255.255.255.255", 68, 67, d_disc), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 5000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("10.20.0.1", "255.255.255.255", 67, 68, d_offer), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 8000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("0.0.0.0", "255.255.255.255", 68, 67, d_req), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 12000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("10.20.0.1", "10.20.0.77", 67, 68, d_ack), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 20000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("10.20.0.1", "255.255.255.255", 67, 68, d_nak), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5476), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 30000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.20.0.77", "10.20.1.90", 54100, 8080, 60000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 36000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.20.1.90", "10.20.0.77", 8080, 54100, 70000, 60001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 37000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.20.0.77", "10.20.1.90", 54100, 8080, 60001, 70001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(9, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 40000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.20.0.77", "10.20.1.90", 54100, 8080, 60001, 70001, 24, 65535, h2_settings, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(10, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN2t0S5481, 58000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.20.1.90", "10.20.0.77", 8080, 54100, 70001, (60001 >>> 0) + (h2_settings.length >>> 0) | 0, 24, 65535, h2_goaway, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5478)], 10);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5479, _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterpriseN6constrS5480);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outage() {
  const r_get = _M0FP317xiang_2dning_2dzi9moonshark2db21build__redis__command(new _M0TPB5ArrayGsE(["GET", "session:u98412"], 2));
  const r_hit = _M0FP317xiang_2dning_2dzi9moonshark2db19build__redis__reply(36, "{\"uid\":98412,\"tier\":\"vip\"}");
  const r_set = _M0FP317xiang_2dning_2dzi9moonshark2db21build__redis__command(new _M0TPB5ArrayGsE(["SET", "cart:u98412", "items=14", "EX", "300"], 5));
  const r_oom = _M0FP317xiang_2dning_2dzi9moonshark2db19build__redis__reply(45, "OOM command not allowed when used memory > 'maxmemory'");
  const pg_sel = _M0FP317xiang_2dning_2dzi9moonshark2db16build__pg__query("SELECT balance FROM wallets WHERE user_id = 98412 FOR UPDATE;");
  const pg_ok = _M0FP317xiang_2dning_2dzi9moonshark2db28build__pg__command__complete("SELECT 1");
  const pg_upd = _M0FP317xiang_2dning_2dzi9moonshark2db16build__pg__query("UPDATE wallets SET balance = balance - 49.90 WHERE user_id = 98412;");
  const pg_deadlock = _M0FP317xiang_2dning_2dzi9moonshark2db16build__pg__error("ERROR", "40P01", "deadlock detected on relation wallets");
  const rc1 = (10001 >>> 0) + (r_get.length >>> 0) | 0;
  const rs1 = (20001 >>> 0) + (r_hit.length >>> 0) | 0;
  const rc2 = (rc1 >>> 0) + (r_set.length >>> 0) | 0;
  const pc1 = (30001 >>> 0) + (pg_sel.length >>> 0) | 0;
  const ps1 = (40001 >>> 0) + (pg_ok.length >>> 0) | 0;
  const pc2 = (pc1 >>> 0) + (pg_upd.length >>> 0) | 0;
  const ps2 = (ps1 >>> 0) + (pg_deadlock.length >>> 0) | 0;
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.2.63", 51000, 6379, 10000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 1200000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.2.63", "10.40.1.10", 6379, 51000, 20000, 10001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 1500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.2.63", 51000, 6379, 10001, 20001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 3000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.2.63", 51000, 6379, 10001, 20001, 24, 65535, r_get, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 4500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.2.63", "10.40.1.10", 6379, 51000, 20001, rc1, 24, 65535, r_hit, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 6000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.2.63", 51000, 6379, rc1, rs1, 24, 65535, r_set, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 7500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.2.63", "10.40.1.10", 6379, 51000, rs1, rc2, 24, 65535, r_oom, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5497), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 10000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.3.54", 51001, 5432, 30000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(9, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 12000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.3.54", "10.40.1.10", 5432, 51001, 40000, 30001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(10, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 12400000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.3.54", 51001, 5432, 30001, 40001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(11, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 14000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.3.54", 51001, 5432, 30001, 40001, 24, 65535, pg_sel, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(12, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 18000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.3.54", "10.40.1.10", 5432, 51001, 40001, pc1, 24, 65535, pg_ok, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(13, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 20000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.1.10", "10.40.3.54", 51001, 5432, pc1, ps1, 24, 65535, pg_upd, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(14, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 85000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.3.54", "10.40.1.10", 5432, 51001, ps1, pc2, 24, 65535, pg_deadlock, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5499), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(15, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN2t0S5502, 86000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.40.3.54", "10.40.1.10", 5432, 51001, ps2, pc2, 4, 0, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 15);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5500, _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outageN6constrS5501);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples14vlan__tcp__eth(vid, src_ip, dst_ip, sport, dport, seq, ack, flags, payload) {
  const s = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(src_ip);
  const d = _M0FP317xiang_2dning_2dzi9moonshark7samples3ip4(dst_ip);
  const seg = _M0FP317xiang_2dning_2dzi9moonshark2l427build__tcp__segment_2einner(s, d, sport, dport, seq, ack, flags, 65535, payload, $bytes_literal$0);
  const ip = _M0FP317xiang_2dning_2dzi9moonshark2l327build__ipv4__packet_2einner(s, d, 6, seg, 64, 4660, true);
  const w = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(18 + ip.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("aabbccddeeff"));
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("001122334455"));
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 33024);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, vid & 4095);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(w, 2048);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(w, ip);
  return _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(w);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corp() {
  const ssh_cli = _M0FP317xiang_2dning_2dzi9moonshark2db18build__ssh__banner("2.0", "OpenSSH_9.6p1");
  const ssh_legacy = _M0FP317xiang_2dning_2dzi9moonshark2db18build__ssh__banner("1.99", "OpenSSH_3.9p1-legacy-switch");
  const c1 = (1001 >>> 0) + (ssh_cli.length >>> 0) | 0;
  let src6;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("20010db8000000000000000000000010");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        src6 = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    src6 = $bytes_literal$0;
  }
  let dst6;
  let _try_err$2;
  _L$2: {
    _L$3: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("20010db8000000000000000000000020");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        dst6 = _ok._0;
      } else {
        const _err = _bind;
        _try_err$2 = _err._0;
        break _L$3;
      }
      break _L$2;
    }
    dst6 = $bytes_literal$0;
  }
  let icmp0;
  let _try_err$3;
  _L$3: {
    _L$4: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("87 00 0000 00000000");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        icmp0 = _ok._0;
      } else {
        const _err = _bind;
        _try_err$3 = _err._0;
        break _L$4;
      }
      break _L$3;
    }
    icmp0 = $bytes_literal$0;
  }
  const cs6 = _M0FP317xiang_2dning_2dzi9moonshark5bytes22ipv6__pseudo__checksum(src6, dst6, 58, icmp0, 0, 8);
  const v6_icmp = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(70);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_icmp, _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("333300000001"));
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_icmp, _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("001122334455"));
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(v6_icmp, 34525);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(v6_icmp, 1610612736);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(v6_icmp, 8);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(v6_icmp, 58);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(v6_icmp, 255);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_icmp, src6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_icmp, dst6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(v6_icmp, 135);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(v6_icmp, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(v6_icmp, cs6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(v6_icmp, 0);
  const http_v6 = _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes("GET /healthz HTTP/1.1\r\nHost: ipv6-edge.corp.internal\r\n\r\n");
  const tcp_v6 = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(20 + http_v6.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(tcp_v6, 54000);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(tcp_v6, 80);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(tcp_v6, 5001);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(tcp_v6, 6001);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(tcp_v6, 20504);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(tcp_v6, 65535);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(tcp_v6, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(tcp_v6, 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(tcp_v6, http_v6);
  const tcp_v6_b = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(tcp_v6);
  const v6_http = _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter11new_2einner(54 + tcp_v6_b.length | 0);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_http, _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("aabbccddeeff"));
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_http, _M0FP317xiang_2dning_2dzi9moonshark7samples3mac("001122334455"));
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(v6_http, 34525);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u32__be(v6_http, 1610612736);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter14write__u16__be(v6_http, tcp_v6_b.length);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(v6_http, 6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9write__u8(v6_http, 64);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_http, src6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_http, dst6);
  _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter12write__bytes(v6_http, tcp_v6_b);
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples14vlan__tcp__eth(100, "10.99.0.5", "10.99.0.254", 58200, 22, 1000, 0, 2, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537, 2000000, _M0FP317xiang_2dning_2dzi9moonshark7samples14vlan__tcp__eth(100, "10.99.0.254", "10.99.0.5", 22, 58200, 2000, 1001, 18, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537, 2500000, _M0FP317xiang_2dning_2dzi9moonshark7samples14vlan__tcp__eth(100, "10.99.0.5", "10.99.0.254", 58200, 22, 1001, 2001, 16, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537, 4000000, _M0FP317xiang_2dning_2dzi9moonshark7samples14vlan__tcp__eth(100, "10.99.0.5", "10.99.0.254", 58200, 22, 1001, 2001, 24, ssh_cli), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537, 6000000, _M0FP317xiang_2dning_2dzi9moonshark7samples14vlan__tcp__eth(100, "10.99.0.254", "10.99.0.5", 22, 58200, 2001, c1, 24, ssh_legacy), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5534), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537, 10000000, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(v6_icmp), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN2t0S5537, 14000000, _M0MP317xiang_2dning_2dzi9moonshark5bytes10ByteWriter9to__bytes(v6_http), undefined, _M0DTPC16option6OptionGOsE4None__)], 7);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5535, _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corpN6constrS5536);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breach() {
  const m_greet = _M0FP317xiang_2dning_2dzi9moonshark5cloud22build__mysql__greeting("8.0.36-prod");
  const m_query = _M0FP317xiang_2dning_2dzi9moonshark5cloud19build__mysql__query("UPDATE inventory SET qty = qty - 1 WHERE sku = 'SKU-8842';");
  const m_err = _M0FP317xiang_2dning_2dzi9moonshark5cloud27build__mysql__error_2einner(1205, "HY000", "Lock wait timeout exceeded; try restarting transaction", 1);
  const mq_conn = _M0FP317xiang_2dning_2dzi9moonshark5cloud28build__mqtt__connect_2einner("plc-gateway-04", _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5557, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5558);
  const mq_refuse = _M0FP317xiang_2dning_2dzi9moonshark5cloud20build__mqtt__connack(5);
  const mq_pub = _M0FP317xiang_2dning_2dzi9moonshark5cloud28build__mqtt__publish_2einner("factory/boiler-2/temp", "{\"celsius\":104.7}", 1);
  const ms1 = (20001 >>> 0) + (m_greet.length >>> 0) | 0;
  const mc1 = (10001 >>> 0) + (m_query.length >>> 0) | 0;
  const qc1 = (30001 >>> 0) + (mq_conn.length >>> 0) | 0;
  const qs1 = (40001 >>> 0) + (mq_refuse.length >>> 0) | 0;
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.1.15", "10.60.2.33", 52000, 3306, 10000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 1500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.2.33", "10.60.1.15", 3306, 52000, 20000, 10001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 2000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.1.15", "10.60.2.33", 52000, 3306, 10001, 20001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 3000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.2.33", "10.60.1.15", 3306, 52000, 20001, 10001, 24, 65535, m_greet, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 5000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.1.15", "10.60.2.33", 52000, 3306, 10001, ms1, 24, 65535, m_query, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 55000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.2.33", "10.60.1.15", 3306, 52000, ms1, mc1, 24, 65535, m_err, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5560), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 60000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.9.4", "10.60.2.88", 49100, 1883, 30000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(8, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 62000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.2.88", "10.60.9.4", 1883, 49100, 40000, 30001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(9, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 63000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.9.4", "10.60.2.88", 49100, 1883, 30001, 40001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(10, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 65000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.9.4", "10.60.2.88", 49100, 1883, 30001, 40001, 24, 65535, mq_conn, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5562), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(11, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 67000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.2.88", "10.60.9.4", 1883, 49100, 40001, qc1, 24, 65535, mq_refuse, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(12, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN2t0S5565, 72000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.60.9.4", "10.60.2.88", 49100, 1883, qc1, qs1, 24, 65535, mq_pub, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 12);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5563, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breachN6constrS5564);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfil() {
  let scan_ports_buf = [22, 80, 443, 3306, 5432, 6379];
  let scan_ports_len = 6;
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([], 0);
  let idx = 1;
  const _bind = scan_ports_len;
  const _bind$2 = scan_ports_buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const p = _bind$2[_];
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pkts, _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(idx, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN2t0S5585, Math.imul(idx, 500000) | 0, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("198.51.100.77", "10.70.0.10", 45000 + idx | 0, p, 9000 + idx | 0, 0, 2, 1024, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__));
      idx = idx + 1 | 0;
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pkts, _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(idx, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN2t0S5585, 10000000, _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("10.70.0.10", "10.70.0.53", 53200, 53, _M0FP317xiang_2dning_2dzi9moonshark3dns17build__dns__query(57601, "a9f3k2x8m1q7p4z0w6v2b5n8c4j1h6y3.exfil.evil.invalid", 16)), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5578));
  idx = idx + 1 | 0;
  const http_leak = _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes("GET /api/v1/export?api_key=sk_live_9918273645 HTTP/1.1\r\nHost: internal.corp\r\nAuthorization: Bearer eyJhbGciOiJIUzI1NiJ9.secret\r\n\r\n");
  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pkts, _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(idx, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN2t0S5585, 15000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.70.0.10", "10.70.0.80", 54111, 80, 1001, 2001, 24, 65535, http_leak, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5580));
  idx = idx + 1 | 0;
  const redis_auth = _M0FP317xiang_2dning_2dzi9moonshark2db21build__redis__command(new _M0TPB5ArrayGsE(["AUTH", "SuperSecretRedis2026"], 2));
  _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pkts, _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(idx, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN2t0S5585, 20000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.70.0.10", "10.70.0.63", 54112, 6379, 3001, 4001, 24, 65535, redis_auth, $bytes_literal$0), undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5582));
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5583, _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfilN6constrS5584);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservices() {
  const h2_pref = _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(4, 0, 0, $bytes_literal$0, true);
  const grpc_req_pb = _M0FP317xiang_2dning_2dzi9moonshark5cloud21build__grpc__protobuf(new _M0TPB5ArrayGUisEE([_M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5597, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5598, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5599], 3), new _M0TPB5ArrayGUimEE([_M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5600], 1));
  const h2_grpc_req = _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(0, 1, 1, grpc_req_pb, false);
  const grpc_resp_pb = _M0FP317xiang_2dning_2dzi9moonshark5cloud21build__grpc__protobuf(new _M0TPB5ArrayGUisEE([_M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5601, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5602], 2), new _M0TPB5ArrayGUimEE([_M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN5tupleS5603], 1));
  const h2_grpc_resp = _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(0, 1, 1, grpc_resp_pb, false);
  let _tmp;
  let _try_err;
  _L: {
    _L$2: {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex("00010000");
      if (_bind.$tag === 1) {
        const _ok = _bind;
        _tmp = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L$2;
      }
      break _L;
    }
    _tmp = $bytes_literal$0;
  }
  const h2_wu = _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(8, 0, 0, _tmp, false);
  const c1 = (10001 >>> 0) + (h2_pref.length >>> 0) | 0;
  const c2 = (c1 >>> 0) + (h2_grpc_req.length >>> 0) | 0;
  const s1 = (20001 >>> 0) + (h2_grpc_resp.length >>> 0) | 0;
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([_M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(1, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606, 0, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.80.1.5", "10.80.2.50", 56000, 50051, 10000, 0, 2, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(2, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606, 1000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.80.2.50", "10.80.1.5", 50051, 56000, 20000, 10001, 18, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(3, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606, 1200000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.80.1.5", "10.80.2.50", 56000, 50051, 10001, 20001, 16, 65535, $bytes_literal$0, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(4, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606, 2000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.80.1.5", "10.80.2.50", 56000, 50051, 10001, 20001, 24, 65535, h2_pref, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(5, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606, 3500000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.80.1.5", "10.80.2.50", 56000, 50051, c1, 20001, 24, 65535, h2_grpc_req, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(6, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606, 8000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.80.2.50", "10.80.1.5", 50051, 56000, 20001, c2, 24, 65535, h2_grpc_resp, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__), _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(7, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN2t0S5606, 9000000, _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.80.1.5", "10.80.2.50", 56000, 50051, c2, s1, 24, 65535, h2_wu, $bytes_literal$0), undefined, _M0DTPC16option6OptionGOsE4None__)], 7);
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN6constrS5604, _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservicesN6constrS5605);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__capture(packet_count) {
  const n = packet_count < 1 ? 1 : packet_count > 20000 ? 20000 : packet_count;
  const f_dns = _M0FP317xiang_2dning_2dzi9moonshark7samples8udp__eth("10.100.0.10", "10.100.0.2", 53001, 53, _M0FP317xiang_2dning_2dzi9moonshark3dns17build__dns__query(4660, "api.moonshark.dev", 1));
  const f_http = _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.100.0.10", "10.100.1.80", 51000, 80, 1000, 2000, 24, 65535, _M0FP317xiang_2dning_2dzi9moonshark7samples12ascii__bytes("GET /v1/health HTTP/1.1\r\nHost: api.moonshark.dev\r\n\r\n"), $bytes_literal$0);
  const f_redis = _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.100.0.10", "10.100.2.63", 51001, 6379, 1000, 2000, 24, 65535, _M0FP317xiang_2dning_2dzi9moonshark2db21build__redis__command(new _M0TPB5ArrayGsE(["GET", "cfg:rate_limit"], 2)), $bytes_literal$0);
  const f_pg = _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.100.0.10", "10.100.3.54", 51002, 5432, 1000, 2000, 24, 65535, _M0FP317xiang_2dning_2dzi9moonshark2db16build__pg__query("SELECT now();"), $bytes_literal$0);
  const f_grpc = _M0FP317xiang_2dning_2dzi9moonshark7samples16tcp__eth_2einner("10.100.0.10", "10.100.4.50", 51003, 50051, 1000, 2000, 24, 65535, _M0FP317xiang_2dning_2dzi9moonshark4http27build__http2__frame_2einner(0, 1, 1, _M0FP317xiang_2dning_2dzi9moonshark5cloud21build__grpc__protobuf(new _M0TPB5ArrayGUisEE([_M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN5tupleS5619], 1), new _M0TPB5ArrayGUimEE([_M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN5tupleS5620], 1)), false), $bytes_literal$0);
  let templates_buf = [f_dns, f_http, f_redis, f_pg, f_grpc];
  let templates_len = 5;
  const pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([], 0);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < n) {
      const _p = i / 1000 | 0;
      const sec = BigInt.asUintN(64, _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN2t0S5623 + BigInt.asUintN(64, BigInt(_p)));
      const nsec = Math.imul(i % 1000 | 0, 1000000) | 0;
      const _tmp$2 = i + 1 | 0;
      const _bind = i % 5 | 0;
      if (_bind < 0 || _bind >= templates_len) {
        $panic();
      }
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(pkts, _M0FP317xiang_2dning_2dzi9moonshark4pcap17make__raw__packet(_tmp$2, sec, nsec, templates_buf[_bind], undefined, _M0DTPC16option6OptionGOsE4None__));
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return _M0FP317xiang_2dning_2dzi9moonshark6pcapng13write__pcapng(pkts, undefined, _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN6constrS5621, _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__captureN6constrS5622);
}
function _M0FP317xiang_2dning_2dzi9moonshark7samples24generate__sample__by__id(id) {
  switch (id) {
    case "incident_http_502": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__incident__http__502();
    }
    case "tls_ja3_handshake": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__tls__ja3__handshake();
    }
    case "syn_flood_security": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__syn__flood__security();
    }
    case "dns_nxdomain_storm": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples28sample__dns__nxdomain__storm();
    }
    case "websocket_realtime": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples27sample__websocket__realtime();
    }
    case "tls_fatal_cert_expired": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples33sample__tls__fatal__cert__expired();
    }
    case "dhcp_http2_enterprise": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples31sample__dhcp__http2__enterprise();
    }
    case "db_redis_postgres_outage": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples35sample__db__redis__postgres__outage();
    }
    case "ssh_vlan_ipv6_corp": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples29sample__ssh__vlan__ipv6__corp();
    }
    case "mysql_mqtt_iot_breach": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__mysql__mqtt__iot__breach();
    }
    case "security_pentest_exfil": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples32sample__security__pentest__exfil();
    }
    case "grpc_protobuf_microservices": {
      return _M0FP317xiang_2dning_2dzi9moonshark7samples37sample__grpc__protobuf__microservices();
    }
    default: {
      return undefined;
    }
  }
}
function _M0FP217xiang_2dning_2dzi9moonshark24analyze__capture_2einner(data, filter_query) {
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark6pcapng19parse__any__capture(data);
  let unified;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    unified = _ok._0;
  } else {
    return _bind;
  }
  let base_ts_us;
  if (unified.packets.len > 0) {
    const _bind$2 = unified.packets;
    if (0 >= _bind$2.len) {
      $panic();
    }
    const _p = _bind$2.buf[0];
    base_ts_us = BigInt.asUintN(64, BigInt.asUintN(64, _p.ts_sec * 1000000n) + BigInt.asUintN(64, BigInt(((_p.ts_nsec >>> 0) / (1000 >>> 0) | 0) >>> 0)));
  } else {
    base_ts_us = 0n;
  }
  const all_pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6packet15DissectedPacketE([], 0);
  let total_bytes = 0;
  let max_rel_ms = 0;
  const _bind$2 = unified.packets;
  const _bind$3 = _bind$2.len;
  const _bind$4 = _bind$2.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$3) {
      const raw = _bind$4[_];
      const dp = _M0FP317xiang_2dning_2dzi9moonshark6packet23dissect__packet_2einner(raw, base_ts_us);
      total_bytes = total_bytes + dp.captured_len | 0;
      if (dp.relative_ms > max_rel_ms) {
        max_rel_ms = dp.relative_ms;
      }
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(all_pkts, dp);
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const flow_res = _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flows(all_pkts);
  let has_non_ws = false;
  const _bind$5 = filter_query.length;
  let _tmp$2 = 0;
  while (true) {
    const _string_index = _tmp$2;
    if (_string_index < _bind$5) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$6 = filter_query.charCodeAt(_string_index);
        if (_bind$6 >= 55296 && _bind$6 <= 56319 && (_string_index + 1 | 0) < _bind$5) {
          const _bind$7 = filter_query.charCodeAt(_string_index + 1 | 0);
          if (_bind$7 >= 56320 && _bind$7 <= 57343) {
            const _tmp$3 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$6 - 55296 | 0, 1024) | 0) + _bind$7 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$3;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$3 = _string_index + 1 | 0;
            const _p = _bind$6;
            _decoded_next_string_index = _tmp$3;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$3 = _string_index + 1 | 0;
          const _p = _bind$6;
          _decoded_next_string_index = _tmp$3;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char !== 32 && (_decoded_char !== 9 && (_decoded_char !== 13 && _decoded_char !== 10))) {
        has_non_ws = true;
        break;
      }
      _tmp$2 = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  let matched;
  let filter_ast;
  _L: {
    if (!has_non_ws) {
      matched = _M0MPC15array5Array4copyGUjzEE(all_pkts);
      filter_ast = "";
      break _L;
    } else {
      const _bind$6 = _M0FP317xiang_2dning_2dzi9moonshark6filter13parse__filter(filter_query);
      let ast;
      if (_bind$6.$tag === 1) {
        const _ok = _bind$6;
        ast = _ok._0;
      } else {
        return _bind$6;
      }
      const out = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6packet15DissectedPacketE([], 0);
      const _bind$7 = all_pkts.len;
      const _bind$8 = all_pkts.buf;
      let _tmp$3 = 0;
      while (true) {
        const _ = _tmp$3;
        if (_ < _bind$7) {
          const pkt = _bind$8[_];
          if (_M0FP317xiang_2dning_2dzi9moonshark6filter12eval__filter(ast, pkt)) {
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(out, pkt);
          }
          _tmp$3 = _ + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      matched = out;
      filter_ast = _M0MP317xiang_2dning_2dzi9moonshark6filter4Expr13to__canonical(ast);
      break _L;
    }
  }
  const _bind$6 = unified.format;
  let fmt_str;
  if (_bind$6 === 0) {
    fmt_str = "PCAP";
  } else {
    fmt_str = "PCAPNG";
  }
  return new _M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRPC15error5ErrorE2Ok(new _M0TP217xiang_2dning_2dzi9moonshark14AnalysisReport(fmt_str, all_pkts.len, matched.len, total_bytes, max_rel_ms, filter_query, filter_ast, matched, flow_res.flows, flow_res.diagnostics, flow_res.protocol_counts, flow_res.health_score, flow_res.health_grade));
}
function _M0FP217xiang_2dning_2dzi9moonshark23analyze__sample_2einner(sample_id, filter_query) {
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark7samples24generate__sample__by__id(sample_id);
  if (_bind === undefined) {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "unknown sample capture id: ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, sample_id);
    return new _M0DTPC16result6ResultGRP217xiang_2dning_2dzi9moonshark14AnalysisReportRP317xiang_2dning_2dzi9moonshark5bytes10ParseErrorE3Err(new _M0DTPC15error5Error70xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnsupportedFormat(_string_builder.val));
  } else {
    const _Some = _bind;
    const _bytes = _Some;
    return _M0FP217xiang_2dning_2dzi9moonshark24analyze__capture_2einner(_bytes, filter_query);
  }
}
function _M0FP217xiang_2dning_2dzi9moonshark22list__builtin__samples() {
  return _M0FP317xiang_2dning_2dzi9moonshark7samples13list__samples();
}
function _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, s) {
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 34);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      switch (_decoded_char) {
        case 34: {
          const _p = "\\\"";
          sb.val = `${sb.val}${_p}`;
          break;
        }
        case 92: {
          const _p$2 = "\\\\";
          sb.val = `${sb.val}${_p$2}`;
          break;
        }
        case 10: {
          const _p$3 = "\\n";
          sb.val = `${sb.val}${_p$3}`;
          break;
        }
        case 13: {
          const _p$4 = "\\r";
          sb.val = `${sb.val}${_p$4}`;
          break;
        }
        case 9: {
          const _p$5 = "\\t";
          sb.val = `${sb.val}${_p$5}`;
          break;
        }
        default: {
          const code = _decoded_char;
          if (code < 32) {
            const _p$6 = "\\u00";
            sb.val = `${sb.val}${_p$6}`;
            const _p$7 = _M0FP317xiang_2dning_2dzi9moonshark5bytes9hex__byte(code & 255);
            sb.val = `${sb.val}${_p$7}`;
          } else {
            _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
          }
        }
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 34);
}
function _M0FP217xiang_2dning_2dzi9moonshark21write__json__opt__str(sb, opt) {
  if (opt === undefined) {
    const _p = "null";
    sb.val = `${sb.val}${_p}`;
    return;
  } else {
    const _Some = opt;
    const _s = _Some;
    _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, _s);
    return;
  }
}
function _M0FP217xiang_2dning_2dzi9moonshark23write__json__int__array(sb, arr) {
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 91);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < arr.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
      }
      if (i < 0 || i >= arr.len) {
        $panic();
      }
      const _p = _M0MPC13int3Int18to__string_2einner(arr.buf[i], 10);
      sb.val = `${sb.val}${_p}`;
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 93);
}
function _M0FP217xiang_2dning_2dzi9moonshark16report__to__json(report) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"format\":";
  sb.val = `${sb.val}${_p}`;
  _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, report.format);
  const _p$2 = ",\"total_packets\":";
  sb.val = `${sb.val}${_p$2}`;
  const _p$3 = _M0MPC13int3Int18to__string_2einner(report.total_packets, 10);
  sb.val = `${sb.val}${_p$3}`;
  const _p$4 = ",\"matched_packets\":";
  sb.val = `${sb.val}${_p$4}`;
  const _p$5 = _M0MPC13int3Int18to__string_2einner(report.matched_packets, 10);
  sb.val = `${sb.val}${_p$5}`;
  const _p$6 = ",\"total_bytes\":";
  sb.val = `${sb.val}${_p$6}`;
  const _p$7 = _M0MPC13int3Int18to__string_2einner(report.total_bytes, 10);
  sb.val = `${sb.val}${_p$7}`;
  const _p$8 = ",\"duration_ms\":";
  sb.val = `${sb.val}${_p$8}`;
  const _p$9 = String(report.duration_ms);
  sb.val = `${sb.val}${_p$9}`;
  const _p$10 = ",\"filter_query\":";
  sb.val = `${sb.val}${_p$10}`;
  _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, report.filter_query);
  const _p$11 = ",\"filter_ast\":";
  sb.val = `${sb.val}${_p$11}`;
  _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, report.filter_ast);
  const _p$12 = ",\"health_score\":";
  sb.val = `${sb.val}${_p$12}`;
  const _p$13 = _M0MPC13int3Int18to__string_2einner(report.health_score, 10);
  sb.val = `${sb.val}${_p$13}`;
  const _p$14 = ",\"health_grade\":";
  sb.val = `${sb.val}${_p$14}`;
  _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, report.health_grade);
  const _p$15 = ",\"protocol_counts\":[";
  sb.val = `${sb.val}${_p$15}`;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < report.protocol_counts.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
      }
      const _bind = report.protocol_counts;
      if (i < 0 || i >= _bind.len) {
        $panic();
      }
      const _bind$2 = _bind.buf[i];
      const _k = _bind$2._0;
      const _v = _bind$2._1;
      const _p$16 = "{\"protocol\":";
      sb.val = `${sb.val}${_p$16}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, _k);
      const _p$17 = ",\"count\":";
      sb.val = `${sb.val}${_p$17}`;
      const _p$18 = _M0MPC13int3Int18to__string_2einner(_v, 10);
      sb.val = `${sb.val}${_p$18}`;
      _M0IPB13StringBuilderPB6Logger11write__char(sb, 125);
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 93);
  const _p$16 = ",\"diagnostics\":[";
  sb.val = `${sb.val}${_p$16}`;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < report.diagnostics.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
      }
      const _bind = report.diagnostics;
      if (i < 0 || i >= _bind.len) {
        $panic();
      }
      const d = _bind.buf[i];
      const _p$17 = "{\"severity\":";
      sb.val = `${sb.val}${_p$17}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, _M0MP317xiang_2dning_2dzi9moonshark4flow8Severity5label(d.severity));
      const _p$18 = ",\"category\":";
      sb.val = `${sb.val}${_p$18}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, d.category);
      const _p$19 = ",\"title\":";
      sb.val = `${sb.val}${_p$19}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, d.title);
      const _p$20 = ",\"detail\":";
      sb.val = `${sb.val}${_p$20}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, d.detail);
      const _p$21 = ",\"packet_indices\":";
      sb.val = `${sb.val}${_p$21}`;
      _M0FP217xiang_2dning_2dzi9moonshark23write__json__int__array(sb, d.packet_indices);
      const _p$22 = ",\"flow_id\":";
      sb.val = `${sb.val}${_p$22}`;
      const _bind$2 = d.flow_id;
      if (_bind$2 === undefined) {
        const _p$23 = "null";
        sb.val = `${sb.val}${_p$23}`;
      } else {
        const _Some = _bind$2;
        const _fid = _Some;
        const _p$23 = _M0MPC13int3Int18to__string_2einner(_fid, 10);
        sb.val = `${sb.val}${_p$23}`;
      }
      _M0IPB13StringBuilderPB6Logger11write__char(sb, 125);
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 93);
  const _p$17 = ",\"flows\":[";
  sb.val = `${sb.val}${_p$17}`;
  let _tmp$3 = 0;
  while (true) {
    const i = _tmp$3;
    if (i < report.flows.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
      }
      const _bind = report.flows;
      if (i < 0 || i >= _bind.len) {
        $panic();
      }
      const f = _bind.buf[i];
      const _p$18 = "{\"id\":";
      sb.val = `${sb.val}${_p$18}`;
      const _p$19 = _M0MPC13int3Int18to__string_2einner(f.id, 10);
      sb.val = `${sb.val}${_p$19}`;
      const _p$20 = ",\"client_ip\":";
      sb.val = `${sb.val}${_p$20}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, f.client_ip);
      const _p$21 = ",\"client_port\":";
      sb.val = `${sb.val}${_p$21}`;
      const _p$22 = _M0MPC14uint4UInt18to__string_2einner(f.client_port, 10);
      sb.val = `${sb.val}${_p$22}`;
      const _p$23 = ",\"server_ip\":";
      sb.val = `${sb.val}${_p$23}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, f.server_ip);
      const _p$24 = ",\"server_port\":";
      sb.val = `${sb.val}${_p$24}`;
      const _p$25 = _M0MPC14uint4UInt18to__string_2einner(f.server_port, 10);
      sb.val = `${sb.val}${_p$25}`;
      const _p$26 = ",\"state\":";
      sb.val = `${sb.val}${_p$26}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, f.state);
      const _p$27 = ",\"total_packets\":";
      sb.val = `${sb.val}${_p$27}`;
      const _p$28 = _M0MPC13int3Int18to__string_2einner(f.total_packets, 10);
      sb.val = `${sb.val}${_p$28}`;
      const _p$29 = ",\"client_bytes\":";
      sb.val = `${sb.val}${_p$29}`;
      const _p$30 = _M0MPC13int3Int18to__string_2einner(f.client_bytes, 10);
      sb.val = `${sb.val}${_p$30}`;
      const _p$31 = ",\"server_bytes\":";
      sb.val = `${sb.val}${_p$31}`;
      const _p$32 = _M0MPC13int3Int18to__string_2einner(f.server_bytes, 10);
      sb.val = `${sb.val}${_p$32}`;
      const _p$33 = ",\"handshake_rtt_ms\":";
      sb.val = `${sb.val}${_p$33}`;
      const _bind$2 = f.handshake_rtt_ms;
      if (_bind$2.$tag === 1) {
        const _Some = _bind$2;
        const _rtt = _Some._0;
        const _p$34 = String(_rtt);
        sb.val = `${sb.val}${_p$34}`;
      } else {
        const _p$34 = "null";
        sb.val = `${sb.val}${_p$34}`;
      }
      const _p$34 = ",\"retransmissions\":";
      sb.val = `${sb.val}${_p$34}`;
      const _p$35 = _M0MPC13int3Int18to__string_2einner(f.retransmissions, 10);
      sb.val = `${sb.val}${_p$35}`;
      const _p$36 = ",\"out_of_order\":";
      sb.val = `${sb.val}${_p$36}`;
      const _p$37 = _M0MPC13int3Int18to__string_2einner(f.out_of_order, 10);
      sb.val = `${sb.val}${_p$37}`;
      const _p$38 = ",\"zero_windows\":";
      sb.val = `${sb.val}${_p$38}`;
      const _p$39 = _M0MPC13int3Int18to__string_2einner(f.zero_windows, 10);
      sb.val = `${sb.val}${_p$39}`;
      const _p$40 = ",\"rst_count\":";
      sb.val = `${sb.val}${_p$40}`;
      const _p$41 = _M0MPC13int3Int18to__string_2einner(f.rst_count, 10);
      sb.val = `${sb.val}${_p$41}`;
      const _p$42 = ",\"sni\":";
      sb.val = `${sb.val}${_p$42}`;
      _M0FP217xiang_2dning_2dzi9moonshark21write__json__opt__str(sb, f.sni);
      const _p$43 = ",\"http_host\":";
      sb.val = `${sb.val}${_p$43}`;
      _M0FP217xiang_2dning_2dzi9moonshark21write__json__opt__str(sb, f.http_host);
      const _p$44 = ",\"packet_indices\":";
      sb.val = `${sb.val}${_p$44}`;
      _M0FP217xiang_2dning_2dzi9moonshark23write__json__int__array(sb, f.packet_indices);
      const _p$45 = ",\"client_stream_preview\":";
      sb.val = `${sb.val}${_p$45}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, f.client_stream_preview);
      const _p$46 = ",\"server_stream_preview\":";
      sb.val = `${sb.val}${_p$46}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, f.server_stream_preview);
      const _p$47 = ",\"stream_turns\":[";
      sb.val = `${sb.val}${_p$47}`;
      let _tmp$4 = 0;
      while (true) {
        const t = _tmp$4;
        if (t < f.stream_turns.len) {
          if (t > 0) {
            _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
          }
          const _bind$3 = f.stream_turns;
          if (t < 0 || t >= _bind$3.len) {
            $panic();
          }
          const turn = _bind$3.buf[t];
          const _p$48 = "{\"packet_index\":";
          sb.val = `${sb.val}${_p$48}`;
          const _p$49 = _M0MPC13int3Int18to__string_2einner(turn.packet_index, 10);
          sb.val = `${sb.val}${_p$49}`;
          const _p$50 = ",\"is_client\":";
          sb.val = `${sb.val}${_p$50}`;
          const _p$51 = turn.is_client;
          const _p$52 = _p$51 ? "true" : "false";
          sb.val = `${sb.val}${_p$52}`;
          const _p$53 = ",\"seq\":";
          sb.val = `${sb.val}${_p$53}`;
          const _p$54 = _M0MPC14uint4UInt18to__string_2einner(turn.seq, 10);
          sb.val = `${sb.val}${_p$54}`;
          const _p$55 = ",\"byte_len\":";
          sb.val = `${sb.val}${_p$55}`;
          const _p$56 = _M0MPC13int3Int18to__string_2einner(turn.byte_len, 10);
          sb.val = `${sb.val}${_p$56}`;
          const _p$57 = ",\"text\":";
          sb.val = `${sb.val}${_p$57}`;
          _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, turn.text);
          const _p$58 = ",\"hex\":";
          sb.val = `${sb.val}${_p$58}`;
          _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, turn.hex);
          _M0IPB13StringBuilderPB6Logger11write__char(sb, 125);
          _tmp$4 = t + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _M0IPB13StringBuilderPB6Logger11write__char(sb, 93);
      _M0IPB13StringBuilderPB6Logger11write__char(sb, 125);
      _tmp$3 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 93);
  const _p$18 = ",\"packets\":[";
  sb.val = `${sb.val}${_p$18}`;
  let _tmp$4 = 0;
  while (true) {
    const i = _tmp$4;
    if (i < report.packets.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
      }
      const _bind = report.packets;
      if (i < 0 || i >= _bind.len) {
        $panic();
      }
      const p = _bind.buf[i];
      const _p$19 = "{\"index\":";
      sb.val = `${sb.val}${_p$19}`;
      const _p$20 = _M0MPC13int3Int18to__string_2einner(p.index, 10);
      sb.val = `${sb.val}${_p$20}`;
      const _p$21 = ",\"relative_ms\":";
      sb.val = `${sb.val}${_p$21}`;
      const _p$22 = String(p.relative_ms);
      sb.val = `${sb.val}${_p$22}`;
      const _p$23 = ",\"captured_len\":";
      sb.val = `${sb.val}${_p$23}`;
      const _p$24 = _M0MPC13int3Int18to__string_2einner(p.captured_len, 10);
      sb.val = `${sb.val}${_p$24}`;
      const _p$25 = ",\"src\":";
      sb.val = `${sb.val}${_p$25}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, p.src);
      const _p$26 = ",\"dst\":";
      sb.val = `${sb.val}${_p$26}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, p.dst);
      const _p$27 = ",\"protocol\":";
      sb.val = `${sb.val}${_p$27}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, p.protocol);
      const _p$28 = ",\"info\":";
      sb.val = `${sb.val}${_p$28}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, p.info);
      const _p$29 = ",\"flow_id\":";
      sb.val = `${sb.val}${_p$29}`;
      const _bind$2 = p.flow_id;
      if (_bind$2 === undefined) {
        const _p$30 = "null";
        sb.val = `${sb.val}${_p$30}`;
      } else {
        const _Some = _bind$2;
        const _fid = _Some;
        const _p$30 = _M0MPC13int3Int18to__string_2einner(_fid, 10);
        sb.val = `${sb.val}${_p$30}`;
      }
      const _p$30 = ",\"is_retransmission\":";
      sb.val = `${sb.val}${_p$30}`;
      const _p$31 = p.is_retransmission;
      const _p$32 = _p$31 ? "true" : "false";
      sb.val = `${sb.val}${_p$32}`;
      const _p$33 = ",\"is_out_of_order\":";
      sb.val = `${sb.val}${_p$33}`;
      const _p$34 = p.is_out_of_order;
      const _p$35 = _p$34 ? "true" : "false";
      sb.val = `${sb.val}${_p$35}`;
      const _p$36 = ",\"is_zero_window\":";
      sb.val = `${sb.val}${_p$36}`;
      const _p$37 = p.is_zero_window;
      const _p$38 = _p$37 ? "true" : "false";
      sb.val = `${sb.val}${_p$38}`;
      const _p$39 = ",\"hex\":";
      sb.val = `${sb.val}${_p$39}`;
      _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(p.raw_data));
      const _p$40 = ",\"layers\":[";
      sb.val = `${sb.val}${_p$40}`;
      let _tmp$5 = 0;
      while (true) {
        const j = _tmp$5;
        if (j < p.layers.len) {
          if (j > 0) {
            _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
          }
          const _bind$3 = p.layers;
          if (j < 0 || j >= _bind$3.len) {
            $panic();
          }
          const l = _bind$3.buf[j];
          const _p$41 = "{\"name\":";
          sb.val = `${sb.val}${_p$41}`;
          _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, l.name);
          const _p$42 = ",\"summary\":";
          sb.val = `${sb.val}${_p$42}`;
          _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, l.summary);
          const _p$43 = ",\"offset\":";
          sb.val = `${sb.val}${_p$43}`;
          const _p$44 = _M0MPC13int3Int18to__string_2einner(l.offset, 10);
          sb.val = `${sb.val}${_p$44}`;
          const _p$45 = ",\"length\":";
          sb.val = `${sb.val}${_p$45}`;
          const _p$46 = _M0MPC13int3Int18to__string_2einner(l.length, 10);
          sb.val = `${sb.val}${_p$46}`;
          const _p$47 = ",\"fields\":[";
          sb.val = `${sb.val}${_p$47}`;
          let _tmp$6 = 0;
          while (true) {
            const k = _tmp$6;
            if (k < l.fields.len) {
              if (k > 0) {
                _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
              }
              const _p$48 = "{\"k\":";
              sb.val = `${sb.val}${_p$48}`;
              const _bind$4 = l.fields;
              if (k < 0 || k >= _bind$4.len) {
                $panic();
              }
              _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, _bind$4.buf[k]._0);
              const _p$49 = ",\"v\":";
              sb.val = `${sb.val}${_p$49}`;
              const _bind$5 = l.fields;
              if (k < 0 || k >= _bind$5.len) {
                $panic();
              }
              _M0FP217xiang_2dning_2dzi9moonshark16write__json__str(sb, _bind$5.buf[k]._1);
              _M0IPB13StringBuilderPB6Logger11write__char(sb, 125);
              _tmp$6 = k + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          const _p$48 = "]}";
          sb.val = `${sb.val}${_p$48}`;
          _tmp$5 = j + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      const _p$41 = "]}";
      sb.val = `${sb.val}${_p$41}`;
      _tmp$4 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _p$19 = "]}";
  sb.val = `${sb.val}${_p$19}`;
  return sb.val;
}
function _M0FP217xiang_2dning_2dzi9moonshark24export__filtered__pcapng(data, filter_query) {
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark6pcapng19parse__any__capture(data);
  let unified;
  if (_bind.$tag === 1) {
    const _ok = _bind;
    unified = _ok._0;
  } else {
    return _bind;
  }
  let base_ts_us;
  if (unified.packets.len > 0) {
    const _bind$2 = unified.packets;
    if (0 >= _bind$2.len) {
      $panic();
    }
    const _p = _bind$2.buf[0];
    base_ts_us = BigInt.asUintN(64, BigInt.asUintN(64, _p.ts_sec * 1000000n) + BigInt.asUintN(64, BigInt(((_p.ts_nsec >>> 0) / (1000 >>> 0) | 0) >>> 0)));
  } else {
    base_ts_us = 0n;
  }
  const all_pkts = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark6packet15DissectedPacketE([], 0);
  const _bind$2 = unified.packets;
  const _bind$3 = _bind$2.len;
  const _bind$4 = _bind$2.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$3) {
      const raw = _bind$4[_];
      _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(all_pkts, _M0FP317xiang_2dning_2dzi9moonshark6packet23dissect__packet_2einner(raw, base_ts_us));
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0FP317xiang_2dning_2dzi9moonshark4flow14analyze__flows(all_pkts);
  let has_non_ws = false;
  const _bind$5 = filter_query.length;
  let _tmp$2 = 0;
  while (true) {
    const _string_index = _tmp$2;
    if (_string_index < _bind$5) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$6 = filter_query.charCodeAt(_string_index);
        if (_bind$6 >= 55296 && _bind$6 <= 56319 && (_string_index + 1 | 0) < _bind$5) {
          const _bind$7 = filter_query.charCodeAt(_string_index + 1 | 0);
          if (_bind$7 >= 56320 && _bind$7 <= 57343) {
            const _tmp$3 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$6 - 55296 | 0, 1024) | 0) + _bind$7 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$3;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$3 = _string_index + 1 | 0;
            const _p = _bind$6;
            _decoded_next_string_index = _tmp$3;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$3 = _string_index + 1 | 0;
          const _p = _bind$6;
          _decoded_next_string_index = _tmp$3;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char !== 32 && (_decoded_char !== 9 && (_decoded_char !== 13 && _decoded_char !== 10))) {
        has_non_ws = true;
        break;
      }
      _tmp$2 = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  const selected_raw = new _M0TPB5ArrayGRP317xiang_2dning_2dzi9moonshark4pcap9RawPacketE([], 0);
  if (!has_non_ws) {
    const _bind$6 = unified.packets;
    const _bind$7 = _bind$6.len;
    const _bind$8 = _bind$6.buf;
    let _tmp$3 = 0;
    while (true) {
      const _ = _tmp$3;
      if (_ < _bind$7) {
        const raw = _bind$8[_];
        _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(selected_raw, raw);
        _tmp$3 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
  } else {
    const _bind$6 = _M0FP317xiang_2dning_2dzi9moonshark6filter13parse__filter(filter_query);
    let ast;
    if (_bind$6.$tag === 1) {
      const _ok = _bind$6;
      ast = _ok._0;
    } else {
      return _bind$6;
    }
    let _tmp$3 = 0;
    while (true) {
      const i = _tmp$3;
      if (i < all_pkts.len) {
        if (i < 0 || i >= all_pkts.len) {
          $panic();
        }
        if (_M0FP317xiang_2dning_2dzi9moonshark6filter12eval__filter(ast, all_pkts.buf[i])) {
          const _bind$7 = unified.packets;
          if (i < 0 || i >= _bind$7.len) {
            $panic();
          }
          _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(selected_raw, _bind$7.buf[i]);
        }
        _tmp$3 = i + 1 | 0;
        continue;
      } else {
        break;
      }
    }
  }
  let link_type;
  if (selected_raw.len > 0) {
    if (0 >= selected_raw.len) {
      $panic();
    }
    link_type = selected_raw.buf[0].link_type;
  } else {
    if (unified.interfaces.len > 0) {
      const _bind$6 = unified.interfaces;
      if (0 >= _bind$6.len) {
        $panic();
      }
      link_type = _bind$6.buf[0].link_type;
    } else {
      link_type = _M0DTP317xiang_2dning_2dzi9moonshark4pcap8LinkType8Ethernet__;
    }
  }
  const out = _M0FP317xiang_2dning_2dzi9moonshark6pcapng21write__pcapng_2einner(selected_raw, link_type, "moonshark-filtered", "MoonShark/0.3");
  return new _M0DTPC16result6ResultGUziERPC15error5ErrorE2Ok({ _0: out, _1: selected_raw.len });
}
function _M0FP217xiang_2dning_2dzi9moonshark16md__escape__cell(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      _L$2: {
        _L$3: {
          switch (_decoded_char) {
            case 124: {
              const _p = "\\|";
              sb.val = `${sb.val}${_p}`;
              break;
            }
            case 13: {
              break _L$3;
            }
            case 10: {
              break _L$3;
            }
            default: {
              _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
            }
          }
          break _L$2;
        }
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 32);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP217xiang_2dning_2dzi9moonshark24format__markdown__report(report) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "# MoonShark Packet Capture Incident Report\n\n";
  sb.val = `${sb.val}${_p}`;
  const _p$2 = "| Metric | Value |\n| :--- | :--- |\n";
  sb.val = `${sb.val}${_p$2}`;
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$3 = "| **Capture Format** | `";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, report.format);
  const _p$4 = "` |\n";
  _string_builder.val = `${_string_builder.val}${_p$4}`;
  const _p$5 = _string_builder.val;
  sb.val = `${sb.val}${_p$5}`;
  const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$6 = "| **Matched / Total Packets** | `";
  _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, report.matched_packets);
  const _p$7 = " / ";
  _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, report.total_packets);
  const _p$8 = "` |\n";
  _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
  const _p$9 = _string_builder$2.val;
  sb.val = `${sb.val}${_p$9}`;
  const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$10 = "| **Total Captured Bytes** | `";
  _string_builder$3.val = `${_string_builder$3.val}${_p$10}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, report.total_bytes);
  const _p$11 = " B` |\n";
  _string_builder$3.val = `${_string_builder$3.val}${_p$11}`;
  const _p$12 = _string_builder$3.val;
  sb.val = `${sb.val}${_p$12}`;
  const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$13 = "| **Capture Duration** | `";
  _string_builder$4.val = `${_string_builder$4.val}${_p$13}`;
  _M0MPB13StringBuilder13write__objectGdE(_string_builder$4, report.duration_ms);
  const _p$14 = " ms` |\n";
  _string_builder$4.val = `${_string_builder$4.val}${_p$14}`;
  const _p$15 = _string_builder$4.val;
  sb.val = `${sb.val}${_p$15}`;
  const _string_builder$5 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$16 = "| **Tracked TCP Flows** | `";
  _string_builder$5.val = `${_string_builder$5.val}${_p$16}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$5, report.flows.len);
  const _p$17 = "` |\n";
  _string_builder$5.val = `${_string_builder$5.val}${_p$17}`;
  const _p$18 = _string_builder$5.val;
  sb.val = `${sb.val}${_p$18}`;
  const _string_builder$6 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$19 = "| **Automated Diagnostics** | `";
  _string_builder$6.val = `${_string_builder$6.val}${_p$19}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$6, report.diagnostics.len);
  const _p$20 = "` |\n";
  _string_builder$6.val = `${_string_builder$6.val}${_p$20}`;
  const _p$21 = _string_builder$6.val;
  sb.val = `${sb.val}${_p$21}`;
  const _string_builder$7 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$22 = "| **Capture Health Grade** | **";
  _string_builder$7.val = `${_string_builder$7.val}${_p$22}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder$7, report.health_grade);
  const _p$23 = "** (`";
  _string_builder$7.val = `${_string_builder$7.val}${_p$23}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$7, report.health_score);
  const _p$24 = "/100`) |\n";
  _string_builder$7.val = `${_string_builder$7.val}${_p$24}`;
  const _p$25 = _string_builder$7.val;
  sb.val = `${sb.val}${_p$25}`;
  if (report.filter_query.length > 0) {
    const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p$26 = "| **Display Filter** | `";
    _string_builder$8.val = `${_string_builder$8.val}${_p$26}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _M0FP217xiang_2dning_2dzi9moonshark16md__escape__cell(report.filter_query));
    const _p$27 = "` |\n";
    _string_builder$8.val = `${_string_builder$8.val}${_p$27}`;
    const _p$28 = _string_builder$8.val;
    sb.val = `${sb.val}${_p$28}`;
    const _string_builder$9 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p$29 = "| **Compiled Filter AST** | `";
    _string_builder$9.val = `${_string_builder$9.val}${_p$29}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder$9, _M0FP217xiang_2dning_2dzi9moonshark16md__escape__cell(report.filter_ast));
    const _p$30 = "` |\n";
    _string_builder$9.val = `${_string_builder$9.val}${_p$30}`;
    const _p$31 = _string_builder$9.val;
    sb.val = `${sb.val}${_p$31}`;
  }
  const _p$26 = "\n## Automated Diagnostics\n\n";
  sb.val = `${sb.val}${_p$26}`;
  if (report.diagnostics.len === 0) {
    const _p$27 = "No network or protocol anomalies detected.\n";
    sb.val = `${sb.val}${_p$27}`;
  } else {
    const _p$27 = "| Severity | Category | Finding | Affected Frames |\n| :--- | :--- | :--- | :--- |\n";
    sb.val = `${sb.val}${_p$27}`;
    const _bind = report.diagnostics;
    const _bind$2 = _bind.len;
    const _bind$3 = _bind.buf;
    let _tmp = 0;
    while (true) {
      const _ = _tmp;
      if (_ < _bind$2) {
        const d = _bind$3[_];
        const f_sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        let _tmp$2 = 0;
        while (true) {
          const j = _tmp$2;
          if (j < d.packet_indices.len) {
            if (j > 0) {
              const _p$28 = ", ";
              f_sb.val = `${f_sb.val}${_p$28}`;
            }
            const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$28 = "#";
            _string_builder$8.val = `${_string_builder$8.val}${_p$28}`;
            const _bind$4 = d.packet_indices;
            if (j < 0 || j >= _bind$4.len) {
              $panic();
            }
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, _bind$4.buf[j]);
            const _p$29 = _string_builder$8.val;
            f_sb.val = `${f_sb.val}${_p$29}`;
            _tmp$2 = j + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$28 = "| **";
        _string_builder$8.val = `${_string_builder$8.val}${_p$28}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _M0MP317xiang_2dning_2dzi9moonshark4flow8Severity5label(d.severity));
        const _p$29 = "** | ";
        _string_builder$8.val = `${_string_builder$8.val}${_p$29}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _M0FP217xiang_2dning_2dzi9moonshark16md__escape__cell(d.category));
        const _p$30 = " | **";
        _string_builder$8.val = `${_string_builder$8.val}${_p$30}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _M0FP217xiang_2dning_2dzi9moonshark16md__escape__cell(d.title));
        const _p$31 = "** — ";
        _string_builder$8.val = `${_string_builder$8.val}${_p$31}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _M0FP217xiang_2dning_2dzi9moonshark16md__escape__cell(d.detail));
        const _p$32 = " | `";
        _string_builder$8.val = `${_string_builder$8.val}${_p$32}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, f_sb.val);
        const _p$33 = "` |\n";
        _string_builder$8.val = `${_string_builder$8.val}${_p$33}`;
        const _p$34 = _string_builder$8.val;
        sb.val = `${sb.val}${_p$34}`;
        _tmp = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
  }
  if (report.flows.len > 0) {
    const _p$27 = "\n## Stateful TCP Flows\n\n";
    sb.val = `${sb.val}${_p$27}`;
    const _p$28 = "| Flow | Endpoints | State | Pkts | C->S / S->C | RTT | Anomalies |\n| :--- | :--- | :--- | :---: | :---: | :---: | :--- |\n";
    sb.val = `${sb.val}${_p$28}`;
    const _bind = report.flows;
    const _bind$2 = _bind.len;
    const _bind$3 = _bind.buf;
    let _tmp = 0;
    while (true) {
      const _ = _tmp;
      if (_ < _bind$2) {
        const f = _bind$3[_];
        const _bind$4 = f.handshake_rtt_ms;
        let rtt_str;
        if (_bind$4.$tag === 1) {
          const _Some = _bind$4;
          const _v = _Some._0;
          const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGdE(_string_builder$8, _v);
          const _p$29 = " ms";
          _string_builder$8.val = `${_string_builder$8.val}${_p$29}`;
          rtt_str = _string_builder$8.val;
        } else {
          rtt_str = "-";
        }
        const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$29 = "| #";
        _string_builder$8.val = `${_string_builder$8.val}${_p$29}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.id);
        const _p$30 = " | `";
        _string_builder$8.val = `${_string_builder$8.val}${_p$30}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, f.client_ip);
        const _p$31 = ":";
        _string_builder$8.val = `${_string_builder$8.val}${_p$31}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$8, f.client_port);
        const _p$32 = "` <-> `";
        _string_builder$8.val = `${_string_builder$8.val}${_p$32}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, f.server_ip);
        const _p$33 = ":";
        _string_builder$8.val = `${_string_builder$8.val}${_p$33}`;
        _M0MPB13StringBuilder13write__objectGjE(_string_builder$8, f.server_port);
        const _p$34 = "` | `";
        _string_builder$8.val = `${_string_builder$8.val}${_p$34}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, f.state);
        const _p$35 = "` | ";
        _string_builder$8.val = `${_string_builder$8.val}${_p$35}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.total_packets);
        const _p$36 = " | ";
        _string_builder$8.val = `${_string_builder$8.val}${_p$36}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.client_bytes);
        const _p$37 = "B / ";
        _string_builder$8.val = `${_string_builder$8.val}${_p$37}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.server_bytes);
        const _p$38 = "B | ";
        _string_builder$8.val = `${_string_builder$8.val}${_p$38}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, rtt_str);
        const _p$39 = " | Retrans=";
        _string_builder$8.val = `${_string_builder$8.val}${_p$39}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.retransmissions);
        const _p$40 = ", OOO=";
        _string_builder$8.val = `${_string_builder$8.val}${_p$40}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.out_of_order);
        const _p$41 = ", ZeroWin=";
        _string_builder$8.val = `${_string_builder$8.val}${_p$41}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.zero_windows);
        const _p$42 = ", RST=";
        _string_builder$8.val = `${_string_builder$8.val}${_p$42}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, f.rst_count);
        const _p$43 = " |\n";
        _string_builder$8.val = `${_string_builder$8.val}${_p$43}`;
        const _p$44 = _string_builder$8.val;
        sb.val = `${sb.val}${_p$44}`;
        _tmp = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
  }
  const _p$27 = "\n## Packet Summary\n\n";
  sb.val = `${sb.val}${_p$27}`;
  const _p$28 = "| No. | Time (ms) | Source | Destination | Protocol | Len | Info |\n| :---: | :---: | :--- | :--- | :---: | :---: | :--- |\n";
  sb.val = `${sb.val}${_p$28}`;
  const _bind = report.packets;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const p = _bind$3[_];
      const _string_builder$8 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$29 = "| ";
      _string_builder$8.val = `${_string_builder$8.val}${_p$29}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, p.index);
      const _p$30 = " | ";
      _string_builder$8.val = `${_string_builder$8.val}${_p$30}`;
      _M0MPB13StringBuilder13write__objectGdE(_string_builder$8, p.relative_ms);
      const _p$31 = " | `";
      _string_builder$8.val = `${_string_builder$8.val}${_p$31}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, p.src);
      const _p$32 = "` | `";
      _string_builder$8.val = `${_string_builder$8.val}${_p$32}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, p.dst);
      const _p$33 = "` | **";
      _string_builder$8.val = `${_string_builder$8.val}${_p$33}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, p.protocol);
      const _p$34 = "** | ";
      _string_builder$8.val = `${_string_builder$8.val}${_p$34}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder$8, p.captured_len);
      const _p$35 = " | ";
      _string_builder$8.val = `${_string_builder$8.val}${_p$35}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$8, _M0FP217xiang_2dning_2dzi9moonshark16md__escape__cell(p.info));
      const _p$36 = " |\n";
      _string_builder$8.val = `${_string_builder$8.val}${_p$36}`;
      const _p$37 = _string_builder$8.val;
      sb.val = `${sb.val}${_p$37}`;
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP217xiang_2dning_2dzi9moonshark11csv__escape(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 34);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      _L$2: {
        _L$3: {
          switch (_decoded_char) {
            case 34: {
              const _p = "\"\"";
              sb.val = `${sb.val}${_p}`;
              break;
            }
            case 13: {
              break _L$3;
            }
            case 10: {
              break _L$3;
            }
            default: {
              _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
            }
          }
          break _L$2;
        }
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 32);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 34);
  return sb.val;
}
function _M0FP217xiang_2dning_2dzi9moonshark19format__csv__report(report) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "No,TimeMs,Source,Destination,Protocol,Length,FlowId,Retransmission,OutOfOrder,ZeroWindow,Info\n";
  sb.val = `${sb.val}${_p}`;
  const _bind = report.packets;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const p = _bind$3[_];
      const _bind$4 = p.flow_id;
      let fid;
      if (_bind$4 === undefined) {
        fid = "";
      } else {
        const _Some = _bind$4;
        const _id = _Some;
        fid = _M0MPC13int3Int18to__string_2einner(_id, 10);
      }
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, p.index);
      const _p$2 = ",";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      _M0MPB13StringBuilder13write__objectGdE(_string_builder, p.relative_ms);
      const _p$3 = ",";
      _string_builder.val = `${_string_builder.val}${_p$3}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP217xiang_2dning_2dzi9moonshark11csv__escape(p.src));
      const _p$4 = ",";
      _string_builder.val = `${_string_builder.val}${_p$4}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP217xiang_2dning_2dzi9moonshark11csv__escape(p.dst));
      const _p$5 = ",";
      _string_builder.val = `${_string_builder.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP217xiang_2dning_2dzi9moonshark11csv__escape(p.protocol));
      const _p$6 = ",";
      _string_builder.val = `${_string_builder.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, p.captured_len);
      const _p$7 = ",";
      _string_builder.val = `${_string_builder.val}${_p$7}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, fid);
      const _p$8 = ",";
      _string_builder.val = `${_string_builder.val}${_p$8}`;
      _M0MPB13StringBuilder13write__objectGbE(_string_builder, p.is_retransmission);
      const _p$9 = ",";
      _string_builder.val = `${_string_builder.val}${_p$9}`;
      _M0MPB13StringBuilder13write__objectGbE(_string_builder, p.is_out_of_order);
      const _p$10 = ",";
      _string_builder.val = `${_string_builder.val}${_p$10}`;
      _M0MPB13StringBuilder13write__objectGbE(_string_builder, p.is_zero_window);
      const _p$11 = ",";
      _string_builder.val = `${_string_builder.val}${_p$11}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP217xiang_2dning_2dzi9moonshark11csv__escape(p.info));
      const _p$12 = "\n";
      _string_builder.val = `${_string_builder.val}${_p$12}`;
      const _p$13 = _string_builder.val;
      sb.val = `${sb.val}${_p$13}`;
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP217xiang_2dning_2dzi9moonshark17mermaid__sanitize(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let n = 0;
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (n >= 64) {
        const _p = "...";
        sb.val = `${sb.val}${_p}`;
        break;
      }
      _L$2: {
        _L$3: {
          switch (_decoded_char) {
            case 59: {
              break _L$3;
            }
            case 58: {
              break _L$3;
            }
            case 35: {
              break _L$3;
            }
            case 13: {
              break _L$3;
            }
            case 10: {
              break _L$3;
            }
            default: {
              _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
            }
          }
          break _L$2;
        }
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 32);
      }
      n = n + 1 | 0;
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP217xiang_2dning_2dzi9moonshark25format__mermaid__sequence(report) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "sequenceDiagram\n";
  sb.val = `${sb.val}${_p}`;
  const hosts = new _M0TPB5ArrayGsE([], 0);
  const _bind = [];
  const host_ids = _M0MPB3Map3MapGssE(new _M0TPB9ArrayViewGUssEE(_bind, 0, 0), undefined);
  const limit = report.packets.len > 50 ? 50 : report.packets.len;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < limit) {
      const _bind$2 = report.packets;
      if (i < 0 || i >= _bind$2.len) {
        $panic();
      }
      const p = _bind$2.buf[i];
      let _bind_buf = [p.src, p.dst];
      let _bind_len = 2;
      const _bind$3 = _bind_len;
      const _bind$4 = _bind_buf;
      let _tmp$2 = 0;
      while (true) {
        const _ = _tmp$2;
        if (_ < _bind$3) {
          const h = _bind$4[_];
          if (!_M0MPB3Map8containsGssE(host_ids, h)) {
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$2 = "H";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, hosts.len);
            const id = _string_builder.val;
            _M0MPB3Map3setGssE(host_ids, h, id);
            _M0MPC15array5Array4pushGRP317xiang_2dning_2dzi9moonshark4flow7TcpFlowE(hosts, h);
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$3 = "    participant ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, id);
            const _p$4 = " as ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, h);
            const _p$5 = "\n";
            _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
            const _p$6 = _string_builder$2.val;
            sb.val = `${sb.val}${_p$6}`;
          }
          _tmp$2 = _ + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < limit) {
      const _bind$2 = report.packets;
      if (i < 0 || i >= _bind$2.len) {
        $panic();
      }
      const p = _bind$2.buf[i];
      const s_id = _M0MPC16option6Option10unwrap__orGsE(_M0MPB3Map3getGssE(host_ids, p.src), "H0");
      const d_id = _M0MPC16option6Option10unwrap__orGsE(_M0MPB3Map3getGssE(host_ids, p.dst), "H0");
      const arrow = p.is_retransmission || (p.is_out_of_order || p.is_zero_window) ? "--x" : "->>";
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$2 = "    ";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, s_id);
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, arrow);
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, d_id);
      const _p$3 = ": #";
      _string_builder.val = `${_string_builder.val}${_p$3}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, p.index);
      const _p$4 = " [";
      _string_builder.val = `${_string_builder.val}${_p$4}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, p.protocol);
      const _p$5 = "] ";
      _string_builder.val = `${_string_builder.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP217xiang_2dning_2dzi9moonshark17mermaid__sanitize(p.info));
      const _p$6 = "\n";
      _string_builder.val = `${_string_builder.val}${_p$6}`;
      const _p$7 = _string_builder.val;
      sb.val = `${sb.val}${_p$7}`;
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(s) {
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 34);
  const _bind = s.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = s.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = s.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      switch (_decoded_char) {
        case 34: {
          const _p = "\\\"";
          sb.val = `${sb.val}${_p}`;
          break;
        }
        case 92: {
          const _p$2 = "\\\\";
          sb.val = `${sb.val}${_p$2}`;
          break;
        }
        case 10: {
          const _p$3 = "\\n";
          sb.val = `${sb.val}${_p$3}`;
          break;
        }
        case 13: {
          const _p$4 = "\\r";
          sb.val = `${sb.val}${_p$4}`;
          break;
        }
        case 9: {
          const _p$5 = "\\t";
          sb.val = `${sb.val}${_p$5}`;
          break;
        }
        default: {
          _M0IPB13StringBuilderPB6Logger11write__char(sb, _decoded_char);
        }
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 34);
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api19list__samples__json() {
  const samples = _M0FP217xiang_2dning_2dzi9moonshark22list__builtin__samples();
  const sb = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 91);
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < samples.len) {
      if (i > 0) {
        _M0IPB13StringBuilderPB6Logger11write__char(sb, 44);
      }
      if (i < 0 || i >= samples.len) {
        $panic();
      }
      const s = samples.buf[i];
      const _p = "{\"id\":";
      sb.val = `${sb.val}${_p}`;
      const _p$2 = _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(s.id);
      sb.val = `${sb.val}${_p$2}`;
      const _p$3 = ",\"title\":";
      sb.val = `${sb.val}${_p$3}`;
      const _p$4 = _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(s.title);
      sb.val = `${sb.val}${_p$4}`;
      const _p$5 = ",\"description\":";
      sb.val = `${sb.val}${_p$5}`;
      const _p$6 = _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(s.description);
      sb.val = `${sb.val}${_p$6}`;
      const _p$7 = ",\"format\":";
      sb.val = `${sb.val}${_p$7}`;
      const _p$8 = _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(s.format);
      sb.val = `${sb.val}${_p$8}`;
      _M0IPB13StringBuilderPB6Logger11write__char(sb, 125);
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0IPB13StringBuilderPB6Logger11write__char(sb, 93);
  return sb.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api21analyze__sample__json(sample_id, filter_query) {
  let _try_err;
  _L: {
    const _bind = _M0FP217xiang_2dning_2dzi9moonshark23analyze__sample_2einner(sample_id, filter_query);
    let report;
    if (_bind.$tag === 1) {
      const _ok = _bind;
      report = _ok._0;
    } else {
      const _err = _bind;
      _try_err = _err._0;
      break _L;
    }
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "{\"ok\":true,\"report\":";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP217xiang_2dning_2dzi9moonshark16report__to__json(report));
    const _p$2 = "}";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    return _string_builder.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"ok\":false,\"error\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP15Error10to__string(_try_err)));
  const _p$2 = "}";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api18analyze__hex__json(hex_capture, filter_query) {
  let _try_err;
  _L: {
    const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex(hex_capture);
    let raw;
    if (_bind.$tag === 1) {
      const _ok = _bind;
      raw = _ok._0;
    } else {
      const _err = _bind;
      _try_err = _err._0;
      break _L;
    }
    const _bind$2 = _M0FP217xiang_2dning_2dzi9moonshark24analyze__capture_2einner(raw, filter_query);
    let report;
    if (_bind$2.$tag === 1) {
      const _ok = _bind$2;
      report = _ok._0;
    } else {
      const _err = _bind$2;
      _try_err = _err._0;
      break _L;
    }
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "{\"ok\":true,\"report\":";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP217xiang_2dning_2dzi9moonshark16report__to__json(report));
    const _p$2 = "}";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    return _string_builder.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"ok\":false,\"error\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP15Error10to__string(_try_err)));
  const _p$2 = "}";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api16get__sample__hex(sample_id) {
  const _bind = _M0FP317xiang_2dning_2dzi9moonshark7samples24generate__sample__by__id(sample_id);
  if (_bind === undefined) {
    return "";
  } else {
    const _Some = _bind;
    const _data = _Some;
    return _M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(_data);
  }
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api29export__filtered__pcapng__hex(sample_id, hex_capture, filter_query) {
  let _try_err;
  _L: {
    let raw;
    if (hex_capture.length > 0) {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex(hex_capture);
      if (_bind.$tag === 1) {
        const _ok = _bind;
        raw = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L;
      }
    } else {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark7samples24generate__sample__by__id(sample_id);
      if (_bind === undefined) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "unknown sample id: ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, sample_id);
        _try_err = new _M0DTPC15error5Error70xiang_2dning_2dzi_2fmoonshark_2fbytes_2eParseError_2eUnsupportedFormat(_string_builder.val);
        break _L;
      } else {
        const _Some = _bind;
        raw = _Some;
      }
    }
    const _bind = _M0FP217xiang_2dning_2dzi9moonshark24export__filtered__pcapng(raw, filter_query);
    let _bind$2;
    if (_bind.$tag === 1) {
      const _ok = _bind;
      _bind$2 = _ok._0;
    } else {
      const _err = _bind;
      _try_err = _err._0;
      break _L;
    }
    const _out_bytes = _bind$2._0;
    const _matched = _bind$2._1;
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "{\"ok\":true,\"matched\":";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, _matched);
    const _p$2 = ",\"hex\":";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP317xiang_2dning_2dzi9moonshark5bytes7to__hex(_out_bytes)));
    const _p$3 = "}";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    return _string_builder.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"ok\":false,\"error\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP15Error10to__string(_try_err)));
  const _p$2 = "}";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api24export__markdown__report(sample_id, hex_capture, filter_query) {
  let _try_err;
  _L: {
    let report;
    if (hex_capture.length > 0) {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex(hex_capture);
      let raw;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        raw = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L;
      }
      const _bind$2 = _M0FP217xiang_2dning_2dzi9moonshark24analyze__capture_2einner(raw, filter_query);
      if (_bind$2.$tag === 1) {
        const _ok = _bind$2;
        report = _ok._0;
      } else {
        const _err = _bind$2;
        _try_err = _err._0;
        break _L;
      }
    } else {
      const _bind = _M0FP217xiang_2dning_2dzi9moonshark23analyze__sample_2einner(sample_id, filter_query);
      if (_bind.$tag === 1) {
        const _ok = _bind;
        report = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L;
      }
    }
    const md = _M0FP217xiang_2dning_2dzi9moonshark24format__markdown__report(report);
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "{\"ok\":true,\"markdown\":";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(md));
    const _p$2 = "}";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    return _string_builder.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"ok\":false,\"error\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP15Error10to__string(_try_err)));
  const _p$2 = "}";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api19export__csv__report(sample_id, hex_capture, filter_query) {
  let _try_err;
  _L: {
    let report;
    if (hex_capture.length > 0) {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex(hex_capture);
      let _tmp;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        _tmp = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L;
      }
      const _bind$2 = _M0FP217xiang_2dning_2dzi9moonshark24analyze__capture_2einner(_tmp, filter_query);
      if (_bind$2.$tag === 1) {
        const _ok = _bind$2;
        report = _ok._0;
      } else {
        const _err = _bind$2;
        _try_err = _err._0;
        break _L;
      }
    } else {
      const _bind = _M0FP217xiang_2dning_2dzi9moonshark23analyze__sample_2einner(sample_id, filter_query);
      if (_bind.$tag === 1) {
        const _ok = _bind;
        report = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L;
      }
    }
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "{\"ok\":true,\"csv\":";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP217xiang_2dning_2dzi9moonshark19format__csv__report(report)));
    const _p$2 = "}";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    return _string_builder.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"ok\":false,\"error\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP15Error10to__string(_try_err)));
  const _p$2 = "}";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api25export__mermaid__sequence(sample_id, hex_capture, filter_query) {
  let _try_err;
  _L: {
    let report;
    if (hex_capture.length > 0) {
      const _bind = _M0FP317xiang_2dning_2dzi9moonshark5bytes9from__hex(hex_capture);
      let _tmp;
      if (_bind.$tag === 1) {
        const _ok = _bind;
        _tmp = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L;
      }
      const _bind$2 = _M0FP217xiang_2dning_2dzi9moonshark24analyze__capture_2einner(_tmp, filter_query);
      if (_bind$2.$tag === 1) {
        const _ok = _bind$2;
        report = _ok._0;
      } else {
        const _err = _bind$2;
        _try_err = _err._0;
        break _L;
      }
    } else {
      const _bind = _M0FP217xiang_2dning_2dzi9moonshark23analyze__sample_2einner(sample_id, filter_query);
      if (_bind.$tag === 1) {
        const _ok = _bind;
        report = _ok._0;
      } else {
        const _err = _bind;
        _try_err = _err._0;
        break _L;
      }
    }
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "{\"ok\":true,\"mermaid\":";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP217xiang_2dning_2dzi9moonshark25format__mermaid__sequence(report)));
    const _p$2 = "}";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    return _string_builder.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"ok\":false,\"error\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP15Error10to__string(_try_err)));
  const _p$2 = "}";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  return _string_builder.val;
}
function _M0FP317xiang_2dning_2dzi9moonshark8web__api27run__synthetic__bench__json(packet_count) {
  let _try_err;
  _L: {
    const raw = _M0FP317xiang_2dning_2dzi9moonshark7samples28generate__synthetic__capture(packet_count);
    const _bind = _M0FP217xiang_2dning_2dzi9moonshark24analyze__capture_2einner(raw, "");
    let report;
    if (_bind.$tag === 1) {
      const _ok = _bind;
      report = _ok._0;
    } else {
      const _err = _bind;
      _try_err = _err._0;
      break _L;
    }
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "{\"ok\":true,\"file_bytes\":";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, raw.length);
    const _p$2 = ",\"packets\":";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, report.total_packets);
    const _p$3 = ",\"flows\":";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, report.flows.len);
    const _p$4 = ",\"diagnostics\":";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, report.diagnostics.len);
    const _p$5 = ",\"health_grade\":";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(report.health_grade));
    const _p$6 = "}";
    _string_builder.val = `${_string_builder.val}${_p$6}`;
    return _string_builder.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"ok\":false,\"error\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP317xiang_2dning_2dzi9moonshark8web__api17escape__json__str(_M0FP15Error10to__string(_try_err)));
  const _p$2 = "}";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  return _string_builder.val;
}
export { _M0FP317xiang_2dning_2dzi9moonshark8web__api19list__samples__json as list_samples_json, _M0FP317xiang_2dning_2dzi9moonshark8web__api21analyze__sample__json as analyze_sample_json, _M0FP317xiang_2dning_2dzi9moonshark8web__api18analyze__hex__json as analyze_hex_json, _M0FP317xiang_2dning_2dzi9moonshark8web__api16get__sample__hex as get_sample_hex, _M0FP317xiang_2dning_2dzi9moonshark8web__api29export__filtered__pcapng__hex as export_filtered_pcapng_hex, _M0FP317xiang_2dning_2dzi9moonshark8web__api24export__markdown__report as export_markdown_report, _M0FP317xiang_2dning_2dzi9moonshark8web__api19export__csv__report as export_csv_report, _M0FP317xiang_2dning_2dzi9moonshark8web__api25export__mermaid__sequence as export_mermaid_sequence, _M0FP317xiang_2dning_2dzi9moonshark8web__api27run__synthetic__bench__json as run_synthetic_bench_json }
