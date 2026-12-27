"""Bounded exact rooted cycle audit of explicitly declared assembly paths.

Topology is face-local, not inferred from the incidence quotient. Every
rooted simple directed cycle is retained; no inverse or physical dynamics
is inferred. Budget exhaustion never certifies completeness.
"""
from collections import defaultdict
from .weighted_assembly_paths import AssemblyPaths,MAX_HOPS
from .weighted_functional_identity import raw

MAX_CYCLES=128
MAX_EXPANSIONS=8192

def enumerate_cycles(net,max_cycles=MAX_CYCLES,max_expansions=MAX_EXPANSIONS):
    if type(net) is not AssemblyPaths:raise ValueError("assembly paths required")
    if type(max_cycles) is not int or not 1<=max_cycles<=MAX_CYCLES:
        raise ValueError("cycle budget")
    if type(max_expansions) is not int or not 1<=max_expansions<=MAX_EXPANSIONS:
        raise ValueError("expansion budget")
    adj=defaultdict(list);vertices=set()
    for h,(a,b,*_) in sorted(net.hops.items()):
        adj[a].append((h,b));vertices.update((a,b))
    result=[];work=0
    for root in sorted(vertices):
        def walk(u,seen,path):
            nonlocal work
            for hop,v in adj[u]:
                work+=1
                if work>max_expansions:
                    raise ValueError("cycle expansion budget exhausted; no complete audit")
                if v==root:
                    if len(path)>=MAX_HOPS or len(result)>=max_cycles:
                        raise ValueError("cycle bound exceeded; no complete audit")
                    result.append(path+(hop,))
                elif v not in seen:
                    if len(path)+1>=MAX_HOPS:
                        raise ValueError("path bound reached; no complete audit")
                    walk(v,seen|{v},path+(hop,))
        walk(root,{root},())
    return tuple(sorted(result))

def audit(net,max_cycles=MAX_CYCLES,max_expansions=MAX_EXPANSIONS):
    cycles=enumerate_cycles(net,max_cycles,max_expansions)
    rows=[net.path(c) for c in cycles]
    if not all(r["closed"] for r in rows):raise ArithmeticError("cycle continuity")
    # Bind all declarations, including those outside discovered cycles.
    from .multivariate_wire import _q
    import sympy as s
    import hashlib
    declarations=[{"hop":k,"source":a.record(),"target":b.record(),
                   "matrix":[[_q(s.Rational(v)) for v in row] for row in M],
                   "scale":_q(s.Rational(alpha)),"offset":_q(s.Rational(beta))}
                  for k,(a,b,M,alpha,beta) in sorted(net.hops.items())]
    if not hasattr(net,"_assembly_signature"):net._assembly_signature=net.assembly.signature()
    binding={"assembly":net._assembly_signature,"declarations":declarations}
    return {"profile":"wsqit-assembly-rooted-cycle-audit/v1",
            "scope":"all-rooted-simple-directed-port-cycles-in-completed-bounded-search",
            "declaration_signature":hashlib.sha256(raw(binding)).hexdigest(),
            **binding,"has_cycles":bool(rows),"cycles":rows,
            "all_maps_identity":all(r["identity_map"] for r in rows),
            "all_starting_germs_fixed":all(r["loop_relation"]["functional_match"] for r in rows),
            "all_reference_collapses_fixed":all(r["loop_relation"]["collapse_match"] for r in rows)}
