import std;
import etl_lateness from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for al in -1..3 {
        for ts in 0..7 {
            let wm: i64 = 4;
            let exp = al >= 0;
            var wc: i64 = 0;
            var wapp = false;
            if exp {
                if ts >= wm { wc = 1; wapp = true; }
                else if ts >= (wm - al) { wc = 2; wapp = true; }
                else { wc = 3; wapp = false; }
            }
            let r = etl_lateness::apply_late(ts, wm, al);
            let post = if exp { r.rc == 0 && r.class_code == wc && r.applied == wapp } else { r.rc > 0 && !r.applied };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
