"""
Scale check: the 442-node wp-hodge-conjecture reduction graph through
the upgraded engine, via the Argon10 B-hypergraph interface.

The graph (REDUCTION-GRAPH-20261230.json, built by our reduction-graph
scaffold over the Open Math Agents tree) is an OR-AND hypergraph: a
node is an OR over its reductions, each reduction an AND over its
hypothesis children.  Converted to the suite's B-hypergraph format, a
reduction becomes an arc whose tails are the children and whose head
is the reduced node.  Node states map to the suite's status codes:
proved/closed -> 1 (base, cost 0), open/leaf -> 3 (open).

Checks:
  A. Closure fidelity: the set of nodes receiving a finite distance is
     exactly the graph's 249 proved/closed nodes, and the (open) root
     stays at INF_DIST.
  B. Cheapest-leaf discharge: discharging exactly the root's recorded
     cheapest leaf set (one leaf, via R1) makes the root -- and every
     node on its recorded cheapest chain -- finite.
  C. Full cross-check: with all 92 frontier leaves discharged at base
     cost 1, every node's distance equals an independent naive
     fixpoint computation, for both cost models.
  D. The frontier-ranking entry point runs on the full graph.

Data: hodge442_nodes_arcs.json next to this file (converted from
REDUCTION-GRAPH-20261230.json; conversion script and provenance in
the bundle README).
"""
import json
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from b_hypergraph_engine import BHyperarcSpec, BHypergraphEngine, INF_DIST  # noqa: E402

HERE = Path(__file__).resolve().parent
DATA = json.loads((HERE / "hodge442_nodes_arcs.json").read_text())
results = []


def record(name, ok, detail):
    results.append({"test": name, "ok": bool(ok), "detail": detail})
    print(("PASS " if ok else "FAIL ") + name + " -- " + detail)


def naive_fixpoint(nodes, arcs, cost_model=0):
    idx = {nd["id"]: i for i, nd in enumerate(nodes)}
    dist = [None] * len(nodes)
    refuted = {i for i, nd in enumerate(nodes) if nd["status"] == 2}
    for i, nd in enumerate(nodes):
        if nd["status"] == 1 and nd.get("base_cost", INF_DIST) < INF_DIST:
            dist[i] = nd["base_cost"]
    changed = True
    while changed:
        changed = False
        for a in arcs:
            h = idx[a.head]
            ts = [idx[t] for t in a.tails]
            if h in refuted or any(t in refuted for t in ts):
                continue
            if any(dist[t] is None for t in ts):
                continue
            vals = [dist[t] for t in ts]
            agg = max(vals, default=0) if cost_model == 1 else sum(vals)
            cand = max(1, a.weight) + agg
            if cand < INF_DIST and (dist[h] is None or cand < dist[h]):
                dist[h] = cand
                changed = True
    return {nodes[i]["id"]: (dist[i] if dist[i] is not None else INF_DIST) for i in range(len(nodes))}


def main():
    nodes = DATA["nodes"]
    arcs = [
        BHyperarcSpec(a["arc_id"], a["tails"], a["head"], a["weight"], a["source_module"])
        for a in DATA["arcs"]
    ]
    root_id = DATA["root"]
    closed_expected = set(DATA["closed_nodes"])
    engine = BHypergraphEngine(None, None)
    record(
        "graph_shape",
        len(nodes) == 442 and len(arcs) == 159 and len(closed_expected) == 249,
        f"{len(nodes)} nodes, {len(arcs)} arcs, {len(closed_expected)} closed nodes expected",
    )

    # A. closure fidelity
    t0 = time.time()
    res_a = engine.solve_and_verify(nodes, arcs, cost_model=0)
    dt_a = time.time() - t0
    finite = {k for k, d in res_a["dist"].items() if d < INF_DIST}
    record(
        "A_closure_fidelity",
        finite == closed_expected and res_a["dist"][root_id] == INF_DIST,
        f"finite-dist set == the 249 proved/closed nodes; root dist = INF_DIST "
        f"(root is open); {dt_a:.2f}s",
    )

    # B. discharge the root's recorded cheapest leaf set (1 leaf via R1)
    cheapest_leaves = DATA["root_cheapest_leaves"]
    nodes_b = [
        ({**nd, "status": 1, "base_cost": 1} if nd["id"] in cheapest_leaves else dict(nd))
        for nd in nodes
    ]
    res_b = engine.solve_and_verify(nodes_b, arcs, cost_model=0)
    chain_nodes = DATA["root_cheapest_chain_nodes"]
    record(
        "B_cheapest_leaf_discharge_closes_root",
        res_b["dist"][root_id] < INF_DIST
        and all(res_b["dist"][n] < INF_DIST for n in chain_nodes),
        f"discharging {len(cheapest_leaves)} leaf ({cheapest_leaves[0].split('.')[-1]}...) "
        f"closes the root at dist {res_b['dist'][root_id]} and all "
        f"{len(chain_nodes)} recorded cheapest-chain nodes",
    )

    # C. all leaves discharged; full cross-check, both cost models
    leaf_ids = set(DATA["frontier_leaves"])
    nodes_c = [
        ({**nd, "status": 1, "base_cost": 1} if nd["id"] in leaf_ids else dict(nd))
        for nd in nodes
    ]
    for cm in (0, 1):
        got = engine.solve_and_verify(nodes_c, arcs, cost_model=cm)["dist"]
        want = naive_fixpoint(nodes_c, arcs, cost_model=cm)
        record(
            f"C_full_crosscheck_cost_model_{cm}",
            got == want,
            "all 442 distances equal the independent naive fixpoint",
        )

    # D. frontier ranking entry point on the full graph
    t0 = time.time()
    rank = engine.rank_open_frontier_bottlenecks(nodes, arcs, root_id)
    dt_d = time.time() - t0
    record(
        "D_rank_open_frontier_bottlenecks",
        rank["root_id"] == root_id and len(rank["ranked_open_leaves"]) == len(leaf_ids),
        f"ranked {len(rank['ranked_open_leaves'])} open leaves against the root; "
        f"top leaf {rank['ranked_open_leaves'][0]['open_leaf_id'] if rank['ranked_open_leaves'] else None}; "
        f"{dt_d:.2f}s",
    )

    n_fail = sum(1 for r in results if not r["ok"])
    print(f"\n{len(results) - n_fail}/{len(results)} checks passed")
    return 1 if n_fail else 0


if __name__ == "__main__":
    sys.exit(main())
