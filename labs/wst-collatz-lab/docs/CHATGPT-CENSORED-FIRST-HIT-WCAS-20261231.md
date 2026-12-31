# WCAS censored first-passage replay, 2026-12-31
Prod4 WCAS arithmetic synthesis lab, execution 00b5d4def5a5408898264b11c81227c8; return 0, 5.041s. Exact reverse-predecessor BFS and forward enumeration agree as sets on prefix 65536 for both signs and horizons 8,16,24. Existing WCAS accelerated step and affine APIs also match positive shortcut first-hit times, 781221 guarded checks.
 
| Sign | horizon | full reverse count | count in prefix | hit in class 15 mod 16 | censored in class |
|---|---:|---:|---:|---:|---:|
| + |8|24|24|0|4096|
| + |16|274|274|1|4095|
| + |24|2688|1942|5|4091|
| - |8|24|24|1|4095|
| - |16|235|235|7|4089|
| - |24|2311|1507|69|4027|

The finite residual is NOT the full-orbit defect. This is an exact certificate mechanism, not an asymptotic estimate. For fixed horizon the full reverse set is finite (all n<=2^t). Verified prefix alone is incapable of assessing the global conjecture.

```python
from crosslab_adapters import cw, affine
import json
engine=cw()
X=65536; horizons=(8,16,24); k=4; D=1<<k
results=[]
for sign in (1,-1):
    def s(n): return (3*n+sign)//2 if n&1 else n//2
    seen={1}; frontier={1}; counts={}
    for t in range(1,max(horizons)+1):
        nxt=set()
        for y in frontier:
            nxt.add(2*y)
            z=2*y-sign
            if z>0 and z%3==0 and (z//3)%2==1: nxt.add(z//3)
        frontier=nxt-seen; seen|=frontier
        assert max(seen)<=1<<t
        if t in horizons:
            counts[t]=(len(seen),{n for n in seen if n<=X})
    direct={t:set() for t in horizons}; guarded_checks=0
    for n in range(1,X+1):
        x=n; t=0
        while x!=1 and t<max(horizons): x=s(x); t+=1
        if x==1:
            for h in horizons:
                if t<=h: direct[h].add(n)
        if sign==1:
            y=n; a0=0
            while y%2==0: y//=2; a0+=1
            while y!=1 and a0<max(horizons):
                z,a=engine.step(y); P,Q,K=affine((a,))
                assert P*y+Q==(1<<K)*z
                y=z; a0+=a; guarded_checks+=1
            assert (y==1 and a0<=max(horizons))==(x==1)
            if x==1: assert t==a0
    for h in horizons:
        total,rev=counts[h]
        assert direct[h]==rev
        assert all(n<=1<<h for n in rev)
        cyl=sum(n%D==D-1 for n in rev)
        results.append(dict(sign=sign,horizon=h,full_preimage_count=total,prefix=X,certified_in_prefix=len(rev),cylinder_mod=D,cylinder_residue=D-1,cylinder_certified=cyl,cylinder_residual=X//D-cyl))
    results.append(dict(sign=sign,guarded_affine_checks=guarded_checks))
print(json.dumps(results,separators=(',',':')))
```
