#!/usr/bin/env python3
"""Supply-Remainder Cascade DAG (Tier 1, cross-lab #4).

Parses a FRONTIER_PASS file's F<rev>.<n> fence entries into a DAG of
supply-form remainders: each fence is a node; an edge A -> B means
discharging A's missing witness is referenced by / feeds B (B's text
mentions A's T-item or fence id). Nodes are ranked by downstream
discharge count (number of nodes reachable downstream), which is the
order Rev frontier generation should attack them in.

Usage:
  supply_dag.py FRONTIER_PASS.md [--out DAG.json]
  supply_dag.py --self-test
Exit: 0 ok, 3 input unreadable / no fences found.
MIT, (c) Us.
"""
import json, re, sys
from pathlib import Path

FENCE_RE = re.compile(r"^-\s+(F\d+\.\d+)\s+\((T\d+\.\d+)\)\s*(.*)$", re.M)
REF_RE = re.compile(r"\b(T\d+\.\d+|F\d+\.\d+)\b")
SUPPLY_MARKERS = ("supply", "Absent", "not supplied", "unsupplied", "no physical supply")

def parse(text):
    nodes = {}
    for fid, tid, rest in FENCE_RE.findall(text):
        nodes[fid] = {"id": fid, "tier_item": tid,
                      "is_supply_remainder": any(m in rest for m in SUPPLY_MARKERS),
                      "summary": rest.strip()[:240], "refs": sorted(set(REF_RE.findall(rest)))}
    by_tier = {n["tier_item"]: n["id"] for n in nodes.values()}
    edges = {}
    for n in nodes.values():
        out = set()
        for r in n["refs"]:
            tgt = r if r in nodes else by_tier.get(r)
            if tgt and tgt != n["id"]:
                out.add(tgt)
        edges[n["id"]] = sorted(out)
    # downstream discharge count = reachable set size following edges reversed:
    # discharging X helps every node that (transitively) references X.
    rev = {k: set() for k in nodes}
    for src, tgts in edges.items():
        for t in tgts:
            rev[t].add(src)
    def reach(start, graph):
        seen, stack = set(), [start]
        while stack:
            cur = stack.pop()
            for nxt in graph.get(cur, ()):
                if nxt not in seen:
                    seen.add(nxt); stack.append(nxt)
        return seen
    for n in nodes.values():
        n["downstream_discharge"] = len(reach(n["id"], rev))
        n["feeds"] = sorted(reach(n["id"], rev))
    ranked = sorted(nodes.values(), key=lambda n: (-n["downstream_discharge"], n["id"]))
    return {"node_count": len(nodes),
            "supply_remainder_count": sum(1 for n in nodes.values() if n["is_supply_remainder"]),
            "edges": edges, "ranked": ranked}

def self_test():
    sample = ("- F1.1 (T1.1) supply-form remainder, unsupplied: needs T1.2 done.\n"
              "- F1.2 (T1.2) a plain fence, fully discharged.\n"
              "- F1.3 (T1.3) records Absent; depends on F1.1 and T1.2.\n")
    d = parse(sample)
    assert d["node_count"] == 3 and d["supply_remainder_count"] == 2, d
    top = d["ranked"][0]
    assert top["id"] in ("F1.1", "F1.2") and top["downstream_discharge"] >= 1, top
    print("self-test PASS:", d["node_count"], "nodes,", d["supply_remainder_count"], "supply remainders")
    return 0

if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    if len(sys.argv) < 2:
        print("usage: supply_dag.py FRONTIER_PASS.md [--out DAG.json]"); sys.exit(3)
    p = Path(sys.argv[1])
    try:
        text = p.read_text()
    except OSError as e:
        print(f"unreadable: {e}"); sys.exit(3)
    d = parse(text)
    if d["node_count"] == 0:
        print("no fences found"); sys.exit(3)
    d["source"] = str(p)
    out = Path(sys.argv[sys.argv.index("--out") + 1]) if "--out" in sys.argv else None
    payload = json.dumps(d, indent=1)
    if out:
        out.write_text(payload)
    print(f"nodes={d['node_count']} supply_remainders={d['supply_remainder_count']}")
    for n in d["ranked"][:10]:
        print(f"  {n['id']} ({n['tier_item']}) downstream={n['downstream_discharge']} supply={n['is_supply_remainder']}")
    sys.exit(0)
