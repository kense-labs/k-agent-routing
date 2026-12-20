import std;
import agent_routing from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let costs = [10, 20];
    let quals = [70, 90];
    let ctxs = [4096, 32768];
    let buds = [5, 10, 20];
    let mqs = [60, 80, 95];
    for bi in 0..3 {
        let bud = buds[bi];
        for qi in 0..3 {
            let mq = mqs[qi];
            let res = agent_routing::select_model(costs[..], quals[..], ctxs[..], mq, 4096, bud);
            let m0 = 10 <= bud && 70 >= mq;
            let m1 = 20 <= bud && 90 >= mq;
            let expected = m0 || m1;
            let post = if expected {
                res.rc == 0 && res.cost <= bud && res.quality >= mq && res.model_idx == (if m0 { 0 } else { 1 })
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
