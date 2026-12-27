"""Explicit rational homology cycles, dual cocycles and boundary certificates.

Primitive integer cycles span over Q, not necessarily over Z. Integral
torsion remains in the preceding Smith report and is not represented here.
"""
from math import gcd,lcm
import sympy as s
from .weighted_cellular_homology import polyhedral,polygonal
from .weighted_assembly import Assembly
from .weighted_network import WeightedNetwork
from .weighted_assembly_invariants import rational
from .multivariate_wire import _q
from .wst_scalar import pack,unpack

MAX_DIM=96

def _columns(v,n):
    return s.Matrix.hstack(*v) if v else s.zeros(n,0)

def _primitive(v):
    den=lcm(*(int(x.q) for x in v))
    a=[int(x*den) for x in v]
    g=gcd(*a)
    if not g:raise ArithmeticError("zero representative")
    a=[x//g for x in a]
    if next(x for x in a if x)<0:a=[-x for x in a]
    return s.Matrix(a)

def _solve(A,b):
    R,piv=A.row_join(b).rref()
    if A.cols in piv:raise ValueError("inconsistent linear equation")
    x=s.zeros(A.cols,1)
    for i,j in enumerate(piv):x[j]=R[i,A.cols]
    if A*x!=b:raise ArithmeticError("linear residual")
    return x

def _degree(D,E):
    n=D.cols
    if E.rows!=n or max(D.rows,n,E.cols)>MAX_DIM:raise ValueError("representative dimension bound")
    if D*E!=s.zeros(D.rows,E.cols):raise ArithmeticError("chain condition")
    B=_columns(E.columnspace(),n)
    Z=_columns(D.nullspace(),n)
    A=B.row_join(Z)
    _,piv=A.rref()
    reps=[_primitive(A[:,i]) for i in piv if i>=B.cols]
    G=_columns(reps,n)
    if D*G!=s.zeros(D.rows,G.cols) or B.row_join(G).rank()!=Z.cols:
        raise ArithmeticError("cycle quotient basis")
    if G.cols!=Z.cols-B.cols:raise ArithmeticError("quotient rank")
    # Extend the prescribed evaluation functional from ker D to all C_k.
    C=B.row_join(G).T
    dual=[]
    for i in range(G.cols):
        target=s.zeros(C.rows,1);target[B.cols+i]=1
        dual.append(_solve(C,target))
    U=_columns(dual,n).T
    if U*E!=s.zeros(G.cols,E.cols) or U*G!=s.eye(G.cols):
        raise ArithmeticError("dual pairing")
    return G,U

def _wire(v):
    return [_q(rational(x)) for x in v]

def _source(obj,filled):
    if type(obj) is Assembly:return polyhedral(obj,filled=filled)
    if type(obj) is WeightedNetwork:return polygonal(obj)
    raise ValueError("declared witness complex required")

def _matrices(r):
    sizes=[unpack(v,"Z") for v in r["dimensions"]]
    D=[s.zeros(0,sizes[0])]
    for i,b in enumerate(r["boundaries"]):
        n,m=unpack(b["rows"],"Z"),unpack(b["columns"],"Z")
        if (n,m)!=(sizes[i],sizes[i+1]):raise ArithmeticError("boundary shape")
        D.append(s.Matrix(n,m,[unpack(v,"Z") for row in b["entries"] for v in row]))
    D.append(s.zeros(sizes[-1],0))
    return sizes,D

def representatives(obj,*,filled=True,queries=()):
    """queries are (degree, exact rational chain tuple) in canonical basis."""
    if type(queries) is not tuple or len(queries)>32:raise ValueError("query bound")
    r=_source(obj,filled);sizes,D=_matrices(r)
    if any(n>MAX_DIM for n in sizes):raise ValueError("representative dimension bound")
    pairs=[];groups=[]
    for k,n in enumerate(sizes):
        G,U=_degree(D[k],D[k+1]);pairs.append((G,U))
        if G.cols!=unpack(r["betti"][k],"Z"):raise ArithmeticError("Betti mismatch")
        groups.append({"degree":pack("Z",k),"cycles":[_wire(G[:,i]) for i in range(G.cols)],
                       "dual_cocycles":[_wire(U[i,:]) for i in range(U.rows)]})
    results=[]
    for query in queries:
        if type(query) is not tuple or len(query)!=2:raise ValueError("degree and chain")
        k,v=query
        if type(k) is not int or not 0<=k<len(sizes) or type(v) is not tuple or len(v)!=sizes[k]:
            raise ValueError("chain layout")
        c=s.Matrix([rational(x) for x in v])
        if D[k]*c!=s.zeros(D[k].rows,1):raise ValueError("query is not a cycle")
        G,U=pairs[k];a=U*c;res=c-G*a
        b=_solve(D[k+1],res)
        if c!=G*a+D[k+1]*b:raise ArithmeticError("cycle decomposition")
        results.append({"degree":pack("Z",k),"cycle":_wire(c),"coordinates":_wire(a),
                        "boundary_preimage":_wire(b),"rationally_null_homologous":not any(a)})
    return {"profile":"wsqit-rational-homology-representatives/v1",
            "integral_homology":r,"groups":groups,"queries":results}
