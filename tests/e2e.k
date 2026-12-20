import std;
import visual_box from "..";

fn main() {
    let r = visual_box::quartiles(10, 15, 20);
    assert(r.ok && r.iqr == 10 && r.low_fence == -5 && r.high_fence == 35);

    let bad = visual_box::quartiles(20, 15, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(visual_box::box_diagnostic(bad.rc) == "unsorted_quartile_order");

    let flat = visual_box::quartiles(5, 5, 5);
    assert(flat.ok && flat.iqr == 0 && flat.low_fence == 5 && flat.high_fence == 5);
    assert(visual_box::box_diagnostic(0) == "ok");
    assert(visual_box::box_diagnostic(1) == "unsorted_quartile_order");
    assert(visual_box::box_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
