///|
/// Parsed RFC 4253 SSH Protocol Identification Banner (e.g. `SSH-2.0-OpenSSH_9.6p1`).
#derive(Eq, Debug)
pub(all) struct SshBanner {
  raw_banner : String
  protocol_version : String
  software : String
  is_legacy_v1 : Bool
  offset : Int32
  length : Int32
}

///|
pub fn SshBanner::summary(self : SshBanner) -> String {
  let warn = if self.is_legacy_v1 { " [LEGACY SSHv1]" } else { "" }
  "SSH-\{self.protocol_version} (\{self.software})\{warn}"
}

///|
/// Check whether TCP payload starts with an RFC 4253 `SSH-` identification banner.
pub fn looks_like_ssh(data : Bytes, offset : Int32, len : Int32) -> Bool {
  if len < 8 || offset < 0 || offset + len > data.length() {
    return false
  }
  data[offset] == b'S' &&
  data[offset + 1] == b'S' &&
  data[offset + 2] == b'H' &&
  data[offset + 3] == b'-'
}

///|
/// Parse an RFC 4253 SSH identification string (`SSH-protoversion-softwareversion[ SP comments] CR LF`).
pub fn parse_ssh_banner(
  data : Bytes,
  offset : Int32,
  len : Int32,
) -> SshBanner raise @bin.ParseError {
  if !looks_like_ssh(data, offset, len) {
    raise @bin.ParseError::InvalidHeader(
      offset~,
      reason="payload does not start with RFC 4253 SSH- banner",
    )
  }
  let end = offset + len
  let mut line_end = offset
  while line_end < end && data[line_end] != b'\r' && data[line_end] != b'\n' {
    line_end += 1
  }
  let raw_banner = @bin.bytes_to_ascii_lossy(data, offset, line_end - offset)
  // Split after "SSH-" at next '-'
  let mut dash2 = offset + 4
  while dash2 < line_end && data[dash2] != b'-' {
    dash2 += 1
  }
  let protocol_version = @bin.bytes_to_ascii_lossy(
    data,
    offset + 4,
    dash2 - (offset + 4),
  )
  let software = if dash2 + 1 < line_end {
    @bin.bytes_to_ascii_lossy(data, dash2 + 1, line_end - (dash2 + 1))
  } else {
    ""
  }
  let is_legacy_v1 = protocol_version.has_prefix("1.")
  { raw_banner, protocol_version, software, is_legacy_v1, offset, length: len, }
}

///|
/// Construct a valid RFC 4253 SSH protocol identification banner.
pub fn build_ssh_banner(protocol_version : String, software : String) -> Bytes {
  let w = @bin.ByteWriter::new(capacity=32)
  w.write_ascii("SSH-\{protocol_version}-\{software}\r\n")
  w.to_bytes()
}
