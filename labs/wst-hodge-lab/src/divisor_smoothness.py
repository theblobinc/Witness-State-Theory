"""Explicit finite-field unit-ideal certificates for the four affine Jacobian charts.
Verify the certificate by direct polynomial multiplication; no Gröbner trust.
"""
from itertools import product
from pathlib import Path
import json
import numpy as np
import sympy as sp
from divisor_explicit_norm import equations
import translate_basis as tb

def mons(n,d):
    return [e for e in product(range(d+1),repeat=n) if sum(e)<=d]
def poly_dict(f,z,p):
    return {tuple(e):int(c)%p for e,c in sp.Poly(f,*z,modulus=p).terms() if c%p}
def solve(a,b,p):
    a=np.column_stack([a,b]).astype(np.int64)%p;r=0;piv=[]
    for j in range(a.shape[1]-1):
        nz=np.flatnonzero(a[r:,j]); 
        if not len(nz):continue
        k=r+int(nz[0]);a[[k,r]]=a[[r,k]]
        a[r]=a[r]*pow(int(a[r,j]),-1,p)%p
        vec=a[:,j].copy();vec[r]=0;a=(a-vec[:,None]*a[r])%p
        piv.append(j);r+=1
        if r==len(a):break
    if np.any(a[r:,-1]):return None
    ans=np.zeros(a.shape[1]-1,dtype=np.int64);ans[piv]=a[:r,-1]
    return ans
def verify(gens,terms,p):
    out={}
    for i,e,c in terms:
        for f,d in gens[i].items():
            k=tuple(x+y for x,y in zip(e,f));out[k]=(out.get(k,0)+c*d)%p
    return {k:v for k,v in out.items() if v}=={(0,0,0):1}
def run():
    p=109; x=sp.symbols("x0:4");q,_,c,_,_=equations(2,1,-1)
    def f(poly):return sum(tb.specialize(v)*sp.prod(x[j]**e[j] for j in range(4)) for e,v in poly.items())
    q0=f(q);c0=f(c)
    M=[sp.diff(q0,x[i])*sp.diff(c0,x[j])-sp.diff(q0,x[j])*sp.diff(c0,x[i]) for i in range(4) for j in range(i+1,4)]
    result=[]
    for chart in range(4):
        z=[v for i,v in enumerate(x) if i!=chart]
        gens=[poly_dict(g.subs(x[chart],1),z,p) for g in [q0,c0,*M]]
        for D in range(3,10):
            exps=mons(3,D);idx={e:i for i,e in enumerate(exps)}
            cols=[(i,e) for i,g in enumerate(gens) if g for e in mons(3,D-max(map(sum,g)))]
            a=np.zeros((len(exps),len(cols)),dtype=np.int64);b=np.zeros(len(exps),dtype=np.int64);b[idx[(0,0,0)]]=1
            for j,(i,e) in enumerate(cols):
                for f,v in gens[i].items():a[idx[tuple(x+y for x,y in zip(e,f))],j]=v
            ans=solve(a,b,p)
            if ans is not None:
                terms=[[i,list(e),int(v)] for (i,e),v in zip(cols,ans) if v]
                if not verify(gens,terms,p):raise ValueError("unit identity")
                result.append({"chart":chart,"degree_bound":D,"unit_identity_terms":terms,
                               "generator_count":len(gens),"generator_terms":[[[list(e),v] for e,v in sorted(g.items())] for g in gens]})
                break
        else:raise ValueError("no unit certificate")
    return {"schema":"wst-hodge-divisor-smoothness/v1","prime":p,"mu":tb.MU,"cube_root_two":tb.C,"charts":result,
            "scope":"All four affine Jacobian ideals explicitly contain 1 over F109. Projective singular locus over the localized coefficient ring is closed and proper over the base; smooth reduction rules out a singular generic fiber. Smooth connected (2,3) complete intersection is geometrically integral."}
if __name__=="__main__":
    import sys
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
    print([(x["chart"],x["degree_bound"],len(x["unit_identity_terms"])) for x in r["charts"]])
