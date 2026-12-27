"""Bounded conservative carry-route discovery with explicit sinks and order.

Search only declared identity-map seams forward in a supplied face order.
APM remains a research reference. No claim of global graph optimization.
"""
from math import gcd
from functools import reduce
import sympy as s
from .weighted_network import WeightedNetwork
from .weighted_carry_dag import Position,Route,MAX_MULTIPLIER,normalize_network

MAX_SEARCH=100000

class SearchExhausted(ValueError):
    """Search did not finish within its declared budget."""

class NoAllocation(ValueError):
    """No exact allocation exists in the declared search scope."""

def allocation(weights,target,budget):
    """First exact nonnegative bounded integer solution in deterministic order."""
    if type(weights) is not tuple or len(weights)>64 or any(type(w) is not int or w<=0 for w in weights):
        raise ValueError("positive weights")
    if type(target) is not int or target<=0 or type(budget) is not list or len(budget)!=1 or type(budget[0]) is not int or budget[0]<1:
        raise ValueError("positive target and budget")
    n=len(weights)
    suffix_gcd=[0]*(n+1); suffix_max=[0]*(n+1)
    for i in range(n-1,-1,-1):
        suffix_gcd[i]=gcd(weights[i],suffix_gcd[i+1])
        suffix_max[i]=weights[i]*MAX_MULTIPLIER+suffix_max[i+1]
    def visit(i,r):
        if budget[0]<=0: raise SearchExhausted("carry allocation search exhausted")
        budget[0]-=1
        if r==0:return (0,)*(n-i)
        if i==n or r<0 or r>suffix_max[i] or r%suffix_gcd[i]:return None
        w=weights[i]
        if i==n-1:
            q,t=divmod(r,w)
            return (q,) if t==0 and q<=MAX_MULTIPLIER else None
        lo=max(0,(r-suffix_max[i+1]+w-1)//w)
        hi=min(MAX_MULTIPLIER,r//w)
        for q in range(hi,lo-1,-1):
            ans=visit(i+1,r-q*w)
            if ans is not None:return (q,)+ans
        return None
    return visit(0,target)

def discover(net,positions,sinks,order=None,max_search=MAX_SEARCH):
    if type(net) is not WeightedNetwork or type(positions) is not tuple or len(positions)!=len(net.faces):
        raise ValueError("network positions")
    if type(sinks) is not tuple or not sinks or any(type(k) is not str for k in sinks) or len(set(sinks))!=len(sinks):
        raise ValueError("explicit unique sink names")
    if type(max_search) is not int or not 1<=max_search<=MAX_SEARCH:
        raise ValueError("search budget")
    pos={}
    for p in positions:
        if type(p) is not Position or p.face not in net.faces or p.face in pos:
            raise ValueError("position identity")
        pos[p.face]=p
    if not set(sinks)<=set(pos):raise ValueError("unknown sink")
    if order is None:order=tuple(sorted(pos,key=lambda k:(pos[k].place,k)))
    if type(order) is not tuple or len(order)!=len(pos) or set(order)!=set(pos):
        raise ValueError("complete face order")
    rank={k:i for i,k in enumerate(order)}
    point=next(iter(net.faces.values())).point
    if any(p.point!=point for p in net.faces.values()):raise ValueError("common parameter point")
    budget=[max_search]; routes=[]
    for k in order:
        if k in sinks:continue
        candidates=[]
        for key,l in sorted(net.links.items()):
            if l.source!=k or rank[l.target]<=rank[k]:continue
            e=l.seam
            if s.Matrix(e.matrix)!=s.eye(len(point)) or e.scale!=1 or e.offset!=0:continue
            candidates.append((key,pos[l.target].place))
        if not candidates:raise NoAllocation("no eligible forward seams for "+k)
        if budget[0]<=0:raise SearchExhausted("carry allocation search exhausted")
        answer=allocation(tuple(w for _,w in candidates),pos[k].place*pos[k].radix,budget)
        if answer is None:raise NoAllocation("no conservative allocation for "+k)
        routes.extend(Route(key,q) for (key,_),q in zip(candidates,answer) if q)
    return tuple(sorted(routes,key=lambda r:r.link))

def discover_and_normalize(net,positions,sinks,order=None,max_search=MAX_SEARCH):
    routes=discover(net,positions,sinks,order,max_search)
    return routes,normalize_network(net,positions,routes)
