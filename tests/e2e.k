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
    print("E2E OK");
}
