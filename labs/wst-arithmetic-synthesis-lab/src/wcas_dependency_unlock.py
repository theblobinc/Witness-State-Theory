#!/usr/bin/env python3
"""Exact DAG reattempt eligibility; never infers proof qualification.

Input: {"dependencies": {"node": ["upstream", ...]}, "status":
{"node": "primary_failed"|"cascade_failed"|"qualified"|"unknown"}}.
Every named node must have a dependency entry and status. A qualified artifact
is trusted as a verified cached boundary, so its ancestors are not traversed.
"""
import argparse
import json
from collections import defaultdict
from functools import lru_cache
from itertools import combinations


def analyze(doc):
    dep = doc["dependencies"]
    status = doc["status"]
    nodes = set(dep)
    if nodes != set(status):
        raise ValueError("dependency and status key sets differ")
    if any(v not in nodes for a in dep.values() for v in a):
        raise ValueError("unrecorded dependency: do not assume success")
    allowed = {"primary_failed", "cascade_failed", "qualified", "unknown"}
    if set(status.values()) - allowed:
        raise ValueError("unsupported status")
    visiting = set()

    @lru_cache(None)
    def must_clear(u):
        if u in visiting:
            raise ValueError("dependency cycle: obtain a qualified DAG first")
        if status[u] == "qualified":
            return frozenset(), frozenset()
        visiting.add(u)
        roots = {u} if status[u] == "primary_failed" else set()
        unknown = {u} if status[u] == "unknown" else set()
        for v in dep[u]:
            r, x = must_clear(v)
            roots.update(r)
            unknown.update(x)
        if status[u] == "cascade_failed" and not roots and not unknown:
            unknown.add(u)  # ledger says blocked but supplies no actual root
        visiting.remove(u)
        return frozenset(roots), frozenset(unknown)

    # Validate all recorded edges even if cached qualified boundaries exist.
    seen, active = set(), set()
    def dag(u):
        if u in active:
            raise ValueError("dependency cycle")
        if u in seen:
            return
        active.add(u)
        for v in dep[u]:
            dag(v)
        active.remove(u)
        seen.add(u)
    for u in sorted(nodes):
        dag(u)

    cascades = {u: must_clear(u) for u in sorted(nodes)
                if status[u] == "cascade_failed"}
    primaries = sorted(u for u in nodes if status[u] == "primary_failed")
    known = {u:r for u,(r,x) in cascades.items() if not x}

    def eligible(fixed):
        return sorted(u for u,r in known.items() if r and r <= fixed)

    singles = []
    for p in primaries:
        alone = eligible({p})
        singles.append({"root":p, "eligible_count":len(alone),
                        "eligible":alone,
                        "affected_count":sum(p in r for r in known.values())})
    singles.sort(key=lambda x:(-x["eligible_count"],-x["affected_count"],x["root"]))
    pairs = []
    for a,b in combinations(primaries,2):
        both=eligible({a,b})
        extra=set(both)-set(eligible({a}))-set(eligible({b}))
        if both:
            pairs.append({"roots":[a,b],"eligible_count":len(both),
                          "joint_only_count":len(extra)})
    pairs.sort(key=lambda x:(-x["eligible_count"],-x["joint_only_count"],x["roots"]))
    return {"scope":"reattempt eligibility assuming stated primary repairs; not proof closure",
            "primary_count":len(primaries),"cascade_count":len(cascades),
            "known_cascade_count":len(known),
            "unknown_cascades":{u:sorted(x) for u,(r,x) in cascades.items() if x},
            "requirements":{u:sorted(r) for u,r in known.items()},
            "single_root_ranking":singles,"pair_ranking":pairs}


def selftest():
    # Synthetic control only: reproduces the reported histogram, not the real lab DAG.
    dep={}; status={}
    for j,k in enumerate((43,6,3,2)):
        root=f"p{j}";dep[root]=[];status[root]="primary_failed"
        for i in range(k):
            n=f"c{j}_{i}";dep[n]=[root];status[n]="cascade_failed"
    x=analyze({"dependencies":dep,"status":status})
    assert [r["eligible_count"] for r in x["single_root_ranking"]]==[43,6,3,2]
    dep["joint"]=["p0","p1"];status["joint"]="cascade_failed"
    x=analyze({"dependencies":dep,"status":status})
    assert x["pair_ranking"][0]["joint_only_count"]==1
    assert x["pair_ranking"][0]["eligible_count"]==50
    dep["u"]=[];status["u"]="unknown";dep["unclear"]=["u","p0"];status["unclear"]="cascade_failed"
    x=analyze({"dependencies":dep,"status":status})
    assert x["unknown_cascades"]["unclear"]==["u"]
    dep["p0"]=["joint"]
    try:
        analyze({"dependencies":dep,"status":status})
    except ValueError as e:
        assert "cycle" in str(e)
    else:
        raise AssertionError("cyclic graph admitted")
    return {"tests":4,"passed":4,"control":"synthetic; not real graph replay"}

if __name__ == "__main__":
    p=argparse.ArgumentParser()
    p.add_argument("input",nargs="?")
    p.add_argument("--selftest",action="store_true")
    a=p.parse_args()
    if a.selftest:
        result=selftest()
    else:
        with open(a.input) as f: result=analyze(json.load(f))
    print(json.dumps(result,sort_keys=True,indent=2))
