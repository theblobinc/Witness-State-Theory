"""Synchronous conservative recurrent coefficient carry with exact state equality.

Modern extension of the APM-inspired weighted carry profile. A full state
includes accumulated sink overflow. A repeated digest is never used as proof
of recurrence. Decoded integer arithmetic, native wire for evidence.
"""
from collections import defaultdict
import sympy as s
from .weighted_network import WeightedNetwork
from .weighted_carry_dag import Position,Route
from .weighted_radix import coefficients,polynomial
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _w
from .wst_scalar import pack

MAX_ROUNDS=128

def recurrent(net,positions,routes,max_rounds=MAX_ROUNDS):
    if type(net) is not WeightedNetwork or type(positions) is not tuple or type(routes) is not tuple:
        raise ValueError("network declarations")
    if type(max_rounds) is not int or not 1<=max_rounds<=MAX_ROUNDS:
        raise ValueError("round budget")
    if len(positions)!=len(net.faces) or len(routes)>len(net.links):
        raise ValueError("network bounds")
    pos={}
    for p in positions:
        if type(p) is not Position or p.face not in net.faces or p.face in pos:
            raise ValueError("position identity")
        pos[p.face]=p
    keys=tuple(sorted(pos))
    point=net.faces[keys[0]].point
    if any(p.point!=point for p in net.faces.values()):
        raise ValueError("common parameter point")
    xs=net.faces[keys[0]].vertices[0].witness.variables
    out=defaultdict(list); used=set()
    for r in routes:
        if type(r) is not Route or r.link not in net.links or r.link in used:
            raise ValueError("unique declared route")
        used.add(r.link); l=net.links[r.link]; e=l.seam
        if s.Matrix(e.matrix)!=s.eye(len(point)) or e.scale!=1 or e.offset!=0:
            raise ValueError("identity carry map required")
        out[l.source].append((r.link,l.target,r.multiplier))
    for k in keys:
        if out[k] and sum(pos[t].place*m for _,t,m in out[k])!=pos[k].place*pos[k].radix:
            raise ValueError("nonconservative route")
        out[k].sort()
    sinks=tuple(k for k in keys if not out[k])
    state={k:coefficients(net.faces[k].observable().expr,xs) for k in keys}
    overflow={k:{} for k in sinks}
    nonnegative=all(v>=0 for d in state.values() for v in d.values())
    def add(a,b,m=1):
        d=dict(a)
        for k,v in b.items():
            d[k]=d.get(k,0)+m*v
            if not d[k]:del d[k]
        return coefficients(polynomial(d,xs),xs)
    def total(st,ov):
        # Accumulate exactly; global value need not fit individual cell limits.
        return s.expand(sum(pos[k].place*polynomial(st[k],xs) for k in keys)+
                        sum(pos[k].place*pos[k].radix*polynomial(ov[k],xs) for k in sinks))
    initial=total(state,overflow)
    def key(st,ov):
        return tuple(tuple(sorted(st[k].items())) for k in keys)+tuple(tuple(sorted(ov[k].items())) for k in sinks)
    def wire(d):return _w(MultivariateWitness(polynomial(d,xs),point))
    def snapshot(st,ov,i):
        return {"round":pack("Z",i),"cells":[{"face":k,"value":wire(st[k])} for k in keys],
                "overflow":[{"face":k,"value":wire(ov[k])} for k in sinks]}
    seen={key(state,overflow):0}
    history=[snapshot(state,overflow,0)]
    status="round-budget-exhausted"; period=None; first=None
    for i in range(1,max_rounds+1):
        digits={}; carries={}
        for k in keys:
            d={}; q={}
            for m,v in state[k].items():
                a,b=divmod(v,pos[k].radix)
                if b:d[m]=b
                if a:q[m]=a
            digits[k]=d; carries[k]=q
        if not any(carries.values()):
            status="quiescent"; first=i-1; period=1
            break
        nxt={k:dict(digits[k]) for k in keys}
        for k in keys:
            for _,t,m in out[k]:
                nxt[t]=add(nxt[t],carries[k],m)
            if k in sinks:
                overflow[k]=add(overflow[k],carries[k])
        if total(nxt,overflow)!=initial:
            raise ArithmeticError("recurrent conservation")
        history.append(snapshot(nxt,overflow,i))
        state=nxt
        sig=key(state,overflow)
        if sig in seen:
            first=seen[sig]; period=i-first
            status="active-fixed-point" if period==1 else "periodic"
            break
        seen[sig]=i
    # A last-round normalized state may not yet have had its next tick checked.
    if status=="round-budget-exhausted" and all(0<=v<pos[k].radix for k in keys for v in state[k].values()):
        status="quiescent"; first=len(history)-1; period=1
    return {"profile":"wsqit-weighted-recurrent-carry/v1",
            "network_signature":net.signature(),
            "positions":[{"face":k,"place":pack("Z",pos[k].place),"radix":pack("Z",pos[k].radix)} for k in keys],
            "routes":[{"link":r.link,"multiplier":pack("Z",r.multiplier)} for r in sorted(routes,key=lambda r:r.link)],
            "status":status,"nonnegative_initial_coefficients":nonnegative,
            "first":None if first is None else pack("Z",first),
            "period":None if period is None else pack("Z",period),
            "history":history,"conservation":"exact-every-completed-round"}
