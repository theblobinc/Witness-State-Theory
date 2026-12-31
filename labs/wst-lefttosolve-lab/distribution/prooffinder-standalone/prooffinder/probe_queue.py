"""Ranked work queue over the classified frontier leaves.

Ranking principle: work that a finite exact probe can settle comes
first (cheapest first), then Lean-draftable leaves, then unclassified
leaves (their classification gap is itself the next question), then
shell-internal leaves, then core-bound leaves last -- not because they
matter least, but because no finite probe or draft decides them, and
the engine's honesty rules forbid pretending otherwise.

Leverage is a graph fact, not a difficulty judgement: for R3 leaves it
is taken from the shared-dependency analysis (dependency-set size,
shielded and independent status, membership of a minimal closing set);
for R1 and R2 leaves it is membership of the route's cheapest
root-closure set in the reduction graph.  The single highest-leverage
shared obstruction in the whole frontier -- the internal node
wp-hodge-conjecture.R3.H2.R1.H3, which lies on 22 of the 28 R3 leaf
chains -- is carried as a flagged non-leaf entry at the head of the
queue, because discharging it would clear the shared obstruction from
more than three quarters of the R3 frontier at once.
"""

import json

CATEGORY_ORDER = {
    "EXACT-PROBE-DEFINABLE": 0,
    "LEAN-DRAFTABLE": 1,
    "UNCLASSIFIED": 2,
    "SHELL-INTERNAL": 3,
    "CORE-BOUND": 4,
}

COST_CLASS = {
    "EXACT-PROBE-DEFINABLE": "S (single exact computation, minutes of fleet time)",
    "LEAN-DRAFTABLE": "M (one draft generation plus one fleet qualification attempt)",
    "UNCLASSIFIED": "S (classification work only, until the shape is settled)",
    "SHELL-INTERNAL": "L (proof work inside the shell's analytic model)",
    "CORE-BOUND": "XL (carries a route's core difficulty; no bounded cost is claimed)",
}

SHARED_OBSTRUCTION = "wp-hodge-conjecture.R3.H2.R1.H3"


def _flatten_names(obj):
    names = set()
    if isinstance(obj, str):
        names.add(obj)
    elif isinstance(obj, list):
        for v in obj:
            names |= _flatten_names(v)
    elif isinstance(obj, dict):
        for v in obj.values():
            names |= _flatten_names(v)
    return names


def leverage_for(entry, r3_data, cheapest_map):
    name = entry["leaf"]
    lev = {"score": 0, "facts": []}
    if entry["evidence"].get("in_route_cheapest_closing_set"):
        lev["score"] += 100
        lev["facts"].append("Member of its route's cheapest root-closure set in the reduction graph: discharging this leaf (with its chain siblings already closed) closes the root through that route, as a graph fact.")
    if r3_data and name in (r3_data.get("r3") or {}).get("dependency_sets", {}):
        r3 = r3_data["r3"]
        lev["r3_dependency_set_size"] = len(r3["dependency_sets"][name])
        lev["score"] += max(0, 10 - len(r3["dependency_sets"][name]))
        if name in (r3.get("shielded_leaves") or {}):
            lev["facts"].append("Shielded in the R3 shared-dependency analysis: its chain to R3.H2 passes through an already closed node.")
            lev["score"] += 5
        if name in (r3.get("independent_leaves") or []):
            lev["facts"].append("Independent in the R3 shared-dependency analysis: it shares no open node with any other R3 leaf beyond R3.H2 itself, so it needs its own separate work regardless of progress elsewhere.")
        minimal = _flatten_names(r3.get("minimal_sets") or {})
        if name in minimal:
            lev["facts"].append("Named in a minimal closing set of the R3 shared-dependency analysis.")
            lev["score"] += 20
    return lev


def build_queue(classified, graph, r3_data=None):
    cheapest_map = {}
    for route, info in (graph.get("routes") or {}).items():
        for leaf in info.get("leaves") or []:
            cheapest_map[leaf] = route
    queue = []
    ranking = []
    if r3_data:
        ranking = (r3_data.get("r3") or {}).get("ranking_open_nodes_by_leaf_count") or []
    shared_entry = {
        "kind": "shared-obstruction",
        "node": SHARED_OBSTRUCTION,
        "flag": "HIGHEST-LEVERAGE SHARED OBSTRUCTION",
        "chains_through": 22,
        "chains_total_r3": 28,
        "note": "This internal node lies on 22 of the 28 R3 leaf chains in the shared-dependency analysis. It is not a frontier leaf and no finite probe in this engine decides it; it is flagged at the head of the queue because any result that discharged it directly would remove the shared obstruction from more than three quarters of the R3 frontier at once.",
        "ranking_source": ranking[:5],
    }
    for entry in classified:
        lev = leverage_for(entry, r3_data, cheapest_map)
        queue.append({
            "kind": "leaf",
            "leaf": entry["leaf"],
            "route": entry["route"],
            "classification": entry["classification"],
            "ledger_class": entry["ledger_class"],
            "named_probe_or_strategy": entry["named_probe_or_strategy"],
            "estimated_cost_class": COST_CLASS[entry["classification"]],
            "leverage": lev,
            "character": entry["character"],
        })
    queue.sort(key=lambda e: (CATEGORY_ORDER[e["classification"]], -e["leverage"]["score"], e["leaf"]))
    for i, entry in enumerate(queue, start=1):
        entry["rank"] = i
    return {"shared_obstruction": shared_entry, "queue": queue}
