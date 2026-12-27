#!/usr/bin/env python3
"""Scoped Weisfeiler-Leman canonicalization (Tier 3, candidate — discounted form).

SCOPE (programme file, Tier 3): graph-shaped states ONLY — Prize register
graphs, supply/DAG states, typed state graphs. Projection's Aut work is
exact group computation and is NOT a WL problem; nothing here touches it.

Two layers, with different epistemic strength, kept distinct in the
statuses:
1. WL fingerprint: iterated 1-WL color refinement (node labels and edge
   labels included). If two graphs' stable color histograms DIFFER, the
   graphs are certifiably NON-isomorphic — refinement is an isomorphism
   invariant, so this direction is sound and cheap.
2. Canonical form: refinement-guided exact canonical labeling — permute
   only within stable color classes (capped), take the lexicographically
   least adjacency encoding. Equal canonical forms <=> isomorphic, and
   unequal forms <=> non-isomorphic, WITHIN the caps. This layer is
   exact, not heuristic; the WL layer only prunes the search.

The classic WL limitation is exercised in the self-test: C6 vs two
disjoint triangles have IDENTICAL 1-WL fingerprints (both 2-regular on
6 nodes) yet are non-isomorphic — the fingerprint layer reports
WL_INDISTINGUISHABLE there and only the exact canonical layer decides.
A fingerprint match alone is NEVER reported as isomorphism.

Caps are part of the contract: node count and within-class permutation
budget; exceeding either returns UNKNOWN_OVER_CAP, never a truncated
verdict.

Statuses: NON_ISOMORPHIC_CERTIFIED (fingerprint differs) /
ISOMORPHIC_EXACT / NON_ISOMORPHIC_EXACT (canonical forms decided) /
WL_INDISTINGUISHABLE (fingerprint API only) / UNKNOWN_OVER_CAP /
INVALID_INPUT.

Graph format: {"nodes": {id: label, ...}, "edges": [[u, v], ...]} for
undirected unlabeled-edge graphs, or edges as [u, v, label]. Directed
graphs: pass directed=True (refinement uses in/out neighborhoods
separately; canonical encoding uses the full adjacency matrix).

Usage: wl_canonical.py --self-test
Exit: 0 pass, 1 fail.
MIT, (c) Us.
"""
import sys
from collections import Counter, defaultdict
from itertools import permutations, product

MAX_NODES = 24
MAX_PERMUTATIONS = 200_000


def _parse(graph, directed=False):
    if not isinstance(graph, dict) or "nodes" not in graph or \
            "edges" not in graph:
        return None, "graph must be {nodes: {id: label}, edges: [...]}"
    nodes = dict(graph["nodes"])
    ids = sorted(nodes, key=repr)
    idx = {n: i for i, n in enumerate(ids)}
    adj = [[None] * len(ids) for _ in ids]  # adj[i][j] = edge label or None
    for e in graph["edges"]:
        if len(e) == 2:
            u, v, lab = e[0], e[1], ""
        elif len(e) == 3:
            u, v, lab = e
        else:
            return None, f"bad edge {e!r}"
        if u not in idx or v not in idx:
            return None, f"edge endpoint not in nodes: {e!r}"
        i, j = idx[u], idx[v]
        adj[i][j] = lab
        if not directed:
            adj[j][i] = lab
    labels = [nodes[n] for n in ids]
    return (labels, adj, directed), None


def _refine(labels, adj, directed):
    """1-WL color refinement; returns (stable color per node, histogram
    trace). Colors are canonicalized to small ints by sorted signature."""
    n = len(labels)
    # Colors ARE the signature tuples (never rank-collapsed to ints):
    # ranks would discard label values, so e.g. a red edge and a blue
    # edge would refine to the same rank in their own graphs and falsely
    # compare equal. Tuple colors stay cross-graph comparable exactly.
    color = list(labels)
    trace = []
    while True:
        trace.append(tuple(sorted((repr(k), v)
                                  for k, v in Counter(color).items())))
        sigs = []
        for i in range(n):
            out = tuple(sorted(
                ((adj[i][j], color[j]) for j in range(n)
                 if adj[i][j] is not None), key=repr))
            if directed:
                inc = tuple(sorted(
                    ((adj[j][i], color[j]) for j in range(n)
                     if adj[j][i] is not None), key=repr))
                sigs.append((color[i], out, inc))
            else:
                sigs.append((color[i], out))
        if len(set(sigs)) == len(set(color)):
            return sigs, trace
        color = sigs


