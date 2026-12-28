#!/usr/bin/env python3
"""Independent finite replay: no SymPy, no imports from the original witnesses.

Pure Python polynomial arithmetic in F_p. Rational construction and
denominator reduction legitimacy are explained in the companion audit.
Checks are deliberately separated from the theorem-level geometry.
"""
import json, random
from math import gcd, isqrt, prod
from functools import reduce
from collections import Counter
P=1000003; M=114
assert all(P%d for d in range(2,isqrt(P)+1))
def trim(a):
    a=[x%P for x in a]
    while len(a)>1 and a[-1]==0:a.pop()
    return a
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def scale(a,n):return trim([n*x for x in a])
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def pw(a,n):return reduce(mul,[a]*n,[1])
def divmodp(a,b):
    assert b!=[0];r=trim(a);q=[0]*max(1,len(r)-len(b)+1)
    inv=pow(b[-1],-1,P)
    while r!=[0] and len(r)>=len(b):
        j=len(r)-len(b);c=r[-1]*inv%P
        q[j]=c;r=sub(r,[0]*j+scale(b,c))
    return trim(q),r
def exact(a,b):
    q,r=divmodp(a,b); assert r==[0];return q
def monic(a):return scale(a,pow(a[-1],-1,P))
def pgcd(a,b):
    while b!=[0]:a,b=b,divmodp(a,b)[1]
    return monic(a)
def deriv(a):return trim([i*a[i] for i in range(1,len(a))] or [0])
def roots(rs):return reduce(mul,([(-r)%P,1] for r in rs),[1])
def ev(a,s):
    return reduce(lambda x,b:(x*s+b)%P,reversed(a),0)
def inv(n):return pow(n,-1,P)
def interp(points):
    result=[0]
    for x,y in points:
        b=roots([z for z,_ in points if z!=x]);result=add(result,scale(b,y*inv(ev(b,x))))
    return result

