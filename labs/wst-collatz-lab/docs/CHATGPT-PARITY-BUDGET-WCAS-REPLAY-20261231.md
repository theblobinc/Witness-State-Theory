# WCAS finite parity-budget replay
2026-12-31, prod4 WCAS arithmetic synthesis working directory. Run 27ed7da4ea964ea8ba3f31aa47aedd4f exit 0, duration 12.027s. Starts 1..65536, threshold 7, horizon 64. Exact integer budget checks on every surviving prefix, positive 3,343,435, negative 3,285,794. Exact high-odd prefix histogram comparisons 16 each; both signs have 14,893 high-odd starts at t=16. Finite survival at t=64: positive 29,988; negative 29,594. These are not full-orbit failure counts; no model or closure claim.
```python
from math import comb
import json
X=65536; B=7; T=64
out=[]
for sign in (1,-1):
    high=[0]*17; guard=0; survivors=0
    for n in range(1,X+1):
        x=n; o=0; alive=(x>=B)
        for t in range(1,T+1):
            o+=x&1
            x=(3*x+sign)//2 if x&1 else x//2
            alive=alive and x>=B
            if t<=16 and 5*o>=3*t: high[t]+=1
            if alive:
                if sign==1: assert (1<<t)*B**(o+1)<=n*(3*B+1)**o
                else: assert (1<<t)*B<=n*3**o
                guard+=1
        if alive: survivors+=1
    for t in range(1,17):
        assert high[t]==(X//(1<<t))*sum(comb(t,j) for j in range((3*t+4)//5,t+1))
    out.append(dict(sign=sign,budget_checks=guard,exact_prefix_histogram_checks=16,high_odd_prefix_t16=high[16],survivors_horizon64=survivors))
print(json.dumps(out,separators=(',',':')))
```