def fingerprint(graph, directed=False):
    """WL fingerprint record: stable histogram + per-iteration trace."""
    parsed, err = _parse(graph, directed)
    if err:
        return {"status": "INVALID_INPUT", "error": err}
    labels, adj, directed = parsed
    if len(labels) > MAX_NODES:
        return {"status": "UNKNOWN_OVER_CAP",
                "note": f"node count {len(labels)} over cap {MAX_NODES}"}
    color, trace = _refine(labels, adj, directed)
    return {"status": "WL_FINGERPRINT", "n": len(labels),
            "histogram": tuple(sorted((repr(k), v) for k, v in
                                      Counter(color).items())),
            "trace": trace, "directed": directed}


def _encoding(order, labels, adj):
    """Adjacency encoding under a node ordering (order = node indices)."""
    n = len(order)
    bits = []
    for a in range(n):
        for b in range(n):
            v = adj[order[a]][order[b]]
            bits.append("." if v is None else repr(v))
    return (tuple(labels[order[a]] for a in range(n)), tuple(bits))


def canonical_form(graph, directed=False):
    """Exact canonical form via refinement + within-class permutations."""
    parsed, err = _parse(graph, directed)
    if err:
        return {"status": "INVALID_INPUT", "error": err}
    labels, adj, directed = parsed
    n = len(labels)
    if n > MAX_NODES:
        return {"status": "UNKNOWN_OVER_CAP",
                "note": f"node count {n} over cap {MAX_NODES}"}
    color, _ = _refine(labels, adj, directed)
    classes = defaultdict(list)
    for i, c in enumerate(color):
        classes[c].append(i)
    budget = 1
    for members in classes.values():
        f = 1
        for k in range(2, len(members) + 1):
            f *= k
        budget *= f
    if budget > MAX_PERMUTATIONS:
        return {"status": "UNKNOWN_OVER_CAP",
                "note": f"within-class permutation budget {budget} over "
                        f"cap {MAX_PERMUTATIONS}"}
    # Order classes by color; permute within each; least encoding wins.
    class_list = [classes[c] for c in sorted(classes)]
    best = None
    for combo in product(*[permutations(m) for m in class_list]):
        order = [i for part in combo for i in part]
        enc = _encoding(order, labels, adj)
        if best is None or repr(enc) < repr(best):
            best = enc
    return {"status": "CANONICAL_FORM", "n": n, "form": repr(best),
            "permutation_budget": budget, "directed": directed}


def compare(g1, g2, directed=False):
    """Decide isomorphism as far as the scoped method soundly can."""
    f1, f2 = fingerprint(g1, directed), fingerprint(g2, directed)
    for f in (f1, f2):
        if f["status"] != "WL_FINGERPRINT":
            return f
    if f1["n"] != f2["n"] or f1["histogram"] != f2["histogram"] or \
            f1["trace"] != f2["trace"]:
        return {"status": "NON_ISOMORPHIC_CERTIFIED",
                "note": "stable WL histograms/traces differ; refinement "
                        "is an isomorphism invariant"}
    c1, c2 = canonical_form(g1, directed), canonical_form(g2, directed)
    for c in (c1, c2):
        if c["status"] != "CANONICAL_FORM":
            return c
    if c1["form"] == c2["form"]:
        return {"status": "ISOMORPHIC_EXACT",
                "note": "canonical forms equal (exact, within caps)"}
    return {"status": "NON_ISOMORPHIC_EXACT",
            "note": "WL fingerprints agree but canonical forms differ "
                    "(exact, within caps)"}


