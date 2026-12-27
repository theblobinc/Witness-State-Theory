"""Exact truncated free-word signatures and based affine holonomy."""
from math import comb
import sympy as s
from .weighted_assembly_paths import AssemblyPaths,Port
from .weighted_assembly_invariants import analyze,rational
from .multivariate_wire import _q,_uq
from .wst_scalar import pack

def magnus(word,order=4):
    if type(word) is not tuple or len(word)>64 or type(order) is not int or not 1<=order<=4:
        raise ValueError("word or order bound")
    if any(type(v) is not tuple or len(v)!=2 or type(v[0]) is not str or not v[0] or len(v[0])>128 or type(v[1]) is not int or v[1] not in (-1,1) for v in word):
        raise ValueError("signed generator letter")
    if len({a for a,b in word})>8:raise ValueError("generator bound")
    out={():1}
    for a,b in word:
        nxt={}
        for w,c in out.items():
            limit=min(order-len(w),1) if b==1 else order-len(w)
            for k in range(limit+1):
                v=w+(a,)*k
                nxt[v]=nxt.get(v,0)+c*((-1)**k if b==-1 else 1)
        out={w:c for w,c in nxt.items() if c}
        if len(out)>4096:raise ValueError("Magnus support bound")
        for c in out.values():rational(c)
    return {"profile":"wsqit-truncated-magnus-word/v1","order":pack("Z",order),
            "terms":[{"monomial":list(w),"coefficient":pack("Z",c)} for w,c in sorted(out.items(),key=lambda x:(len(x[0]),x[0]))],
            "first_nonconstant_degree":None if len(out)==1 else pack("Z",min(len(w) for w in out if w)),
            "identity_through_order":len(out)==1}

def inverse(word):return tuple((a,-b) for a,b in reversed(word))

def commutator(a,b):return a+b+inverse(a)+inverse(b)

def holonomy(net,loops,word,degree=1,order=4):
    sig=magnus(word,order)
    if type(net) is not AssemblyPaths or type(loops) is not tuple or not 1<=len(loops)<=8:
        raise ValueError("bounded named loops")
    if any(type(v) is not tuple or len(v)!=2 or type(v[0]) is not str or not v[0] or len(v[0])>128 or type(v[1]) is not tuple for v in loops):
        raise ValueError("named loop")
    if len(dict(loops))!=len(loops):raise ValueError("duplicate loop")
    if type(degree) is not int or not 0<=degree<=3:raise ValueError("degree bound")
    if any(a not in dict(loops) for a,b in word):raise ValueError("unknown loop name")
    base=None;ops={};records=[]
    def checked(M):
        for v in M:rational(v)
        return M
    def wire(M):return [[_q(rational(v)) for v in row] for row in M.tolist()]
    for name,steps in sorted(loops):
        r=net.path(steps)
        if not r["closed"]:raise ValueError("closed path required")
        p=Port(*r["source"])
        if base is None:base=p
        if p!=base:raise ValueError("same concrete base port required")
        point=net.witness(p).point
        if comb(len(point)+degree,degree)>16:raise ValueError("holonomy basis bound")
        M=tuple(tuple(_uq(v) for v in row) for row in r["matrix"])
        a,b=_uq(r["scale"]),_uq(r["offset"])
        d=analyze(M,point,a,b,degree)
        L=s.Matrix([[_uq(v) for v in row] for row in d["operator"]])
        n=L.rows
        h=s.zeros(n,1);h[0]=b
        H=checked(L.row_join(h).col_join(s.zeros(1,n).row_join(s.ones(1,1))))
        ops[name]=H
        records.append({"name":name,"steps":steps,"matrix":r["matrix"],"scale":r["scale"],"offset":r["offset"],"operator":wire(H),"invertible":H.det()!=0})
    H=s.eye(n+1)
    for name,sign in word:
        T=ops[name]
        if sign==-1:
            if T.det()==0:raise ValueError("singular loop has no algebraic inverse")
            T=checked(T.inv())
        H=checked(T*H)
    L=H[:n,:n];h=H[:n,n]
    return {"profile":"wsqit-based-affine-loop-holonomy/v1","assembly_signature":net.assembly.signature(),
            "base_port":base.record(),"degree":pack("Z",degree),"loops":records,
            "word":word,"magnus":sig,"operator":wire(H),"linear_trace":_q(rational(s.trace(L))),
            "affine_trace":_q(rational(s.trace(H))),"characteristic_polynomial":[_q(rational(v)) for v in H.charpoly().all_coeffs()],
            "linear_rank":pack("Z",L.rank()),"identity_operator":H==s.eye(n+1),
            "affine_fixed_set_empty":(s.eye(n)-L).rank()!=(s.eye(n)-L).row_join(h).rank()}
