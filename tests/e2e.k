import std;
import agent_routing from "..";

fn main() {
    let costs = [5, 15, 30];
    let quals = [60, 85, 95];
    let ctxs = [8000, 32000, 128000];
    let r = agent_routing::select_model(costs[..], quals[..], ctxs[..], 80, 16000, 20);
    assert(r.ok && r.model_idx == 1 && r.cost == 15 && r.quality == 85);

    let none = agent_routing::select_model(costs[..], quals[..], ctxs[..], 90, 16000, 20);
    assert(!none.ok && none.rc == 2);
    assert(agent_routing::routing_diagnostic(none.rc) == "no model satisfies quality, context, and budget constraints");

    let c_short = [5];
    let b1 = agent_routing::select_model(c_short[..], quals[..], ctxs[..], 80, 16000, 20);
    assert(!b1.ok && b1.rc == 1);
    assert(agent_routing::routing_diagnostic(0) == "ok");
    assert(agent_routing::routing_diagnostic(1) == "invalid model catalog arrays");
    let c3 = [20, 10, 10];
    let q3 = [85, 85, 95];
    let x3 = [32000, 32000, 32000];
    let r3 = agent_routing::select_model(c3[..], q3[..], x3[..], 80, 16000, 25);
    assert(r3.ok && r3.model_idx == 2 && r3.cost == 10 && r3.quality == 95);
    print("E2E OK");
}
