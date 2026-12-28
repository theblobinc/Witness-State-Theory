"""Arithmetic replay of composite standard-type decomposition.

Geometric meaning uses the classical prime-standard and Shioda--Katsura
correspondences, proved/matched in the companion note. This is NOT a
cohomology computation or proof of the Hodge conjecture.
"""
from collections import Counter
from math import gcd
import argparse, json

def standard(m,d,a):
    assert d>=1 and m%d==0 and 0<a<m and (d*a)%m
    v=[(a+j*(m//d))%m for j in range(d)]+[(-d*a)%m]
    if d%2==0:v.append(m//2)
    assert all(0<x<m for x in v)
    assert len(v)%2==0 and sum(v)%m==0
    return v

def prime_factor(d):
    for p in range(2,d+1):
        if d%p==0:return p
    raise ValueError(d)

def paired(m,v):
    c=Counter(v)
    return all(c[x]==c[m-x] for x in c) and (m%2 or c[m//2]%2==0)

def split(m,d,a):
    p=prime_factor(d); e=d//p
    assert e>1
    q=m//d
    stem=standard(m,e,(p*a)%m)
    leaves=[standard(m,p,(a+i*q)%m) for i in range(e)]
    cur=Counter(stem)
    for i,leaf in enumerate(leaves):
        b=p*(a+i*q)%m
        assert b and cur[b]>0
        cur[b]-=1
        leaf=Counter(leaf)
        assert leaf[m-b]>0
        leaf[m-b]-=1
        cur+=leaf  # discards zero counts
    target=Counter(standard(m,d,a))
    extras=cur-target
    assert not target-cur
    assert set(extras)<=({m//2} if m%2==0 else set())
    assert sum(extras.values())%2==0
    assert cur-extras==target
    return p,e,sum(extras.values())//2

def audit(limit):
    totals=Counter()
    for m in range(2,limit+1):
        for d in range(2,m+1):
            if m%d:continue
            for a in range(1,m):
                if d*a%m==0:continue
                v=standard(m,d,a)
                p=prime_factor(d)
                if p==d:
                    q=m//p
                    order=q//gcd(q,a)
                    assert order>=2
                    if order==2:
                        assert paired(m,v)
                        totals['prime_base_order_two_paired']+=1
                    elif p==2:
                        assert len(v)==4
                        totals['prime_base_surface']+=1
                    else:
                        g=gcd(q,a)
                        reduced=standard(m//g,p,(a//g)%(m//g))
                        assert sorted(v)==sorted(g*x for x in reduced)
                        assert gcd(a//g,q//g)==1
                        totals['prime_base_aoki']+=1
                        if g>1:totals['prime_base_aoki_degree_pullback']+=1
                else:
                    p,e,n=split(m,d,a)
                    totals['composite']+=1
                    totals['half_residue_pair_cancellations']+=n
                    if p==2:totals['even_factor_two']+=1
                    if d%2:totals['odd_composite']+=1
    return dict(schema='wst-aoki-composite-reduction/v1',max_degree=limit,
                counts=dict(sorted(totals.items())),
                scope='Exact arithmetic of recursive standard-type gluing; geometry is classical, not machine-checked.')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-degree',type=int,default=200);a=p.parse_args()
    print(json.dumps(audit(a.max_degree),sort_keys=True,indent=2))
