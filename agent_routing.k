namespace agent_routing;

import std;
import .internal.agent_routing_core;

struct RouteChoice {
    ok:        bool = false,
    rc:        i64  = 0,
    model_idx: i64  = -1,
    cost:      i64  = 0,
    quality:   i64  = 0,
}

inline fn routing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid model catalog arrays"; }
    return "no model satisfies quality, context, and budget constraints";
}

inline fn select_model(costs: const i64[:], quals: const i64[:], ctxs: const i64[:], min_qual: i64, need_ctx: i64, max_cost: i64) -> RouteChoice {
    let n = costs.len;
    if n < 1 || quals.len != n || ctxs.len != n || max_cost < 0 {
        return RouteChoice { ok: false, rc: 1, .. };
    }
    var found = false;
    var best_i: i64 = -1;
    var best_c: i64 = 0;
    var best_q: i64 = 0;
    for i in 0..n {
        if costs[i] <= max_cost && quals[i] >= min_qual && ctxs[i] >= need_ctx {
            if agent_routing_core::better_candidate(found, costs[i], quals[i], best_c, best_q) {
                found = true;
                best_i = i;
                best_c = costs[i];
                best_q = quals[i];
            }
        }
    }
    if !found {
        return RouteChoice { ok: false, rc: 2, .. };
    }
    return RouteChoice { ok: true, rc: 0, model_idx: best_i, cost: best_c, quality: best_q };
}
