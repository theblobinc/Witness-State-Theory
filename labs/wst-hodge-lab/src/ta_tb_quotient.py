"""T-A/T-B: check-equivalence quotient + invariance sweep, sextic character census.
Implements contract checks C1-C4 exactly as in src/characters.py (independent
re-statement from the witness-contract packet). Exact integer arithmetic only.
T-A: distinct check-vectors among the 1751 Hodge witnesses = realized classes.
T-B: check-vector invariance under T2 (Galois units + reflection) and T3
(coordinate permutation), tested exhaustively. T1 acts on projector witnesses,
T4/T5 on cycle witnesses, T6 on analytic intervals: out of scope here, recorded.
"""
from itertools import product, combinations, permutations
from collections import Counter
from math import gcd
import json

def units(m): return tuple(t for t in range(1, m) if gcd(t, m) == 1)
def hodge(a, m):
    return len(a) == 6 and all(0 < x < m for x in a) and all(sum(t * x % m for x in a) == 3 * m for t in units(m))
def full_pair(a, m):
    c = Counter(a)
    return all(c[x] == c[m - x] for x in range(1, m)) and (m % 2 or c[m // 2] % 2 == 0)
def pair(a, m): return any(x + y == m for x, y in combinations(a, 2))
def zst(a, m): return any(sum(xs) % m == 0 for xs in combinations(a, 3))
def checkvec(a, m): return (full_pair(a, m), pair(a, m), zst(a, m))

m = 6
W = [a for a in product(range(1, m), repeat=6) if hodge(a, m)]
vecs = Counter(checkvec(a, m) for a in W)
# T-B exhaustive: T2 units {1,5} and reflection -a mod m (0 maps to m excluded by hodge domain; use ((m-x)%m) with 0->skip)
viol2 = viol3 = 0
for a in W:
    v = checkvec(a, m)
    for t in units(m):
        b = tuple(sorted(t * x % m for x in a))
        if 0 in b or checkvec(b, m) != v: viol2 += 1
    b = tuple(sorted((m - x) % m for x in a))
    if 0 in b or checkvec(b, m) != v: viol2 += 1
    for p in set(permutations(a)):
        if checkvec(p, m) != v: viol3 += 1; break
out = {"census_total": len(W), "realized_check_classes": len(vecs),
       "class_histogram": {str(k): n for k, n in sorted(vecs.items())},
       "boolean_bound_2_pow_3": 8,
       "TB_T2_violations": viol2, "TB_T3_witnesses_with_violation": viol3,
       "scope": "character-level quotient (C2,C3,C4) on C1-passing witnesses; projector/cycle/analytic levels pending"}
print(json.dumps(out, sort_keys=True))
