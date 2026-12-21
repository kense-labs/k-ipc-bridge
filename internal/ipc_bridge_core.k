namespace ipc_bridge_core;

import std;

inline fn u16_be(b: const u8[:], pos: i64) -> i64 {
    let hi: i64 = b[pos];
    let lo: i64 = b[pos + 1];
    return hi * 256 + lo;
}
