import std;
import ipc_bridge from "..";

fn main() {
    let f: u8[6] = [75, 1, 0, 2, 10, 20];
    let r = ipc_bridge::forward_frame(true, f[..]);
    assert(r.ok && r.payload_len == 2);

    let bad_v: u8[6] = [75, 2, 0, 2, 10, 20];
    let bv = ipc_bridge::forward_frame(true, bad_v[..]);
    assert(!bv.ok && bv.rc == 2);
    assert(ipc_bridge::bridge_diagnostic(bv.rc) == "invalid bridge frame header or version");
    print("E2E OK");
}
