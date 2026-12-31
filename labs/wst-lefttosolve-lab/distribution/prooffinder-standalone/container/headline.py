#!/usr/bin/env python3
"""Print the prooffinder headline summary as one JSON object on stdout.

Runs the genuine bundled engine (the package's run_prooffinder CLI entry)
on the bundled data and extracts the headline numbers a consumer checks
first: graph counts, classification counts, per-route cheapest closing
sets and the R3 shared obstruction. Used as the default output of the
container / WASM image so a single run demonstrates the real machinery
end to end.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "data")


def main():
    # import the engine from the package directory itself, ahead of the
    # bundle-root shim of the same name
    sys.path.insert(0, os.path.join(HERE, "prooffinder"))
    import run_prooffinder
    outdir = "/tmp/pf-headline-out"
    os.makedirs(outdir, exist_ok=True)
    rc = run_prooffinder.main([
        "--ledger", os.path.join(DATA, "REMAINING-20261230.md"),
        "--graph", os.path.join(DATA, "REDUCTION-GRAPH-20261230.json"),
        "--r3-shared", os.path.join(DATA, "R3-SHARED-DEPENDENCIES-20261231.json"),
        "--out-dir", outdir,
        "--date-tag", "container",
    ])
    if rc != 0:
        print("engine run failed rc=%s" % rc, file=sys.stderr)
        return 1
    with open(os.path.join(outdir, "PROOFFINDER-QUEUE-container.json")) as f:
        payload = json.load(f)
    routes = {}
    for label, info in payload["shared_obstruction"]["routes"].items():
        routes[label] = info["cheapest"]
    shared = payload["shared_obstruction"]["r3"]
    headline = {
        "engine": "prooffinder (genuine Python engine, container2wasm image)",
        "graph_counts": payload["graph_counts"],
        "classification_counts": payload["classification_counts"],
        "route_cheapest_closing_sets": routes,
        "r3_shared_obstruction": {
            "top_node": shared["ranking"][0]["node"],
            "top_leaf_count": shared["ranking"][0]["leaf_count"],
            "r3_leaf_total": shared["leaf_total"],
        },
    }
    print(json.dumps(headline, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    sys.exit(main())
