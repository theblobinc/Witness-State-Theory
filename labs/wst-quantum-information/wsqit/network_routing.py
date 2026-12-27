"""Bounded deterministic route selection and conflict localization.
Only declared rules are used. Cycle participation is evidence, not blame.
A route is evaluated from its original witness without replacing intermediate
outputs. Selection is among examined candidates, not all possible walks.
"""
import json,hashlib
from collections import Counter,deque
from .network_audit import audit,verify as verify_audit,key,edge,MAX_RULES
from .network_transport import Network,Port,_port,_uport,_ustep,MAX_STEPS
from .edge_witness import _raw
from .wst_scalar import pack,unpack
PROFILE="WSQIT-functional-route-selection-v1"
LIMIT=32_000_000
def z(n):return pack("Z",n)
def pairkey(pair):return tuple(map(key,pair))
def _edgeobj(e):return [_port(p) for p in e]
def _pair(step):return (_uport(step["source"]),_uport(step["target"]))
def conflict_sets(o):
    """Nonidentity completed loops only, with directional rule membership."""
    conflicts=[]
    for kind,rows in (("roundtrip",o["roundtrips"]),("fundamental-cycle",o["fundamental_cycles"])):
        for i,row in enumerate(rows,1):
            for direction in ("forward","reverse"):
                v=row[direction]
                if v["status"]!="verified" or v["path"]["loop"]=="identity-map":continue
                pairs=frozenset(_pair(t["step"]) for t in v["path"]["trace"])
                conflicts.append((kind,i,direction,pairs,v["path"]["loop"]))
    return conflicts

def localize(o):
    cs=conflict_sets(o);counts=Counter(p for _,_,_,ps,_ in cs for p in ps)
    common=set.intersection(*(set(ps) for _,_,_,ps,_ in cs)) if cs else set()
    # Greedy hitting set, deterministic, no optimality or fault claim.
    remaining=[set(ps) for _,_,_,ps,_ in cs];review=[]
    while remaining:
        c=Counter(p for ps in remaining for p in ps)
        p=min(c,key=lambda p:(-c[p],pairkey(p)));review.append(p)
        remaining=[ps for ps in remaining if p not in ps]
    return {"conflicts":[{"kind":k,"ordinal":z(i),"direction":d,"loop":l,"rules":[_edgeobj(p) for p in sorted(ps,key=pairkey)]} for k,i,d,ps,l in cs],
      "participation":[{"rule":_edgeobj(p),"count":z(n)} for p,n in sorted(counts.items(),key=lambda v:(-v[1],pairkey(v[0])))],
      "common_candidates":[_edgeobj(p) for p in sorted(common,key=pairkey)],
      "greedy_review_set":[_edgeobj(p) for p in review],"interpretation":"participation-not-fault-attribution"}

def select(bundle,rules,start,end,max_candidates=8,max_expansions=512):
    net=Network(bundle)
    au=json.loads(audit(bundle,rules))
    return _select(net,au,start,end,max_candidates,max_expansions,PROFILE)

def _select(net,au,start,end,max_candidates,max_expansions,profile):
    if type(max_candidates) is not int or not 1<=max_candidates<=32 or type(max_expansions) is not int or not 1<=max_expansions<=4096:raise ValueError("search bounds")
    if start==end:raise ValueError("distinct route endpoints required; use loop audit for closed paths")
    net.locate(start);net.locate(end)
    loc=localize(au)
    steps={_pair(r["step"]):_ustep(r["step"]) for r in au["rules"]}
    risks=Counter(p for _,_,_,ps,_ in conflict_sets(au) for p in ps)
    adj={}
    for p,q in steps:adj.setdefault(p,[]).append(q)
    for p in adj:adj[p].sort(key=key)
    queue=deque([(start,)]);attempts=[];expanded=0;length_limited=False
    while queue and len(attempts)<max_candidates and expanded<max_expansions:
        route=queue.popleft();expanded+=1
        if route[-1]==end:
            pairs=tuple(zip(route,route[1:]))
            path,_=net.path(tuple(steps[p] for p in pairs))
            rel=path["endpoint_comparison"]
            rank=0 if rel["kind"]=="identical-function" else 1 if rel["reference_agreement"]=="agrees" else 2
            risk=sum(risks[p] for p in pairs)
            attempts.append((rank,risk,len(pairs),tuple(map(key,route)),path))
            continue
        for q in adj.get(route[-1],()):
            if q in route:continue
            if len(route)-1>=MAX_STEPS:length_limited=True;continue
            queue.append(route+(q,))
    complete=not queue and not length_limited
    attempts.sort(key=lambda a:a[:4])
    rows=[{"endpoint_rank":("functional-match","reference-only-match","reference-disagreement")[rank],"cycle_participation":z(risk),"hops":z(hops),"path":path} for rank,risk,hops,_,path in attempts]
    return _raw({"profile":profile,"audit":au,"start":_port(start),"end":_port(end),
      "bounds":{"candidates":z(max_candidates),"expansions":z(max_expansions)},
      "expanded":z(expanded),"search_scope":"all-simple-paths-examined" if complete else "bounded-partial-search",
      "selection_policy":"functional-agreement-then-cycle-participation-then-hops-then-canonical-route",
      "status":"candidate-selected" if rows else "unreachable-in-declared-graph" if complete else "no-candidate-within-bounds",
      "conflict_localization":loc,"candidates":rows,"selected":"first-candidate" if rows else "Absent"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE:raise ValueError("profile")
        au=o["audit"]
        b=_raw(au["bundle"]);rules=tuple(_ustep(t["step"]) for t in au["rules"])
        expected=select(b,rules,_uport(o["start"]),_uport(o["end"]),unpack(o["bounds"]["candidates"],"Z"),unpack(o["bounds"]["expansions"],"Z"))
        if expected!=raw:raise ValueError("noncanonical routing evidence")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid routing record") from e
