#!/usr/bin/env python3
"""Prooffinder worker entry point for an external orchestrator.

The worker is a plain command-line program (no listening service):
an orchestrator invokes it with a job file and reads a result file.
See ORCHESTRATOR.md for the full contract.

    python3 worker.py --job job.json --out result.json

Job file (JSON):
    {
      "job_id": "<opaque id chosen by the orchestrator>",
      "kind": "leaf" | "queue-slice",
      "leaf": "<full node name>",            // kind == "leaf"
      "offset": 0, "limit": 25,              // kind == "queue-slice"
      "graph": "<optional path override>",
      "ledger": "<optional path override>",
      "r3_shared": "<optional path override>"
    }

Result file (JSON): the job id echoed back, plus "records": the
prooffinder queue records for the requested leaves, in exactly the
record shape the engine writes into PROOFFINDER-QUEUE-*.json (kind,
leaf, route, classification, ledger_class, named_probe_or_strategy,
estimated_cost_class, leverage, character). For kind == "leaf" the
full classification record is included as "classification_record".

Worker results are proposals for work, not results: discharging a
leaf still requires evidence that meets the tree-side commit bar
(see ORCHESTRATOR.md). Only the Python standard library is used.
"""

import argparse
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PKG = os.path.join(HERE, "prooffinder")
DATA = os.path.join(HERE, "data")

DEFAULT_GRAPH = os.path.join(DATA, "REDUCTION-GRAPH-20261230.json")
DEFAULT_LEDGER = os.path.join(DATA, "REMAINING-20261230.md")
DEFAULT_R3 = os.path.join(DATA, "R3-SHARED-DEPENDENCIES-20261231.json")


def run_job(job):
    sys.path.insert(0, PKG)
    import classifier
    import probe_queue

    graph_path = job.get("graph") or DEFAULT_GRAPH
    ledger_path = job.get("ledger") or DEFAULT_LEDGER
    r3_path = job.get("r3_shared") or DEFAULT_R3
    with open(graph_path) as f:
        graph = json.load(f)
    with open(ledger_path) as f:
        ledger_text = f.read()
    r3_data = None
    if r3_path and os.path.exists(r3_path):
        with open(r3_path) as f:
            r3_data = json.load(f)

    classified = classifier.classify_all(ledger_text, graph, r3_path if r3_data else None)
    queue_data = probe_queue.build_queue(classified, graph, r3_data)
    queue = queue_data["queue"]

    result = {
        "job_id": job.get("job_id"),
        "kind": "prooffinder-worker-result",
        "engine_problem": "wp-hodge-conjecture",
        "shared_obstruction": queue_data["shared_obstruction"],
    }
    kind = job.get("kind")
    if kind == "leaf":
        leaf = job.get("leaf")
        records = [e for e in queue if e.get("leaf") == leaf]
        if not records:
            result["error"] = "leaf not in the frontier queue: %r" % (leaf,)
            return result, 4
        result["records"] = records
        for c in classified:
            if c["leaf"] == leaf:
                result["classification_record"] = c
                break
        return result, 0
    if kind == "queue-slice":
        offset = int(job.get("offset", 0))
        limit = job.get("limit")
        limit = int(limit) if limit is not None else len(queue)
        result["queue_total"] = len(queue)
        result["records"] = queue[offset:offset + limit]
        return result, 0
    result["error"] = "unknown job kind: %r (want 'leaf' or 'queue-slice')" % (kind,)
    return result, 4


def main(argv=None):
    ap = argparse.ArgumentParser(description="Prooffinder orchestrator worker")
    ap.add_argument("--job", required=True, help="path to the job JSON file")
    ap.add_argument("--out", required=True, help="path to write the result JSON file")
    args = ap.parse_args(argv)
    with open(args.job) as f:
        job = json.load(f)
    result, rc = run_job(job)
    result["note"] = (
        "Worker records describe and rank open work; they are not discharges. "
        "A leaf is discharged only by evidence meeting the tree-side commit bar "
        "(see ORCHESTRATOR.md), verified in the lab tree."
    )
    with open(args.out, "w") as f:
        json.dump(result, f, indent=1, sort_keys=True)
        f.write("\n")
    return rc


if __name__ == "__main__":
    sys.exit(main())
