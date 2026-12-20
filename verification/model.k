import std;
import ipc_bridge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for up in 0..2 {
        for mag in 0..2 {
            for ver in 1..3 {
                for decl in 1..4 {
                    let b0: u8    = if mag == 1 { 75 } else { 70 };
                    let b1: u8    = if ver == 1 { 1 } else { 2 };
                    let b3: u8    = if decl == 1 { 1 } else if decl == 2 { 2 } else { 3 };
                    let f:  u8[6] = [b0, b1, 0, b3, 9, 8];
                    let exp = up == 1 && mag == 1 && ver == 1 && decl == 2;
                    let r = ipc_bridge::forward_frame(up == 1, f[..]);
                    let post = if exp { r.rc == 0 && r.payload_len == 2 } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
