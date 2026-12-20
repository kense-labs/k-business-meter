import std;
import business_meter from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let e0s: const i64[4] = [0, 1, 2, 3];
    let d0s: const i64[4] = [-1, 0, 5, 10];
    for ei in 0..4 {
        for di in 0..4 {
            var m = business_meter::UsageMeter { seen_count: 1, total_usage: 20, .. };
            m.seen_ids[0] = 1;
            let eids: const i64[1] = [e0s[ei]];
            let ds:   const i64[1] = [d0s[di]];
            let exp = e0s[ei] > 0 && d0s[di] >= 0;
            let r = business_meter::collect_usage(m, eids[..], ds[..], 1);
            let wtot = if e0s[ei] == 1 { 20 } else { 20 + d0s[di] };
            let post = if exp { r.rc == 0 && m.total_usage == wtot } else { r.rc == 1 && m.total_usage == 20 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
