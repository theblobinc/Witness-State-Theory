#!/usr/bin/env python3
from math import gcd
from collections import Counter
import json
m=114
a=(1,25,43,57,102)
b=(39,63,68,80,92)
beta=(1,25,39,43,57,63,68,80,92,102)
assert tuple(sorted(a+b)) == beta
units=[u for u in range(1,m) if gcd(u,m)==1]
assert len(units)==36
def age(c,u):
    v=sum((u*x)%m for x in c)
    assert v%m==0
    return v//m
ages=Counter((age(a,u),age(b,u)) for u in units)
assert set(ages)=={(2,3),(3,2)}
for u in units: assert age(beta,u)==5
certs=[
(a,[(0,0,0,0,19),(0,0,0,2,0),(0,1,5,0,1),(1,5,0,0,1),(3,1,2,0,0)],[1,12,2,3,7]),
(b,[(0,0,1,2,0),(0,0,2,0,1),(1,3,0,0,0),(2,0,0,1,2)],[1,1,1,1])]
out=[]
for c,ns,ws in certs:
    assert all(w>0 for w in ws)
    assert all(len(n)==5 and min(n)==0 and max(n)>0 for n in ns)
    assert all(sum(x*y for x,y in zip(n,c))%m==0 for n in ns)
    sums=[sum(w*n[i] for w,n in zip(ws,ns)) for i in range(5)]
    assert len(set(sums))==1 and sums[0]<sum(ws)
    out.append(dict(character=c,weighted_normal=sums,total_weight=sum(ws)))
print(json.dumps(dict(m=m,unit_count=len(units),age_pairs={str(k):v for k,v in sorted(ages.items())},fine_interior_certificates=out,join_fiber_degree=m*(1-1-1),scope="exact input checks only"),sort_keys=True))
