namespace visual_box;

import std;
import .internal.visual_box_core;

struct BoxStats {
    ok:         bool = false,
    rc:         i64  = 0,
    iqr:        i64  = 0,
    low_fence:  i64  = 0,
    high_fence: i64  = 0,
}

inline fn box_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsorted_quartile_order"; }
    return "unknown_error";
}

inline fn quartiles(q1: i64, med: i64, q3: i64) -> BoxStats {
    if q1 > med || med > q3 {
        return BoxStats { ok: false, rc: 1, .. };
    }
    let iqr = q3 - q1;
    let margin = visual_box_core::whisker_margin(iqr);
    return BoxStats { ok: true, rc: 0, iqr: iqr, low_fence: q1 - margin, high_fence: q3 + margin };
}
