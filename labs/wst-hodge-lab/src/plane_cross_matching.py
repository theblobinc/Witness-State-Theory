"""Cross-matching plane intersection vs exact residue numerators.

The projective intersection is calculated entirely from the plane equations.
The residue comparison remains classical; this is not a Betti period proof.
"""
from collections import Counter
from itertools import product
from pathlib import Path
import hashlib
import json

def matchings(indices):
    if not indices:
        yield ()
        return
    i = indices[0]
    for j in indices[1:]:
        for rest in matchings(tuple(k for k in indices if k not in (i,j))):
            yield ((i,j),) + rest

BASE = ((0,1),(2,3),(4,5))
PHASES = tuple(product(range(6), repeat=3))
MATCHINGS = tuple(matchings(tuple(range(6))))

def exponents(phase):
    return tuple(2*t+1 for t in phase)

def consistent_components(m, a, n, b):
    """Rank via the weighted union graph: x_i = mu**e x_j."""
    graph = [[] for _ in range(6)]
    for matching, phase in ((m,a),(n,b)):
        for (i,j), e in zip(matching, exponents(phase)):
            graph[j].append((i,e))
            graph[i].append((j,-e))
    potentials = {}
    dimensions = 0
    for root in range(6):
        if root in potentials:
            continue
        potentials[root] = 0
        stack = [root]
        consistent = True
        while stack:
            i = stack.pop()
            for j,e in graph[i]:
                p = (potentials[i]+e)%12
                if j not in potentials:
                    potentials[j] = p
                    stack.append(j)
                elif potentials[j] != p:
                    consistent = False
        dimensions += consistent
    return dimensions

def root_powers():
    # mu**4 = mu**2 - 1. Use exact integral four-coordinate reduction.
    roots = [(1,0,0,0)]
    for _ in range(11):
        a,b,c,d = roots[-1]
        roots.append((-d,a,b+d,c))
    assert roots[6] == (-1,0,0,0)
    assert roots[11] == (0,1,0,-1)
    return roots
ROOTS = root_powers()

def parity(m):
    p = sum(m,())
    return (-1)**sum(p[i]>p[j] for i in range(6) for j in range(i+1,6))

def residue_exponents(m, phase):
    """det Jac divided by 6**3; each nonzero monomial is sign*mu**e.

    For a pair (i,j), det d(L,G)/d(x_i,x_j)
    = 6 sum_{r=0}^4 eta**(r+1) x_i**(4-r)x_j**r.
    """
    d = {}
    for powers in product(range(5),repeat=3):
        term = [0]*6
        exp = 0
        for (i,j),e,r in zip(m,exponents(phase),powers):
            term[i],term[j] = 4-r,r
            exp += e*(r+1)
        d[tuple(term)] = exp%12
    return d

def residue_intersection(m,a,n,b):
    p,q = residue_exponents(m,a),residue_exponents(n,b)
    count = [0]*12
    for e,r in p.items():
        s = q.get(tuple(4-x for x in e))
        if s is not None:
            count[(r+s)%12] += 1
    z = [sum(c*v[k] for c,v in zip(count,ROOTS)) for k in range(4)]
    sign = parity(m)*parity(n)
    if any(z[1:]) or (1-sign*z[0])%6:
        raise ValueError("nonintegral plane intersection")
    return (1-sign*z[0])//6

def crosscheck_base_polynomial():
    import cycle_certificates as cc
    d = {e:cc.scale(cc.fp(cc.MU,r),6**3)
         for e,r in residue_exponents(BASE,(0,0,0)).items()}
    if d != cc.residue("linear"):
        raise ValueError("base determinant differs from established engine")

def run():
    crosscheck_base_polynomial()
    rows = []
    histogram = Counter()
    by_matching = []
    for m in MATCHINGS:
        counts = Counter()
        for phase in PHASES:
            k = consistent_components(BASE,(0,0,0),m,phase)
            geometric = (1-(-5)**k)//6
            residue = residue_intersection(BASE,(0,0,0),m,phase)
            if geometric != residue:
                raise ValueError((m,phase,k,geometric,residue))
            rows.append([m,phase,k,geometric])
            counts[geometric] += 1
            histogram[geometric] += 1
        by_matching.append({"matching":m,"intersection_counts":dict(counts)})
    if len(rows)!=3240 or histogram[21]!=1:
        raise ValueError("plane enumeration")
    return {
        "schema":"wst-hodge-cross-matching-plane-pairing/v1",
        "plane_count":len(rows),
        "relative_pairings_checked":len(rows),
        "ordered_pairings_covered_by_symmetry":len(rows)**2,
        "matching_count":len(MATCHINGS),
        "intersection_counts":dict(histogram),
        "base_residue_polynomial_match":True,
        "rows_sha256":hashlib.sha256(json.dumps(rows,separators=(",",":")).encode()).hexdigest(),
        "by_matching":by_matching,
        "scope":"Classical clean excess intersection vs exact residue numerators; all ordered pairs covered by transitive permutation/diagonal symmetry, not individually computed. No integral Pham basis, signed period binding or Lean geometric theorem claimed."
    }

if __name__ == "__main__":
    import sys
    info = run()
    Path(sys.argv[1]).write_text(json.dumps(info,indent=2,sort_keys=True)+"\n")
    print(info["relative_pairings_checked"],info["intersection_counts"])
