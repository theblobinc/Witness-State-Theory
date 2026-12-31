"""WCAS exact transport: finite abelian annihilator certificates and
fixed Collatz valuation-word residue classes. No P2 or Hodge closure.
"""
from itertools import product
from math import lcm
cases=0; misses=0
for ds in product(range(2,5),repeat=2):
    q=lcm(*ds)
    pts=list(product(*(range(d) for d in ds)))
    for flat in product(range(3),repeat=4):
        A=(flat[:2],flat[2:])
        image={tuple(sum(A[i][j]*x[j] for j in range(2))%ds[i]
                     for i in range(2)) for x in product(range(q),repeat=2)}
        ann=[]
        for ks in pts:
            y=tuple(k*(q//d) for k,d in zip(ks,ds))
            if all(sum(y[i]*A[i][j] for i in range(2))%q==0 for j in range(2)):
                ann.append(y)
        for b in pts:
            excluded=any(sum(y[i]*b[i] for i in range(2))%q for y in ann)
            assert excluded==(b not in image)
            cases+=1; misses+=excluded
words=0
for m in range(1,6):
    for w in product(range(1,5),repeat=m):
        S=0; A=0
        for a in w: S=3*S+2**A; A+=a
        mod=2**(A+1)
        n=(2**A-S)*pow(3**m,-1,mod)%mod
        assert n%2==1
        for k in (0,1,2):
            x=n+k*mod
            for a in w:
                v=3*x+1
                assert v%(2**(a+1))==2**a
                x=v//2**a
        words+=1
print(f"PASS: {cases} modular membership cases, {misses} excluded with dual character; {words} fixed Collatz words x 3 lifts")
