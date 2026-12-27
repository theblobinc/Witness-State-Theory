"""Conservative coefficient carry over declared directed weighted polygon seams.

Face-level routing uses a fixed shared monomial basis, not endpoint germ
transport. Only identity-coordinate/value seams are admitted in this profile.
A positive integer fan-out allocation is explicit; no physical claim.
"""
from dataclasses import dataclass
from collections import defaultdict
import heapq
import sympy as s
from .weighted_network import WeightedNetwork
from .weighted_radix import coefficients, polynomial
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _w
from .wst_scalar import pack

MAX_PLACE_BITS=256
MAX_MULTIPLIER=65536

@dataclass(frozen=True)
class Position:
    face:str
    radix:int
    place:int
    def __post_init__(self):
        if type(self.face) is not str or not self.face:
            raise ValueError("face")
        if type(self.radix) is not int or not 2<=self.radix<=65536:
            raise ValueError("radix")
        if type(self.place) is not int or self.place<1 or self.place.bit_length()>MAX_PLACE_BITS:
            raise ValueError("place")

@dataclass(frozen=True)
class Route:
    link:str
    multiplier:int=1
    def __post_init__(self):
        if type(self.link) is not str or not self.link:
            raise ValueError("link")
        if type(self.multiplier) is not int or not 1<=self.multiplier<=MAX_MULTIPLIER:
            raise ValueError("positive integer allocation")

def normalize_network(net,positions,routes):
    if type(net) is not WeightedNetwork or type(positions) is not tuple or type(routes) is not tuple:
        raise ValueError("declared network and tuples required")
    if len(positions)!=len(net.faces) or len(routes)>len(net.links):
        raise ValueError("network bounds")
    pos={}
    for p in positions:
        if type(p) is not Position or p.face in pos or p.face not in net.faces:
            raise ValueError("position identity")
        pos[p.face]=p
    point=next(iter(net.faces.values())).point
    if any(p.point!=point for p in net.faces.values()):
        raise ValueError("shared parameter point required")
    xs=next(iter(net.faces.values())).vertices[0].witness.variables
    indegree={k:0 for k in pos}; outgoing=defaultdict(list); used=set()
    for r in routes:
        if type(r) is not Route or r.link not in net.links or r.link in used:
            raise ValueError("declared unique route required")
        used.add(r.link); l=net.links[r.link]; e=l.seam
        if s.Matrix(e.matrix)!=s.eye(len(point)) or e.scale!=1 or e.offset!=0:
            raise ValueError("carry requires identity coordinate and value maps")
        outgoing[l.source].append((r,l.target)); indegree[l.target]+=1
    for k,p in pos.items():
        edges=outgoing[k]
        if edges and sum(r.multiplier*pos[t].place for r,t in edges)!=p.place*p.radix:
            raise ValueError("nonconservative fan-out")
    ready=[k for k in pos if indegree[k]==0]; heapq.heapify(ready); order=[]
    while ready:
        k=heapq.heappop(ready); order.append(k)
        for r,t in sorted(outgoing[k],key=lambda e:e[0].link):
            indegree[t]-=1
            if not indegree[t]: heapq.heappush(ready,t)
    if len(order)!=len(pos):
        raise ValueError("cyclic carry routing")
    incoming={k:s.S.Zero for k in pos}; trace=[]; flows=[]; sinks=[]
    before=s.S.Zero; after=s.S.Zero
    def wire(e): return _w(MultivariateWitness(s.expand(e),point))
    for k in order:
        p=pos[k]; face=net.faces[k]
        original=face.observable().expr
        coefficients(original,xs)
        values=coefficients(s.expand(original+incoming[k]),xs)
        d={}; q={}
        for m,v in values.items():
            z,r=divmod(v,p.radix)
            if r:d[m]=r
            if z:q[m]=z
        digit=polynomial(d,xs); carry=polynomial(q,xs)
        before+=p.place*original; after+=p.place*digit
        trace.append({"face":k,"signature":face.signature(),"radix":pack("Z",p.radix),
                      "place":pack("Z",p.place),"input":wire(original),
                      "incoming":wire(incoming[k]),"digit":wire(digit),"quotient":wire(carry)})
        if outgoing[k]:
            for r,t in sorted(outgoing[k],key=lambda e:e[0].link):
                sent=r.multiplier*carry
                coefficients(sent,xs)
                incoming[t]=s.expand(incoming[t]+sent)
                coefficients(incoming[t],xs)
                flows.append({"link":r.link,"source":k,"target":t,"multiplier":pack("Z",r.multiplier),"carry":wire(sent)})
        else:
            overflow_place=p.place*p.radix
            after+=overflow_place*carry
            sinks.append({"face":k,"place":pack("Z",overflow_place),"carry":wire(carry)})
    residual=s.expand(before-after)
    if residual!=0:raise ArithmeticError("global conservation")
    return {"profile":"wsqit-weighted-carry-dag/v1","network_signature":net.signature(),
            "scope":"declared-face-level-carry-routes","cells":trace,"flows":flows,
            "sink_overflow":sinks,"residual":wire(residual)}
