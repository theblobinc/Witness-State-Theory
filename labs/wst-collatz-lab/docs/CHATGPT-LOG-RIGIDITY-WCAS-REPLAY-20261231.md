# WCAS finite replay: stationary harmonic rigidity
2026-12-31, production-4. Run 21edec2ddda74f099e57e2d8a4a5889d (exit 0) checked exact stationary quotient laws modulo 3^k, k=1..5, both signs. Exact fixed distributions from seeds 0 and 1 agree, mass and support checked, signed reflection verified. 8,544 affine branch checks. Approximate minimum cell densities 1, .2857142857, .1645895561, .1449161142, .1080339201; exact arithmetic used before display. These finite values cannot certify a uniform continuum lower bound.
Run 1735b0b2658f4b96a03b9b7f6e933d7c (exit 0) checked 24 mixed odd quotients, 48 signed cases, 268,380 directed edges, largest 630 states. Every finite graph strongly connected. Neither replay establishes the external stationary-law equivalence or Collatz.
 
## Stationary finite replay
```python
from crosslab_adapters import affine
from collections import defaultdict
from fractions import Fraction
import json
out=[]; guarded=0
for k in range(1,6):
    q=3**k; L=2*3**(k-1); den=(1<<L)-1
    inv=[pow(pow(2,a,q),-1,q) for a in range(1,L+1)]
    weights=[1<<(L-a) for a in range(1,L+1)]
    assert sum(weights)==den
    def push(v,sign):
        w=defaultdict(int)
        for x,n in v.items():
            for u,b in zip(inv,weights): w[((3*x+sign)*u)%q]+=n*b
        return dict(w)
    tables={}
    for sign in (1,-1):
        p={0:1}; z={1:1}
        for _ in range(k): p=push(p,sign); z=push(z,sign)
        assert p==z and sum(p.values())==den**k
        assert set(p)=={r for r in range(q) if r%3}
        assert push(p,sign)=={r:v*den for r,v in p.items()}
        tables[sign]=p
        # Identity of the guarded affine word and its sign-reflected random-map branch.
        for a in range(1,min(L,12)+1):
            A,B,K=affine((a,))
            for x in range(q):
                assert ((A*x+sign*B)*pow(pow(2,K,q),-1,q))%q==((3*x+sign)*inv[a-1])%q
                guarded+=1
    assert tables[-1]=={(-r)%q:v for r,v in tables[1].items()}
    mn=Fraction(q*min(tables[1].values()),den**k)
    out.append(dict(k=k,q=q,units=len(tables[1]),min_density_approx=float(mn),exact_den_bits=(den**k).bit_length(),stationary_contraction=True,reflection=True))
print(json.dumps(dict(levels=out,guarded_affine_checks=guarded,scope="finite stationary laws only; no uniform Haar lower bound or convergence"),separators=(',',':')))
```

## Mixed modulus graph replay
```python
from collections import deque
from math import lcm
import json
rows=[]; edges=0
for k in range(0,4):
    for m in (5,7,11,13,25,35):
        q=3**k*m
        u=2%q; L=1
        while u!=1: u=u*2%q; L+=1
        inverses=[pow(pow(2,a,q),-1,q) for a in range(1,L+1)]
        states={r for r in range(q) if k==0 or r%3!=0}
        for sign in (1,-1):
            adj={r:{((3*r+sign)*v)%q for v in inverses} for r in states}
            assert all(w<=states for w in adj.values())
            rev={r:set() for r in states}
            for r,w in adj.items():
                for y in w:rev[y].add(r)
                edges+=len(w)
            def reachable(graph):
                s=next(iter(states)); seen={s}; todo=deque([s])
                while todo:
                    for y in graph[todo.popleft()]-seen:seen.add(y);todo.append(y)
                return seen
            assert reachable(adj)==states and reachable(rev)==states
        rows.append((k,m,len(states),L))
print(json.dumps(dict(quotients=len(rows),signed_cases=2*len(rows),max_states=max(r[2] for r in rows),directed_edges=edges,status='all strongly connected; finite only'),separators=(',',':')))
```
