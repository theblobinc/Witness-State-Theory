"""Exact pure density families as support-indexed functional polygons.
Q(i)(t), one real parameter, rational reference point. No sphere. The
pointwise projection never replaces the functional record. Pure density
admissibility is verified by Hermiticity, trace one and idempotence.
"""
from dataclasses import dataclass
from math import prod
from types import MappingProxyType
import sympy as s
from .functional_witness import FunctionalWitness,rational_germ,density_family
from .exact_polygon import _basis,_dims
from .geometry import _support_polygons

def _simp(m): return s.Matrix(m).applyfunc(rational_germ)
def _equal(a,b): return _simp(a-b)==s.zeros(*a.shape)

@dataclass(frozen=True)
class FunctionalPolygon:
    dims:tuple
    point:object
    coordinates:object
    def __post_init__(self):
        dims=_dims(self.dims); p=s.sympify(self.point)
        if p.is_Rational is not True: raise ValueError("rational reference point")
        basis=list(_basis(dims)); vals=dict(self.coordinates)
        if set(vals)!={k for k,_,_ in basis}: raise ValueError("coordinate coverage")
        for w in vals.values():
            if not isinstance(w,FunctionalWitness) or w.point!=p: raise ValueError("witness point")
            if rational_germ(s.conjugate(w.expr)-w.expr)!=0: raise ValueError("expectation must be real")
            w.collapse()
        r=_simp(sum((vals[k].expr*b/norm for k,b,norm in basis),s.zeros(prod(dims))))
        if not _equal(r,r.H) or rational_germ(s.trace(r))!=1 or not _equal(r*r,r):
            raise ValueError("not a pure density family")
        object.__setattr__(self,"dims",dims)
        object.__setattr__(self,"point",p)
        object.__setattr__(self,"coordinates",MappingProxyType({k:vals[k] for k,_,_ in basis}))
    @classmethod
    def from_density(cls,rho,dims,point,attributions=None):
        dims=_dims(dims); r=_simp(rho)
        if r.shape!=(prod(dims),)*2: raise ValueError("dimensions")
        attrs=dict(attributions or {})
        vals={k:FunctionalWitness(s.trace(r*b),point,attrs.pop(k,())) for k,b,_ in _basis(dims)}
        if attrs: raise ValueError("unknown attributed operator word")
        return cls(dims,point,vals)
    @classmethod
    def from_ket(cls,ket,dims,point,attributions=None):
        return cls.from_density(density_family(ket,dims,point),dims,point,attributions)
    def reconstruct(self):
        return _simp(sum((self.coordinates[k].expr*b/norm for k,b,norm in _basis(self.dims)),s.zeros(prod(self.dims))))
    def evaluate(self):
        """Explicit decoded density projection; does not mutate witnesses."""
        return sum((self.coordinates[k].collapse()*b/norm for k,b,norm in _basis(self.dims)),s.zeros(prod(self.dims)))
    def transform(self,u):
        u=_simp(u); n=prod(self.dims)
        if u.shape!=(n,n) or not _equal(u.H*u,s.eye(n)): raise ValueError("not a unitary family")
        for e in u: FunctionalWitness(e,self.point).collapse()
        # Output functions are recomputed. No fabricated factor attribution.
        return FunctionalPolygon.from_density(u*self.reconstruct()*u.H,self.dims,self.point)
    def tensor(self,b):
        if self.point!=b.point: raise ValueError("reference point mismatch")
        return FunctionalPolygon(self.dims+b.dims,self.point,{a+c:w.mul(v) for a,w in self.coordinates.items() for c,v in b.coordinates.items()})
    def layout(self):
        return _support_polygons(self.dims,{k:w for k,w in self.coordinates.items()})
