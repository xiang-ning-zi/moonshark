///|
/// RFC 791 IPv4 Fragment Reassembly Engine:
/// Groups fragments by (src_ip, dst_ip, identification, protocol), handles out-of-order
/// delivery, detects missing holes, and flags overlapping fragments (Teardrop / IDS evasion).

///|
#derive(Eq, Debug)
pub(all) struct IpFragmentInput {
  packet_index : Int32
  src_ip : String
  dst_ip : String
  src_ip_raw : UInt32
  dst_ip_raw : UInt32
  identification : UInt32
  protocol : Int32
  fragment_offset : Int32
  more_fragments : Bool
  payload : Bytes
}

///|
#derive(Eq, Debug)
pub(all) struct ReassembledDatagram {
  src_ip : String
  dst_ip : String
  identification : UInt32
  protocol : Int32
  fragment_indices : Array[Int32]
  total_bytes : Int32
  complete : Bool
  has_overlap : Bool
  payload : Bytes
}

///|
pub fn ReassembledDatagram::summary(self : ReassembledDatagram) -> String {
  let state = if self.has_overlap {
    "OVERLAP"
  } else if self.complete {
    "COMPLETE"
  } else {
    "INCOMPLETE"
  }
  "IPv4 Reassembly \{self.src_ip} -> \{self.dst_ip} id=0x\{self.identification} proto=\{ip_protocol_name(self.protocol)} (\{self.fragment_indices.length()} frags, \{self.total_bytes}B, \{state})"
}

///|
/// Reassemble IPv4 fragments into complete or partial datagrams.
/// Safely caps reassembly buffers at 65535 bytes (RFC 791 maximum IPv4 datagram size).
pub fn reassemble_ipv4_fragments(
  frags : Array[IpFragmentInput],
) -> Array[ReassembledDatagram] {
  let group_map : Map[String, Int32] = Map([])
  let groups : Array[Array[IpFragmentInput]] = []
  for f in frags {
    let key = "\{f.src_ip_raw}:\{f.dst_ip_raw}:\{f.identification}:\{f.protocol}"
    match group_map.get(key) {
      Some(idx) => groups[idx].push(f)
      None => {
        let idx = groups.length()
        group_map[key] = idx
        groups.push([f])
      }
    }
  }

  let out : Array[ReassembledDatagram] = []
  for grp in groups {
    if grp.length() == 0 {
      continue
    }
    let first = grp[0]
    let indices : Array[Int32] = []
    let mut final_len : Int32? = None
    let mut max_end = 0
    for f in grp {
      indices.push(f.packet_index)
      let f_off = if f.fragment_offset < 0 { 0 } else { f.fragment_offset }
      let f_end = f_off + f.payload.length()
      let clamped_end = if f_end > 65535 { 65535 } else { f_end }
      if clamped_end > max_end {
        max_end = clamped_end
      }
      if !f.more_fragments {
        final_len = Some(clamped_end)
      }
    }

    let buf_len = match final_len {
      Some(fl) => if fl > max_end { fl } else { max_end }
      None => max_end
    }
    let buf : FixedArray[Byte] = FixedArray::make(buf_len, b'\x00')
    let seen : FixedArray[Bool] = FixedArray::make(buf_len, false)
    let mut has_overlap = false

    for f in grp {
      let base = if f.fragment_offset < 0 { 0 } else { f.fragment_offset }
      for i = 0; i < f.payload.length(); i = i + 1 {
        let pos = base + i
        if pos >= buf_len {
          break
        }
        if seen[pos] {
          has_overlap = true
        }
        buf[pos] = f.payload[i]
        seen[pos] = true
      }
    }

    let complete = match final_len {
      None => false
      Some(fl) =>
        if fl <= 0 {
          false
        } else {
          let mut all_covered = true
          for i = 0; i < fl; i = i + 1 {
            if !seen[i] {
              all_covered = false
              break
            }
          }
          all_covered
        }
    }

    let out_len = match final_len {
      Some(fl) => fl
      None => buf_len
    }
    let w = @bin.ByteWriter::new(capacity=out_len)
    for i = 0; i < out_len; i = i + 1 {
      w.write_byte(buf[i])
    }

    out.push({
      src_ip: first.src_ip,
      dst_ip: first.dst_ip,
      identification: first.identification,
      protocol: first.protocol,
      fragment_indices: indices,
      total_bytes: out_len,
      complete,
      has_overlap,
      payload: w.to_bytes(),
    })
  }
  out
}
