"""Exact norm equation search over prime fields for a symmetric target.
Char-zero existence reduction is in docs/SYMMETRIC_DIVISOR.md. Finite
field results do not exclude extensions or bad specializations.
"""
import hashlib,json
from itertools import product
from pathlib import Path
import numpy as np
from divisor_quadric_screen import monomials,restriction,rank

def mul(a,b,p):
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):r[i+j]=(r[i+j]+x*y)%p
    return r
def add(a,b,p,s=1):
    r=[0]*max(len(a),len(b))
    for i,x in enumerate(a):r[i]=x%p
    for i,x in enumerate(b):r[i]=(r[i]+s*x)%p
    return r
def scale(a,s,p):return [x*s%p for x in a]
def trim(a):
    a=list(map(int,a))
    while a and not a[-1]:a.pop()
    return a
def sqrtpoly(a,n,p,roots):
    """All square roots of binary degree 2n polynomial (dehomogenized)."""
    a=trim(a)
    if not a:return [[0]*(n+1)]
    if (len(a)-1)%2 or len(a)>2*n+1:return []
    d=(len(a)-1)//2;out=[]
    for s in roots[a[-1]]:
        b=[0]*(d+1);b[d]=s; inv=pow(2*s,-1,p)
        for i in range(d-1,-1,-1):
            j=d+i
            b[i]=(a[j]-sum(b[k]*b[j-k] for k in range(i+1,d))) * inv%p
        if trim(mul(b,b,p))==a:out.append(b+[0]*(n-d))
    return out
def gcd_degree(a,b,p,n,m):
    # Binary homogeneous gcd degree, including point at infinity.
    a=trim(a);b=trim(b)
    if not a:return m
    if not b:return n
    inf=min(n+1-len(a),m+1-len(b))
    while b:
        inv=pow(b[-1],-1,p)
        while len(a)>=len(b):
            c=a[-1]*inv%p;off=len(a)-len(b)
            for i,x in enumerate(b):a[i+off]=(a[i+off]-c*x)%p
            a=trim(a)
        a,b=b,a
    return len(a)-1+inf
def q_vector(R,u):
    v=np.zeros(10,dtype=np.int64);M=monomials(2)
    for i,r in enumerate(R):v[M.index((i,0,0,2-i))]=r
    v[M.index((0,2,0,0))]=1;v[M.index((0,0,2,0))]=u
    return v
def c_vector(P,Q,L,k):
    v=np.zeros(20,dtype=np.int64);M=monomials(3)
    for j,a in enumerate((P,Q,L,[k])):
        for i,r in enumerate(a):v[M.index((i,0,j,3-j-i))]=r
    return v
def run(target,p,mu):
    assert pow(mu,6,p)==p-1 and (pow(mu,4,p)-pow(mu,2,p)+1)%p==0
    roots=[[] for _ in range(p)]
    for i in range(p):roots[i*i%p].append(i)
    lines=[t for t in target["intersection_controls"] if t["kind"]=="line"]
    qrs=np.array([restriction(2,t,p,mu) for t in lines])
    crs=np.array([restriction(3,t,p,mu) for t in lines])
    targets={s:[t["intersection_"+s] for t in lines] for s in ("plus","minus")}
    f=[1,0,0,0,0,0,1];roots_count=0;good=[];norm_solutions=0;bad_q=0;hist={}
    base=[]
    for R in product(range(p),repeat=3):
        R2=mul(R,R,p);R3=mul(R2,R,p)
        for P in sqrtpoly(add(f,R3,p,-1),3,p,roots):base.append((R,R2,P))
    for R,R2,P in base:
        for u in range(p):
            q=q_vector(R,u);qvals=qrs@q%p
            if np.any(np.all(qvals==0,axis=1)):bad_q+=1;continue
            # All line-free candidates, no reduction rank assumption.
            for k in roots[(u**3-1)%p]:
                if k:
                    inv=pow(2*k,-1,p)
                    # Endpoint quartics constrain each coefficient of L separately.
                    # Keep every root; then test all cross-coefficients exactly.
                    ends=[[l for l in range(p)
                           if (2*P[i*3]*l-((l*l+3*u*u*R[i*2])*inv)**2+3*u*R[i*2]**2)%p==0]
                          for i in (0,1)]
                    opts=((L,scale(add(mul(L,L,p),scale(R,3*u*u,p),p),inv,p)) for L in product(*ends))
                else:
                    opts=((L,Q) for L in sqrtpoly(scale(R,-3*u*u,p),1,p,roots)
                          for Q in sqrtpoly(add(scale(mul(P,L,p),2,p),scale(R2,3*u,p),p),2,p,roots))
                for L,Q in opts:
                    if any(add(add(scale(mul(P,L,p),2,p),mul(Q,Q,p),p,-1),scale(R2,3*u,p),p)):continue
                    if any(add(add(mul(L,L,p),scale(Q,2*k,p),p,-1),scale(R,3*u*u,p),p)):raise ValueError("middle coefficient")
                    norm_solutions+=1;c=c_vector(P,Q,L,k);cvals=crs@c%p
                    actual=[gcd_degree(a,b,p,2,3) for a,b in zip(qvals,cvals)]
                    matches=[s for s in targets if actual==targets[s]]
                    dist=min(sum(x!=y for x,y in zip(actual,targets[s])) for s in targets)
                    hist[str(dist)]=hist.get(str(dist),0)+1
                    if matches:good.append({"R":list(R),"u":u,"P":P,"Q":Q,"L":list(L),"k":k,"matches":matches})
    return {"schema":"wst-hodge-symmetric-norm-search/v1","p":p,"mu":mu,"binary_R_tested":p**3,"binary_square_solutions":len(base),"q_variants_with_known_line":bad_q,"line_free_norm_solutions":norm_solutions,"line_intersection_mismatch_histogram":hist,"matching_candidates":good,"scope":"All normalized symmetric norm solutions over this prime field with no known Fermat line in q. No assertion about extension-field solutions or reduction of complex solutions."}
if __name__=="__main__":
    import sys
    w=json.loads(Path(sys.argv[1]).read_bytes());p=int(sys.argv[3]);mu=int(sys.argv[4]);r=run(w,p,mu)
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+'\n')
    print({k:v for k,v in r.items() if k!="matching_candidates"});print("matches",len(r["matching_candidates"]))
