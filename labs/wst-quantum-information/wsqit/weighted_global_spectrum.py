"""Exact primary projectors and eventual information loss for assembly dynamics.

Uses the live bounded synchronous operator and existing rational spectral
helpers. Projected affine forcing is retained separately from differences.
"""
import sympy as s
from .weighted_assembly_dynamics import dynamics
from .weighted_assembly_spectrum import _bounded,_eval,_classification,MAX_SPECTRAL_BASIS
from .weighted_assembly_invariants import rational
from .multivariate_wire import _q,_uq,_w,_uw
from .multivariate_witness import MultivariateWitness,parameters
from .wst_scalar import pack,unpack

def _matrix(rows):
    return s.Matrix([[_uq(v) for v in r] for r in rows])

def _wire(m):
    return [[_q(rational(v)) for v in row] for row in m.tolist()]

def analyze_global(net,ports,channels,retention,degree=1,rounds=4):
    # Check spectral size before constructing the global dynamics.
    from math import comb
    from .weighted_assembly_paths import AssemblyPaths,Port
    if type(net) is not AssemblyPaths or type(ports) is not tuple or not ports or any(type(p) is not Port for p in ports):
        raise ValueError("declared assembly ports")
    if type(degree) is not int or not 0<=degree<=3:
        raise ValueError("degree bound")
    if sum(comb(len(net.witness(p).point)+degree,degree) for p in ports)>MAX_SPECTRAL_BASIS:
        raise ValueError("global spectral basis bound")
    r=dynamics(net,ports,channels,retention,degree,rounds)
    L=_matrix(r["operator"]);h=_matrix(r["offset"])
    n=L.rows;I=s.eye(n);Z=s.zeros(n)
    data=[];i=0
    for p in r["ports"]:
        point=tuple(_uq(v) for v in p["point"]);xs=parameters(len(point))
        es=[tuple(unpack(v,"Z") for v in e) for e in p["exponents"]]
        data.append((p["port"],point,xs,es,i));i+=len(es)
    if i!=n:raise ArithmeticError("coefficient layout")
    def germ_wire(v):
        _bounded(v);out=[]
        for p,pt,xs,es,i in data:
            expr=s.Add(*(v[i+j]*s.prod((x-t)**k for x,t,k in zip(xs,pt,e)) for j,e in enumerate(es)))
            out.append({"port":p,"germ":_w(MultivariateWitness(expr,pt))})
        return out
    initial=[]
    for row,(p,pt,xs,es,i) in zip(r["history"][0],data):
        if row["port"]!=p:raise ArithmeticError("initial port layout")
        z=s.symbols("t1:"+str(len(xs)+1))
        f=_uw(row["germ"],pt).expr
        q=s.Poly(s.expand(f.subs(dict(zip(xs,[a+b for a,b in zip(pt,z)])),simultaneous=True)),*z,domain=s.QQ)
        initial.extend(q.coeff_monomial(s.prod(a**k for a,k in zip(z,e))) for e in es)
    c=s.Matrix(initial)
    t=s.Symbol("lambda")
    cp=s.Poly(L.charpoly(t).as_expr(),t,domain=s.QQ)
    for v in cp.all_coeffs():rational(v)
    factors=[(f.monic(),m) for f,m in cp.factor_list()[1]]
    blocks=[];vectors=[];start=0
    for f,m in factors:
        B=_eval(f,L);power=B
        dim=f.degree()*m
        for j in range(1,m+1):
            basis=power.nullspace()
            if len(basis)==dim:break
            if j<m:power=_bounded(power*B)
        if len(basis)!=dim or any(power*v!=s.zeros(n,1) for v in basis):
            raise ArithmeticError("primary basis")
        vectors.extend(basis)
        blocks.append((f,m,j,start,dim));start+=dim
    S=s.Matrix.hstack(*vectors)
    if S.shape!=(n,n) or S.rank()!=n:raise ArithmeticError("primary direct sum")
    Sinv=_bounded(S.inv());rows=[];projectors=[]
    for f,m,j,start,dim in blocks:
        P=_bounded(S[:,start:start+dim]*Sinv[start:start+dim,:])
        if P*P!=P or P*L!=L*P or P.rank()!=dim:raise ArithmeticError("projector")
        if any(P*Q!=Z or Q*P!=Z for Q in projectors):raise ArithmeticError("projector orthogonality")
        projectors.append(P)
        cls,order=_classification(f)
        rows.append({"factor":[_q(v) for v in f.all_coeffs()],
          "multiplicity":pack("Z",m),"dimension":pack("Z",dim),"primary_exponent":pack("Z",j),
          "classification":cls,"root_order":None if order is None else pack("Z",order),
          "whole_difference_block_period_divides":pack("Z",order) if order is not None and j==1 else None,
          "projector":_wire(P),"initial_component":germ_wire(P*c),"affine_forcing":germ_wire(P*h)})
    if sum(projectors,Z)!=I:raise ArithmeticError("projector completeness")
    # ker(L^k) grows monotonically until rank stabilizes. From that step
    # the image is stable and L is invertible on the stable image.
    ranks=[n];power=I
    for k in range(1,n+2):
        power=_bounded(L*power);rank=power.rank();ranks.append(rank)
        if rank==ranks[-2]:break
    else:raise ArithmeticError("rank stabilization")
    stable_index=k-1
    stable=power.columnspace();lost=power.nullspace()
    if len(stable)+len(lost)!=n or s.Matrix.hstack(*(stable+lost)).rank()!=n:
        raise ArithmeticError("stable image and eventual kernel")
    if any(power*v!=s.zeros(n,1) for v in lost):raise ArithmeticError("eventual kernel residual")
    return {"profile":"wsqit-global-assembly-primary-projectors/v1",
            "dynamics":r,"characteristic_polynomial":[_q(v) for v in cp.all_coeffs()],
            "blocks":rows,"projectors_verified":True,
            "rank_filtration":[pack("Z",v) for v in ranks],
            "stable_index":pack("Z",stable_index),
            "stable_rank":pack("Z",rank),"eventual_nullity":pack("Z",n-rank),
            "stable_image_basis":[germ_wire(v) for v in stable],
            "eventual_loss_basis":[germ_wire(v) for v in lost]}
