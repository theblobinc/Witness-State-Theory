#!/usr/bin/env python3
"""Uniform finite verifier for acyclic cyclic-cover certificates, not a universal HC solver."""
from math import gcd,prod
from functools import reduce
from collections import Counter
import json
import sympy as S
P=1000003
s=S.Symbol('s')

def triples(m,word):
    assert len(word)>=3 and all(0<a<m for a in word) and sum(word)%m==0
    out=[]; k=0
    for i in range(1,len(word)-1):
        k=(k+word[i-1])%m
        t=(k,word[i],(-k-word[i])%m)
        assert all(t), ('zero partial sum',word,i)
        out.append(t)
    return out

def chart_certificate(m,word,T):
    # Mobius transforms t=f(u): valuations at 0,1 and signs of t and 1-t.
    table=[('u',(1,0,1),(0,1,1)),('1-u',(0,1,1),(1,0,1)),
      ('1/u',(-1,0,1),(-1,1,-1)),('1/(1-u)',(0,-1,1),(1,-1,-1)),
      ('u/(u-1)',(1,-1,-1),(0,-1,1)),('(u-1)/u',(-1,1,-1),(-1,0,1))]
    n=len(word)-2
    eps=(-1)**((n+1)*word[0]+sum((n-j+1)*word[j] for j in range(1,n+1)))
    sign=eps; remaining=list(range(n));out=[]
    for j,t in enumerate(triples(m,word),1):
        i=next(i for i in remaining if sorted(t)==sorted(T[i]));remaining.remove(i)
        a,b=sum(word[:j]),-sum(word[:j+1])
        for name,p,q in table:
            e=(a*p[0]+b*q[0],a*p[1]+b*q[1])
            if (e[0]%m,(-sum(e))%m,e[1]%m)==T[i]:break
        else:raise AssertionError('no Mobius transform')
        sign*=p[2]**(a%2)*q[2]**(b%2)
        correction=((e[0]-T[i][0])//m,(e[1]-T[i][2])//m)
        out.append(dict(chain_index=j-1,build_index=i,transform=name,exponents=e,mth_power_correction=correction))
    vals=[S.Rational(j+2,j+3) for j in range(n)]
    partial=-S.Integer(1);z=[None]*(n+2);z[-1]=S.Integer(1)
    for j in range(n,0,-1):
        z[j]=partial/(1-vals[j-1]);partial=-vals[j-1]*z[j]
    z[0]=partial;assert sum(z)==0
    lhs=prod(v**a for v,a in zip(z,word))
    rhs=eps*prod(vals[j-1]**sum(word[:j])*(1-vals[j-1])**(-sum(word[:j+1])) for j in range(1,n+1))
    assert lhs==rhs
    return dict(sign=sign,transforms=out)

def shadows(m,word):
    return [k for k in range(1,m) if all(k*a%m for a in word) and sum(k*a%m for a in word)==m]

def check(m,T,rows):
    assert m>1 and len(T)>0 and all(len(t)==3 and all(0<a<m for a in t) and sum(t)%m==0 for t in T)
    assert reduce(gcd,[m]+[a for t in T for a in t])==1
    n=len(T);bal=[[0]*3 for _ in T]; rec=[]
    for count,pat in rows:
        assert count>0 and len(pat)==n and any(v for v,r in pat)
        assert all((v==0 and r==0) or (v in (1,2,3) and r>0) for v,r in pat)
        ones=[i for i,(v,r) in enumerate(pat) if v==3]
        assert len(ones)<=1
        assert all(pat[i][1]==1 and all(v==0 for v,r in pat[:i]) for i in ones)
        for i,(v,r) in enumerate(pat):
            if v:bal[i][v-1]+=count*r
        w=sum(T[i][v-1]*r for i,(v,r) in enumerate(pat) if v)
        rec.append(dict(count=count,pattern=pat,weight=w,gcd=gcd(m,w)))
    assert all(t[0]>0 and len(set(t))==1 for t in bal)
    D=sum(t[0] for t in bal);reward=sum(r['count']*r['gcd'] for r in rec)
    connected=reduce(gcd,[m]+[r['weight'] for r in rec])==1
    N=sum(r['count'] for r in rec);rh=(N-2)*m-reward
    if connected:assert rh%2==0 and rh>=-2
    dual=[]
    for k in range(1,m):
        if all(all(k*a%m for a in t) and sum(k*a%m for a in t)==m for t in T):
            for r in rec:
                price=sum((k*T[i][v-1]%m)*e for i,(v,e) in enumerate(r['pattern']) if v)
                assert price>=r['gcd'] and (price-k*r['weight'])%m==0
            assert reward<=m*D
            dual.append(k)
    return dict(degree=m,dimension=n,triples=T,rows=rec,multidegrees=[t[0] for t in bal],
      canonical_bound=m*D-reward,total_degree=D,gcd_reward=reward,
      connected=connected,dual_shadows=dual,special_points=N,genus=(1+rh//2 if connected else None))
def pol(x):return S.Poly(x,s,domain=S.QQ)
def roots(seq):return pol(S.prod(s-r for r in seq))
def mod(f):return S.Poly.from_list([int(c.p)*pow(int(c.q),-1,P)%P for c in f.all_coeffs()],s,modulus=P)
def verify_polynomials(m,T,blocks,funcs,scalars):
    mods=[]
    for name,b,pat in blocks:
        a=mod(b);assert a.degree()==b.degree()>0 and S.gcd(a,a.diff()).degree()==0
        for c in mods:assert S.gcd(a,c).degree()==0
        mods.append(a)
    for i,(z,p) in enumerate(funcs):
        for value,f in enumerate((z,p,z-p),1):
            b=pol(1)
            for _,block,pat in blocks:
                v,r=pat[i]
                if v==value:b*=block**r
            assert f.monic()==b.monic()
        assert z.degree()==p.degree()==(z-p).degree()
    cert=check(m,T,[(b.degree(),pat) for _,b,pat in blocks])
    assert cert['canonical_bound']<0 and cert['connected']
    fp=[(mod(z),mod(p)) for z,p in funcs]
    x=next(x for x in range(P) if all(int(a.eval(x))%P and int(b.eval(x))%P and int((a-b).eval(x))%P for a,b in fp))
    vals=[int(a.eval(x))*pow(int(b.eval(x))%P,-1,P)%P for a,b in fp]
    diag=[v*pow(int(c),-1,P)%P for v,c in zip(vals,scalars)]
    det=prod(diag)%P;assert det
    cert.update(blocks={name:[str(c) for c in b.all_coeffs()] for name,b,_ in blocks},good_prime=P,
      evaluation=x,values=vals,jacobian_diagonal=diag,jacobian_determinant=det)
    return cert

def A114():
    m=114;word=(80,39,63,103,57);T=((109,80,39),(5,63,46),(103,68,57))
    a,b,l,v,h,k,n=[roots(q) for q in ([1,2],[4],[3],[6],[0],[S.Rational(8,3)],[S.Rational(14,5)])]
    z1,p1=16*a*l,b**2*v
    assert z1-p1==15*h*k*n
    z2,p2=3*a*h,k**3;g=z2-p2
    z3,p3=5*h**4,b*g;q=z3-p3
    rows=[('a',a,((1,1),(1,1),(0,0))),('b',b,((2,2),(0,0),(2,1))),
       ('h',h,((3,1),(1,1),(1,4))),('k',k,((3,1),(2,3),(0,0))),
       ('g',g,((0,0),(3,1),(2,1))),('q',q,((0,0),(0,0),(3,1))),
       ('l',l,((1,1),(0,0),(0,0))),('v',v,((2,1),(0,0),(0,0))),('n',n,((3,1),(0,0),(0,0)))]
    c=verify_polynomials(m,T,rows,[(z1,p1),(z2,p2),(z3,p3)],[16,3,5])
    assert c['multidegrees']==[3,3,4] and c['canonical_bound']==-6
    assert sorted(map(sorted,triples(m,word)))==sorted(map(sorted,T))
    c.update(word=word,chain=triples(m,word),chart=chart_certificate(m,word,T))
    return c

def D70():
    m=70;word=(1,20,42,24,62,61);T=((21,7,42),(63,24,53),(17,62,61),(1,49,20))
    a,b,c,d=[roots(q) for q in ([1,2,3],[4],[5,6],[7,8])]
    z1,p1=2*a*b,c*d;q1=z1-p1
    z2,p2=3*d,b**2;q2=z2-p2
    z3,p3=5*q2,c;q3=z3-p3
    z4,p4=7*b*c,a;q4=z4-p4
    rows=[('a',a,((1,1),(0,0),(0,0),(2,1))),('b',b,((1,1),(2,2),(0,0),(1,1))),
        ('c',c,((2,1),(0,0),(2,1),(1,1))),('d',d,((2,1),(1,1),(0,0),(0,0))),
        ('q1',q1,((3,1),(0,0),(0,0),(0,0))),('q2',q2,((0,0),(3,1),(1,1),(0,0))),
        ('q3',q3,((0,0),(0,0),(3,1),(0,0))),('q4',q4,((0,0),(0,0),(0,0),(3,1)))]
    e=verify_polynomials(m,T,rows,[(z1,p1),(z2,p2),(z3,p3),(z4,p4)],[2,3,5,7])
    assert e['multidegrees']==[4,2,2,3] and e['canonical_bound']==-18
    assert sorted(map(sorted,triples(m,word)))==sorted(map(sorted,T))
    e.update(word=word,chain=triples(m,word),chart=chart_certificate(m,word,T))
    return e

def run():
    assert S.isprime(P)
    instances=[A114(),D70()]
    for c in instances:
        m,w=c['degree'],c['word']
        ages=[sum(u*a%m for a in w)//m for u in range(1,m) if gcd(u,m)==1]
        assert set(ages)==({2,3} if len(w)==5 else {3})
        c['unit_ages']=ages
    # Shadow obstruction control: weights positive and total m on each
    # triple. All proper partial sums remain nonzero under the shadow.
    controls=[]
    for m,w in [(110,(1,31,81,91,71,55)),(114,(1,7,78,79,86,91)),
                (114,(1,13,43,72,103,110)),(114,(1,13,43,80,102,103)),
                (168,(1,25,79,121,127,151)),(210,(1,79,109,121,151,169)),
                (220,(1,62,111,142,162,182))]:
        sh=shadows(m,w);assert sh
        t=triples(m,w)
        for k in sh:
            assert all(all(k*a%m for a in v) and sum(k*a%m for a in v)==m for v in t)
        controls.append(dict(degree=m,word=w,shadow_units_or_nonunits=sh,chain=t))
    return dict(schema='wst-fermat-chain-covering/v1',positive_examples=instances,
                shadow_controls=controls,
                scope='Exact arithmetic and polynomial witnesses; general uniruledness and geometric transfer are theorem applications, not a universal HC proof.')
if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--config',help='JSON with degree, triples (zero,pole,one), rows [{count,pattern}]')
    args=ap.parse_args()
    if args.config:
        with open(args.config) as f:c=json.load(f)
        out=check(c['degree'],c['triples'],[(r['count'],r['pattern']) for r in c['rows']])
    else:out=run()
    print(json.dumps(out,indent=2,sort_keys=True))
