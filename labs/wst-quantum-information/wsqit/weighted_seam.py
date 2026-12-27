"""Marked edge identity and exact endpoint transport for weighted functional polygons.

The original APM glue endpoints motivate this abstract incidence profile.
No geometric embedding or physical bond is inferred.
"""
from dataclasses import dataclass
from fractions import Fraction
import hashlib,json
import sympy as s
from .weighted_functional_identity import WeightedFunctionalPolygon,raw
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _q,_w
from .edge_transport import pullback

def marked_record(p,edge):
    if type(p) is not WeightedFunctionalPolygon or type(edge) is not tuple or len(edge)!=2:
        raise ValueError("polygon or edge")
    n=len(p.vertices)
    a,b=edge
    if any(type(i) is not int or not 1<=i<=n for i in edge) or (a-b)%n not in (1,n-1):
        raise ValueError("adjacent distinct one-based endpoints required")
    # Mark endpoint correspondence BEFORE choosing an orbit representative.
    v=tuple(raw({"vertex":u.record(),"port":"A" if i==a else "B" if i==b else "interior"})
            for i,u in enumerate(p.vertices,1))
    choices=[v]
    if p.profile!="anchored":
        choices=[v[i:]+v[:i] for i in range(n)]
    if p.profile=="dihedral":
        r=v[::-1]; choices.extend(r[i:]+r[:i] for i in range(n))
    return {"polygon":json.loads(p.canonical_bytes()),"marked":[json.loads(x) for x in min(choices)]}

@dataclass(frozen=True)
class WeightedSeam:
    source: WeightedFunctionalPolygon
    target: WeightedFunctionalPolygon
    source_edge: tuple
    target_edge: tuple
    matrix: tuple
    scale: Fraction=Fraction(1)
    offset: Fraction=Fraction(0)

    def __post_init__(self):
        marked_record(self.source,self.source_edge)
        marked_record(self.target,self.target_edge)
        if type(self.matrix) is not tuple or len(self.matrix)!=len(self.source.point):
            raise ValueError("domain map rows")
        if any(type(r) is not tuple or len(r)!=len(self.target.point) or any(type(x) is not Fraction for x in r) for r in self.matrix):
            raise ValueError("exact rectangular domain map required")
        if type(self.scale) is not Fraction or type(self.offset) is not Fraction:
            raise ValueError("exact value map required")

    def endpoint(self,port):
        if port not in ("A","B"): raise ValueError("port")
        i=("A","B").index(port)
        a=self.source.vertices[self.source_edge[i]-1]
        b=self.target.vertices[self.target_edge[i]-1]
        # Transport the weighted contribution, not the polygon aggregate.
        u=MultivariateWitness(s.Rational(a.weight)*a.witness.expr,self.source.point)
        v=MultivariateWitness(s.Rational(b.weight)*b.witness.expr,self.target.point)
        out,residual=pullback(u,v,self.matrix,self.scale,self.offset)
        return {"port":port,"transported":_w(out),"residual":_w(residual),
                "functional_match":residual.zero_type().kind=="identically-vanishing",
                "collapse_match":residual.collapse()==0}

    def record(self):
        return {"profile":"wsqit-weighted-marked-seam/v1",
                "source":marked_record(self.source,self.source_edge),
                "target":marked_record(self.target,self.target_edge),
                "matrix":[[_q(s.Rational(x)) for x in r] for r in self.matrix],
                "scale":_q(s.Rational(self.scale)),"offset":_q(s.Rational(self.offset)),
                "endpoints":[self.endpoint("A"),self.endpoint("B")]}

    def canonical_bytes(self):
        return raw(self.record())

    def signature(self):
        return hashlib.sha256(self.canonical_bytes()).hexdigest()
