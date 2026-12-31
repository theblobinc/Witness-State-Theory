"""F3 quintic projector-block scales q_O -- stdlib exact driver.

Faithful degree-5 analogue of the lab's sextic construction in
src/cycle_certificates.py (read in full before this was written):

- Coefficient field Q(zeta_5), elements as integer 4-tuples in the
  basis (1, z, z^2, z^3), z^4 = -1 - z - z^2 - z^3, z^5 = 1.
  (Sextic analogue: the 12-element basis of Q(mu, c) there.)
- Linear plane ratio lambda = -z, lambda^5 = -1.  Pair factors for a
  coordinate pair (u, v): (u - lambda*v) and
  sum_{j=0..4} u^(4-j) (lambda*v)^j, whose product is u^5 + v^5
  (asserted, mirroring the sextic factorisation assert).
- Residue = determinant of the 6x6 Jacobian of the six factor
  polynomials, intermediate products capped at exponent 3 per
  variable (the sextic caps at 4 = d-2; a determinant term draws one
  entry per column, so no surviving term exceeds the cap).
- Pairing: pair(A, B) = -(1/5^7) * sum_e A_e * B_{3-e} in Q(zeta_5),
  the direct analogue of the sextic pair() with its -1/6^7 factor
  (7 = ambient variables + 1 in both cases).  Calibration assert:
  the linear plane's primitive self-pairing must come out 64/5
  (= (d^2 - 3d + 3) - 1/d at d = 5; the sextic asserts its own
  125/6 = (36 - 18 + 3) - 1/6 the same way).
- Support: all 720 coordinate permutations of the seed residue, the
  parity sign of the permutation folded into the stored coefficient,
  first permutation to reach a character wins (the sextic code's
  convention verbatim).
- Scale: for character a with selected seed exponent e and raw seed
  coefficient v0 = R[e], q_a = -(v0 * R[3-e]) / 5^7, which must land
  in Q (the sextic asserts the same rationality for its q).  The
  orbit scale q_O is q_a for the orbit's canonical representative;
  every member of the orbit must reproduce it exactly.

Usage: f3q_scales.py <shard_index> <shard_count> <overlap> <out.json>
Orbits are sorted by canonical representative; shard s takes orbits
s, s+count, ... and additionally the first <overlap> orbits of the
next shard, as a cross-shard overlap check.
"""
import sys, json, socket
from itertools import permutations, product
from functools import lru_cache
from fractions import Fraction
from math import gcd

# ---- Q(zeta_5) arithmetic on integer 4-tuples ----
Z4 = (0, 0, 0, 0)
ONE4 = (1, 0, 0, 0)

def fadd(a, b): return tuple(x + y for x, y in zip(a, b))
def fscale(a, n): return tuple(n * x for x in a)

@lru_cache(maxsize=None)
def fmul(a, b):
    # polynomial product reduced mod x^4 + x^3 + x^2 + x + 1
    tmp = [0] * 7
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    tmp[i + j] += x * y
    for k in (6, 5, 4):
        c = tmp[k]
        if c:
            # z^k = z^(k-4) * z^4 = -z^(k-4) - z^(k-3) - z^(k-2) - z^(k-1)
            for t in range(4):
                tmp[k - 4 + t] -= c
    return tuple(tmp[:4])

def fpow(a, n):
    v = ONE4
    for _ in range(n):
        v = fmul(v, a)
    return v

ZETA = (0, 1, 0, 0)
LAM = (0, -1, 0, 0)          # lambda = -zeta_5, lambda^5 = -1
assert fpow(LAM, 5) == (-1, 0, 0, 0)

# ---- polynomials in 6 variables over Q(zeta_5): {exponent tuple: coeff} ----
ZERO_EXP = (0,) * 6

def const(a): return {ZERO_EXP: a} if a != Z4 else {}
def xvar(i):
    e = list(ZERO_EXP); e[i] = 1; return {tuple(e): ONE4}
def pa(a, b):
    out = dict(a)
    for e, v in b.items():
        nv = fadd(out.get(e, Z4), v)
        if nv == Z4: out.pop(e, None)
        else: out[e] = nv
    return out
def ps(a, v): return {e: w for e, c in a.items() if (w := fmul(c, v)) != Z4}
def pm(a, b, cap=None):
    out = {}
    for e, v in a.items():
        for f, w in b.items():
            g = tuple(i + j for i, j in zip(e, f))
            if cap is not None and max(g) > cap: continue
            nv = fadd(out.get(g, Z4), fmul(v, w))
            if nv == Z4: out.pop(g, None)
            else: out[g] = nv
    return out
def pp(a, n):
    out = const(ONE4)
    for _ in range(n): out = pm(out, a)
    return out
def plus(*a):
    out = {}
    for p in a: out = pa(out, p)
    return out
def neg(a): return ps(a, (-1, 0, 0, 0))
def derivative(a, i):
    return {tuple(v - (j == i) for j, v in enumerate(e)): fscale(c, e[i])
            for e, c in a.items() if e[i]}

