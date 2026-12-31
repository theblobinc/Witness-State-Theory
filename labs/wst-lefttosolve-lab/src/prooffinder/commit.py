"""Proof-commit pipeline ("proof upload") for the prooffinder engine.

A commit is a qualified proof artifact with receipts, landed in the
tree under challenges/hodge/proof-commits/<leaf-name>/ together with a
manifest, and recorded in proof-commits/INDEX.json.  A commit is never
a claim that the Millennium problem is solved: it records that one
named leaf (or, for an internal node, one named hypothesis) now has a
qualified artifact, and it reports the graph closure state that
follows mechanically from marking that node proved.

The evidence bar is exact and is checked before anything is written:

- Lean artifacts: a fleet qualification receipt with compile return
  code 0, an axiom audit whose axioms are a subset of the standard
  axioms {propext, Classical.choice, Quot.sound}, and sorryAx absent
  (recorded as false, 0, or "absent").
- Exact-probe artifacts: an exact-recomputation receipt stating that
  the recomputation passed, with at least one receipt id.

If the evidence does not meet the bar, the commit is REFUSED, the
refusal and its reason are reported, and nothing is landed.  Dry-run
mode is the default: validation and the closure simulation run, the
would-be manifest is reported, and nothing is written.  A real commit
requires the explicit --commit flag.
"""

import argparse
import hashlib
import json
import os
import shutil
import sys
from datetime import date

