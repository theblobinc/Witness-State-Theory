# WCAS annular occupation replay
2026-12-31 prod4 WCAS working dir. X=32768, both signs, exit 0 (5.063s). Construct exact forward image closure of all starts, then independently compare direct distinct-visit enumeration with reverse topological mass propagation and cycle collapse. Positive and negative both 52,179 vertices and exactly matching target counts; 104,358 target checks total; mass conservation and monotonicity on every edge passed. Positive cycle mass 32768 at 1; negative cycle minima 1,5,17 with masses 10764,10644,11360. At R=4096, positive sum_count=37334,pair_count=7254728,max_count=844; negative sum_count=41973,pair_count=13539939,max_count=1691. These are finite empirical counts not natural-density estimates; normalize pair_count/X^2 for empirical p=2 moment. Reproducible driver:
```python
from collections import Counter, deque
import json
X=32768
results=[]
for sign in (1,-1):
    def s(n):return (3*n+sign)//2 if n&1 else n//2
    succ={}
    for n in range(1,X+1):
        x=n; steps=0
        while x not in succ:
            succ[x]=s(x); x=succ[x]; steps+=1
            assert steps<20000
    direct=Counter()
    for n in range(1,X+1):
        x=n; seen=set()
        while x not in seen:
            seen.add(x); direct[x]+=1; x=succ[x]
    indeg={x:0 for x in succ}; mass={x:int(x<=X) for x in succ}
    for y in succ.values():indeg[y]+=1
    q=deque(x for x in indeg if indeg[x]==0)
    count={}
    while q:
        x=q.popleft(); y=succ[x]; count[x]=mass[x]; mass[y]+=mass[x]; indeg[y]-=1
        if indeg[y]==0:q.append(y)
    cycles=[]
    for x in succ:
        if x in count:continue
        cyc=[]; y=x
        while y not in cyc:cyc.append(y); y=succ[y]
        assert y==x
        total=sum(mass[z] for z in cyc)
        for z in cyc:count[z]=total
        cycles.append(dict(minimum=min(cyc),length=len(cyc),sample_mass=total))
    assert dict(direct)==count and sum(v['sample_mass'] for v in cycles)==X
    for x,y in succ.items():assert count[x]<=count[y]
    bands=[]
    for R in (64,256,1024,4096,16384,65536):
        vals=[c for a,c in count.items() if R<=a<=(3*R+1)//2 and a%2 and a%3]
        bands.append(dict(R=R,targets=len(vals),sum_count=sum(vals),pair_count=sum(c*c for c in vals),max_count=max(vals,default=0)))
    results.append(dict(sign=sign,vertices=len(succ),forward_reverse_matches=len(count),cycles=sorted(cycles,key=lambda x:x['minimum']),bands=bands))
print(json.dumps(results,separators=(',',':')))
```
