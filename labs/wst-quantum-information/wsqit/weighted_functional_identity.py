"""Weighted polygon of exact regular multivariate germs, with explicit symmetry.
APM is a research reference only. Use current WSQIT canonical germ and wire rules.
"""
from dataclasses import dataclass
from fractions import Fraction
import hashlib
import json
import sympy as s
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _w, _q, _c
from .weighted_polygon_identity import MAX_VERTICES, PROFILES

def raw(o):
    return json.dumps(o, sort_keys=True, separators=(",",":"), ensure_ascii=True).encode("ascii")

@dataclass(frozen=True)
class FunctionalVertex:
    label: str
    weight: Fraction
    witness: MultivariateWitness

    def __post_init__(self):
        if type(self.label) is not str or not self.label or len(self.label)>128:
            raise ValueError("label")
        if type(self.weight) is not Fraction or type(self.witness) is not MultivariateWitness:
            raise ValueError("exact carrier")

    def record(self):
        return {"label":self.label,"weight":_q(s.Rational(self.weight.numerator,self.weight.denominator)),
                "germ":_w(self.witness)}

@dataclass(frozen=True)
class WeightedFunctionalPolygon:
    vertices: tuple
    profile: str = "anchored"
    center: Fraction = Fraction(1)
    offset: Fraction = Fraction(1)

    def __post_init__(self):
        if type(self.vertices) is not tuple or not 3<=len(self.vertices)<=MAX_VERTICES:
            raise ValueError("vertex count")
        if self.profile not in PROFILES or any(type(v) is not FunctionalVertex for v in self.vertices):
            raise ValueError("profile or vertex")
        if type(self.center) is not Fraction or type(self.offset) is not Fraction:
            raise ValueError("exact center and offset")
        if any(v.witness.point!=self.point for v in self.vertices):
            raise ValueError("domain mismatch")

    @property
    def point(self):
        return self.vertices[0].witness.point

    def observable(self):
        # Construct one exact sum before canonicalization, avoiding order-dependent intermediate bounds.
        expr=s.Rational(self.center-self.offset)+s.Add(*(s.Rational(v.weight)*v.witness.expr for v in self.vertices))
        return MultivariateWitness(expr,self.point)

    def canonical_bytes(self):
        a=tuple(raw(v.record()) for v in self.vertices)
        choices=[a]
        if self.profile!="anchored":
            choices=[a[i:]+a[:i] for i in range(len(a))]
        if self.profile=="dihedral":
            b=a[::-1]
            choices.extend(b[i:]+b[:i] for i in range(len(b)))
        return raw({"profile":"wsqit-weighted-functional-polygon/v1","symmetry":self.profile,
                    "point":[_q(x) for x in self.point],
                    "center":_q(s.Rational(self.center)),"offset":_q(s.Rational(self.offset)),
                    "vertices":[json.loads(x) for x in min(choices)]})

    def signature(self):
        return hashlib.sha256(self.canonical_bytes()).hexdigest()

    def compare(self,other):
        if type(other) is not WeightedFunctionalPolygon or self.point!=other.point:
            raise ValueError("domain mismatch")
        a,b=self.observable(),other.observable()
        residual=MultivariateWitness(a.expr-b.expr,self.point)
        return {"same_witness":self.canonical_bytes()==other.canonical_bytes(),
                "same_observable":residual.zero_type().kind=="identically-vanishing",
                "same_collapse":a.collapse()==b.collapse(),
                "residual":_w(residual),"collapsed_residual":_c(residual.collapse())}
