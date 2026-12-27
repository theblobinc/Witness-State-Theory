"""Independent finite character census; no upstream source copied."""
from itertools import product, combinations
from collections import Counter
from math import gcd, comb

def units(m): return tuple(t for t in range(1,m) if gcd(t,m)==1)

def hodge(a,m):
    return len(a)==6 and all(0<x<m for x in a) and all(sum(t*x%m for x in a)==3*m for t in units(m))

def full_pair(a,m):
    c=Counter(a)
    return all(c[x]==c[m-x] for x in range(1,m)) and (m%2 or c[m//2]%2==0)

def pair(a,m): return any(x+y==m for x,y in combinations(a,2))

def zst(a,m): return any(sum(xs)%m==0 for xs in combinations(a,3))

def orbit(a,m): return min(tuple(sorted(t*x%m for x in a)) for t in units(m))

def census(m=6):
    if not 3<=m<=8: raise ValueError("bounded pilot supports 3<=m<=8")
    c=Counter(); o=Counter()
    for a in product(range(1,m),repeat=6):
        if not hodge(a,m): continue
        tag="fully_paired" if full_pair(a,m) else "partially_paired" if pair(a,m) else "unpaired"
        c[tag]+=1
        if tag!="fully_paired": o[orbit(a,m)]+=1
    result={"degree":m,"ordered_candidates":(m-1)**6,"hodge_count":sum(c.values()),
            "counts":{k:c[k] for k in ("fully_paired","partially_paired","unpaired")},
            "non_full_orbits":[{"representative":list(a),"ordered_count":n,"pair":pair(a,m),"zero_sum_triple":zst(a,m)} for a,n in sorted(o.items())]}
    if m==6:
        assert result["hodge_count"]==comb(17,5)-6*comb(12,5)+15*comb(7,5)==1751
        assert result["counts"]=={"fully_paired":1001,"partially_paired":720,"unpaired":30}
        assert o=={(1,1,3,4,4,5):360,(1,1,4,4,4,4):30,(1,2,3,4,4,4):240,(1,3,3,3,4,4):120}
    return result
