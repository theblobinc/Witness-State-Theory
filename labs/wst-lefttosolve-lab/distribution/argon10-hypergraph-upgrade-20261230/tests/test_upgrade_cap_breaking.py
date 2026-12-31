"""
Cap-breaking and robustness tests for the upgraded B-hypergraph engine.

The v3.1.0 engine (Patrick Kelava's lean_to_wasm_hypergraph_suite)
drives a fixed-memory-layout WASM program: per-node field arrays
spaced 4,096 bytes apart (~1,024 nodes before fields collide), an
arc-record region holding ~4,600 arcs before records overwrite the
tail array, and arc weights written through a 16-bit mask.  These
tests run graphs past those limits and compare:

* the original engine's behaviour (imported from a pristine copy of
  the suite, when one is available -- see OLD_SUITE below), and
* the upgraded module's behaviour, checked against closed-form
  expected distances and an independent naive fixpoint.

Run:  python3 test_upgrade_cap_breaking.py [path-to-pristine-suite]
With no argument, the original-engine contrast tests are skipped and
only the upgraded module is exercised.
"""
import importlib
import sys
import time
import traceback
from pathlib import Path

# the upgraded module lives next to this test or at the bundle root
sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from b_hypergraph_engine import (  # noqa: E402
    BHyperarcSpec,
    BHypergraphEngine,
    HypergraphInputError,
    INF_DIST,
)

OLD_SUITE = sys.argv[1] if len(sys.argv) > 1 else None
results = []


def record(name, ok, detail):
    results.append({"test": name, "ok": bool(ok), "detail": detail})
    print(("PASS " if ok else "FAIL ") + name + " -- " + detail)


def load_old_engine():
    sys.path.insert(0, OLD_SUITE)
    pkg = importlib.import_module("lean_wasm_suite.b_hypergraph_engine")
    tc = importlib.import_module("lean_wasm_suite.wasm_binary_toolchain")
    lqc = importlib.import_module("lean_wasm_suite.lean_question_compiler")
    l1 = tc.build_layer1_module().to_wasm_bytes()
    l2 = tc.build_layer2_module(memory_pages=32).to_wasm_bytes()
    return pkg.BHypergraphEngine(
        tc.PurePythonWasmVM(l1), tc.PurePythonWasmVM(l2)
    ), lqc.BHyperarcSpec


def big_graph(n_nodes=5000, heavy_every=1000, heavy_weight=70000, chain_weight=3):
    """A chain of n_nodes nodes / n_nodes-1 arcs.  Every `heavy_every`-th
    arc carries `heavy_weight` (> 65,535).  Closed-form distances."""
    nodes = [{"id": "c0", "status": 1, "base_cost": 2, "is_target": False}]
    for i in range(1, n_nodes):
        nodes.append(
            {
                "id": f"c{i}",
                "status": 3,
                "base_cost": INF_DIST,
                "is_target": i == n_nodes - 1,
                "is_infinite": i == n_nodes - 1,
            }
        )
    arcs = []
    expected = {"c0": 2}
    d = 2
    for i in range(1, n_nodes):
        w = heavy_weight if i % heavy_every == 0 else chain_weight
        arcs.append(BHyperarcSpec(f"a{i}", [f"c{i-1}"], f"c{i}", w, "cap_test"))
        d += max(1, w)
        expected[f"c{i}"] = d
    return nodes, arcs, expected


