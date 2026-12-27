"""Exact finite Q(i) density and polygon codec. Independent SymPy basis.
Principal-minor positivity is exponential; exact profile deliberately capped at D=8.
No normalization of coordinates or spherical embedding.
"""
import json
from itertools import product,combinations
from math import prod
from fractions import Fraction
import sympy as s
from .core import dims_checked
from .geometry import _support_polygons
from .codec import encode,decode

MAX_DIM=8
def _dims(dims):
    dims=dims_checked(dims)
    if prod(dims)>MAX_DIM: raise ValueError("exact profile resource limit")
    return dims
def _rat(x):
    x=s.sympify(x)
    if x.is_Rational is not True: raise ValueError("not exact rational")
    return x
def _validate(r,dims):
    d=prod(_dims(dims)); r=s.Matrix(r)
    if r.shape!=(d,d) or r!=r.H or s.trace(r)!=1: raise ValueError("invalid density")
    for x in r:
        _rat(s.re(x)); _rat(s.im(x))
    for k in range(1,d+1):
        for indices in combinations(range(d),k):
            if r.extract(indices,indices).det()<0: raise ValueError("not positive semidefinite")
    return r
def _local(d):
    out=[("I",s.eye(d),d)]
    for i in range(d):
        for j in range(i+1,d):
            a=s.zeros(d); a[i,j]=a[j,i]=1
            b=s.zeros(d); b[i,j]=-s.I; b[j,i]=s.I
            out.extend([(f"S{i}:{j}",a,2),(f"A{i}:{j}",b,2)])
    for k in range(1,d):
        out.append((f"D{k}",s.diag(*([1]*k+[-k]+[0]*(d-k-1))),k*(k+1)))
    return out
def _basis(dims):
    for f in product(*(_local(d) for d in dims)):
        yield tuple(x[0] for x in f),s.kronecker_product(*(x[1] for x in f)),prod(x[2] for x in f)
def _pair(x):
    x=_rat(x); return [int(x.p),int(x.q)]
def _unpair(p):
    if not isinstance(p,list) or len(p)!=2 or any(type(x) is not int for x in p) or p[1]<=0: raise ValueError("rational pair")
    x=s.Rational(*p)
    if _pair(x)!=p: raise ValueError("noncanonical rational")
    return x
def _wire(o): return json.dumps(o,sort_keys=True,separators=(",",":"),allow_nan=False).encode("ascii")
def encode_exact_polygon(rho,dims):
    dims=_dims(dims); rho=_validate(rho,dims)
    c={k:_pair(s.trace(rho*b)) for k,b,_ in _basis(dims)}
    layers,incidence=_support_polygons(dims,c)
    return _wire({"profile":"WSQIT-polygon-Qi-v1","dims":list(dims),
        "reference":{"term":["I"]*len(dims),"value":c[("I",)*len(dims)]},
        "layers":layers,"incidence":incidence})
def decode_exact_polygon(raw):
    if type(raw) is not bytes or len(raw)>8_000_000: raise ValueError("wire limit")
    o=json.loads(raw); dims=_dims(o["dims"])
    c={tuple(o["reference"]["term"]):_unpair(o["reference"]["value"])}
    for p in o["layers"]:
        for v in p["vertices"]:
            k=tuple(v["term"])
            if k in c: raise ValueError("duplicate term")
            c[k]=_unpair(v["value"])
    basis=list(_basis(dims))
    if set(c)!={k for k,_,_ in basis}: raise ValueError("coordinate coverage")
    r=sum((c[k]*b/norm for k,b,norm in basis),s.zeros(prod(dims)))
    if encode_exact_polygon(r,dims)!=raw: raise ValueError("noncanonical or inadmissible")
    return r,dims
def to_matrix_wire(raw):
    r,dims=decode_exact_polygon(raw)
    m=tuple(tuple((Fraction(s.re(z)),Fraction(s.im(z))) for z in row) for row in r.tolist())
    return encode(m,dims)
def from_matrix_wire(raw):
    m,dims=decode(raw)
    r=s.Matrix([[s.Rational(a.numerator,a.denominator)+s.I*s.Rational(b.numerator,b.denominator) for a,b in row] for row in m])
    return encode_exact_polygon(r,dims)
