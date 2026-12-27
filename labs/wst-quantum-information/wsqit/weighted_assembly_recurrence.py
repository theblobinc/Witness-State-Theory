"""Repeated exact transport around one declared closed assembly path.

No automatic inverse, branching schedule, or physical dynamics is inferred.
The orbit tracks full canonical germs at a fixed concrete root.
"""
from fractions import Fraction
import sympy as s
from .weighted_assembly_paths import AssemblyPaths,MAX_HOPS
from .weighted_face_transport import relation
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _q,_w
from .weighted_functional_identity import raw
from .edge_transport import pullback
from .wst_scalar import pack

MAX_ROUNDS=32

def recurrence(net,steps,max_rounds=MAX_ROUNDS):
    if type(net) is not AssemblyPaths or type(steps) is not tuple or not 1<=len(steps)<=MAX_HOPS:
        raise ValueError("declared bounded assembly path required")
    if type(max_rounds) is not int or not 1<=max_rounds<=MAX_ROUNDS:
        raise ValueError("round budget")
    # Validate continuity and compute the exact one-round transport evidence.
    one=net.path(steps)
    if not one["closed"]:raise ValueError("closed concrete port required")
    root=net.hops[steps[0]][0]
    initial=net.witness(root)
    carried=initial
    # Keep full canonical bytes, not just digest equality.
    seen={raw(_w(initial)):0}
    history=[{"round":pack("Z",0),"germ":_w(initial),
              "relative_to_initial":relation(MultivariateWitness(0,initial.point))}]
    first=None; period=None; status="round-budget-exhausted"
    for i in range(1,max_rounds+1):
        for h in steps:
            u,v,M,a,b=net.hops[h]
            carried,_=pullback(carried,net.witness(v),M,a,b)
        obj=_w(carried)
        r=MultivariateWitness(carried.expr-initial.expr,initial.point)
        history.append({"round":pack("Z",i),"germ":obj,"relative_to_initial":relation(r)})
        key=raw(obj)
        if key in seen:
            first=seen[key];period=i-first
            status="fixed-point" if period==1 else "periodic"
            break
        seen[key]=i
    return {"profile":"wsqit-assembly-functional-recurrence/v1",
            "one_round":one,"status":status,"history":history,
            "first":None if first is None else pack("Z",first),
            "period":None if period is None else pack("Z",period),
            "all_observed_reference_collapses_fixed":all(h["relative_to_initial"]["collapse_match"] for h in history)}