def naive_fixpoint(nodes, arcs, cost_model=0):
    """Independent reference: chaotic-iteration fixpoint, no heap."""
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
    new_engine = BHypergraphEngine(None, None)

    # --- Test 1: 5,000 nodes / 4,999 arcs / weights to 70,000 ----------
    nodes, arcs, expected = big_graph()
    t0 = time.time()
    res = new_engine.solve_and_verify(nodes, arcs, cost_model=0)
    dt = time.time() - t0
    ok = res["dist"] == expected and res["max_target_cost"] == expected["c4999"]
    record(
        "upgraded_engine_5000_nodes_4999_arcs_weights_70000",
        ok,
        f"dist exact for all 5000 nodes, target dist {res['dist']['c4999']} "
        f"(expected {expected['c4999']}), {dt:.2f}s",
    )
    record(
        "upgraded_engine_cert_on_big_graph",
        res["cert_infinite_collapsed_to_finite"] == 1,
        f"cert={res['cert_infinite_collapsed_to_finite']} (target is_infinite, reached)",
    )

    if OLD_SUITE:
        old_engine, OldSpec = load_old_engine()
        old_arcs = [
            OldSpec(a.arc_id, list(a.tails), a.head, a.weight, a.source_module) for a in arcs
        ]
        try:
            old_res = old_engine.solve_and_verify(nodes, old_arcs, cost_model=0)
            same = old_res["dist"] == expected
            record(
                "original_engine_5000_nodes",
                not same,
                "original engine returned dist "
                + ("MATCHING the closed form (unexpected)" if same else "DIVERGING from the closed form (silent corruption)"),
            )
        except Exception as exc:  # noqa: BLE001
            record(
                "original_engine_5000_nodes",
                True,
                f"original engine raised {type(exc).__name__}: {str(exc)[:160]}",
            )

    # --- Test 2: single arc with weight 200,000 (small graph) ----------
    nodes2 = [
        {"id": "s", "status": 1, "base_cost": 10},
        {"id": "t", "status": 3, "base_cost": INF_DIST, "is_target": True, "is_infinite": True},
    ]
    arcs2 = [BHyperarcSpec("big", ["s"], "t", 200000, "cap_test")]
    res2 = new_engine.solve_and_verify(nodes2, arcs2, cost_model=0)
    record(
        "upgraded_engine_weight_200000_exact",
        res2["dist"]["t"] == 200010 and res2["max_target_cost"] == 200010,
        f"dist[t]={res2['dist']['t']} (200000 & 0xFFFF would be {200000 & 0xFFFF})",
    )
    if OLD_SUITE:
        old_engine, OldSpec = load_old_engine()
        try:
            old_res2 = old_engine.solve_and_verify(
                nodes2, [OldSpec("big", ["s"], "t", 200000, "cap_test")], cost_model=0
            )
            record(
                "original_engine_weight_200000",
                old_res2["dist"]["t"] != 200010,
                f"original engine returned dist[t]={old_res2['dist']['t']}",
            )
        except Exception as exc:  # noqa: BLE001
            record(
                "original_engine_weight_200000",
                True,
                f"original engine raised {type(exc).__name__}: {str(exc)[:160]}",
            )

    # --- Test 3: malformed input raises explicit errors -----------------
    dup = [
        {"id": "x", "status": 1, "base_cost": 1},
        {"id": "x", "status": 1, "base_cost": 2},
    ]
    try:
        new_engine.solve_and_verify(dup, [], cost_model=0)
        record("upgraded_engine_duplicate_node_id", False, "no error raised")
    except HypergraphInputError as exc:
        record("upgraded_engine_duplicate_node_id", True, f"HypergraphInputError: {exc}")
    bad_tail = [{"id": "x", "status": 1, "base_cost": 1}]
    try:
        new_engine.solve_and_verify(
            bad_tail, [BHyperarcSpec("e", ["ghost"], "x", 1, "cap_test")], cost_model=0
        )
        record("upgraded_engine_unknown_tail", False, "no error raised")
    except HypergraphInputError as exc:
        record("upgraded_engine_unknown_tail", True, f"HypergraphInputError: {exc}")

    # --- Test 4: randomized cross-check vs independent fixpoint ---------
    import random

    rng = random.Random(20261230)
    n = 300
    rnodes = []
    for i in range(n):
        st = 1 if i < 40 else (2 if rng.random() < 0.05 else 3)
        rnodes.append(
            {
                "id": f"r{i}",
                "status": st,
                "base_cost": rng.randint(1, 50) if st == 1 else INF_DIST,
                "is_target": i >= n - 5,
                "is_infinite": i >= n - 5,
            }
        )
    rarcs = []
    for j in range(900):
        head = rng.randrange(n)
        tails = [f"r{rng.randrange(n)}" for _ in range(rng.randint(1, 4))]
        rarcs.append(
            BHyperarcSpec(f"ra{j}", tails, f"r{head}", rng.randint(1, 10**6), "cap_test")
        )
    for cm in (0, 1):
        got = new_engine.solve_and_verify(rnodes, rarcs, cost_model=cm)["dist"]
        want = naive_fixpoint(rnodes, rarcs, cost_model=cm)
        record(
            f"upgraded_engine_random_crosscheck_cost_model_{cm}",
            got == want,
            "300 nodes / 900 arcs / weights to 10^6, full dist equality vs naive fixpoint",
        )

    # --- Test 5: lazy (generator) input --------------------------------
    gnodes, garcs, gexpected = big_graph(n_nodes=1200)
    res5 = new_engine.solve_and_verify(iter(gnodes), (a for a in garcs), cost_model=0)
    record(
        "upgraded_engine_generator_input_1200_nodes",
        res5["dist"] == gexpected,
        "generator-supplied nodes/arcs materialized and solved exactly",
    )

    n_fail = sum(1 for r in results if not r["ok"])
    print(f"\n{len(results) - n_fail}/{len(results)} checks passed")
    return 1 if n_fail else 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(2)