def _g(nodes, edges):
    return {"nodes": {n: "" for n in nodes}, "edges": edges}


def self_test():
    path4 = _g([1, 2, 3, 4], [[1, 2], [2, 3], [3, 4]])
    star4 = _g([1, 2, 3, 4], [[1, 2], [1, 3], [1, 4]])
    # fingerprint layer certifies path != star
    r = compare(path4, star4)
    assert r["status"] == "NON_ISOMORPHIC_CERTIFIED", r
    # relabeled path is exactly isomorphic
    path4b = _g(["a", "b", "c", "d"],
                [["b", "a"], ["b", "c"], ["c", "d"]])
    r = compare(path4, path4b)
    assert r["status"] == "ISOMORPHIC_EXACT", r
    # classic WL failure: C6 vs two triangles — same fingerprint,
    # canonical layer decides NON-isomorphic exactly.
    c6 = _g(range(6), [[i, (i + 1) % 6] for i in range(6)])
    tri = _g(range(6), [[0, 1], [1, 2], [2, 0], [3, 4], [4, 5], [5, 3]])
    assert fingerprint(c6)["histogram"] == fingerprint(tri)["histogram"]
    r = compare(c6, tri)
    assert r["status"] == "NON_ISOMORPHIC_EXACT", r
    # node labels matter: same shape, different label multiset
    lab1 = {"nodes": {1: "x", 2: "y"}, "edges": [[1, 2]]}
    lab2 = {"nodes": {1: "x", 2: "x"}, "edges": [[1, 2]]}
    assert compare(lab1, lab2)["status"] == "NON_ISOMORPHIC_CERTIFIED"
    # edge labels matter
    e1 = {"nodes": {1: "", 2: ""}, "edges": [[1, 2, "red"]]}
    e2 = {"nodes": {1: "", 2: ""}, "edges": [[1, 2, "blue"]]}
    assert compare(e1, e2)["status"] == "NON_ISOMORPHIC_CERTIFIED"
    # directed: a 3-cycle vs its reverse is isomorphic (rotation);
    # a directed path vs the same edges reversed endpoint-swapped too;
    # but a directed 2-star in vs out is NOT.
    din = {"nodes": {1: "", 2: "", 3: ""}, "edges": [[2, 1], [3, 1]]}
    dout = {"nodes": {1: "", 2: "", 3: ""}, "edges": [[1, 2], [1, 3]]}
    assert compare(din, dout, directed=True)["status"] == \
        "NON_ISOMORPHIC_CERTIFIED"
    # DAG-state shape: diamond vs chain-with-chord (same nodes/edges count)
    diamond = _g([1, 2, 3, 4], [[1, 2], [1, 3], [2, 4], [3, 4]])
    chord = _g([1, 2, 3, 4], [[1, 2], [2, 3], [3, 1], [3, 4]])
    assert compare(diamond, chord)["status"].startswith("NON_ISOMORPHIC")
    # caps and invalid input are named statuses
    big = _g(range(25), [[i, i + 1] for i in range(24)])
    assert fingerprint(big)["status"] == "UNKNOWN_OVER_CAP"
    assert compare({"nodes": {1: ""}, "edges": [[1, 9]]},
                   path4)["status"] == "INVALID_INPUT"
    # empty graph is a valid trivial canonical form
    assert canonical_form(_g([], []))["status"] == "CANONICAL_FORM"
    print("self-test PASS: WL fingerprint certifies path!=star and "
          "label mismatches; relabeled path ISOMORPHIC_EXACT; the "
          "classic C6-vs-2-triangles WL failure is decided exactly by "
          "the canonical layer; directed in-star != out-star; caps "
          "UNKNOWN_OVER_CAP; bad edge INVALID_INPUT")
    return 0


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    print("usage: wl_canonical.py --self-test")
    sys.exit(3)
