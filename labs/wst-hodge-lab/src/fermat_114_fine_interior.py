"""Exact Fine-interior separation and literal carrier-to-seed replay.
This verifies finite arithmetic; geometric arguments in companion note.
"""
from collections import Counter
from math import gcd
import json

M=114
A=[39,57,63,80,103]
B=[1,25,43,57,102]
C=A+B

def hodge(w):
    assert len(w)%2==0 and all(0<x<M for x in w)
    assert all(sum(t*x%M for x in w)==M*len(w)//2 for t in range(1,M) if gcd(t,M)==1)

def fine(block,terms):
    assert len(block)==5 and all(0<x<M for x in block) and sum(block)%M==0
    total=sum(n for n,k in terms)
    sums=[sum(n*k[i] for n,k in terms) for i in range(5)]
    for n,k in terms:
        assert n>0 and min(k)==0 and any(k)
        assert sum(x*y for x,y in zip(block,k))%M==0
    assert max(sums)<total
    return dict(block=block,terms=terms,coefficient_total=total,coordinate_sums=sums,
                strict_gap=total-max(sums))

def reduce(target,signed_factors):
    words=[C]+[[x if sign>0 else M-x for x in w] for sign,w in signed_factors]
    for w in words:hodge(w)
    hodge(target)
    full=Counter(x for w in words for x in w)
    assert full>=Counter(target)
    r=full-Counter(target)
    assert all(r[x]==r[M-x] for x in r)
    assert r[M//2]%2==0
    pairs=[]
    for x in range(1,M//2+1):
        n=r[x]//2 if x==M-x else r[x]
        pairs.extend([[x,M-x]]*n)
    assert full==Counter(target)+Counter(x for p in pairs for x in p)
    return dict(target=target,words=words,cancel_pairs=pairs,total_length=sum(full.values()))

def run():
    hodge(C)
    f1=fine(A,[(9,[0,2,0,0,0]),(6,[1,0,1,3,0]),(4,[1,0,3,0,0])])
    f2=fine(B,[(1,[0,0,0,0,19]),(12,[0,0,0,2,0]),(2,[0,1,5,0,1]),
               (3,[1,5,0,0,1]),(7,[3,1,2,0,0])])
    r1=reduce([1,7,78,79,86,91],[(1,[12,50,88,78]),(1,[13,51,89,75]),
             (1,[7,64,71,86]),(1,[11,34,91,92]),(-1,[13,35,88,92])])
    r2=reduce([1,13,43,72,103,110],[(-1,[4,42,80,102]),(1,[13,51,89,75])])
    r3=reduce([1,13,43,80,102,103],[(1,[13,51,89,75])])
    assert [len(r['cancel_pairs']) for r in [r1,r2,r3]]==[12,6,4]
    return dict(schema='wst-fermat-114-fine-interior/v1',carrier=C,
                fine_interior=[f1,f2],rescues=[r1,r2,r3],
                scope='Finite arithmetic only. Coniveau and geometric transfer use classical theorems as documented.')

if __name__=='__main__':print(json.dumps(run(),indent=2,sort_keys=True))
