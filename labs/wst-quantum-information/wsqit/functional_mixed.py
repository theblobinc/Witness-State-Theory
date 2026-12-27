"""Functional polygon density germs with exact two-sided local PSD.
Q(i)(t), one real parameter, rational reference point. No spherical layout.
Positivity is a local germ statement, not a claim over all real parameters.
"""
from dataclasses import dataclass
from math import prod
from itertools import combinations
from types import MappingProxyType
import sympy as s
from .functional_witness import FunctionalWitness,rational_germ
from .exact_polygon import _basis,_dims
from .functional_polygon import _simp,_equal
from .geometry import _support_polygons

def nonnegative_germ(w):
    """Exact criterion for a real rational germ regular at a reference point."""
    if rational_germ(w.expr-s.conjugate(w.expr))!=0: raise ValueError("nonreal germ")
    z=w.zero_type()
    if z.kind=="identically-vanishing": return True
    return z.order>=0 and z.order%2==0 and z.lead>0

def principal_witnesses(r,p):
    for k in range(1,r.rows+1):
        for ix in combinations(range(r.rows),k):
            yield ix,FunctionalWitness(r.extract(ix,ix).det(),p)

@dataclass(frozen=True)
class FunctionalMixed:
    dims:tuple
    point:object
    coordinates:object
    def __post_init__(self):
        ds=_dims(self.dims); p=s.sympify(self.point); vals=dict(self.coordinates)
        if p.is_Rational is not True: raise ValueError("rational point")
        basis=list(_basis(ds))
        if set(vals)!={k for k,_,_ in basis}: raise ValueError("coordinate coverage")
        for w in vals.values():
            if not isinstance(w,FunctionalWitness) or w.point!=p: raise ValueError("witness point")
            if rational_germ(w.expr-s.conjugate(w.expr))!=0: raise ValueError("nonreal expectation")
            w.collapse()
        r=_simp(sum((vals[k].expr*b/norm for k,b,norm in basis),s.zeros(prod(ds))))
        if not _equal(r,r.H) or rational_germ(s.trace(r))!=1: raise ValueError("not Hermitian trace one")
        if not all(nonnegative_germ(w) for _,w in principal_witnesses(r,p)):
            raise ValueError("not PSD on a two-sided neighborhood")
        object.__setattr__(self,"dims",ds); object.__setattr__(self,"point",p)
        object.__setattr__(self,"coordinates",MappingProxyType({k:vals[k] for k,_,_ in basis}))
    @classmethod
    def from_density(cls,rho,dims,point,attributions=None):
        ds=_dims(dims); r=_simp(rho)
        if r.shape!=(prod(ds),)*2: raise ValueError("dimensions")
        attrs=dict(attributions or {})
        vals={k:FunctionalWitness(s.trace(r*b),point,attrs.pop(k,())) for k,b,_ in _basis(ds)}
        if attrs: raise ValueError("unknown attributed coordinate")
        return cls(ds,point,vals)
    @classmethod
    def from_pure(cls,state): return cls(state.dims,state.point,state.coordinates)
    def reconstruct(self):
        return _simp(sum((self.coordinates[k].expr*b/norm for k,b,norm in _basis(self.dims)),s.zeros(prod(self.dims))))
    def evaluate(self):
        return sum((self.coordinates[k].collapse()*b/norm for k,b,norm in _basis(self.dims)),s.zeros(prod(self.dims)))
    def layout(self): return _support_polygons(self.dims,self.coordinates)
    def marginal(self,keep):
        keep=tuple(keep)
        if not keep or any(type(i) is not int or not 0<=i<len(self.dims) for i in keep) or tuple(sorted(set(keep)))!=keep:
            raise ValueError("axes")
        drop=set(range(len(self.dims)))-set(keep)
        vals={tuple(k[i] for i in keep):w for k,w in self.coordinates.items() if all(k[i]=="I" for i in drop)}
        return FunctionalMixed(tuple(self.dims[i] for i in keep),self.point,vals)
    def channel(self,kraus):
        ks=[_simp(k) for k in kraus]; n=prod(self.dims)
        if not ks or any(k.shape!=(n,n) for k in ks): raise ValueError("Kraus shape")
        for k in ks:
            for e in k: FunctionalWitness(e,self.point).collapse()
        if not _equal(sum((k.H*k for k in ks),s.zeros(n)),s.eye(n)): raise ValueError("not trace preserving")
        rho=self.reconstruct()
        return FunctionalMixed.from_density(sum((k*rho*k.H for k in ks),s.zeros(n)),self.dims,self.point)
    def tensor(self,b):
        if self.point!=b.point: raise ValueError("reference point")
        return FunctionalMixed(self.dims+b.dims,self.point,{a+c:w.mul(v) for a,w in self.coordinates.items() for c,v in b.coordinates.items()})

@dataclass(frozen=True)
class Branch:
    probability:FunctionalWitness
    state:object
    status:str
    def at_reference(self):
        """Pointwise conditional state exists only for a nonzero probability."""
        if self.probability.collapse()==0: return None
        return self.state.evaluate()

def projective_measure(state,projector):
    """Return both branches; a vanishing probability germ is not a globally
    impossible event. Conditional continuation is not a pointwise outcome.
    """
    p=_simp(projector); n=prod(state.dims)
    if p.shape!=(n,n) or not _equal(p,p.H) or not _equal(p*p,p): raise ValueError("invalid projector")
    for e in p: FunctionalWitness(e,state.point).collapse()
    rho=state.reconstruct(); result=[]
    for q in (p,s.eye(n)-p):
        un=_simp(q*rho*q.H); w=FunctionalWitness(s.trace(un),state.point)
        if not nonnegative_germ(w): raise ValueError("invalid probability")
        if w.expr==0:
            result.append(Branch(w,None,"identically-impossible"))
        else:
            post=FunctionalMixed.from_density(un/w.expr,state.dims,state.point)
            result.append(Branch(w,post,"punctured-conditional" if w.collapse()==0 else "regular-conditional"))
    if rational_germ(sum(b.probability.expr for b in result))!=1: raise ValueError("incomplete measurement")
    return tuple(result)
