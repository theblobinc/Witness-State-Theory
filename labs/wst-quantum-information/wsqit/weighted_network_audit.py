"""Bounded rooted directed cycle and path comparison audit for weighted networks.

The existing embedded-mesh audit uses a spanning forest. This separate profile
enumerates simple directed endpoint cycles, including every rooted rotation:
noninvertible rectangular maps can behave differently at different roots.
"""
from collections import defaultdict
import sympy as s
from .weighted_network import WeightedNetwork, MAX_STEPS, relation
from .multivariate_wire import _uw
from .weighted_functional_identity import raw

MAX_CYCLES=128
MAX_EXPANSIONS=8192

def graph(net):
    if type(net) is not WeightedNetwork:
        raise ValueError("weighted network required")
    adj=defaultdict(list)
    ends={}
    for k,l in sorted(net.links.items()):
        e=l.seam
        for j,port in enumerate(("A","B")):
            u=(l.source,e.source_edge[j]); v=(l.target,e.target_edge[j])
            hop=(k,port)
            adj[u].append((hop,v)); adj.setdefault(v,[])
            ends[hop]=(u,v)
    return adj,ends

def endpoints(ends,steps):
    if type(steps) is not tuple or not 1<=len(steps)<=MAX_STEPS:
        raise ValueError("path length")
    if any(type(h) is not tuple or h not in ends for h in steps):
        raise ValueError("unknown hop")
    for a,b in zip(steps,steps[1:]):
        if ends[a][1]!=ends[b][0]:
            raise ValueError("path discontinuity")
    return ends[steps[0]][0],ends[steps[-1]][1]

def compare_paths(net,a,b):
    _,ends=graph(net)
    u,v=endpoints(ends,a)
    if endpoints(ends,b)!=(u,v):
        raise ValueError("comparison requires same concrete endpoints")
    x,y=net.path(a),net.path(b)
    point=net.faces[v[0]].point
    f,g=_uw(x["transported"],point),_uw(y["transported"],point)
    return {"first":x,"second":y,
            "same_affine_map":all(x[k]==y[k] for k in ("matrix","scale","offset")),
            "relation":relation(f,g)}

def rooted_cycles(net,max_cycles=MAX_CYCLES,max_expansions=MAX_EXPANSIONS):
    if type(max_cycles) is not int or not 1<=max_cycles<=MAX_CYCLES:
        raise ValueError("cycle budget")
    if type(max_expansions) is not int or not 1<=max_expansions<=MAX_EXPANSIONS:
        raise ValueError("search budget")
    adj,_=graph(net)
    out=[]; work=0
    # Sort roots by incident semantic hop names, not raw vertex indices.
    roots=sorted(adj,key=lambda u:tuple(h for h,v in adj[u]))
    for root in roots:
        if not adj[root]: continue
        def visit(u,seen,path):
            nonlocal work
            for h,v in adj[u]:
                work+=1
                if work>max_expansions:
                    raise ValueError("cycle search budget exhausted; no complete audit")
                if v==root:
                    if len(path)>=MAX_STEPS or len(out)>=max_cycles:
                        raise ValueError("cycle bound exceeded; no complete audit")
                    out.append(path+(h,))
                elif v not in seen:
                    # Conservatively refuse rather than silently omit long paths.
                    if len(path)+1>=MAX_STEPS:
                        raise ValueError("path bound reached; no complete audit")
                    visit(v,seen|{v},path+(h,))
        visit(root,{root},())
    return tuple(sorted(out))

def audit(net,max_cycles=MAX_CYCLES,max_expansions=MAX_EXPANSIONS):
    cycles=rooted_cycles(net,max_cycles,max_expansions)
    records=[net.path(p) for p in cycles]
    assert all(r["closed"] for r in records)
    return {"profile":"wsqit-weighted-rooted-cycle-audit/v1",
            "network_signature":net.signature(),
            "scope":"all-rooted-simple-directed-endpoint-cycles-within-completed-search",
            "cycles":records,
            "has_cycles":bool(records),
            "all_cycle_maps_identity":all(r["identity_map"] for r in records),
            "all_cycle_germs_fixed":all(r["loop_relation"]["functional_match"] for r in records),
            "all_cycle_collapses_fixed":all(r["loop_relation"]["collapse_match"] for r in records)}
