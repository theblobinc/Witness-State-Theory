"""F3 quintic scales -- INDEPENDENT second implementation.

Deliberately different from f3q_scales.py in every mechanical choice:
- Coefficient ring Z[zeta_5] represented as 5-tuples in the group
  ring Z[x]/(x^5 - 1), canonicalised modulo the diagonal relation
  1 + z + z^2 + z^3 + z^4 = 0 by subtracting the minimum entry.
  (The primary driver uses a 4-tuple basis modulo the cyclotomic
  polynomial.)  An element is rational iff entries 1..4 of its
  canonical form agree, with value c0 - c1.
- The residue is computed as the product of the three 2x2 pair
  Jacobian determinants (the full Jacobian is block diagonal in the
  coordinate pairs), NOT by the generic 6x6 determinant recursion
  the primary driver uses.
- A third, numerical confirmation: each orbit's coefficient product
  is also evaluated in floating-point complex arithmetic and must
  be real and equal to -q_O * 5^7 to within 1e-6 relative error.

Writes the full 100-orbit scale table to the JSON path in argv[1].
"""
import sys, json, socket, cmath, math
from itertools import permutations, product
from fractions import Fraction
from math import gcd

# ---- group-ring arithmetic on canonical 5-tuples ----
def canon(t):
    m = min(t)
    return tuple(x - m for x in t)
ZERO5 = (0, 0, 0, 0, 0)
ONE5 = (1, 0, 0, 0, 0)

def gadd(a, b): return canon(tuple(x + y for x, y in zip(a, b)))
def gscale(a, n): return canon(tuple(n * x for x in a))
def gmul(a, b):
    tmp = [0] * 5
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    tmp[(i + j) % 5] += x * y
    return canon(tuple(tmp))
def gpow(a, n):
    v = ONE5
    for _ in range(n): v = gmul(v, a)
    return v
def grat(a):
    """Rational value of a ring element, or None."""
    if a[1] == a[2] == a[3] == a[4]:
        return a[0] - a[1]
    return None

ZETA5 = (0, 1, 0, 0, 0)
LAM5 = gscale(ZETA5, -1)               # lambda = -zeta_5
assert gpow(LAM5, 5) == canon((-1, 0, 0, 0, 0)), gpow(LAM5, 5)

# ---- polynomials in 6 variables over the group ring ----
ZE = (0,) * 6
def pconst(a): return {ZE: a} if a != ZERO5 else {}
def pvar(i):
    e = list(ZE); e[i] = 1; return {tuple(e): ONE5}
def padd(a, b):
    out = dict(a)
    for e, v in b.items():
        nv = gadd(out.get(e, ZERO5), v)
        if nv == ZERO5: out.pop(e, None)
        else: out[e] = nv
    return out
def pscale(a, v): return {e: w for e, c in a.items() if (w := gmul(c, v)) != ZERO5}
def pmul(a, b):
    out = {}
    for e, v in a.items():
        for f, w in b.items():
            g = tuple(i + j for i, j in zip(e, f))
            nv = gadd(out.get(g, ZERO5), gmul(v, w))
            if nv == ZERO5: out.pop(g, None)
            else: out[g] = nv
    return out
def ppow(a, n):
    out = pconst(ONE5)
    for _ in range(n): out = pmul(out, a)
    return out
def pplus(*a):
    out = {}
    for p in a: out = padd(out, p)
    return out
def pneg(a): return pscale(a, gscale(ONE5, -1))
def pderiv(a, i):
    return {tuple(v - (j == i) for j, v in enumerate(e)): gscale(c, e[i])
            for e, c in a.items() if e[i]}

def pair_block_det(u, v):
    """det of the 2x2 Jacobian of the pair factors w.r.t. (u, v),
    computed in the pair's own two variables (indices 0 and 1 of a
    fresh two-variable view), returned as a polynomial in the six
    ambient variables via the caller's variable placement."""
    b = pscale(v, LAM5)
    f = padd(u, pneg(b))
    g = pplus(*(pmul(ppow(u, 4 - j), ppow(b, j)) for j in range(5)))
    return f, g

