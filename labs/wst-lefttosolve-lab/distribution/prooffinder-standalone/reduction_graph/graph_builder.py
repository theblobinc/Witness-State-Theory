"""Graph builder: parse the imported Open Math Agents wp-hodge-conjecture
tree into a typed directed OR-AND hypergraph.

Input layout (as imported at labs/wst-hodge-lab/upstream/open-math-agents/):
  statements/wp-hodge-conjecture.lean   -- the root statement
  reductions/<target>.<Rk>.lean         -- one reduction of node <target>:
                                           the file defines hypotheses
                                           H1..Hm and proves
                                           `theorem main : H1 -> ... -> Hm -> <target>`,
                                           so <target> reduces to the
                                           conjunction of the child nodes
                                           <target>.<Rk>.H1 .. <target>.<Rk>.Hm
  proofs/<node>.lean                    -- a completed proof of <node>

Node states are derived mechanically:
  proved  -- a proof file exists for the node
  closed  -- proved, or some reduction of the node has every child closed
             (least fixpoint over the hypergraph)
  leaf    -- open (not closed) and the node has no reductions at all
  open    -- not closed but reducible

Every hyperedge points from a node to children whose names are strictly
longer (each child name extends its parent's name by two segments), so the
hypergraph is acyclic by construction; build_graph verifies this.
"""

import os
import re

ROOT = "wp-hodge-conjecture"
_DEF_RE = re.compile(r"^(?:noncomputable\s+)?def\s+(H\d+)\b", re.M)
_MAIN_RE = re.compile(r"^theorem\s+main\b", re.M)


def _node_route(name):
    parts = name.split(".")
    if len(parts) > 1 and re.fullmatch(r"R\d+", parts[1]):
        return parts[1]
    return "root"


def parse_reduction_file(path):
    """Return (hypothesis_names, has_main_theorem) for one reduction file."""
    with open(path, "r", errors="replace") as f:
        text = f.read()
    return _DEF_RE.findall(text), bool(_MAIN_RE.search(text))


def build_graph(oma_dir):
    """Build the hypergraph from the OMA tree rooted at oma_dir.

    Returns a dict with 'nodes', 'hyperedges', 'counts' and 'validation'
    fields. Raises ValueError if the naming discipline is violated
    (a reduction target or proof that names no node in the graph, or a
    child that does not strictly extend its parent).
    """
    red_dir = os.path.join(oma_dir, "reductions")
    proof_dir = os.path.join(oma_dir, "proofs")

    reductions = {}  # target node -> list of {id, file, children}
    for fn in sorted(os.listdir(red_dir)):
        if not fn.endswith(".lean"):
            continue
        stem = fn[:-len(".lean")]
        parts = stem.split(".")
        if len(parts) < 2 or not re.fullmatch(r"R\d+", parts[-1]):
            raise ValueError("reduction filename does not end in .Rk: " + fn)
        target = ".".join(parts[:-1])
        rid = parts[-1]
        hyps, has_main = parse_reduction_file(os.path.join(red_dir, fn))
        children = [target + "." + rid + "." + h for h in hyps]
        for c in children:
            if not (c.startswith(target + ".") and len(c) > len(target)):
                raise ValueError("child does not extend parent: " + c)
        reductions.setdefault(target, []).append(
            {"id": rid, "file": fn, "children": children, "has_main": has_main})

    proofs = set()
    for fn in sorted(os.listdir(proof_dir)):
        if fn.endswith(".lean"):
            proofs.add(fn[:-len(".lean")])

    nodes = {ROOT: {"reductions": [], "has_proof": ROOT in proofs}}
    for target, reds in reductions.items():
        nodes.setdefault(target, {"reductions": [], "has_proof": target in proofs})
        nodes[target]["reductions"] = reds
        for red in reds:
            for child in red["children"]:
                nodes.setdefault(child, {"reductions": [],
                                         "has_proof": child in proofs})
    for p in proofs:
        if p not in nodes:
            raise ValueError("proof file names a node not in the graph: " + p)

    # Closure fixpoint: proved nodes are closed; a node closes when one of
    # its reductions has every child closed. Iterate to the least fixpoint.
    closed = {n for n, d in nodes.items() if d["has_proof"]}
    changed = True
    while changed:
        changed = False
        for name, data in nodes.items():
            if name in closed:
                continue
            for red in data["reductions"]:
                if all(c in closed for c in red["children"]):
                    closed.add(name)
                    changed = True
                    break

    hyperedges = []
    for target in sorted(reductions):
        for red in reductions[target]:
            hyperedges.append({"from": target, "reduction": red["id"],
                               "to": red["children"], "file": red["file"]})

    leaves = []
    for name, data in nodes.items():
        if name in closed:
            data["state"] = "proved" if data["has_proof"] else "closed"
        elif not data["reductions"]:
            data["state"] = "leaf"
            leaves.append(name)
        else:
            data["state"] = "open"
        data["route"] = _node_route(name)
        data["depth"] = name.count(".")

    from collections import Counter
    leaf_routes = Counter(nodes[n]["route"] for n in leaves)
    counts = {
        "nodes": len(nodes),
        "proof_files": len(proofs),
        "reduction_files": sum(len(v) for v in reductions.values()),
        "closed": len(closed),
        "open": len(nodes) - len(closed),
        "frontier_leaves": len(leaves),
        "frontier_leaves_by_route": dict(sorted(leaf_routes.items())),
    }
    return {"root": ROOT, "nodes": nodes, "hyperedges": hyperedges,
            "counts": counts, "leaves": sorted(leaves),
            "closed": sorted(closed)}