STANDARD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def sha256_of(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def validate_evidence(evidence_type, evidence):
    """Return a list of refusal reasons; empty list means the bar is met."""
    reasons = []
    if not isinstance(evidence, dict):
        return ["evidence is not a JSON object"]
    receipts = evidence.get("receipt_ids")
    if not receipts or not isinstance(receipts, list):
        reasons.append("evidence carries no receipt_ids list")
    if evidence_type == "lean":
        if evidence.get("compile_rc") != 0:
            reasons.append("fleet compile return code is not 0: %r" % (evidence.get("compile_rc"),))
        axioms = evidence.get("axioms")
        if not isinstance(axioms, list):
            reasons.append("axiom audit is missing or is not a list")
        else:
            extra = [a for a in axioms if a not in STANDARD_AXIOMS]
            if extra:
                reasons.append("axiom audit contains non-standard axioms: %r" % (extra,))
        sorry = evidence.get("sorryAx", evidence.get("sorryax", "missing"))
        if sorry not in (False, 0, "absent"):
            reasons.append("sorryAx is not recorded absent: %r" % (sorry,))
    elif evidence_type == "probe":
        if evidence.get("exact_recomputation_passed") is not True:
            reasons.append("exact recomputation is not recorded as passed")
    else:
        reasons.append("unknown evidence type: %r" % (evidence_type,))
    return reasons


def closure_with(graph, extra_proved):
    """Recompute the closure fixpoint with extra_proved marked proved."""
    nodes = graph.get("nodes") or {}
    edges = {}
    for e in graph.get("hyperedges") or []:
        edges.setdefault(e["from"], []).append(e["to"])
    closed = {n for n, v in nodes.items() if v.get("has_proof") or v.get("state") == "proved"}
    closed |= set(extra_proved)
    changed = True
    while changed:
        changed = False
        for src, reductions in edges.items():
            if src in closed:
                continue
            if any(all(t in closed for t in red) for red in reductions):
                closed.add(src)
                changed = True
    root = "wp-hodge-conjecture"
    return {
        "closed_count": len(closed),
        "total_nodes": len(nodes),
        "root_closed": root in closed,
        "newly_closed": sorted(closed - {n for n, v in nodes.items() if v.get("state") in ("proved", "closed")}),
    }


def main(argv=None):
    ap = argparse.ArgumentParser(description="Prooffinder proof-commit pipeline")
    ap.add_argument("--leaf", required=True, help="node name the artifact discharges")
    ap.add_argument("--artifact", required=True, help="path to the proof artifact file")
    ap.add_argument("--evidence-type", required=True, choices=["lean", "probe"])
    ap.add_argument("--evidence", required=True, help="path to the evidence receipt JSON")
    ap.add_argument("--graph", required=True, help="path to REDUCTION-GRAPH json")
    ap.add_argument("--commits-dir", required=True, help="path to the proof-commits directory")
    ap.add_argument("--provenance", default="", help="provenance note for the manifest")
    ap.add_argument("--commit", action="store_true", help="actually land the commit (default is dry-run)")
    ap.add_argument("--cascade", default="", help="path to a cascade verification report JSON (cascade.py); when given, the commit is refused unless the cascade is deployable, and the manifest carries the dependency graph")
    args = ap.parse_args(argv)

    with open(args.evidence) as f:
        evidence = json.load(f)
    with open(args.graph) as f:
        graph = json.load(f)
    reasons = validate_evidence(args.evidence_type, evidence)
    cascade = None
    if getattr(args, "cascade", ""):
        with open(args.cascade) as f:
            cascade = json.load(f)
        if not cascade.get("deployable"):
            bad = [n.get("node") for n in cascade.get("nodes", []) if n.get("status") != "verified"]
            reasons.append("cascade verification is not deployable; unverified dependencies: %s" % (", ".join(str(b) for b in bad[:5]),))
    artifact_sha = sha256_of(args.artifact)
    before = closure_with(graph, [])
    result = {
        "mode": "commit" if args.commit else "dry-run",
        "leaf": args.leaf,
        "artifact": os.path.basename(args.artifact),
        "artifact_sha256": artifact_sha,
        "evidence_type": args.evidence_type,
        "evidence_receipt_ids": evidence.get("receipt_ids") if isinstance(evidence, dict) else None,
        "closure_before": before,
    }
    if reasons:
        result["outcome"] = "REFUSED"
        result["refusal_reasons"] = reasons
        print(json.dumps(result, indent=2, sort_keys=True))
        return 2
    after = closure_with(graph, [args.leaf])
    manifest = {
        "leaf": args.leaf,
        "artifact_file": os.path.basename(args.artifact),
        "artifact_sha256": artifact_sha,
        "evidence_type": args.evidence_type,
        "receipt_ids": evidence.get("receipt_ids"),
        "evidence": evidence,
        "dependency_graph": cascade,
        "date": date.today().isoformat(),
        "provenance": args.provenance,
        "closure_after": after,
        "honesty_note": "This commit records a qualified proof artifact for the named node only. It is not a claim that the wp-hodge-conjecture problem, or the Millennium problem, is solved.",
    }
    result["closure_after_if_committed"] = after
    result["manifest"] = manifest
    if not args.commit:
        result["outcome"] = "DRY-RUN: evidence meets the bar; nothing was written"
        print(json.dumps(result, indent=2, sort_keys=True))
        return 0
    dest_dir = os.path.join(args.commits_dir, args.leaf)
    os.makedirs(dest_dir, exist_ok=True)
    shutil.copyfile(args.artifact, os.path.join(dest_dir, os.path.basename(args.artifact)))
    with open(os.path.join(dest_dir, "manifest.json"), "w") as f:
        json.dump(manifest, f, indent=2, sort_keys=True)
    index_path = os.path.join(args.commits_dir, "INDEX.json")
    index = {"commits": []}
    if os.path.exists(index_path):
        with open(index_path) as f:
            index = json.load(f)
    index["commits"] = [c for c in index["commits"] if c.get("leaf") != args.leaf]
    index["commits"].append({"leaf": args.leaf, "artifact_sha256": artifact_sha,
                             "evidence_type": args.evidence_type, "date": manifest["date"]})
    with open(index_path, "w") as f:
        json.dump(index, f, indent=2, sort_keys=True)
    result["outcome"] = "COMMITTED"
    result["committed_to"] = dest_dir
    print(json.dumps(result, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    sys.exit(main())
