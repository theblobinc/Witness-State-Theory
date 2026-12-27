"""Geometry-constrained gain synthesis on modern weighted polygon networks.

Each selected seam has one shared gain for its two ordered endpoint transports.
Geometry uses exact cyclotomic closure, not parameter-space coordinates.
"""
from itertools import product,combinations
from fractions import Fraction
import sympy as s
from .weighted_network import WeightedNetwork
from .weighted_cyclotomic_geometry import realize
from .weighted_assembly_invariants import rational
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _q,_w
from .edge_transport import pullback
from .wst_scalar import pack

MAX_CANDIDATES=12
MAX_DIM=48
MAX_SUBSETS=4096

def synthesize(net,degree=1,actions=(),fixed=(),conserved=(),max_subsets=512,*,require_disjoint_interiors=False):
    if type(require_disjoint_interiors) is not bool:raise ValueError("spatial exclusion flag")
    if type(net) is not WeightedNetwork or len(net.links)>MAX_CANDIDATES:
        raise ValueError("bounded candidate network")
    if type(degree) is not int or not 0<=degree<=2 or type(max_subsets) is not int or not 1<=max_subsets<=MAX_SUBSETS:
        raise ValueError("degree or subset budget")
    if any(type(v) is not tuple for v in (actions,fixed,conserved)) or sum(map(len,(actions,fixed,conserved)))>64:
        raise ValueError("constraint bound")
    faces=tuple(sorted(net.faces.items()))
    links=tuple(sorted(net.links.values(),key=lambda l:l.id))
    # Validate supported cyclotomic domain before treating any subset as infeasible.
    realize(WeightedNetwork(faces,()))
    data={};N=0
    for name,p in faces:
        z=s.symbols("t1:"+str(len(p.point)+1))
        es=sorted((e for e in product(range(degree+1),repeat=len(z)) if sum(e)<=degree),key=lambda e:(sum(e),e))
        ms=[s.prod(x**k for x,k in zip(z,e)) for e in es]
        for i,v in enumerate(p.vertices,1):
            w=MultivariateWitness(s.Rational(v.weight)*v.witness.expr,p.point)
            data[(name,i)]=(w,z,es,ms,N);N+=len(es)
    if N>MAX_DIM:raise ValueError("global dimension bound")
    def coeff(expr,z,ms):
        try:q=s.Poly(s.expand(expr),*z,domain=s.QQ)
        except (s.PolynomialError,s.CoercionFailed) as e:raise ValueError("rational polynomial required") from e
        if not q.is_zero and q.total_degree()>degree:raise ValueError("degree bound")
        return s.Matrix([rational(q.coeff_monomial(m)) for m in ms])
    def coordinates(w,z,ms):
        return coeff(w.expr.subs(dict(zip(w.variables,[a+b for a,b in zip(w.point,z)])),simultaneous=True),z,ms)
    terms=[];initial=s.zeros(N,1);ports=tuple(data)
    for w,z,es,ms,i in data.values():
        L=s.zeros(N);L[i:i+len(es),i:i+len(es)]=s.eye(len(es))
        terms.append((L,s.zeros(N,1)))
        initial[i:i+len(es),0]=coordinates(w,z,ms)
    for l in links:
        e=l.seam;L=s.zeros(N);h=s.zeros(N,1)
        for u,v in zip(e.source_edge,e.target_edge):
            _,_,eu,_,i=data[(l.source,u)]
            _,z,ev,ms,j=data[(l.target,v)]
            mapped=s.Matrix(e.matrix)*s.Matrix(z)
            B=s.Matrix.hstack(*(coeff(rational(e.scale)*s.prod(t**k for t,k in zip(mapped,m)),z,ms) for m in eu))
            L[j:j+len(ev),i:i+len(eu)]+=B
            h[j]+=rational(e.offset)
        terms.append((L,h))
    def vec(v):
        if type(v) is not tuple or len(v)!=N:raise ValueError("coefficient vector")
        return s.Matrix([rational(x) for x in v])
    rows=[];rhs=[]
    def equation(columns,target):
        for i,x in enumerate(target):
            rows.append([rational(c[i]) for c in columns]);rhs.append(rational(x))
    for pair in actions:
        if type(pair) is not tuple or len(pair)!=2:raise ValueError("action pair")
        u,v=map(vec,pair);equation([L*u for L,h in terms],v)
    for u in fixed:
        u=vec(u);equation([L*u+h for L,h in terms],u)
    for v in conserved:
        v=vec(v);equation([(v.T*L).T for L,h in terms],v)
        equation([s.Matrix([(v.T*h)[0]]) for L,h in terms],s.zeros(1,1))
    K=len(ports);M=len(terms)
    A=s.Matrix(rows) if rows else s.zeros(0,M)
    b=s.Matrix(rhs) if rhs else s.zeros(0,1)
    def vw(v):return [_q(rational(x)) for x in v]
    def mw(v):return [vw(row) for row in v.tolist()]
    record={"profile":"wsqit-geometric-seam-gain-synthesis/v1","candidate_signature":net.signature(),
            "degree":pack("Z",degree),"dimension":pack("Z",N),
            "ports":[{"face":k,"corner":pack("Z",i),"point":vw(data[(k,i)][0].point),
                       "exponents":[[pack("Z",v) for v in e] for e in data[(k,i)][2]]} for k,i in ports],
            "candidates":[l.id for l in links],"equations":mw(A),"rhs":vw(b),
            "status":"infeasible","tested":pack("Z",0),"diagnostics":[],"result":None,
            "require_disjoint_interiors":require_disjoint_interiors}
    if A.rank()!=A.row_join(b).rank():
        record["status"]="linearly-infeasible";return record
    tested=0
    for size in range(len(links)+1):
        for subset in combinations(range(len(links)),size):
            if tested>=max_subsets:
                record["status"]="budget-exhausted";return record
            tested+=1;record["tested"]=pack("Z",tested)
            ids=[links[i].id for i in subset]
            cols=list(range(K))+[K+i for i in subset]
            B=A[:,cols];R,piv=B.row_join(b).rref()
            if len(cols) in piv:
                record["diagnostics"].append({"support":ids,"result":"linear-infeasible"});continue
            u=s.zeros(len(cols),1)
            for i,j in enumerate(piv):u[j]=R[i,len(cols)]
            if B*u!=b:raise ArithmeticError("constraint residual")
            active=tuple(i for j,i in enumerate(subset) if u[K+j]!=0)
            # A basic solution with zero gains has a smaller support, already
            # examined. Other solutions with all gains nonzero have the same
            # geometry as the full subset, so test the declared subset itself.
            used=set();duplicate=False
            for i in subset:
                l=links[i];e=l.seam
                for name,edge in ((l.source,e.source_edge),(l.target,e.target_edge)):
                    mark=(name,tuple(sorted(edge)))
                    if mark in used:duplicate=True
                    used.add(mark)
            if duplicate:
                record["diagnostics"].append({"support":ids,"result":"edge-ownership-conflict"});continue
            geom=realize(WeightedNetwork(faces,tuple(links[i] for i in subset)))
            if not geom["all_seams_consistent"]:
                record["diagnostics"].append({"support":ids,"result":"closure-conflict"});continue
            spatial=None
            if require_disjoint_interiors:
                from .weighted_spatial_audit import _audit_layout
                spatial=_audit_layout(geom)
                if not spatial["all_interiors_disjoint"]:
                    record["diagnostics"].append({"support":ids,"result":"interior-overlap",
                                                  "spatial_audit":spatial});continue
            if active!=subset:
                # All smaller supports have been checked. Removing edges
                # from a consistent realization preserves feasibility.
                raise ArithmeticError("smaller feasible support contradicted enumeration")
            L=s.zeros(N);h=s.zeros(N,1)
            for v,i in zip(u,cols):
                D,e=terms[i];L+=v*D;h+=v*e
            # Independent forward check using the exact germ pullback path.
            direct={p:s.Rational(u[i])*data[p][0].expr for i,p in enumerate(ports)}
            for j,i in enumerate(subset):
                l=links[i];e=l.seam
                for a,z in zip(e.source_edge,e.target_edge):
                    src=data[(l.source,a)][0];dst=data[(l.target,z)][0]
                    out,_=pullback(src,dst,e.matrix,e.scale,e.offset)
                    direct[(l.target,z)]+=u[K+j]*out.expr
            next_state=L*initial+h;germs=[]
            for p,(w,z,es,ms,i) in data.items():
                v=MultivariateWitness(direct[p],w.point)
                if coordinates(v,z,ms)!=next_state[i:i+len(es),0]:raise ArithmeticError("forward mismatch")
                germs.append({"face":p[0],"corner":pack("Z",p[1]),"germ":_w(v)})
            record["diagnostics"].append({"support":ids,"result":"feasible"})
            record["status"]="optimal"
            record["result"]={"seams":ids,"retention":vw(u[:K]),"gains":vw(u[K:]),
                              "operator":mw(L),"offset":vw(h),"next_state":germs,
                              "rank":pack("Z",L.rank()),"geometry":geom,"spatial_audit":spatial}
            return record
    return record
