"""Synchronous affine dynamics on a declared finite set of assembly ports.

All incoming weighted pullbacks are summed, plus explicit self-retention.
No implicit routing, normalization, conservation or physical interpretation.
"""
from dataclasses import dataclass
from itertools import product
from fractions import Fraction
import sympy as s
from .weighted_assembly_paths import AssemblyPaths,Port
from .weighted_assembly_invariants import rational
from .weighted_functional_identity import raw
from .multivariate_witness import MultivariateWitness,parameters
from .multivariate_wire import _q,_w
from .wst_scalar import pack

MAX_DIM=32
MAX_PORTS=16
MAX_ROUNDS=16

@dataclass(frozen=True)
class Channel:
    hop:tuple
    gain:Fraction=Fraction(1)

def dynamics(net,ports,channels,retention,degree=1,rounds=4):
    if type(net) is not AssemblyPaths or type(ports) is not tuple or not 1<=len(ports)<=MAX_PORTS:
        raise ValueError("declared ports")
    if any(type(p) is not Port for p in ports) or len(set(ports))!=len(ports):
        raise ValueError("unique ports")
    if type(degree) is not int or not 0<=degree<=3 or type(rounds) is not int or not 0<=rounds<=MAX_ROUNDS:
        raise ValueError("degree or round bound")
    if type(channels) is not tuple or len(channels)>64 or any(type(c) is not Channel or type(c.gain) is not Fraction or not c.gain for c in channels):
        raise ValueError("explicit nonzero channel gains")
    if len({c.hop for c in channels})!=len(channels):raise ValueError("duplicate channel")
    if type(retention) is not tuple or any(type(r) is not tuple or len(r)!=2 or type(r[0]) is not Port or type(r[1]) is not Fraction for r in retention):
        raise ValueError("explicit retention")
    keep=dict(retention)
    if len(keep)!=len(retention) or set(keep)!=set(ports):raise ValueError("retention required for every port")
    ports=tuple(sorted(ports)); data={}; N=0
    for p in ports:
        w=net.witness(p); n=len(w.point)
        z=s.symbols("t1:"+str(n+1))
        es=sorted((e for e in product(range(degree+1),repeat=n) if sum(e)<=degree),key=lambda e:(sum(e),e))
        ms=[s.prod(x**k for x,k in zip(z,e)) for e in es]
        data[p]=(w,z,es,ms,N);N+=len(es)
    if N>MAX_DIM:raise ValueError("global coefficient dimension bound")
    L=s.zeros(N); h=s.zeros(N,1); initial=s.zeros(N,1)
    def coeff(expr,z,ms):
        try:q=s.Poly(s.expand(expr),*z,domain=s.QQ)
        except (s.PolynomialError,s.CoercionFailed) as e:raise ValueError("rational polynomial required") from e
        if not q.is_zero and q.total_degree()>degree:raise ValueError("initial degree bound")
        return s.Matrix([rational(q.coeff_monomial(m)) for m in ms])
    for p,(w,z,es,ms,i) in data.items():
        n=len(es)
        L[i:i+n,i:i+n]=rational(keep[p])*s.eye(n)
        initial[i:i+n,0]=coeff(w.expr.subs(dict(zip(w.variables,[v+t for v,t in zip(w.point,z)])),simultaneous=True),z,ms)
    declarations=[]
    for c in sorted(channels,key=lambda c:c.hop):
        if c.hop not in net.hops:raise ValueError("unknown declared hop")
        u,v,M,a,b=net.hops[c.hop]
        if u not in data or v not in data:raise ValueError("channel outside selected ports")
        _,zu,eu,mu,i=data[u];_,zv,ev,mv,j=data[v]
        mapped=s.Matrix(M)*s.Matrix(zv)
        block=s.Matrix.hstack(*(coeff(rational(c.gain)*rational(a)*s.prod(t**k for t,k in zip(mapped,e)),zv,mv) for e in eu))
        L[j:j+len(ev),i:i+len(eu)]+=block
        h[j]+=rational(c.gain)*rational(b)
        declarations.append({"hop":c.hop,"source":u.record(),"target":v.record(),"gain":_q(rational(c.gain)),
          "matrix":[[_q(rational(x)) for x in row] for row in M],"scale":_q(rational(a)),"offset":_q(rational(b))})
    def checked(m):
        for v in m:rational(v)
        return m
    checked(L);checked(h)
    def wire(v):
        checked(v);rows=[]
        for p,(w,z,es,ms,i) in data.items():
            f=s.Add(*(v[i+j]*s.prod((x-t)**k for x,t,k in zip(w.variables,w.point,e)) for j,e in enumerate(es)))
            rows.append({"port":p.record(),"germ":_w(MultivariateWitness(f,w.point))})
        return rows
    def matrix_wire(m):return [[_q(rational(v)) for v in row] for row in m.tolist()]
    A=s.eye(N)-L
    R,piv=A.row_join(h).rref();empty=N in piv
    particular=None
    if not empty:
        q=s.zeros(N,1)
        for i,j in enumerate(piv):q[j]=R[i,N]
        if A*q!=h:raise ArithmeticError("fixed point")
        particular=wire(q)
    fixed=A.nullspace();lost=L.nullspace()
    # Linear conserved observables must annihilate both L-I and the offset.
    conserved=(L.T-s.eye(N)).col_join(h.T).nullspace()
    if any(A*v!=s.zeros(N,1) for v in fixed) or any(L*v!=s.zeros(N,1) for v in lost):
        raise ArithmeticError("kernel residual")
    if any(v.T*L!=v.T or (v.T*h)[0]!=0 for v in conserved):
        raise ArithmeticError("conservation residual")
    state=initial;seen={tuple(state):0};history=[wire(state)]
    first=period=None;status="round-budget-exhausted"
    for i in range(1,rounds+1):
        state=checked(L*state+h)
        if any((v.T*state)[0]!=(v.T*initial)[0] for v in conserved):raise ArithmeticError("conserved observable")
        history.append(wire(state));key=tuple(state)
        if key in seen:
            first=seen[key];period=i-first;status="fixed-point" if period==1 else "periodic";break
        seen[key]=i
    return {"profile":"wsqit-synchronous-assembly-polynomial-dynamics/v1",
      "assembly_signature":net.assembly.signature(),"degree":pack("Z",degree),
      "ports":[{"port":p.record(),"point":[_q(t) for t in data[p][0].point],
                "exponents":[[pack("Z",k) for k in e] for e in data[p][2]],"retention":_q(rational(keep[p]))} for p in ports],
      "channels":declarations,"operator":matrix_wire(L),"offset":matrix_wire(h),
      "dimension":pack("Z",N),"rank":pack("Z",L.rank()),
      "fixed_set_empty":empty,"fixed_particular":particular,"fixed_basis":[wire(v) for v in fixed],
      "information_kernel":[wire(v) for v in lost],"conserved_covectors":[matrix_wire(v.T)[0] for v in conserved],
      "status":status,"first":None if first is None else pack("Z",first),
      "period":None if period is None else pack("Z",period),"history":history}
