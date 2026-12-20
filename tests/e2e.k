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
    assert(ipc_bridge::bridge_diagnostic(99) == "bridge frame length mismatch");
    let e1 = ipc_bridge::forward_frame(false, f[..]);
    assert(!e1.ok && e1.rc == 1);
    let bad_len: u8[5] = [75, 1, 0, 2, 10];
    let e3 = ipc_bridge::forward_frame(true, bad_len[..]);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
