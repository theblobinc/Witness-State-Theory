#!/usr/bin/env python3
"""Diff the WASM prooffinder core against the Python engine's records.

Runs the Node runner over the bundled reduction graph and checks the
WASM headline outputs against two independent Python-side records:

  * the graph JSON's own recorded fields (counts, routes, and the
    per-node cheapest closing sets computed by the Python Dijkstra
    layer and stored in the graph as open_nodes_cheapest), and
  * the R3 shared-dependency analysis (R3-SHARED-DEPENDENCIES-*.json),
    whose per-leaf dependency sets induce the leverage ranking.

Usage: python3 test_wasm.py [--node NODE] [--data-dir DIR]
Exit code 0 means every check passed.
"""

import argparse
import json
import os
import subprocess
import sys
import tempfile
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
BUNDLE = os.path.dirname(HERE)

FAILURES = []


def check(label, got, want):
    if got == want:
        print("PASS  %s" % label)
    else:
        FAILURES.append(label)
        print("FAIL  %s\n      got:  %r\n      want: %r" % (label, got, want))


def main(argv=None):
    ap = argparse.ArgumentParser(description="WASM vs Python prooffinder diff test")
    ap.add_argument("--node", default=os.environ.get("NODE", "node"))
    ap.add_argument("--data-dir", default=os.path.join(BUNDLE, "data"))
    ap.add_argument("--wasm", default=os.path.join(HERE, "prooffinder_core.wasm"))
    args = ap.parse_args(argv)

    graph_path = os.path.join(args.data_dir, "REDUCTION-GRAPH-20261230.json")
    r3_path = os.path.join(args.data_dir, "R3-SHARED-DEPENDENCIES-20261231.json")
    with open(graph_path) as f:
        graph = json.load(f)
    with open(r3_path) as f:
        r3 = json.load(f)

    if not os.path.exists(args.wasm):
        print("WASM module not built yet: %s" % args.wasm)
        print("Build it with: cargo build --target wasm32-unknown-unknown --release")
        print("(see wasm/README.md). No checks were run.")
        return 3

    with tempfile.NamedTemporaryFile("w", suffix=".json", delete=False) as f:
        json.dump({"graph_path": graph_path}, f)
        payload_path = f.name
    try:
        proc = subprocess.run(
            [args.node, os.path.join(HERE, "runner.mjs"), payload_path, args.wasm],
            capture_output=True, text=True, timeout=300,
        )
    finally:
        os.unlink(payload_path)
    if proc.returncode != 0:
        print("runner exited %d\nstdout: %s\nstderr: %s" % (proc.returncode, proc.stdout[:500], proc.stderr[:2000]))
        return 2
    wasm = json.loads(proc.stdout)

    counts = graph["counts"]
    check("node count", wasm["nodes"], counts["nodes"])
    check("hyperedge count", wasm["hyperedges"], len(graph["hyperedges"]))
    check("closed count (fixpoint)", wasm["closed"], counts["closed"])
    check("open count", wasm["open"], counts["open"])
    states = Counter(v["state"] for v in graph["nodes"].values())
    check("recomputed states", wasm["states_recomputed"], dict(states))
    check("frontier leaf count", wasm["frontier_leaves"], counts["frontier_leaves"])
    check("frontier by route", wasm["frontier_by_route"], counts["frontier_leaves_by_route"])

    for route_name, info in graph["routes"].items():
        w = wasm["routes"][route_name]
        check("route %s cheapest cost" % route_name, w["cost"], info["cost"])
        check("route %s cheapest leaves" % route_name, w["leaves"], sorted(info["leaves"]))
        check("route %s frontier count" % route_name, w["frontier_leaves_in_route"], info["frontier_leaves_in_route"])
    check("root cost", wasm["root"]["cost"], graph["root"]["cheapest_cost"])
    check("root cheapest leaves", wasm["root"]["cheapest_leaves"], sorted(graph["root"]["cheapest_leaves"]))
    check("root cheapest via", wasm["root"]["cheapest_via"], graph["root"]["cheapest_via"])

    mismatches = []
    for name, recorded in graph["open_nodes_cheapest"].items():
        w = wasm["cheapest"].get(name)
        if w is None or w["cost"] != recorded["cost"] or w["leaves"] != sorted(recorded["leaves"]) or w["via"] != recorded["via"]:
            mismatches.append(name)
    check("per-node cheapest sets match Python layer (%d nodes)" % len(graph["open_nodes_cheapest"]),
          mismatches, [])

    leverage = Counter()
    for leaf, dep_set in r3["r3"]["dependency_sets"].items():
        for node_name in dep_set:
            leverage[node_name] += 1
    expected_ranking = sorted(leverage.items(), key=lambda kv: (-kv[1], kv[0]))
    got_ranking = [(e["node"], e["chains"]) for e in wasm["leverage_ranking_r3"]]
    check("R3 leverage ranking (full)", got_ranking, expected_ranking)
    check("R3 leaves total", wasm["r3_leaves_total"], r3["r3"]["leaf_count"])
    top = {e["node"]: e["chains"] for e in wasm["leverage_ranking_r3"][:3]}
    check("shared obstruction R3.H2.R1.H3 on 22 of 28 chains",
          top.get("wp-hodge-conjecture.R3.H2.R1.H3"), 22)

    if FAILURES:
        print("\n%d check(s) FAILED" % len(FAILURES))
        return 1
    print("\nAll WASM-vs-Python checks passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
