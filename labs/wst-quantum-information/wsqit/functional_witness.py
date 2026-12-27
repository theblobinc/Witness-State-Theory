"""Exact univariate quantum function witnesses over Q(i)(t), real parameter.
Decoded SymPy arithmetic only. Evaluation is explicit and never replaces a germ.
Rev39 ch11 Defs 11.1-11.3; finite rational fragment, no flat-germ inference.
"""
from dataclasses import dataclass
import sympy as s
from .core import dims_checked
from math import prod
t=s.Symbol("t",real=True)
MAX_DEGREE=32

def rational_germ(expr):
    e=s.cancel(s.sympify(expr))
    if e.free_symbols-{t}: raise ValueError("unexpected parameter")
    n,d=s.fraction(e)
    try: a,b=s.Poly(n,t,extension=s.I),s.Poly(d,t,extension=s.I)
    except (s.PolynomialError,s.CoercionFailed) as ex: raise ValueError("not rational-complex germ") from ex
    if b.is_zero or any(p.degree()>MAX_DEGREE for p in (a,b)): raise ValueError("invalid denominator or degree limit")
    return e

def _lead(p,point):
    q=s.Poly(s.expand(p.subs(t,t+point)),t,extension=s.I)
    if q.is_zero: return None
    order=min(k[0] for k,c in q.terms())
    return order,q.nth(order)

@dataclass(frozen=True)
class ZeroType:
    kind:str
    order:object
    lead:object
    attribution:tuple=()

@dataclass(frozen=True)
class FunctionalWitness:
    expr:object
    point:object
    # Exact declared factors, named and with integer multiplicity.
    factors:tuple=()
    def __post_init__(self):
        e=rational_germ(self.expr); p=s.sympify(self.point)
        if p.is_Rational is not True: raise ValueError("rational point required")
        fs=tuple((name,rational_germ(f),power) for name,f,power in self.factors)
        if any(type(name) is not str or not name or type(k) is not int or k==0 or abs(k)>MAX_DEGREE or f==0 for name,f,k in fs):
            raise ValueError("invalid factor")
        if len({name for name,_,_ in fs})!=len(fs): raise ValueError("duplicate factor names")
        if fs and rational_germ(s.prod(f**k for _,f,k in fs))!=e: raise ValueError("factor attribution mismatch")
        object.__setattr__(self,"expr",e); object.__setattr__(self,"point",p); object.__setattr__(self,"factors",fs)
    def zero_type(self):
        if self.expr==0: return ZeroType("identically-vanishing",None,None)
        n,d=s.fraction(self.expr); a,c=_lead(n,self.point); b,k=_lead(d,self.point)
        order=a-b; lead=s.cancel(c/k)
        attribution=tuple((name,power*FunctionalWitness(f,self.point).zero_type().order) for name,f,power in self.factors)
        return ZeroType("pole" if order<0 else "finite-vanishing" if order>0 else "nonvanishing",order,lead,attribution)
    def collapse(self):
        z=self.zero_type()
        if z.kind=="pole": raise ValueError("no finite evaluation at pole")
        return s.cancel(self.expr.subs(t,self.point))
    def _check(self,other):
        if self.point!=other.point: raise ValueError("point mismatch")
    def add(self,other):
        self._check(other)
        # Recompute from the full expression, never infer type from leading jets alone.
        return FunctionalWitness(self.expr+other.expr,self.point)
    def mul(self,other):
        self._check(other)
        return FunctionalWitness(self.expr*other.expr,self.point)
    def born_weight(self):
        return FunctionalWitness(self.expr*s.conjugate(self.expr),self.point)

def amplitude(ket,bra,point,channels=()):
    """bra is a ket whose conjugate transpose is used. Channel factorization
    is optional and validated; coherent sum attribution is not inferred."""
    a=s.Matrix(ket); b=s.Matrix(bra)
    if a.cols!=1 or b.shape!=a.shape: raise ValueError("ket dimensions")
    return FunctionalWitness((b.H*a)[0],point,channels)

def density_family(ket,dims,point):
    dims=dims_checked(dims); v=s.Matrix(ket)
    if v.shape!=(prod(dims),1): raise ValueError("ket dimensions")
    v=v.applyfunc(rational_germ)
    if rational_germ((v.H*v)[0])!=1: raise ValueError("family not identically normalized")
    r=(v*v.H).applyfunc(rational_germ)
    # Do not convert poles into absence at the requested point.
    for e in r: FunctionalWitness(e,point).collapse()
    return r

def operator_zero_type(matrix):
    """Fixed exact rational-complex operator: distinguish zero operator,
    nonzero nilpotent and kernel/image. No inference from sampled matrix entries."""
    a=s.Matrix(matrix)
    if not a.rows or not a.cols or any(rational_germ(e).free_symbols for e in a):
        raise ValueError("fixed finite operator required")
    kernel=tuple(tuple(v) for v in a.nullspace()); image=tuple(tuple(v) for v in a.columnspace())
    if a==s.zeros(*a.shape): return {"kind":"identically-vanishing-operator","kernel":kernel,"image":image}
    if a.rows==a.cols:
        p=a
        for k in range(2,a.rows+1):
            p=p*a
            if p==s.zeros(a.rows): return {"kind":"nonzero-nilpotent","index":k,"kernel":kernel,"image":image}
    return {"kind":"nonzero-operator","kernel":kernel,"image":image}
