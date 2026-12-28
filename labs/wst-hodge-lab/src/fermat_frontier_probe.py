"""Bounded negative-control probes for the degree-70 Fermat frontier.

The three- and four-residue exchanges are candidate generators only.
They do not extend the accepted geometric certificate verifier.
All successful candidate identities must receive separate geometric review.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import json

from fermat_rational_descent import balanced, units
from fermat_stable_rescue import base, chain_rescue, orbit, rescue

WORD = (1, 20, 24, 42, 61, 62)


def probe(m, a):
    U = units(m)
    H = tuple(u for u in U if 2*u < m)
    profiles = {x: tuple(u*x % m for u in H) for x in range(1, m)}
    pairs = defaultdict(list)
    for x, y in combinations_with_replacement(range(1, m), 2):
        pairs[tuple(v+w for v, w in zip(profiles[x], profiles[y]))].append((x, y))

    def profile(w):
        return tuple(map(sum, zip(*(profiles[x] for x in w))))

    @lru_cache(None)
    def known6(w):
        t = base(w, m, U)
        return t if t[0] != "unresolved" else rescue(w, m) or chain_rescue(w, m)

    @lru_cache(None)
    def known8(w):
        # Literal join/cancellation candidates; geometry intentionally not
        # added to the general validator by this bounded negative search.
        for I in combinations(range(8), 4):
            if 0 not in I:
                continue
            x = tuple(w[j] for j in I)
            y = tuple(w[j] for j in range(8) if j not in I)
            if balanced(x, m, U):
                assert balanced(y, m, U)
                return ("two_surfaces", x, y)
        for I in combinations(range(8), 2):
            if sum(w[j] for j in I) == m:
                x = tuple(w[j] for j in range(8) if j not in I)
                t = known6(x)
                if t:
                    return ("pair_and_fourfold", x, t)
        for I in combinations(range(8), 3):
            x = tuple(w[j] for j in I)
            y = tuple(w[j] for j in range(8) if j not in I)
            z = (-sum(x)) % m
            if z and balanced(x+(z,), m, U):
                q = tuple(sorted(y+(m-z,)))
                t = known6(q)
                if t:
                    return ("surface_fourfold_split", x+(z,), q, t)
        return None

    target = orbit(a, m)
    result = {"level": m, "word": a,
              "lifted_chain_found": chain_rescue(a, m, max_depth=6, max_nodes=10000) is not None,
              "triple_candidates": 0, "quad_candidates": 0, "hits": []}
    for n in (3, 4):
        for I in combinations(range(6), n):
            b = tuple(a[i] for i in I)
            c = tuple(a[i] for i in range(6) if i not in I)
            f = profile(b)
            if n == 3:
                options = ((x,y,sum(b)-x-y)
                           for x in range(1, min(m,sum(b)//3+1))
                           for y in range(x,min(m,(sum(b)-x)//2+1))
                           if y <= sum(b)-x-y < m)
                options = (d for d in options if profile(d) == f)
            else:
                options = (l+r for p,L in pairs.items()
                           for l in L
                           for r in pairs.get(tuple(x-y for x,y in zip(f,p)),())
                           if l[-1] <= r[0])
            for d in options:
                S = tuple(sorted(c+d))
                if orbit(S,m) == target:
                    continue
                st = known6(S)
                if not st:
                    continue
                result["triple_candidates" if n==3 else "quad_candidates"] += 1
                Q = tuple(sorted(b+tuple(m-x for x in d)))
                delta = tuple(v for x in d for v in (x,m-x))
                assert balanced(Q,m,U) and balanced(S,m,U) and balanced(delta,m,U)
                assert sorted(a+delta) == sorted(S+Q)
                qt = known6(Q) if n==3 else known8(Q)
                if qt:
                    result["hits"].append({"S":S, "Q":Q, "delta":delta,
                                           "S_witness":st,"Q_candidate":qt})
    return result


if __name__ == "__main__":
    import argparse
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--max-lift",type=int,default=3)
    args=p.parse_args()
    if args.max_lift<1:
        p.error("max-lift must be positive")
    result={"schema":"wst-hodge-frontier-probe/v1","base_degree":70,"max_lift":args.max_lift,
            "levels":[probe(70*k,tuple(k*x for x in WORD)) for k in range(1,args.max_lift+1)]}
    print(json.dumps(result,sort_keys=True,separators=(",",":")))
