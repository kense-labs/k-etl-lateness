namespace etl_lateness;

import std;
import .internal.etl_lateness_core;

// class_code: 1=on_time, 2=late_applied, 3=dropped
struct LateDecision {
    ok:         bool = false,
    rc:         i64  = 0,
    class_code: i64  = 0,
    applied:    bool = false,
}

inline fn lateness_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "negative allowed_lateness or watermark";
}

inline fn apply_late(ts: i64, wm: i64, allowed: i64) -> LateDecision {
    if wm < 0 || allowed < 0 || ts < 0 {
        return LateDecision { ok: false, rc: 1, class_code: 0, applied: false };
    }
    if ts >= wm {
        return LateDecision { ok: true, rc: 0, class_code: 1, applied: true };
    }
    let _cut = etl_lateness_core::cutoff_ts(wm, allowed);
    if ts >= (wm - allowed) {
        return LateDecision { ok: true, rc: 0, class_code: 2, applied: true };
    }
    return LateDecision { ok: true, rc: 0, class_code: 3, applied: false };
}
