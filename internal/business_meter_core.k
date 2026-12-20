namespace business_meter_core;

import std;

fn has_eid(ids: const i64[:], n: i64, eid: i64) -> bool {
    for i in 0..n {
        if ids[i] == eid { return true; }
    }
    return false;
}
