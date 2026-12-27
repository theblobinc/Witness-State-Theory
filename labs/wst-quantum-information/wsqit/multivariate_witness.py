"""Exact regular multivariate germs over Q(i), with real parameters.
Finite homogeneous leading jets, rational line restrictions and explicit
evaluation. A singular denominator at the reference is outside this profile,
not an absent observation or an inferred pole. No flat-germ classification.
"""
from dataclasses import dataclass
import sympy as s
from .functional_witness import FunctionalWitness,t
MAX_PARAMETERS=4
MAX_TOTAL_DEGREE=12

def parameters(n):
    if type(n) is not int or not 2<=n<=MAX_PARAMETERS: raise ValueError("parameter count")
    return tuple(s.Symbol("x"+str(i+1),real=True) for i in range(n))

def rational_point(point,n):
    p=tuple(s.sympify(a) for a in point)
    if len(p)!=n or any(a.is_Rational is not True for a in p): raise ValueError("exact rational point")
    return p

def _polynomial(e,xs):
    try: p=s.Poly(e,*xs,domain=s.QQ_I)
    except (s.PolynomialError,s.CoercionFailed) as ex: raise ValueError("not Q(i) polynomial") from ex
    if not p.is_zero and p.total_degree()>MAX_TOTAL_DEGREE: raise ValueError("degree limit")
    return p

def canonical_germ(expr,xs,point):
    e=s.sympify(expr)
    if e.free_symbols-set(xs) or e.has(s.Float,s.nan,s.zoo,s.oo,-s.oo): raise ValueError("not exact rational function")
    e=s.cancel(e,extension=s.I)
    a,b=map(lambda v:_polynomial(v,xs),s.fraction(e))
    if b.is_zero or b.eval(dict(zip(xs,point)))==0: raise ValueError("singular denominator at reference")
    lead=b.LC()
    return _polynomial(a.as_expr()/lead,xs),_polynomial(b.as_expr()/lead,xs)

@dataclass(frozen=True)
class HomogeneousType:
    kind:str
    degree:object
    leading:object

@dataclass(frozen=True)
class MultivariateWitness:
    expr:object
    point:tuple
    def __post_init__(self):
        xs=parameters(len(self.point)); p=rational_point(self.point,len(xs))
        a,b=canonical_germ(self.expr,xs,p)
        object.__setattr__(self,"expr",a.as_expr()/b.as_expr())
        object.__setattr__(self,"point",p)
    @property
    def variables(self): return parameters(len(self.point))
    def polynomials(self): return canonical_germ(self.expr,self.variables,self.point)
    def zero_type(self):
        a,b=self.polynomials(); xs=self.variables
        if a.is_zero: return HomogeneousType("identically-vanishing",None,None)
        # Reuse x labels as displacement coordinates in the homogeneous polynomial.
        shifted=_polynomial(a.as_expr().subs(dict(zip(xs,(x+p for x,p in zip(xs,self.point)))),simultaneous=True),xs)
        k=min(sum(m) for m,c in shifted.terms())
        lead=s.Add(*(c*s.prod(x**j for x,j in zip(xs,m)) for m,c in shifted.terms() if sum(m)==k))/b.eval(dict(zip(xs,self.point)))
        return HomogeneousType("nonvanishing" if k==0 else "finite-vanishing",k,s.expand(lead))
    def collapse(self): return s.cancel(self.expr.subs(dict(zip(self.variables,self.point)),simultaneous=True))
    def direction(self,v):
        """Exact restriction x=p+t*v. Directional order can exceed total order."""
        v=rational_point(v,len(self.point))
        if not any(v): raise ValueError("nonzero direction")
        return FunctionalWitness(self.expr.subs(dict(zip(self.variables,(p+t*d for p,d in zip(self.point,v)))),simultaneous=True),s.S.Zero)
    def _check(self,b):
        if not isinstance(b,MultivariateWitness) or self.point!=b.point: raise ValueError("domain mismatch")
    def add(self,b):
        self._check(b); return MultivariateWitness(self.expr+b.expr,self.point)
    def mul(self,b):
        self._check(b); return MultivariateWitness(self.expr*b.expr,self.point)
    def born_weight(self): return MultivariateWitness(self.expr*s.conjugate(self.expr),self.point)
