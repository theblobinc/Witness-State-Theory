"""Exact inverse gain design on a declared assembly topology.

Solve linear constraints on the synchronous affine coefficient operator.
No topology invention, nonlinear map fitting, positivity or optimality claim.
"""
from fractions import Fraction
from itertools import product
import sympy as s
from .weighted_assembly_paths import AssemblyPaths,Port
from .weighted_assembly_dynamics import dynamics,Channel,MAX_DIM,MAX_PORTS
from .weighted_assembly_invariants import rational
from .multivariate_wire import _q,_uq
from .wst_scalar import pack

MAX_VARIABLES=32
MAX_CONSTRAINTS=64

def design(net,ports,hops,degree=1,actions=(),fixed=(),conserved=(),rounds=2):
    """Vectors use sorted ports and centered monomials (degree, exponent order).

    actions: (input difference, desired output difference) pairs.
    fixed: absolute coefficient vectors. conserved: linear covectors.
    Every selected retention and candidate hop gain is an unknown rational.
    """
    if type(net) is not AssemblyPaths or type(ports) is not tuple or not 1<=len(ports)<=MAX_PORTS or any(type(p) is not Port for p in ports) or len(set(ports))!=len(ports):
        raise ValueError("unique selected ports")
    if type(degree) is not int or not 0<=degree<=3:raise ValueError("degree")
    if type(hops) is not tuple or any(type(h) is not tuple or h not in net.hops for h in hops) or len(set(hops))!=len(hops):
        raise ValueError("unique declared hops")
    if len(ports)+len(hops)>MAX_VARIABLES:raise ValueError("design variable bound")
    if any(type(v) is not tuple for v in (actions,fixed,conserved)) or sum(map(len,(actions,fixed,conserved)))>MAX_CONSTRAINTS:
        raise ValueError("constraint bound")
    ports=tuple(sorted(ports));hops=tuple(sorted(hops));data={};n=0
    for p in ports:
        w=net.witness(p);d=len(w.point);z=s.symbols("t1:"+str(d+1))
        es=sorted((e for e in product(range(degree+1),repeat=d) if sum(e)<=degree),key=lambda e:(sum(e),e))
        ms=[s.prod(t**k for t,k in zip(z,e)) for e in es]
        data[p]=(w,z,es,ms,n);n+=len(es)
    if n>MAX_DIM:raise ValueError("coefficient dimension")
    terms=[];variables=[]
    for p in ports:
        _,_,es,_,i=data[p];L=s.zeros(n);L[i:i+len(es),i:i+len(es)]=s.eye(len(es))
        terms.append((L,s.zeros(n,1)));variables.append(("retention",p.record()))
    for key in hops:
        u,v,M,a,b=net.hops[key]
        if u not in data or v not in data:raise ValueError("hop outside selected ports")
        _,_,eu,_,i=data[u];_,z,ev,ms,j=data[v]
        mapped=s.Matrix(M)*s.Matrix(z)
        cols=[]
        for e in eu:
            q=s.Poly(s.expand(rational(a)*s.prod(t**k for t,k in zip(mapped,e))),*z,domain=s.QQ)
            cols.append(s.Matrix([rational(q.coeff_monomial(m)) for m in ms]))
        L=s.zeros(n);L[j:j+len(ev),i:i+len(eu)]=s.Matrix.hstack(*cols)
        h=s.zeros(n,1);h[j]=rational(b)
        terms.append((L,h));variables.append(("gain",key))
    def vec(v):
        if type(v) is not tuple or len(v)!=n:raise ValueError("coefficient vector")
        return s.Matrix([rational(x) for x in v])
    rows=[];rhs=[];checks=[]
    def equation(columns,target):
        for i,x in enumerate(target):
            rows.append([rational(c[i]) for c in columns]);rhs.append(rational(x))
    for pair in actions:
        if type(pair) is not tuple or len(pair)!=2:raise ValueError("action pair")
        u,v=map(vec,pair)
        equation([L*u for L,h in terms],v);checks.append(("action",u,v))
    for u in fixed:
        u=vec(u);equation([L*u+h for L,h in terms],u);checks.append(("fixed",u,u))
    for v in conserved:
        v=vec(v);equation([(v.T*L).T for L,h in terms],v)
        equation([s.Matrix([(v.T*h)[0]]) for L,h in terms],s.zeros(1,1));checks.append(("conserved",v,v))
    k=len(terms);A=s.Matrix(rows) if rows else s.zeros(0,k);b=s.Matrix(rhs) if rhs else s.zeros(0,1)
    R,piv=A.row_join(b).rref();empty=k in piv
    def vw(v):return [_q(rational(x)) for x in v]
    record={"profile":"wsqit-inverse-affine-assembly-gains/v1","assembly_signature":net.assembly.signature(),
            "degree":pack("Z",degree),"ports":[{"port":p.record(),"point":vw(data[p][0].point),
            "exponents":[[pack("Z",x) for x in e] for e in data[p][2]]} for p in ports],
            "variables":variables,"equations":[vw(row) for row in A.tolist()],"rhs":vw(b),
            "infeasible":empty,"constraint_rank":pack("Z",A.rank()),"solution":None,
            "homogeneous_basis":[vw(v) for v in A.nullspace()],"realized":None}
    if empty:return record
    solution=s.zeros(k,1)
    for i,j in enumerate(piv):solution[j]=R[i,k]
    if A*solution!=b:raise ArithmeticError("design residual")
    L=s.zeros(n);h=s.zeros(n,1)
    for x,(B,d) in zip(solution,terms):L+=x*B;h+=x*d
    def frac(x):return Fraction(int(x.p),int(x.q))
    keep=tuple((p,frac(solution[i])) for i,p in enumerate(ports))
    channels=tuple(Channel(key,frac(solution[len(ports)+i])) for i,key in enumerate(hops) if solution[len(ports)+i]!=0)
    r=dynamics(net,ports,channels,keep,degree,rounds)
    actual=s.Matrix([[_uq(v) for v in row] for row in r["operator"]])
    offset=s.Matrix([[_uq(v) for v in row] for row in r["offset"]])
    if L!=actual or h!=offset:raise ArithmeticError("independent realization mismatch")
    for mode,u,v in checks:
        if mode=="action" and actual*u!=v:raise ArithmeticError("action constraint")
        if mode=="fixed" and actual*u+offset!=u:raise ArithmeticError("fixed constraint")
        if mode=="conserved" and (u.T*actual!=u.T or (u.T*offset)[0]!=0):raise ArithmeticError("conservation constraint")
    record["solution"]=vw(solution);record["realized"]=r
    return record
