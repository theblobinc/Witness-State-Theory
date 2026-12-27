"""Conditional (2,3)-CI search via 20 length-two line restrictions.
A screen over F_p, not an obstruction over C or to non-CI representatives.
"""
from itertools import product
from pathlib import Path
import json
import numpy as np
from divisor_equation_target import transformed_factors

def monomials(d):
    return [e for e in product(range(d+1),repeat=4) if sum(e)==d]

def rank(a,p):
    a=np.array(a,dtype=np.int64)%p;k=0
    for j in range(a.shape[1]):
        z=np.flatnonzero(a[k:,j])
        if not len(z):continue
        i=int(z[0])+k;a[[i,k]]=a[[k,i]]
        a[k]=a[k]*pow(int(a[k,j]),-1,p)%p
        a[k+1:]=(a[k+1:]-a[k+1:,j,None]*a[k])%p
        k+=1
        if k==len(a):break
    return k

def line_parameter(t,p,mu):
    # Equations are disjoint two-variable linear forms.
    out=[None]*4
    for i,f in enumerate(transformed_factors(t)):
        a=[]
        for e,c in f.items():
            assert sum(e)==1 and not any(c[4:])
            a.append((e.index(1),sum(x*pow(mu,j,p) for j,x in enumerate(c[:4]))%p))
        (u,c),(v,d)=a
        out[u]=(i,1);out[v]=(i,-c*pow(d,-1,p)%p)
    return out

def restriction(d,t,p,mu):
    par=line_parameter(t,p,mu);a=np.zeros((d+1,len(monomials(d))),dtype=np.int64)
    for j,e in enumerate(monomials(d)):
        k=sum(e[i]*par[i][0] for i in range(4));c=1
        for i in range(4):c=c*pow(par[i][1],e[i],p)%p
        a[k,j]=c
    return a

def constraints(q,mat,p):
    # For nonzero binary quadratic q, cubic q*l has dimension 2.
    a,b,c=map(int,q)
    n=np.array([[a,b,c,0],[0,a,b,c]],dtype=np.int64)%p
    if not np.any(n):return None
    piv=[];k=0
    for j in range(4):
        z=np.flatnonzero(n[k:,j])
        if not len(z):continue
        i=int(z[0])+k;n[[k,i]]=n[[i,k]];n[k]=n[k]*pow(int(n[k,j]),-1,p)%p
        for i in range(2):
            if i!=k:n[i]=(n[i]-n[i,j]*n[k])%p
        piv.append(j);k+=1
        if k==2:break
    null=[]
    for j in range(4):
        if j in piv:continue
        v=np.zeros(4,dtype=np.int64);v[j]=1
        for i,z in enumerate(piv):v[z]=-n[i,j]
        null.append(v@mat%p)
    return null

def screen(target,p=13,mu=2):
    assert (pow(mu,4,p)-pow(mu,2,p)+1)%p==0 and pow(mu,6,p)==p-1
    diag=[j for j,e in enumerate(monomials(2)) if max(e)==2]
    results={}
    for sign in ("plus","minus"):
        lines=[t for t in target["intersection_controls"] if t["kind"]=="line" and t["intersection_"+sign]==2]
        assert len(lines)==20
        rs=[(restriction(2,t,p,mu),restriction(3,t,p,mu)) for t in lines]
        count=skip=0;hist={};survive=[]
        for first in range(4):
            for tail in product(range(p),repeat=3-first):
                q=np.zeros(10,dtype=np.int64);q[diag[first]]=1
                for j,v in zip(diag[first+1:],tail):q[j]=v
                count+=1;cs=[]
                for m,n in rs:
                    c=constraints(m@q%p,n,p)
                    if c is None:skip+=1;break
                    cs.extend(c)
                else:
                    r=rank(cs,p);hist[r]=hist.get(r,0)+1
                    if r<=15:survive.append({"quadric":q.tolist(),"rank":r})
        results[sign]={"projective_diagonal_quadrics":count,"containing_target_line":skip,"rank_histogram":hist,"survivors":survive}
    return {"schema":"wst-hodge-diagonal-quadric-screen/v1","prime":p,"mu":mu,"quadratic_monomials":monomials(2),"results":results,
            "scope":"F_p diagonal quadrics only; line-free (2,3) CI candidates with q nonzero on the 20 designated lines; rank <=15 necessary, not sufficient; no char-zero exclusion"}
if __name__=="__main__":
    import sys
    r=screen(json.loads(Path(sys.argv[1]).read_bytes()))
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")
    print({k:{x:y for x,y in v.items() if x!="survivors"}|{"survivors":len(v["survivors"])} for k,v in r["results"].items()})