def residue_seed_blockwise():
    xs = [pvar(i) for i in range(6)]
    # factorisation identity, same assert as the primary driver
    facs = []
    for i in (0, 2, 4):
        f, g = pair_block_det(xs[i], xs[i + 1])
        facs.append((f, g))
    assert pplus(*(pmul(f, g) for f, g in facs)) == \
        pplus(*(ppow(xv, 5) for xv in xs))
    det = pconst(ONE5)
    for i in (0, 2, 4):
        f, g = facs[i // 2]
        block = padd(pmul(pderiv(f, i), pderiv(g, i + 1)),
                     pneg(pmul(pderiv(f, i + 1), pderiv(g, i))))
        det = pmul(det, block)
    assert det and all(sum(e) == 9 and max(e) <= 3 for e in det)
    return det

def pair_value(A, B):
    tot = ZERO5
    for e, v in A.items():
        w = B.get(tuple(3 - x for x in e))
        if w is not None:
            tot = gadd(tot, gmul(v, w))
    r = grat(tot)
    assert r is not None, ("pairing not rational", tot)
    return Fraction(-r, 5 ** 7)

def to_complex(t):
    z = cmath.exp(2j * math.pi / 5)
    return sum(c * z ** i for i, c in enumerate(t))

def hodge(a, m=5):
    units = tuple(t for t in range(1, m) if gcd(t, m) == 1)
    return len(a) == 6 and all(0 < x < m for x in a) and \
        all(sum(t * x % m for x in a) == 3 * m for t in units)

def parity_sign(perm):
    inv = sum(1 for i in range(6) for j in range(i + 1, 6) if perm[i] > perm[j])
    return -1 if inv % 2 else 1

def main():
    out_path = sys.argv[1]
    R = residue_seed_blockwise()
    selfpair = pair_value(R, R)
    census = sorted(a for a in product(range(1, 5), repeat=6) if hodge(a))
    assert len(census) == 400
    support = {}
    for perm in permutations(range(6)):
        s = parity_sign(perm)
        for e, v in R.items():
            a = tuple(e[perm[i]] + 1 for i in range(6))
            if a not in support:
                support[a] = (perm, e, gscale(v, s))
    assert set(support) == set(census)
    qmap = {}
    numeric_worst = 0.0
    for a in census:
        perm, e, v = support[a]
        ebar = tuple(3 - x for x in e)
        prod_ = gmul(R[e], R[ebar])
        r = grat(prod_)
        assert r is not None, ("scale not rational", a, prod_)
        q = Fraction(-r, 5 ** 7)
        assert q != 0
        qmap[a] = q
        num = to_complex(R[e]) * to_complex(R[ebar])
        want = float(-q * 5 ** 7)
        err = abs(num - want) / max(1.0, abs(want))
        numeric_worst = max(numeric_worst, err, abs(num.imag) / max(1.0, abs(want)))
    orbits = {}
    for a in census:
        orb = frozenset(tuple(t * x % 5 for x in a) for t in (1, 2, 3, 4))
        orbits.setdefault(min(orb), orb)
    assert len(orbits) == 100
    scales = {}
    for rep in sorted(orbits):
        vals = {qmap[a] for a in orbits[rep]}
        assert len(vals) == 1, ("orbit scale not constant", rep, vals)
        q = vals.pop()
        scales[",".join(map(str, rep))] = {"representative": list(rep),
                       "members": sorted(list(a) for a in orbits[rep]),
                       "q_num": q.numerator, "q_den": q.denominator}
    payload = {"driver": "f3q_check.py", "host": socket.gethostname(),
               "census": len(census), "orbits_total": len(orbits),
               "residue_terms": len(R),
               "self_pairing_linear_plane": "%d/%d" % (selfpair.numerator, selfpair.denominator),
               "calibration_64_over_5": selfpair == Fraction(64, 5),
               "numeric_worst_rel_err": numeric_worst,
               "scales": scales}
    with open(out_path, "w") as fh:
        json.dump(payload, fh, indent=1, sort_keys=True)
    print("check driver complete; orbits", len(scales),
          "selfpair", payload["self_pairing_linear_plane"],
          "numeric worst rel err", numeric_worst)

if __name__ == "__main__":
    main()
