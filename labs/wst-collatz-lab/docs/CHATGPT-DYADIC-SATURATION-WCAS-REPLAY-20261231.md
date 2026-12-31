# WCAS finite replay: dyadic saturation, 2026-12-31

Production-4, WCAS arithmetic synthesis lab, execution fc0b4ef1d6eb4768a76c2a2e946aea59, exit 0, duration 1.878 s. Existing crosslab_adapters.cw and affine used to check shortcut/accelerated-map convention. Both signed variants were tested for finite block avoidance.

Result: 372 residue avoidance checks, 77,748 start representatives, largest period 32,768, 1,024 WCAS guarded map checks. Block lengths 1..5, blocks 1..3, signs +1 and -1. Finite PASS, no density-one or convergence claim.

Replay from wst-arithmetic-synthesis-lab (Python 3):

```python
from collections import Counter
from crosslab_adapters import affine, cw
engine=cw()
checks=0; starts=0; max_period=0
for sign in (1,-1):
    def step(n): return (3*n+sign)//2 if n&1 else n//2
    for k in range(1,6):
        D=1<<k
        for m in range(1,4):
            Q=D**m
            hist=Counter()
            for n in range(1,Q+1):
                x=n; w=[]
                for j in range(m):
                    w.append(x%D)
                    for _ in range(k): x=step(x)
                hist[tuple(w)]+=1
            assert len(hist)==Q and all(v==1 for v in hist.values())
            for a in range(D):
                assert sum(v for w,v in hist.items() if a not in w)==(D-1)**m
                checks+=1
            starts+=Q; max_period=max(max_period,Q)
# Link ordinary shortcut to existing WCAS guarded accelerated composition.
guarded=0
for n in range(1,2048,2):
    y,a=engine.step(n)
    A,B,K=affine((a,))
    assert (A*n+B)==(1<<K)*y
    x=n
    for _ in range(a): x=(3*x+1)//2 if x&1 else x//2
    assert x==y
    guarded+=1
print({'signs':[1,-1],'block_lengths':[1,5],'blocks':[1,3],'residue_avoidance_checks':checks,'start_representatives':starts,'largest_period':max_period,'wcas_guarded_map_checks':guarded,'status':'finite PASS; no convergence claim'})
```
