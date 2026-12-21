namespace ipc_bridge;

import std;
import .internal.ipc_bridge_core;

struct ForwardResult {
    ok:          bool = false,
    rc:          i64  = 0,
    payload_len: i64  = 0,
}

inline fn bridge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "destination runtime disconnected"; }
    if rc == 2 { return "invalid bridge frame header or version"; }
    return "bridge frame length mismatch";
}

// frame: [magic=75('K'), ver=1, len_hi, len_lo, payload...]
inline fn forward_frame(dst_alive: bool, frame: const u8[:]) -> ForwardResult {
    if !dst_alive {
        return ForwardResult { ok: false, rc: 1, payload_len: 0 };
    }
    if frame.len < 4 || frame[0] != 75 || frame[1] != 1 {
        return ForwardResult { ok: false, rc: 2, payload_len: 0 };
    }
    let plen = ipc_bridge_core::u16_be(frame, 2);
    if 4 + plen != frame.len {
        return ForwardResult { ok: false, rc: 3, payload_len: 0 };
    }
    return ForwardResult { ok: true, rc: 0, payload_len: plen };
}
