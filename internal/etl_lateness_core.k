namespace etl_lateness_core;

import std;

fn cutoff_ts(wm: i64, allowed: i64) -> i64 {
    return wm - allowed;
}