def pair_factors(u, v):
    b = ps(v, LAM)
    f1 = pa(u, neg(b))
    f2 = plus(*(pm(pp(u, 4 - j), pp(b, j)) for j in range(5)))
    return f1, f2

def determinant(polys):
    mat = [[derivative(p, i) for i in range(6)] for p in polys]
    @lru_cache(maxsize=None)
    def rec(row, cols):
        if not cols: return const(ONE4)
        out = {}
        for j, col in enumerate(cols):
            if mat[row][col]:
                term = pm(mat[row][col], rec(row + 1, cols[:j] + cols[j + 1:]), 3)
                out = pa(out, neg(term) if j % 2 else term)
        return out
    return rec(0, tuple(range(6)))

def residue_seed():
    pairs = []
    xs = [xvar(i) for i in range(6)]
    for i in (0, 2, 4):
        pairs.append(pair_factors(xs[i], xs[i + 1]))
    assert plus(*(pm(f, g) for f, g in pairs)) == plus(*(pp(xv, 5) for xv in xs))
    det = determinant([p for pair in pairs for p in pair])
    assert det and all(sum(e) == 9 and max(e) <= 3 for e in det)
    return det

def pair_value(A, B):
    """Primitive pairing value as a Fraction; asserts rationality."""
    tot = Z4
    for e, v in A.items():
        w = B.get(tuple(3 - x for x in e))
        if w is not None:
            tot = fadd(tot, fmul(v, w))
    assert tot[1:] == (0, 0, 0), ("pairing not rational", tot)
    return Fraction(-tot[0], 5 ** 7)

def hodge(a, m=5):
    units = tuple(t for t in range(1, m) if gcd(t, m) == 1)
    return len(a) == 6 and all(0 < x < m for x in a) and \
        all(sum(t * x % m for x in a) == 3 * m for t in units)

def parity_sign(perm):
    inv = sum(1 for i in range(6) for j in range(i + 1, 6) if perm[i] > perm[j])
    return -1 if inv % 2 else 1

def main():
    shard_index, shard_count, overlap = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    out_path = sys.argv[4]
    R = residue_seed()
    selfpair = pair_value(R, R)
    calibration_ok = (selfpair == Fraction(64, 5))

    census = sorted(a for a in product(range(1, 5), repeat=6) if hodge(a))
    assert len(census) == 400, len(census)

    support = {}
    for perm in permutations(range(6)):
        s = parity_sign(perm)
        for e, v in R.items():
            a = tuple(e[perm[i]] + 1 for i in range(6))
            if a not in support:
                support[a] = (perm, e, fscale(v, s))
    assert set(support) == set(census), (len(support), len(census))

    qmap = {}
    for a in census:
        perm, e, v = support[a]
        ebar = tuple(3 - x for x in e)
        assert ebar in R, ("reflected exponent absent", a, e)
        prod_ = fmul(R[e], R[ebar])
        assert prod_[1:] == (0, 0, 0), ("scale not rational", a, prod_)
        q = Fraction(-prod_[0], 5 ** 7)
        assert q != 0, ("zero scale", a)
        qmap[a] = q

    orbits = {}
    for a in census:
        orb = frozenset(tuple(t * x % 5 for x in a) for t in (1, 2, 3, 4))
        assert len(orb) == 4
        orbits.setdefault(min(orb), orb)
    assert len(orbits) == 100, len(orbits)
    reps = sorted(orbits)
    results = {}
    for rep in reps:
        vals = {qmap[a] for a in orbits[rep]}
        assert len(vals) == 1, ("orbit scale not constant", rep, vals)
        results[rep] = vals.pop()

    mine = [rep for i, rep in enumerate(reps) if i % shard_count == shard_index]
    extra = []
    if overlap:
        nxt = reps[(reps.index(mine[-1]) + 1) % len(reps)] if mine else reps[0]
        start = reps.index(nxt)
        extra = [reps[(start + k) % len(reps)] for k in range(overlap)]
    emit = {}
    for rep in mine + extra:
        emit[",".join(map(str, rep))] = {
            "representative": list(rep),
            "members": sorted(list(a) for a in orbits[rep]),
            "q_num": results[rep].numerator,
            "q_den": results[rep].denominator,
            "role": "primary" if rep in mine else "overlap",
        }
    payload = {
        "driver": "f3q_scales.py",
        "host": socket.gethostname(),
        "shard_index": shard_index, "shard_count": shard_count,
        "census": len(census), "orbits_total": len(orbits),
        "residue_terms": len(R),
        "self_pairing_linear_plane": "%d/%d" % (selfpair.numerator, selfpair.denominator),
        "calibration_64_over_5": calibration_ok,
        "scales": emit,
    }
    with open(out_path, "w") as fh:
        json.dump(payload, fh, indent=1, sort_keys=True)
    print("shard", shard_index, "orbits emitted", len(emit),
          "selfpair", payload["self_pairing_linear_plane"],
          "calibration_ok", calibration_ok)

if __name__ == "__main__":
    main()
