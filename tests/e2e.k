import std;
import etl_lateness from "..";

fn main() {
    let r1 = etl_lateness::apply_late(10, 10, 3);
    assert(r1.ok && r1.class_code == 1 && r1.applied);
    let r2 = etl_lateness::apply_late(7, 10, 3);
    assert(r2.ok && r2.class_code == 2 && r2.applied);
    let r3 = etl_lateness::apply_late(6, 10, 3);
    assert(r3.ok && r3.class_code == 3 && !r3.applied);

    let bad = etl_lateness::apply_late(5, 10, -1);
    assert(!bad.ok && bad.rc == 1);
    assert(etl_lateness::lateness_diagnostic(bad.rc) == "negative allowed_lateness or watermark");
    print("E2E OK");
}
