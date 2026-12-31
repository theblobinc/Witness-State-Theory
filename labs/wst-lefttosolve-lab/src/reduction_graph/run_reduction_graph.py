"""Driver: build the wp-hodge-conjecture reduction graph, validate it
against the known closure picture, run the cheapest-closure layer, and
write the JSON + markdown results.

Usage:
  python3 run_reduction_graph.py [oma_dir] [out_json] [out_md]

Defaults point at the imported tree and the Hodge challenge folder in the
prod4 Witness-State-Theory tree.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from reduction_graph.graph_builder import build_graph
from reduction_graph.dijkstra_layer import cheapest_closure, route_analysis, cheapest_chain

BASE = "/datastore2/xavi-wg/math/Witness-State-Theory"
OMA = BASE + "/labs/wst-hodge-lab/upstream/open-math-agents"
OUTDIR = BASE + "/labs/wst-lefttosolve-lab/challenges/hodge"

EXPECTED = {"nodes": 442, "proof_files": 233, "reduction_files": 159,
            "closed": 249, "frontier_leaves": 92,
            "frontier_leaves_by_route": {"R1": 26, "R2": 38, "R3": 28}}


def main():
    oma = sys.argv[1] if len(sys.argv) > 1 else OMA
    out_json = sys.argv[2] if len(sys.argv) > 2 else OUTDIR + "/REDUCTION-GRAPH-20261230.json"
    out_md = sys.argv[3] if len(sys.argv) > 3 else OUTDIR + "/REDUCTION-GRAPH-20261230.md"

    graph = build_graph(oma)
    cheapest = cheapest_closure(graph)
    routes = route_analysis(graph, cheapest)
    root = graph["root"]
    chain = cheapest_chain(graph, cheapest)

    validation = {}
    for k, v in EXPECTED.items():
        got = graph["counts"].get(k)
        validation[k] = {"expected": v, "got": got, "match": got == v}
    validation["all_match"] = all(x["match"] for x in validation.values())

    open_nodes = {n: {"cost": cheapest[n]["cost"], "via": cheapest[n]["via"],
                      "leaves": cheapest[n]["leaves"]}
                  for n in sorted(graph["nodes"])
                  if graph["nodes"][n]["state"] in ("leaf", "open")}
    result = {
        "problem": "wp-hodge-conjecture",
        "source_tree": oma,
        "imported_head": "5a5887fc (as held in the tree)",
        "counts": graph["counts"],
        "validation_against_REMAINING_20261230": validation,
        "root": {"node": root, "state": graph["nodes"][root]["state"],
                 "cheapest_cost": cheapest[root]["cost"],
                 "cheapest_via": cheapest[root]["via"],
                 "cheapest_leaves": cheapest[root]["leaves"]},
        "routes": routes,
        "root_cheapest_chain": chain,
        "frontier_leaves": graph["leaves"],
        "open_nodes_cheapest": open_nodes,
        "hyperedges": graph["hyperedges"],
        "nodes": {n: {"state": d["state"], "route": d["route"],
                      "has_proof": d["has_proof"],
                      "reductions": [r["id"] for r in d["reductions"]]}
                  for n, d in sorted(graph["nodes"].items())},
    }
    with open(out_json, "w") as f:
        json.dump(result, f, indent=1, sort_keys=True)

    lines = []
    lines.append("# Reduction graph and cheapest closure — wp-hodge-conjecture")
    lines.append("")
    lines.append("Built Dec 30, 2026 by the reduction-graph scaffold "
                 "(`labs/wst-lefttosolve-lab/src/reduction_graph/`) over the "
                 "Open Math Agents tree imported at HEAD 5a5887fc, held at "
                 "`labs/wst-hodge-lab/upstream/open-math-agents/`. The graph "
                 "is an OR-AND hypergraph: a node is an OR over its "
                 "reductions, and each reduction is an AND over its "
                 "hypothesis children. A node's state is derived "
                 "mechanically from the presence of a proof file and the "
                 "closure fixpoint over the hypergraph.")
    lines.append("")
    lines.append("## Validation against the known closure picture")
    lines.append("")
    lines.append("The scaffold reproduces, from the graph alone, the "
                 "closure picture recorded in "
                 "`REMAINING-20261230.md`: %d nodes, %d proof files, %d "
                 "reduction files, %d closed nodes, and %d frontier leaves "
                 "(R1 %d, R2 %d, R3 %d). Every compared number matches: %s."
                 % (graph["counts"]["nodes"], graph["counts"]["proof_files"],
                    graph["counts"]["reduction_files"], graph["counts"]["closed"],
                    graph["counts"]["frontier_leaves"],
                    graph["counts"]["frontier_leaves_by_route"].get("R1", 0),
                    graph["counts"]["frontier_leaves_by_route"].get("R2", 0),
                    graph["counts"]["frontier_leaves_by_route"].get("R3", 0),
                    validation["all_match"]))
    lines.append("")
    lines.append("## Cheapest closure of the root")
    lines.append("")
    lines.append("The root is open. Its cheapest closure goes through "
                 "reduction %s and requires discharging %d frontier leaves:"
                 % (cheapest[root]["via"], cheapest[root]["cost"]))
    lines.append("")
    for lf in cheapest[root]["leaves"]:
        lines.append("- `%s`" % lf)
    lines.append("")
    lines.append("## Per-route cheapest closure")
    lines.append("")
    for rid in sorted(routes):
        r = routes[rid]
        lines.append("Route %s: cheapest closure costs %d leaves (the "
                     "route's full frontier holds %d leaves; the "
                     "difference is alternative reductions lower in the "
                     "tree that bypass the rest)."
                     % (rid, r["cost"], r["frontier_leaves_in_route"]))
        lines.append("")
        for lf in r["leaves"]:
            lines.append("- `%s`" % lf)
        lines.append("")
    lines.append("## Method and limits")
    lines.append("")
    lines.append("Leaf cost is uniform (1 per frontier leaf); no effort "
                 "estimates are folded in yet, so 'cheapest' means fewest "
                 "leaves, not least work. The cheapest-closure computation "
                 "is the AND-OR generalisation of Dijkstra's algorithm, "
                 "evaluated in decreasing name-depth order, which is a "
                 "valid label-setting order because every hyperedge "
                 "points to strictly longer node names and the hypergraph "
                 "is therefore acyclic. Full per-node results, the "
                 "hyperedge list, and the root's chosen chain are in the "
                 "companion JSON file. Computational bookkeeping only: "
                 "nothing here is progress on the Hodge conjecture itself, "
                 "whose root remains open.")
    lines.append("")
    with open(out_md, "w") as f:
        f.write("\n".join(lines))
    print(json.dumps({"counts": graph["counts"],
                      "validation_all_match": validation["all_match"],
                      "root_cost": cheapest[root]["cost"],
                      "root_via": cheapest[root]["via"],
                      "route_costs": {k: v["cost"] for k, v in routes.items()}}))


if __name__ == "__main__":
    main()
