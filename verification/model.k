import std;
import visual_box from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for q1_i in 0..3 {
        for m_i in 0..3 {
            for q3_i in 0..3 {
                let q1 = (q1_i - 1) * 10;
                let med = (m_i - 1) * 10;
                let q3 = (q3_i - 1) * 10;
                let exp = q1 <= med && med <= q3;
                let r = visual_box::quartiles(q1, med, q3);
                let iqr = q3 - q1;
                let mg = (iqr * 3) / 2;
                let post = if exp {
                    r.rc == 0 && r.iqr == iqr && r.low_fence == q1 - mg && r.high_fence == q3 + mg && r.low_fence <= q1 && r.high_fence >= q3
                } else {
                    r.rc == 1 && r.iqr == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
