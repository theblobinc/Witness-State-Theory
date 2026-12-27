"""Exact bounded primary spectral decomposition of polynomial difference maps.

A rational affine offset does not act on differences. Irreducible factors
are retained over Q; no approximate eigenvalue classifications are invented.
"""
import sympy as s
from .weighted_assembly_invariants import analyze,analyze_path,rational
from .multivariate_wire import _q,_uq,_w
from .multivariate_witness import MultivariateWitness,parameters
from .wst_scalar import pack,unpack

MAX_SPECTRAL_BASIS=24
MAX_ORDER=128

def _bounded(M):
    for v in M:rational(v)
    return M

def _eval(poly,L):
    I=s.eye(L.rows);R=s.zeros(L.rows)
    for c in poly.all_coeffs():
        R=_bounded(R*L+c*I)
    return R

def _classification(f):
    if f.degree()==1:
        v=-f.nth(0)/f.nth(1)
        if v==0:return "nilpotent",None
        if abs(v)<1:return "contracting",None
        if abs(v)>1:return "expanding",None
        return "unit-root",1 if v==1 else 2
    if f.is_cyclotomic:
        for k in range(1,MAX_ORDER+1):
            if s.Poly(s.cyclotomic_poly(k,f.gen),f.gen,domain=s.QQ)==f:
                return "unit-root",k
        return "unit-root",None
    # A nonreal conjugate pair has squared modulus equal to its product.
    if f.degree()==2 and f.discriminant()<0:
        c=f.nth(0)
        return ("contracting" if c<1 else "expanding" if c>1 else "unit-non-root"),None
    return "unclassified-irreducible",None

def _decompose(r):
    L=s.Matrix([[_uq(v) for v in row] for row in r["operator"]])
    n=L.rows
    if not 1<=n<=MAX_SPECTRAL_BASIS or L.cols!=n:raise ValueError("spectral basis bound")
    point=tuple(_uq(v) for v in r["point"]);xs=parameters(len(point))
    es=[tuple(unpack(v,"Z") for v in e) for e in r["basis_exponents"]]
    t=s.Symbol("lambda")
    cp=s.Poly(L.charpoly(t).as_expr(),t,domain=s.QQ)
    for c in cp.all_coeffs():rational(c)
    factors=[(f.monic(),m) for f,m in cp.factor_list()[1]]
    rows=[];combined=[]
    def wire(v):
        for c in v:rational(c)
        f=s.Add(*(c*s.prod((x-p)**k for x,p,k in zip(xs,point,e)) for c,e in zip(v,es)))
        return _w(MultivariateWitness(f,point))
    for f,m in factors:
        B=_eval(f,L);power=B;basis=None
        dim=f.degree()*m
        # Stabilization of the generalized primary kernel gives the exponent
        # of this factor in the minimal polynomial.
        for j in range(1,m+1):
            basis=power.nullspace()
            if len(basis)==dim:break
            if j<m:power=_bounded(power*B)
        if basis is None or len(basis)!=dim:raise ArithmeticError("primary dimension")
        if any(power*v!=s.zeros(n,1) for v in basis):raise ArithmeticError("primary residual")
        eig=B.nullspace()
        combined.extend(basis)
        cls,order=_classification(f)
        # Exact periodicity applies to the whole primary block only when
        # the cyclotomic factor is semisimple. A unit-root Jordan block
        # may have polynomial growth.
        rows.append({"factor":[_q(c) for c in f.all_coeffs()],
                     "factor_degree":pack("Z",f.degree()),"multiplicity":pack("Z",m),
                     "dimension":pack("Z",dim),"primary_exponent":pack("Z",j),
                     "factor_kernel_dimension":pack("Z",len(eig)),
                     "classification":cls,"root_order":None if order is None else pack("Z",order),
                     "whole_block_period_divides":pack("Z",order) if order is not None and j==1 else None,
                     "primary_basis":[wire(v) for v in basis],
                     "factor_kernel_basis":[wire(v) for v in eig]})
    if len(combined)!=n or s.Matrix.hstack(*combined).rank()!=n:
        raise ArithmeticError("primary direct sum")
    return {"profile":"wsqit-rational-polynomial-primary-spectrum/v1",
            "scope":"linear-coefficient-difference-map",
            "dimension":pack("Z",n),"characteristic_polynomial":[_q(c) for c in cp.all_coeffs()],
            "blocks":rows,"direct_sum_verified":True,
            "all_factors_classified":all(v["classification"]!="unclassified-irreducible" for v in rows)}

def _check_size(point,degree):
    from math import comb
    if type(point) is not tuple or not 2<=len(point)<=4 or type(degree) is not int or not 0<=degree<=4:
        raise ValueError("spectral domain")
    if comb(len(point)+degree,degree)>MAX_SPECTRAL_BASIS:raise ValueError("spectral basis bound")

def spectrum(matrix,point,scale=1,offset=0,degree=2):
    _check_size(point,degree)
    r=analyze(matrix,point,scale,offset,degree)
    return {"invariants":r,"spectrum":_decompose(r)}

def spectrum_path(net,steps,degree=2):
    # Reject an oversized basis before asking the invariant solver to build it.
    from .weighted_assembly_paths import AssemblyPaths,MAX_HOPS
    if type(net) is not AssemblyPaths or type(steps) is not tuple or not 1<=len(steps)<=MAX_HOPS or steps[0] not in net.hops:
        raise ValueError("declared path required")
    _check_size(net.witness(net.hops[steps[0]][0]).point,degree)
    r=analyze_path(net,steps,degree)
    return {**r,"spectrum":_decompose(r["analysis"])}
