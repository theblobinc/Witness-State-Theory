#!/usr/bin/env python3
"""Prooffinder standalone install self-check.

Runs the bundled engine on the bundled data in a temporary directory
and asserts the known-good headline numbers for the bundled graph,
then compares the regenerated queue against the reference queue
bundled in data/. A stranger can confirm a correct install with:

    python3 verify_install.py

Exit code 0 means the install reproduces the reference results.
Only the Python standard library is used.
"""

import json
import os
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "data")

EXPECTED_GRAPH_COUNTS = {
    "nodes": 442,
    "closed": 249,
    "open": 193,
    "frontier_leaves": 92,
    "frontier_leaves_by_route": {"R1": 26, "R2": 38, "R3": 28},
    "proof_files": 233,
    "reduction_files": 159,
}
EXPECTED_ROUTE_COSTS = {"R1": 1, "R2": 2, "R3": 1}
EXPECTED_CLASSIFICATION_COUNTS = {
    "EXACT-PROBE-DEFINABLE": 9,
    "LEAN-DRAFTABLE": 1,
    "CORE-BOUND": 24,
    "SHELL-INTERNAL": 46,
    "UNCLASSIFIED": 12,
}
SHARED_OBSTRUCTION_NODE = "wp-hodge-conjecture.R3.H2.R1.H3"
SHARED_OBSTRUCTION_CHAINS = 22
SHARED_OBSTRUCTION_TOTAL = 28

FAILURES = []


def check(label, got, want):
    if got == want:
        print("PASS  %s" % label)
    else:
        FAILURES.append(label)
        print("FAIL  %s\n      got:  %r\n      want: %r" % (label, got, want))


def main():
    with open(os.path.join(DATA, "REDUCTION-GRAPH-20261230.json")) as f:
        graph = json.load(f)
    for key, want in EXPECTED_GRAPH_COUNTS.items():
        check("graph counts[%s]" % key, graph["counts"].get(key), want)
    for route_name, want in EXPECTED_ROUTE_COSTS.items():
        check("graph routes[%s] cheapest cost" % route_name,
              graph["routes"][route_name]["cost"], want)
    check("graph root cheapest cost", graph["root"]["cheapest_cost"], 1)

    with tempfile.TemporaryDirectory() as tmp:
        out_dir = os.path.join(tmp, "out")
        proc = subprocess.run(
            [sys.executable, os.path.join(HERE, "run_prooffinder.py"),
             "--out-dir", out_dir, "--date-tag", "verify"],
            capture_output=True, text=True, timeout=600,
        )
        if proc.returncode != 0:
            print("engine run failed:\nstdout: %s\nstderr: %s" % (proc.stdout[-1000:], proc.stderr[-3000:]))
            return 2
        with open(os.path.join(out_dir, "PROOFFINDER-QUEUE-verify.json")) as f:
            regenerated = json.load(f)

    check("regenerated leaf count", regenerated["leaf_count"], 92)
    check("regenerated classification counts",
          regenerated["classification_counts"], EXPECTED_CLASSIFICATION_COUNTS)
    shared = regenerated["shared_obstruction"]
    check("shared obstruction node", shared["node"], SHARED_OBSTRUCTION_NODE)
    check("shared obstruction chains", shared["chains_through"], SHARED_OBSTRUCTION_CHAINS)
    check("shared obstruction R3 total", shared["chains_total_r3"], SHARED_OBSTRUCTION_TOTAL)

    with open(os.path.join(DATA, "PROOFFINDER-QUEUE-20261231.json")) as f:
        reference = json.load(f)
    for key in ("leaf_count", "classification_counts", "ledger_class_counts"):
        check("regenerated matches bundled reference queue: %s" % key,
              regenerated[key], reference[key])
    check("regenerated queue length matches reference",
          len(regenerated["queue"]), len(reference["queue"]))
    check("regenerated queue records match reference value-for-value",
          regenerated["queue"], reference["queue"])
    check("regenerated classifications match reference value-for-value",
          regenerated["classified"], reference["classified"])

    wasm = os.path.join(HERE, "wasm", "prooffinder_core.wasm")
    if os.path.exists(wasm):
        print("NOTE  WASM module present at wasm/prooffinder_core.wasm; "
              "run wasm/test_wasm.py (needs Node.js) for the WASM diff check.")
    else:
        print("NOTE  WASM module not built in this copy; build it with wasm/build.sh "
              "(Rust toolchain + wasm32 target) if the WASM core is wanted.")

    if FAILURES:
        print("\n%d check(s) FAILED" % len(FAILURES))
        return 1
    print("\nInstall verified: the standalone prooffinder reproduces the reference results.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
