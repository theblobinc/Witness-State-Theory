#!/usr/bin/env python3
"""Mixed, non-toric Fermat CI control + exact elimination-family obstruction.

Uses prior fermat_exact_ci_search.py (same src directory on server).
No floating point. Negative result uses a stabilizer argument, not modular
vanishing. See FERMAT_114_MIXED_BINOMIAL_OBSTRUCTION.md for hypotheses.
"""
import argparse
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
import json
from math import gcd
import sympy as S

from fermat_exact_ci_search import verify, finite_roots, residue_word_ok, SEEDS

M=114
P=19

@lru_cache(None)
def compositions(d,n):
    if n==1: return ((d,),)
    return tuple((j,)+tail for j in range(d+1) for tail in compositions(d-j,n-1))


def paired(word,m):
    return all(word.count(a)==word.count(m-a) for a in set(word) if 2*a!=m) and (
        m%2 or word.count(m//2)%2==0)


def elimination_filter(m,p,a):
    """For two eliminated variables, exhaust degree choices / monomials.
    The orbit-factor lemma applies when m < p^2, a_z not divisible by p,
    and at least 3 pure terms survive. The 2 surviving term exception
    is entirely paired. For this checker all target entries are p-units.
    """
    if len(a)!=6 or not S.isprime(p) or m%p or m>=p*p:
        raise ValueError("require fourfold degree m with prime p|m and p^2>m")
    if any(v%p==0 for v in a): raise ValueError("all target residues must be nonzero mod p")
    if not residue_word_ok(m,a): raise ValueError("not an all-unit Hodge word")
    admissible=lambda v: [d for d in S.divisors(m) if d<m and v%d==0]
    buckets=Counter(); matches=[]
    for i,j in combinations(range(6),2):
        helpers=tuple(k for k in range(6) if k not in (i,j))
        for d1,d2 in product(admissible(a[i]),admissible(a[j])):
            assert d1%p and d2%p
            for e,f in product(compositions(d1,4),compositions(d2,4)):
                buckets[(d1,d2)]+=1
                if all((a[k]+(a[i]//d1)*u+(a[j]//d2)*v)%p==0
                       for k,u,v in zip(helpers,e,f)):
                    matches.append({"eliminated_indices":[i,j],"degrees":[d1,d2],
                                    "helper_indices":helpers,"monomials":[e,f]})
    return {"word":a,"prime":p,"all_unit_hodge":True,
            "coordinate_pair_choices":15,"parameter_patterns_tested":sum(buckets.values()),
            "patterns_by_degree":{f"{d1},{d2}":n for (d1,d2),n in sorted(buckets.items())},
            "mod_prime_congruence_matches":matches,
            "no_paired_support":not any((a[i]+a[j])%m==0 for i,j in combinations(range(6),2)),
            "excluded_for_full_ci":not matches and not paired(a,m)}


def mixed_type3_control(m=114):
    if m%2: raise ValueError("m even required")
    N=m//2
    x=S.symbols("x0:6"); t,i=S.symbols("t i")
    a,b,c,d,e,f=x
    geom=lambda a,b,n:sum(a**(n-1-j)*b**j for j in range(n))
    params=[(t,t**N+2),(i,i*i+1)]
    pairs=[(a*a-t*b*c,geom(a*a,t*b*c,N)),
           (d*d-t*e*f,geom(d*d,t*e*f,N)),
           (b**N-c**N+i*(e**N-f**N),b**N-c**N-i*(e**N-f**N))]
    p,r=finite_roots(params,m)
    word=(m-2,1,1+N,m-6,3,3+N) if m>6 else (4,1,4,4,1,4)
    if m not in (6,114): raise ValueError("demonstration word specified only for 6 and 114")
    out=verify(m,word,pairs,x,params,p,r)
    assert out["nonzero_intersection_certificate"] and not paired(word,m)
    out["no_complementary_pair_anywhere"]=not any((word[i]+word[j])%m==0 for i,j in combinations(range(6),2))
    return out


def type3_support(m):
    """Exact support from block determinant factorization and d2 triple support."""
    if m%2: raise ValueError("m even required")
    N=m//2
    triples=[((-2*a)%m,a,(a+N)%m) for a in range(1,m) if a!=N]
    words={t+u for t,u in product(triples,repeat=2)}
    units=[j for j in range(1,m) if gcd(j,m)==1]
    def canon(w):
        return min(tuple(sorted(i*j%m for i in w)) for j in units)
    nonpair={w for w in words if not any((w[i]+w[j])%m==0 for i,j in combinations(range(6),2))}
    return {"ordered_support":len(words),"ordered_no_complementary_pair":len(nonpair),
            "orbits_under_permutation_and_units":len({canon(w) for w in words}),
            "no_complementary_pair_orbits":len({canon(w) for w in nonpair}),
            "all_unit_hodge":all(residue_word_ok(m,w) for w in words)}


def report():
    return {"degree":M,"positive_nontoric_mixed_ci":mixed_type3_control(M),
            "mixed_type3_support":type3_support(M),
            "seed_obstructions":[elimination_filter(M,P,a) for a in SEEDS],
            "scope":"Full CI cycles: two homogeneous pure-lead monomial eliminations in distinct z coordinates and a helper-only residual equation, with arbitrary positive elimination degrees (dividing m is forced by containment away from coordinate hyperplanes). Arbitrary complex coefficients. Not all irreducible components, not all CIs."}


def main():
    ap=argparse.ArgumentParser(); ap.add_argument("--json-out"); args=ap.parse_args()
    s=json.dumps(report(),indent=2)+"\n"
    if args.json_out:
        with open(args.json_out,"w") as f: f.write(s)
    print(s,end="")
if __name__=="__main__": main()
