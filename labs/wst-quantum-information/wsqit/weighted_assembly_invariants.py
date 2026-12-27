"""Exact finite-degree rational polynomial invariants of a closed assembly map.

Coefficients use centered monomials. The affine fixed set is either empty
or a particular solution plus the kernel of I-L. Period k means divides k.
"""
from fractions import Fraction
from itertools import product
import sympy as s
from .weighted_assembly_paths import AssemblyPaths,Port
from .multivariate_witness import MultivariateWitness,parameters,rational_point
from .multivariate_wire import _q,_uq,_w
from .wst_scalar import pack

MAX_DEGREE=4
MAX_BASIS=70
MAX_PERIOD=8
MAX_BITS=512

def rational(v):
    if type(v) not in (int,Fraction) and not isinstance(v,s.Rational):
        raise ValueError("exact rational required")
    q=s.Rational(v)
    if max(abs(int(q.p)).bit_length(),int(q.q).bit_length())>MAX_BITS:
        raise ValueError("rational size bound")
    return q

def analyze(matrix,point,scale=1,offset=0,degree=2,period=1):
    if type(point) is not tuple:raise ValueError("point tuple")
    n=len(point); xs=parameters(n); p=rational_point(tuple(rational(v) for v in point),n)
    if type(degree) is not int or not 0<=degree<=MAX_DEGREE:raise ValueError("degree bound")
    if type(period) is not int or not 1<=period<=MAX_PERIOD:raise ValueError("period bound")
    if type(matrix) is not tuple or len(matrix)!=n or any(type(row) is not tuple or len(row)!=n for row in matrix):
        raise ValueError("square closed-path map")
    M=s.Matrix([[rational(v) for v in row] for row in matrix])
    a,b=rational(scale),rational(offset)
    exponents=sorted((e for e in product(range(degree+1),repeat=n) if sum(e)<=degree),key=lambda e:(sum(e),e))
    N=len(exponents)
    if N>MAX_BASIS:raise ValueError("basis bound")
    z=s.symbols("t1:"+str(n+1))
    monomials=[s.prod(v**k for v,k in zip(z,e)) for e in exponents]
    mapped=M*s.Matrix(z)
    columns=[]
    for e in exponents:
        q=s.Poly(s.expand(a*s.prod(v**k for v,k in zip(mapped,e))),*z,domain=s.QQ)
        columns.append(s.Matrix([rational(q.coeff_monomial(m)) for m in monomials]))
    L=s.Matrix.hstack(*columns)
    d=s.zeros(N,1);d[0]=b
    # Affine iteration, not L**k alone when offset is nonzero.
    K=s.eye(N); h=s.zeros(N,1)
    for _ in range(period):
        K=L*K;h=L*h+d
        for v in list(K)+list(h):rational(v)
    A=s.eye(N)-K
    R,pivots=A.row_join(h).rref()
    empty=N in pivots
    kernel=A.nullspace()
    def wire(c):
        expr=s.Add(*(v*s.prod((x-t)**k for x,t,k in zip(xs,p,e)) for v,e in zip(c,exponents)))
        return _w(MultivariateWitness(expr,p))
    particular=None
    if not empty:
        q=s.zeros(N,1)
        for row,col in enumerate(pivots):q[col]=R[row,N]
        if A*q!=h:raise ArithmeticError("invalid particular solution")
        particular=wire(q)
    if any(A*v!=s.zeros(N,1) for v in kernel):raise ArithmeticError("invalid nullspace")
    lost=L.nullspace()
    if any(L*v!=s.zeros(N,1) for v in lost):raise ArithmeticError("invalid kernel")
    rank=L.rank()
    return {"profile":"wsqit-centered-polynomial-invariants/v1",
            "point":[_q(t) for t in p],"degree":pack("Z",degree),"period_divides":pack("Z",period),
            "domain_matrix":[[_q(v) for v in row] for row in M.tolist()],
            "scale":_q(a),"offset":_q(b),
            "basis_exponents":[[pack("Z",v) for v in e] for e in exponents],
            "operator":[[_q(rational(v)) for v in row] for row in L.tolist()],
            "rank":pack("Z",rank),"nullity":pack("Z",N-rank),
            "one_round_information_kernel":[wire(v) for v in lost],
            "fixed_set_empty":empty,"homogeneous_fixed_dimension":pack("Z",len(kernel)),
            "homogeneous_fixed_basis":[wire(v) for v in kernel],"particular":particular}

def analyze_path(net,steps,degree=2,period=1):
    if type(net) is not AssemblyPaths:raise ValueError("assembly paths required")
    path=net.path(steps)
    if not path["closed"]:raise ValueError("closed concrete port required")
    p=net.witness(Port(*path["source"])).point
    r=analyze(tuple(tuple(_uq(v) for v in row) for row in path["matrix"]),
              p,_uq(path["scale"]),_uq(path["offset"]),degree,period)
    return {"path":path,"analysis":r}