def audit(T,blocks,patterns,pols,scalars,s,expected):
    n=len(T);d=[len(a)-1 for a,_ in zip(blocks,patterns)]
    assert all(0<k<M for t in T for k in t)
    assert all(sum(t)%M==0 for t in T) and gcd(M,*(x for t in T for x in t))==1
    gcds=[]
    for i,p in enumerate(blocks):
        assert len(p)>1 and ev(p,s)!=0
        assert pgcd(p,deriv(p))==[1]
        for q in blocks[:i]:assert pgcd(p,q)==[1]
    bal=[[0]*3 for _ in T];actual=[];residue=[]
    for k,pat in zip(d,patterns):
        assert len(pat)==n
        o=[i for i,(v,e) in enumerate(pat) if v==3]
        assert len(o)<=1 and all(pat[i][1]==1 and all(v==0 for v,e in pat[:i]) for i in o)
        assert all((v==0)==(e==0) for v,e in pat)
        for i,(v,e) in enumerate(pat):
            if v: bal[i][v-1]+=k*e
        W=sum(T[i][v-1]*e for i,(v,e) in enumerate(pat) if v)
        Wtrue=sum((T[i][0] if v==1 else -(T[i][0]+T[i][2]) if v==2 else T[i][2])*e
                  for i,(v,e) in enumerate(pat) if v)
        assert W%M==Wtrue%M
        actual.append(Wtrue);residue.append(W);gcds.append(gcd(M,Wtrue))
    assert sum(k*w for k,w in zip(d,actual))==0
    for i,(z,p) in enumerate(pols):
        for val,target in enumerate((z,p,sub(z,p)),1):
            f=reduce(mul,(pw(b,pat[i][1]) for b,pat in zip(blocks,patterns) if pat[i][0]==val),[1])
            assert monic(f)==monic(target)
            assert len(target)-1==bal[i][val-1]
        assert len(set(bal[i]))==1
    D=sum(b[0] for b in bal);R=sum(k*g for k,g in zip(d,gcds))
    S=sum(d);g=1-M+(M*S-R)//2;K=M*D-R
    assert reduce(gcd,actual,M)==1
    vals=[ev(z,s)*inv(ev(p,s))%P for z,p in pols]
    assert all(x not in (0,1) for x in vals)
    diag=[x*inv(c)%P for x,c in zip(vals,scalars)];jac=prod(diag)%P
    got=(D,S,R,g,K,jac);assert got==expected,(got,expected)
    return dict(triple_gcds=[gcd(M,*t) for t in T],multidegrees=[x[0] for x in bal],block_degrees=d,true_valuations=actual,residue_weights=residue,
        special_points=S,genus=g,total_degree=D,reward=R,canonical_bound=K,
        evaluation_values=vals,jacobian_diagonal=diag,jacobian_det_mod_p=jac,
        pairwise_gcd_tests=len(blocks)*(len(blocks)-1)//2,squarefree_tests=len(blocks))

def B():
    a=roots([1,2,3]);b=roots(range(5,12));f=roots([13,14]);r=roots(range(21,40));l=roots([41]);m=roots([43]);n=roots([0])
    c=pow(ev(f,0),5,P)*ev(m,0)*inv(ev(a,0)*ev(b,0)*ev(l,0)%P)%P
    z1=scale(mul(mul(a,b),l),c);p1=mul(pw(f,5),m);g=exact(sub(z1,p1),n)
    z2=scale(mul(pw(a,5),f),3);p2=mul(b,g);h=sub(z2,p2)
    z3=scale(mul(b,h),5);p3=mul(mul(a,f),r);q=sub(z3,p3)
    T=((1,43,70),(25,44,45),(69,102,57))
    blocks=(a,b,f,g,h,r,q,l,m,n)
    pats=(((1,1),(1,5),(2,1)),((1,1),(2,1),(1,1)),((2,5),(1,1),(2,1)),((3,1),(2,1),(0,0)),((0,0),(3,1),(1,1)),((0,0),(0,0),(2,1)),((0,0),(0,0),(3,1)),((1,1),(0,0),(0,0)),((2,1),(0,0),(0,0)),((3,1),(0,0),(0,0)))
    return audit(T,blocks,pats,((z1,p1),(z2,p2),(z3,p3)),(c,3,5),-1,(52,85,5932,1766,-4,372753))
def four():
    rng=random.Random(114)
    def rp(n):return trim([rng.randrange(-3,4) for _ in range(n)]+[1])
    f=roots(range(1,17));g=roots(range(21,41));h=roots(range(51,70))
    # Interpolate the remainder -g^2/h at the roots of f:
    j=add(interp([(s,-ev(g,s)**2*inv(ev(h,s))%P) for s in range(1,17)]),mul(f,rp(5)))
    k=exact(add(pw(g,2),mul(j,h)),f);r=rp(19)
    z0=mul(f,k);p0=pw(g,2);z1=scale(h,2);p1=r;q1=sub(z1,p1)
    z2=scale(mul(mul(f,g),j),3);p2=pw(q1,3);q2=sub(z2,p2)
    z3=scale(mul(pw(k,3),g),5);p3=mul(mul(f,q1),q2);q3=sub(z3,p3)
    T=((39,80,109),(5,108,1),(43,103,82),(25,32,57))
    blocks=(f,k,g,h,j,r,q1,q2,q3)
    pats=(((1,1),(0,0),(1,1),(2,1)),((1,1),(0,0),(0,0),(1,3)),((2,2),(0,0),(1,1),(1,1)),((3,1),(1,1),(0,0),(0,0)),((3,1),(0,0),(1,1),(0,0)),((0,0),(2,1),(0,0),(0,0)),((0,0),(3,1),(2,3),(2,1)),((0,0),(0,0),(3,1),(2,1)),((0,0),(0,0),(0,0),(3,1)))
    return audit(T,blocks,pats,((z0,p0),(z1,p1),(z2,p2),(z3,p3)),(1,2,3,5),0,(208,287,23826,4333,-114,223663))

def hodge(w):
    return len(w)%2==0 and all(0<x<M for x in w) and all(sum(u*x%M for x in w)==M*len(w)//2 for u in range(1,M) if gcd(M,u)==1)
def bridges():
    beta=(39,80,109,5,108,1,43,103,82,25,32,57)
    C=(39,57,63,80,103,1,25,43,57,102);s=(6,63,102,57)
    cases=[
     (1,C,[s]),
     (31,(1,7,78,79,86,91),[(21,78,72,57),(7,45,83,93)]),
     (1,(1,13,43,72,103,110),[s,(110,72,34,12),(13,51,89,75)]),
     (1,(1,13,43,80,102,103),[s,(13,51,89,75)]),
     (35,(23,41,64,66,71,77),[(9,66,96,57),(3,41,79,105)])]
    assert hodge(beta)
    out=[]
    for u,target,ws in cases:
        assert gcd(u,M)==1 and all(hodge(w) for w in ws) and hodge(target)
        w=[x*u%M for x in beta]+[x for v in ws for x in v]
        c=Counter(w);t=Counter(target);assert c>=t
        rem=c-t
        assert all(rem[x]==rem[M-x] for x in rem) and rem[M//2]%2==0
        pairs=[(x,M-x) for x in range(1,M//2+1) for _ in range(rem[x]//(2 if x==M//2 else 1))]
        assert c==t+Counter(x for pair in pairs for x in pair)
        out.append(dict(unit=u,target=target,surface_words=ws,pairs=pairs))
    return out

def fine():
    data=[([39,57,63,80,103],[(9,(0,2,0,0,0)),(6,(1,0,1,3,0)),(4,(1,0,3,0,0))]),
        ([1,25,43,57,102],[(1,(0,0,0,0,19)),(12,(0,0,0,2,0)),(2,(0,1,5,0,1)),(3,(1,5,0,0,1)),(7,(3,1,2,0,0))])]
    out=[]
    for a,terms in data:
        assert gcd(M,*a)==1 and sum(a)%M==0
        assert all(c>0 and min(v)==0 and any(v) and sum(x*y for x,y in zip(a,v))%M==0 for c,v in terms)
        coeff=sum(c for c,v in terms);s=[sum(c*v[i] for c,v in terms) for i in range(5)]
        assert coeff>max(s)
        out.append(dict(character=a,coefficient_sum=coeff,normal_sum=s,margin=coeff-max(s)))
    return out

if __name__=='__main__':
    out=dict(schema='wst-fermat-114-independent-geometry-audit-v1',prime=P,degree=M,B=B(),four_curve=four(),
        direct_bridges=bridges(),fine_interiors=fine(),
        scope='Independent finite arithmetic and F_p polynomial replay only; theorem-level geometry separately audited.')
    print(json.dumps(out,sort_keys=True,indent=2))
