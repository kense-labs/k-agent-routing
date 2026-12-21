namespace agent_routing_core;

import std;

inline fn better_candidate(found: bool, cost: i64, qual: i64, best_cost: i64, best_qual: i64) -> bool {
    if !found { return true; }
    if cost < best_cost { return true; }
    return cost == best_cost && qual > best_qual;
}
