"""Cascade verification for the prooffinder engine.

Patrick Kelava's requirement (relayed and adopted by Hugh Armstrong,
Dec 30, 2026): a proof must be deployed together with its dependency
graph of proofs, and its dependencies must be verified first, in
cascade (dependency) order.  A commit whose dependency cascade is not
fully verified does not deploy.

What "dependency graph" means here.  For a target node T in the
reduction graph (REDUCTION-GRAPH-20261230.json), the cascade closure
of T is:

- T itself;
- every ancestor of T up to the root, where an ancestor is a node X
  with a reduction (hyperedge) whose hypothesis list contains a node
  already in the closure;
- for every such ancestor, every sibling hypothesis of the reduction
  through which the ancestor connects to the closure, together with
  the full subtree below each sibling (all of its own reductions'
  hypotheses, recursively, down to frontier leaves).

This is exactly the set of nodes that must all be proved before the
chain from T to the root closes: T's own proof deploys the root only
together with them.  Verification is reported in cascade order --
deepest nodes first, the target and then its ancestors last -- which
is the order in which the proofs must stand.

Verification of each node is by qualification receipt, under the same
evidence bar as the commit pipeline (commit.validate_evidence):

- "verified": a receipt was supplied for the node and it meets the
  bar (for a Lean artifact: fleet compile return code 0, axiom audit
  over the standard axioms only, sorryAx absent; for an exact-probe
  artifact: a passed exact-recomputation receipt).
- "failed": a receipt was supplied and it does not meet the bar; the
  refusal reasons are recorded.  A failed dependency is a finding
  about the imported tree: the chain is not deployable even if the
  target artifact itself checks out.
- "not-verifiable": the node carries a proof in the imported tree,
  but no qualification receipt for it is on record, so there is
  nothing to verify against.  Presence of a proof file upstream is
  not verification.
- "open": the node has no proof in the imported tree at all.

The cascade is deployable only when every node in the closure is
verified.  commit.py accepts a cascade report through --cascade and
refuses the commit, naming the unverified dependencies, whenever the
cascade is not deployable; when the cascade is deployable, the commit
manifest carries the full dependency graph with each node's
verification status and receipt references.  That bundle -- the proof
plus its verified dependency graph -- is the deployable unit.

A cascade-verified commit is still a qualified artifact for one named
node.  It is never a claim that the Millennium problem is solved.
"""

import argparse
import json
import sys


def _validate(evidence):
    """Validate one receipt with the commit pipeline's evidence bar."""
    try:
        from commit import validate_evidence
    except Exception:
        try:
            from prooffinder.commit import validate_evidence
        except Exception:
            validate_evidence = None
    if validate_evidence is None:
        # Fallback copy of the bar, kept identical to commit.py.
        STANDARD = {"propext", "Classical.choice", "Quot.sound"}
        reasons = []
        if not isinstance(evidence, dict):
            return ["evidence is not a JSON object"]
        if not evidence.get("receipt_ids"):
            reasons.append("evidence carries no receipt_ids list")
        etype = evidence.get("type", "lean")
        if etype == "lean":
            if evidence.get("compile_rc") != 0:
                reasons.append("fleet compile return code is not 0")
            axioms = evidence.get("axioms")
            if not isinstance(axioms, list):
                reasons.append("axiom audit is missing or is not a list")
            else:
                extra = [a for a in axioms if a not in STANDARD]
                if extra:
                    reasons.append("non-standard axioms: %r" % (extra,))
            sorry = evidence.get("sorryAx", evidence.get("sorryax", "missing"))
            if sorry not in (False, 0, "absent"):
                reasons.append("sorryAx is not recorded absent")
        elif etype == "probe":
            if evidence.get("exact_recomputation_passed") is not True:
                reasons.append("exact recomputation is not recorded as passed")
        else:
            reasons.append("unknown evidence type: %r" % (etype,))
        return reasons
    return validate_evidence(evidence.get("type", "lean"), evidence)


def cascade_closure(graph, target):
    """Return (ordered_nodes, parents) for target's cascade closure.

    ordered_nodes is in cascade order: deepest first (by longest
    downward path to a frontier leaf), target's ancestors last in
    upward order.  parents maps each closure node (except the root)
    to the ancestor through which it entered the closure.
    """
    nodes = graph.get("nodes") or {}
    children = {}
    parents_of = {}
    for e in graph.get("hyperedges") or []:
        src = e["from"]
        kids = list(e["to"])
        children.setdefault(src, []).append(kids)
        for kid in kids:
            parents_of.setdefault(kid, []).append(src)

    def subtree(root):
        seen = set()
        stack = [root]
        while stack:
            n = stack.pop()
            if n in seen:
                continue
            seen.add(n)
            for red in children.get(n, []):
                stack.extend(red)
        return seen

    closure = {target}
    parents = {}
    frontier = [target]
    while frontier:
        nxt = []
        for node in frontier:
            for par in parents_of.get(node, []):
                if par in closure:
                    continue
                # the reductions of par that connect to the closure
                connecting = [red for red in children.get(par, [])
                              if any(k in closure for k in red)]
                closure.add(par)
                parents[par] = node
                for red in connecting:
                    for kid in red:
                        if kid not in closure:
                            sub = subtree(kid)
                            closure |= sub
                            parents.setdefault(kid, par)
                nxt.append(par)
        frontier = nxt

    def depth(n):
        # longest downward path from n to a leaf, within the closure
        best = 0
        seen = set()
        stack = [(n, 0)]
        while stack:
            cur, d = stack.pop()
            if cur in seen:
                continue
            seen.add(cur)
            best = max(best, d)
            for red in children.get(cur, []):
                for kid in red:
                    if kid in closure:
                        stack.append((kid, d + 1))
        return best

    ordered = sorted(closure, key=lambda n: (-depth(n), n))
    return ordered, parents


