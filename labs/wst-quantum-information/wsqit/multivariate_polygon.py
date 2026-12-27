"""Pure density families with multivariate function-bearing polygons.
Admissibility by exact Hermitian, trace-unit, idempotent identities and
regular denominators at the declared point. Does not infer multivariate
mixed PSD from a leading polynomial or finite directional samples.
"""
from dataclasses import dataclass
from types import MappingProxyType
from math import prod
import sympy as s
from .multivariate_witness import MultivariateWitness,parameters,rational_point
from .exact_polygon import _basis,_dims
from .geometry import _support_polygons

def _matrix(m,p): return s.Matrix(m).applyfunc(lambda x:MultivariateWitness(x,p).expr)
def _equal(a,b,p): return _matrix(a-b,p)==s.zeros(*a.shape)

@dataclass(frozen=True)
class MultivariatePolygon:
    dims:tuple
    point:tuple
    coordinates:object
    def __post_init__(self):
        ds=_dims(self.dims); p=rational_point(self.point,len(parameters(len(self.point))))
        if prod(ds)>4: raise ValueError("multivariate dimension limit")
        basis=list(_basis(ds)); vals=dict(self.coordinates)
        if set(vals)!={k for k,_,_ in basis}: raise ValueError("coordinate coverage")
        for w in vals.values():
            if not isinstance(w,MultivariateWitness) or w.point!=p: raise ValueError("domain mismatch")
            if MultivariateWitness(w.expr-s.conjugate(w.expr),p).expr!=0: raise ValueError("nonreal expectation")
        r=_matrix(sum((vals[k].expr*b/n for k,b,n in basis),s.zeros(prod(ds))),p)
        if not _equal(r,r.H,p) or MultivariateWitness(s.trace(r),p).expr!=1 or not _equal(r*r,r,p):
            raise ValueError("not a pure density family")
        object.__setattr__(self,"dims",ds); object.__setattr__(self,"point",p)
        object.__setattr__(self,"coordinates",MappingProxyType({k:vals[k] for k,_,_ in basis}))
    @classmethod
    def from_density(cls,rho,dims,point):
        ds=_dims(dims); p=rational_point(point,len(parameters(len(point))))
        if prod(ds)>4: raise ValueError("multivariate dimension limit")
        r=_matrix(rho,p)
        if r.shape!=(prod(ds),)*2: raise ValueError("dimensions")
        return cls(ds,p,{k:MultivariateWitness(s.trace(r*b),p) for k,b,_ in _basis(ds)})
    @classmethod
    def from_ket(cls,ket,dims,point):
        ds=_dims(dims); p=rational_point(point,len(parameters(len(point))))
        if prod(ds)>4: raise ValueError("multivariate dimension limit")
        v=_matrix(ket,p)
        if v.shape!=(prod(ds),1) or MultivariateWitness((v.H*v)[0],p).expr!=1: raise ValueError("normalized ket")
        return cls.from_density(v*v.H,ds,p)
    def reconstruct(self):
        return _matrix(sum((self.coordinates[k].expr*b/n for k,b,n in _basis(self.dims)),s.zeros(prod(self.dims))),self.point)
    def evaluate(self):
        return sum((self.coordinates[k].collapse()*b/n for k,b,n in _basis(self.dims)),s.zeros(prod(self.dims)))
    def direction(self,v):
        from .functional_polygon import FunctionalPolygon
        return FunctionalPolygon(self.dims,s.S.Zero,{k:w.direction(v) for k,w in self.coordinates.items()})
    def layout(self): return _support_polygons(self.dims,self.coordinates)
    def transform(self,u):
        n=prod(self.dims); u=_matrix(u,self.point)
        if u.shape!=(n,n) or not _equal(u.H*u,s.eye(n),self.point): raise ValueError("unitary family")
        return MultivariatePolygon.from_density(u*self.reconstruct()*u.H,self.dims,self.point)
