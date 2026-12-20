import std;
import business_meter from "..";

fn main() {
    var m = business_meter::UsageMeter { .. };
    let eids: const i64[2] = [1, 2];
    let ds:   const i64[2] = [15, 25];
    let r1 = business_meter::collect_usage(m, eids[..], ds[..], 2);
    assert(r1.ok && r1.applied == 2 && m.total_usage == 40);
    // Replay the exact same batch twice -> zero change!
    let r2 = business_meter::collect_usage(m, eids[..], ds[..], 2);
    assert(r2.ok && r2.applied == 0 && r2.duplicates == 2 && m.total_usage == 40);

    let bad_d: const i64[1] = [-5];
    let bad = business_meter::collect_usage(m, eids[..], bad_d[..], 1);
    assert(!bad.ok && bad.rc == 1);
    assert(business_meter::meter_diagnostic(bad.rc) == "invalid_event_batch");
    print("E2E OK");
}