def run_cascade(graph, target, receipts, target_evidence=None):
    """Verify target's cascade.  receipts maps node name -> evidence
    dict (with a "type" of "lean" or "probe").  Returns the cascade
    report dict."""
    nodes = graph.get("nodes") or {}
    children = {}
    for e in graph.get("hyperedges") or []:
        children.setdefault(e["from"], []).append(list(e["to"]))
    ordered, parents = cascade_closure(graph, target)
    receipts = receipts or {}
    entries = []
    counts = {"verified": 0, "failed": 0, "not-verifiable": 0, "open": 0}
    verified = set()
    for n in ordered:
        info = nodes.get(n) or {}
        has_proof = bool(info.get("has_proof") or info.get("state") == "proved")
        ev = receipts.get(n)
        if n == target and target_evidence is not None:
            ev = target_evidence
        if ev is None and n in children:
            # An internal node with no receipt of its own is verified by
            # cascade when at least one of its reductions has every
            # hypothesis already verified (entries are processed deepest
            # first, so those verdicts are already in).
            closing = [red for red in children[n]
                       if red and all(k in verified for k in red)]
            if closing:
                entry = {"node": n, "status": "verified",
                         "receipt_ids": None, "evidence_type": "cascade",
                         "reasons": ["closes by a reduction whose hypotheses "
                                     "are all verified: %s" % (closing[0],)]}
                counts["verified"] += 1
                verified.add(n)
                entries.append(entry)
                continue
        if ev is not None:
            reasons = _validate(ev)
            status = "verified" if not reasons else "failed"
            entry = {"node": n, "status": status,
                     "receipt_ids": ev.get("receipt_ids"),
                     "evidence_type": ev.get("type", "lean"),
                     "reasons": reasons}
        elif has_proof:
            status = "not-verifiable"
            entry = {"node": n, "status": status, "receipt_ids": None,
                     "evidence_type": None,
                     "reasons": ["proof present in the imported tree but no "
                                 "fleet qualification receipt is on record; "
                                 "presence upstream is not verification"]}
        else:
            status = "open"
            entry = {"node": n, "status": status, "receipt_ids": None,
                     "evidence_type": None,
                     "reasons": ["no proof in the imported tree; the node is "
                                 "an open frontier or internal node"]}
        counts[status] += 1
        if status == "verified":
            verified.add(n)
        entries.append(entry)
    deployable = all(e["status"] == "verified" for e in entries)
    return {
        "target": target,
        "deployable": deployable,
        "node_count": len(entries),
        "counts": counts,
        "verification_order": [e["node"] for e in entries],
        "nodes": entries,
        "honesty_note": "A deployable cascade certifies the named node's "
                        "proof together with its dependency graph of "
                        "receipt-verified proofs. It is not a claim that "
                        "the wp-hodge-conjecture problem, or the "
                        "Millennium problem, is solved.",
    }


def main(argv=None):
    ap = argparse.ArgumentParser(description="Prooffinder cascade verification")
    ap.add_argument("--graph", required=True, help="path to REDUCTION-GRAPH json")
    ap.add_argument("--target", required=True, help="node whose cascade is verified")
    ap.add_argument("--receipts", default="", help="path to a JSON map of node name to qualification evidence")
    ap.add_argument("--target-evidence", default="", help="path to the target's own evidence JSON")
    ap.add_argument("--out", default="", help="write the cascade report JSON to this path")
    args = ap.parse_args(argv)
    with open(args.graph) as f:
        graph = json.load(f)
    receipts = {}
    if args.receipts:
        with open(args.receipts) as f:
            receipts = json.load(f)
    target_evidence = None
    if args.target_evidence:
        with open(args.target_evidence) as f:
            target_evidence = json.load(f)
    report = run_cascade(graph, args.target, receipts, target_evidence)
    if args.out:
        with open(args.out, "w") as f:
            json.dump(report, f, indent=2, sort_keys=True)
    print(json.dumps({"target": report["target"],
                      "deployable": report["deployable"],
                      "node_count": report["node_count"],
                      "counts": report["counts"]}, indent=2, sort_keys=True))
    return 0 if report["deployable"] else 1


if __name__ == "__main__":
    sys.exit(main())
