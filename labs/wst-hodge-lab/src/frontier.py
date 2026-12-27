"""Multiset census, independently checked against ordered enumeration at small levels."""
from itertools import combinations_with_replacement,product
from collections import Counter
from math import factorial,gcd,prod,comb
def census_general(d,n):
    if n not in (2,4,6) or not 3<=d<=30 or comb(d+n,n+2)>3_000_000:raise ValueError("bounded frontier")
    k=(n+2)//2;u=[t for t in range(1,d) if gcd(t,d)==1];counts=Counter();orbits=set();unpaired=set()
    for a in combinations_with_replacement(range(1,d),n+2):
        if sum(a)!=k*d or any(sum(t*x%d for x in a)!=k*d for t in u):continue
        c=Counter(a);mult=factorial(n+2)//prod(factorial(v) for v in c.values())
        pairs=sum(min(c[x],c[d-x]) for x in range(1,(d+1)//2))+(c[d//2]//2 if d%2==0 else 0)
        counts[pairs]+=mult
        o=min(tuple(sorted(t*x%d for x in a)) for t in u);orbits.add(o)
        if pairs<k:unpaired.add(o)
    return {"degree":d,"dimension":n,"candidate_count":sum(counts.values()),"pair_count_histogram":{str(k):v for k,v in sorted(counts.items())},
            "symmetry_orbits":len(orbits),"nonfully_paired_orbits":[list(a) for a in sorted(unpaired)],
            "scope":"finite character census only; literature status independent of pairing"}
def sweep():
    cases=[(d,4) for d in (3,4,5,6,7,8,9,10,12,15,21,22,23,24,25,26,27,28,29,30)]+[(6,2),(6,6)]
    out=[census_general(d,n) for d,n in cases]
    from characters import census
    for d in range(3,9):
        a=next(x for x in out if x["degree"]==d and x["dimension"]==4)
        assert a["candidate_count"]==census(d)["hodge_count"]
    return {"cases":out,"known_baseline":"Shioda 1979 as reviewed by 2021 Notes: degrees <=20; prime degrees and prime squares separately known. Nonfully paired does not imply open.","scope":"screening, not a new proof"}
