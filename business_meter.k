namespace business_meter;

import std;
import .internal.business_meter_core;

struct UsageMeter {
    seen_count:  i64     = 0,
    seen_ids:    i64[16] = [0; 16],
    total_usage: i64     = 0,
}

struct CollectReport {
    ok:          bool = false,
    rc:          i64  = 0,
    applied:     i64  = 0,
    duplicates:  i64  = 0,
    total_usage: i64  = 0,
}

inline fn meter_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_event_batch"; }
    return "meter_dedup_capacity_full";
}

inline fn collect_usage(m: UsageMeter&, eids: const i64[:], deltas: const i64[:], n: i64) -> CollectReport {
    if n <= 0 || n > 16 || n > eids.len || n > deltas.len {
        return CollectReport { ok: false, rc: 1, total_usage: m.total_usage, .. };
    }
    for i in 0..n {
        if eids[i] <= 0 || deltas[i] < 0 {
            return CollectReport { ok: false, rc: 1, total_usage: m.total_usage, .. };
        }
    }
    var app:  i64 = 0;
    var dups: i64 = 0;
    for i in 0..n {
        let eid = eids[i];
        if !business_meter_core::has_eid(m.seen_ids[..], m.seen_count, eid) {
            if m.seen_count >= 16 { return CollectReport { ok: false, rc: 2, total_usage: m.total_usage, .. }; }
            m.seen_ids[m.seen_count & 15] = eid;
            m.seen_count += 1;
            m.total_usage += deltas[i];
            app += 1;
        } else {
            dups += 1;
        }
    }
    return CollectReport { ok: true, rc: 0, applied: app, duplicates: dups, total_usage: m.total_usage };
}
