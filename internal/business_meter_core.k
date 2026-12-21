namespace business_meter_core;

import std;

inline fn has_eid(ids: const i64[:], n: i64, eid: i64) -> bool {
    let lim = if n < ids.len { n } else { ids.len };
    for i in 0..lim {
        if ids[i] == eid { return true; }
    }
    return false;
}
