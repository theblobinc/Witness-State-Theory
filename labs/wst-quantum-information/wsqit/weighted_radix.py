"""Coefficient-wise mixed-radix carry on an ordered weighted polygon lane.

APM motivates local carries; this is a new exact integer-polynomial profile.
Not pointwise floor of a function, nor a bijective polygon-dot codec.
"""
from dataclasses import dataclass
import sympy as s
from .weighted_functional_identity import WeightedFunctionalPolygon,raw
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _w
from .wst_scalar import pack,word

MAX_CELLS=32
MAX_RADIX=65536
MAX_COEFF_BITS=256
MAX_TERMS=256

@dataclass(frozen=True)
class Cell:
    id:str
    radix:int
    polygon:WeightedFunctionalPolygon
    def __post_init__(self):
        if type(self.id) is not str or not self.id or len(self.id)>128:
            raise ValueError("cell identity")
        if type(self.radix) is not int or not 2<=self.radix<=MAX_RADIX:
            raise ValueError("declared radix")
        if type(self.polygon) is not WeightedFunctionalPolygon:
            raise ValueError("polygon carrier")

def coefficients(expr,xs):
    try:
        p=s.Poly(expr,*xs,domain=s.ZZ)
    except (s.PolynomialError,s.CoercionFailed) as e:
        raise ValueError("integer polynomial required") from e
    d={m:int(v) for m,v in p.terms() if v}
    if len(d)>MAX_TERMS or any(abs(v).bit_length()>MAX_COEFF_BITS for v in d.values()):
        raise ValueError("coefficient resource limit")
    return d

def polynomial(d,xs):
    return s.Add(*(v*s.prod(x**e for x,e in zip(xs,m)) for m,v in sorted(d.items()) if v))

def normalize(cells):
    if type(cells) is not tuple or not 1<=len(cells)<=MAX_CELLS or any(type(c) is not Cell for c in cells):
        raise ValueError("bounded ordered lane")
    if len({c.id for c in cells})!=len(cells):
        raise ValueError("duplicate cell")
    point=cells[0].polygon.point
    if any(c.polygon.point!=point for c in cells):
        raise ValueError("common ordered parameter domain required")
    xs=cells[0].polygon.vertices[0].witness.variables
    carry={}; place=1; before=s.S.Zero; after=s.S.Zero; trace=[]
    def wire(d): return _w(MultivariateWitness(polynomial(d,xs),point))
    for i,c in enumerate(cells,1):
        w=c.polygon.observable()
        d=coefficients(w.expr,xs)
        incoming=dict(carry)
        combined={m:d.get(m,0)+incoming.get(m,0) for m in d.keys()|incoming.keys()}
        if len(combined)>MAX_TERMS or any(abs(v).bit_length()>MAX_COEFF_BITS for v in combined.values()):
            raise ValueError("combined resource limit")
        digit={}; carry={}
        for m,v in combined.items():
            q,r=divmod(v,c.radix)
            if r: digit[m]=r
            if q: carry[m]=q
        before+=place*polynomial(d,xs)
        after+=place*polynomial(digit,xs)
        trace.append({"ordinal":word(i),"id":c.id,"radix":pack("Z",c.radix),"place":pack("Z",place),
                      "polygon_signature":c.polygon.signature(),"input":wire(d),
                      "carry_in":wire(incoming),"digit":wire(digit),"carry_out":wire(carry)})
        place*=c.radix
    after+=place*polynomial(carry,xs)
    residual=s.expand(before-after)
    if residual!=0: raise ArithmeticError("conservation")
    return {"profile":"wsqit-weighted-mixed-radix-lane/v1","basis":"global-ordered-monomials",
            "cells":trace,"overflow_place":pack("Z",place),"overflow":wire(carry),
            "conservation":"exact-polynomial-identity",
            "residual":_w(MultivariateWitness(residual,point))}
