#!/usr/bin/env python3
"""Q4 conductor-twist generality probe (backend work queue item Q4).
work_id: hodge-tameblock-qualify-wave1-20261230.

Generalizes the Fermat-114 signed-profile machinery of
src/fermat114_rank38_37.py (same definitions: Stickelberger-type matrix S
from half-units, K = ker S, quadruple span from packed-key pair groups,
separating functional lambda, exceptional sextuples from triple groups)
to other degrees M, with exact rational arithmetic (stdlib fractions; no
SymPy, so the identical code runs on prod3 and vm1). For each degree:
  - dims: profile dim N, rank(S), dim K, quadruple rank;
  - if a separating lambda exists and exceptional sextuples are found:
    the Galois ratio character chi(u) = lambda(profile(u.w))/lambda(profile(w))
    is computed on the orbit representatives and tested for being a
    well-defined character of (Z/MZ)^x independent of the representative;
  - if chi is a nontrivial quadratic character: its conductor f is
    computed, and the Gauss sum tau(chi) in Q(zeta_f) is constructed with
    exact cyclotomic arithmetic (polynomials mod Phi_f), verifying
    sigma_u(tau) = chi(u) tau for all units u mod M and tau^2 = chi(-1) f.
Verdicts per degree: HOLDS (twist named) / DOES NOT ARISE (lambda rational,
chi trivial) / NO EXCEPTIONAL STRUCTURE (no separator or no exceptional
sextuples) / CHARACTER-NOT-QUADRATIC (raw data recorded).
Degree 114 is the control: it must reproduce 3 orbits, 108 exceptional,
chi = chi_3 (conductor 3), tau^2 = -3.
"""
import json
import sys
from collections import defaultdict
from fractions import Fraction
from itertools import combinations_with_replacement
from math import gcd, lcm


def rref(rows, ncols):
    """Exact row-reduced echelon form over Q; returns (rows, pivot_cols)."""
    m = [[Fraction(x) for x in row] for row in rows]
    pivots = []
    r = 0
    for c in range(ncols):
        piv = -1
        for i in range(r, len(m)):
            if m[i][c] != 0:
                piv = i
                break
        if piv < 0:
            continue
        m[r], m[piv] = m[piv], m[r]
        pv = m[r][c]
        m[r] = [x / pv for x in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        pivots.append(c)
        r += 1
        if r == len(m):
            break
    return m[:r], pivots


def nullspace(rows, ncols):
    """Basis of {x : A x = 0} over Q for A given by rows."""
    if not rows:
        return [[Fraction(int(i == j)) for j in range(ncols)] for i in range(ncols)]
    m, pivots = rref(rows, ncols)
    pset = set(pivots)
    free = [c for c in range(ncols) if c not in pset]
    basis = []
    for f in free:
        x = [Fraction(0)] * ncols
        x[f] = Fraction(1)
        for i, pc in enumerate(pivots):
            x[pc] = -m[i][f]
        basis.append(x)
    return basis


def left_annihilator(rows, ncols):
    """Basis of {v : v . row = 0 for all rows} — the nullspace of the
    matrix whose rows are the given vectors."""
    return nullspace(rows, ncols)


def analyze(M):
    N = (M - 1) // 2
    U = tuple(u for u in range(1, M) if gcd(u, M) == 1)
    H = tuple(u for u in U if 2 * u < M)
    S = [[2 * (u * a % M) - M for a in range(1, N + 1)] for u in H]
    BITS = (3 * (M - 1)).bit_length()
    assert 3 * (M - 1) < (1 << BITS)
    C = [sum((u * a % M) << (BITS * j) for j, u in enumerate(H)) for a in range(M)]

    def profile(word):
        v = [0] * N
        for a in word:
            assert 0 < a < M
            if 2 * a < M:
                v[a - 1] += 1
            elif 2 * a > M:
                v[M - a - 1] -= 1
        return tuple(v)

    def dot(a, b):
        return sum(x * y for x, y in zip(a, b))

    def groups(k):
        g = defaultdict(list)
        for h in combinations_with_replacement(range(1, M), k):
            g[sum(C[a] for a in h)].append(h)
        return g

    def word(a, b):
        return tuple(sorted(a + tuple(M - x for x in b)))

    def orbit(w):
        return {tuple(sorted(u * a % M for a in w)) for u in U}

    _, spiv = rref(S, N)
    rank_S = len(spiv)
    K = nullspace(S, N)
    dim_K = len(K)

    # quadruple span
    G2 = groups(2)
    base = {}
    for pool in G2.values():
        for a in pool:
            w = word(a, pool[0])
            v = profile(w)
            if any(v):
                base.setdefault(v, w)
    A = list(base)
    _, apiv = rref(A, N)
    quad_rank = len(apiv)

    out = {"degree": M, "profile_dim": N, "num_units": len(U),
           "rank_S": rank_S, "dim_K": dim_K, "quad_rank": quad_rank}

    # separating functional: annihilator of quad span not annihilating K
    ann = left_annihilator(A, N)
    lam = None
    for v in ann:
        if any(dot([Fraction(x) for x in v], k) != 0 for k in K):
            den = lcm(*[int(x.denominator) for x in v])
            li = [int(x * den) for x in v]
            g = gcd(*[abs(x) for x in li])
            li = [x // g for x in li]
            if next(x for x in li if x) < 0:
                li = [-x for x in li]
            lam = li
            break
    if lam is None:
        out["verdict"] = "NO EXCEPTIONAL STRUCTURE"
        out["reason"] = "no separating functional (quad span annihilator kills K)"
        return out
    out["lambda"] = lam

    # exceptional sextuples from triple groups
    G3 = groups(3)
    exc = set()
    for pool in G3.values():
        values = [dot(lam, profile(a)) for a in pool]
        if len(set(values)) <= 1:
            continue
        for i, a in enumerate(pool):
            for j, b in enumerate(pool):
                if values[i] != values[j]:
                    exc.add(word(a, b))
    out["exceptional_count"] = len(exc)
    if not exc:
        out["verdict"] = "NO EXCEPTIONAL STRUCTURE"
        out["reason"] = "separator exists but no exceptional sextuples"
        return out

    reps = {}
    rest = set(exc)
    while rest:
        w = min(rest)
        o = orbit(w)
        reps[w] = o
        rest -= o
    out["orbit_count"] = len(reps)
    out["orbit_sizes"] = sorted(len(o) for o in reps.values())
    out["representatives"] = [list(w) for w in sorted(reps)]

    # Galois ratio character, tested on every representative and every unit
    chi = {}
    consistent = True
    for w in reps:
        lw = dot(lam, profile(w))
        assert lw != 0
        for u in U:
            uw = tuple(sorted(u * a % M for a in w))
            ratio = Fraction(dot(lam, profile(uw)), lw)
            if u in chi and chi[u] != ratio:
                consistent = False
            chi[u] = ratio
    out["chi_consistent_across_reps"] = consistent
    ratios = sorted(set(chi.values()))
    out["chi_values"] = [str(r) for r in ratios]
    is_char = consistent and all(
        chi[(u * v) % M] == chi[u] * chi[v] for u in U for v in U)
    out["chi_is_character"] = is_char
    if not is_char:
        out["verdict"] = "CHARACTER-NOT-QUADRATIC"
        out["reason"] = "ratio map is not a well-defined character"
        return out
    if all(r == 1 for r in ratios):
        out["verdict"] = "DOES NOT ARISE"
        out["reason"] = "lambda is Galois-invariant; the functional is rational as posed"
        return out
    if not all(r in (1, -1) for r in ratios):
        out["verdict"] = "CHARACTER-NOT-QUADRATIC"
        out["reason"] = "ratio character takes values outside {+1,-1}"
        out["chi"] = {str(u): str(chi[u]) for u in U}
        return out

    # conductor: smallest f | M with chi(u)=1 whenever u = 1 mod f (u unit mod M)
    f = None
    for cand in sorted(d for d in range(1, M + 1) if M % d == 0):
        if all(chi[u] == 1 for u in U if u % cand == 1 % cand):
            f = cand
            break
    out["conductor"] = f
    # induced character mod f
    chif = {}
    for a in range(1, f):
        if gcd(a, f) == 1:
            # lift a to a unit mod M congruent to a mod f (CRT; gcd(f, M/f) may not be 1,
            # so instead evaluate chi on any unit u with u % f == a, found by search)
            for u in U:
                if u % f == a:
                    chif[a] = chi[u]
                    break
            assert a in chif, "unit mod f not hit by any unit mod M"
    out["chi_mod_f"] = {str(a): int(chif[a]) for a in sorted(chif)}
    # Gauss sum tau = sum_a chif(a) zeta_f^a in Q(zeta_f), exact via polys mod Phi_f
    phif = cyclotomic_poly(f)
    deg = len(phif) - 1

    def mul(p, q):
        r = [Fraction(0)] * (len(p) + len(q) - 1)
        for i, a in enumerate(p):
            if a:
                for j, b in enumerate(q):
                    if b:
                        r[i + j] += a * b
        while len(r) > deg:
            lead = r[-1]
            if lead:
                shift = len(r) - 1 - deg
                for i, c in enumerate(phif):
                    r[shift + i] -= lead * c
            r.pop()
        return r + [Fraction(0)] * (deg - len(r))

    def power_zeta(e):
        if deg == 1:
            # f = 1 (zeta = 1) or f = 2 (zeta = -1); constants only.
            return [Fraction(1)] if f == 1 else [Fraction((-1) ** e)]
        r = [Fraction(1)] + [Fraction(0)] * (deg - 1)
        base = [Fraction(0), Fraction(1)] + [Fraction(0)] * (deg - 2)
        e %= f
        for _ in range(e):
            r = mul(r, base)
        return r

    tau = [Fraction(0)] * deg
    for a, s in chif.items():
        pa = power_zeta(a)
        tau = [x + s * y for x, y in zip(tau, pa)]
    tau2 = mul(tau, tau)
    chi_minus1 = int(chif[f - 1]) if (f - 1) in chif else int(chi[M - 1])
    expected = [Fraction(chi_minus1 * f)] + [Fraction(0)] * (deg - 1)
    out["tau_squared"] = [str(x) for x in tau2]
    out["chi_minus1_times_f"] = chi_minus1 * f
    out["tau_squared_matches"] = tau2 == expected
    # sigma_u(tau) = chi(u) tau for all units u mod M (action via u mod f)
    sig_ok = True
    for u in U:
        img = [Fraction(0)] * deg
        for a, s in chif.items():
            pa = power_zeta((u * a) % f)
            img = [x + s * y for x, y in zip(img, pa)]
        want = [chi[u] * x for x in tau]
        if img != want:
            sig_ok = False
            break
    out["sigma_action_matches"] = sig_ok
    out["gamma_squared"] = chi_minus1 * f
    out["gamma_minimal_polynomial"] = "x^2 - (%d)" % (chi_minus1 * f)
    out["verdict"] = "HOLDS" if (tau2 == expected and sig_ok) else "CHARACTER-NOT-QUADRATIC"
    if out["verdict"] != "HOLDS":
        out["reason"] = "Gauss-sum verification failed"
    return out


def cyclotomic_poly(n):
    """Phi_n as a list of integer coefficients, low to high, via exact
    polynomial division of x^n - 1 by the product of Phi_d for d | n, d < n."""
    def pmul(p, q):
        r = [0] * (len(p) + len(q) - 1)
        for i, a in enumerate(p):
            for j, b in enumerate(q):
                r[i + j] += a * b
        return r

    def pdiv(num, den):
        r = list(num)
        q = [0] * max(1, len(num) - len(den) + 1)
        while len(r) >= len(den) and any(r):
            k = len(r) - len(den)
            c = r[-1] // den[-1]
            q[k] = c
            for i, dcoef in enumerate(den):
                r[k + i] -= c * dcoef
            while r and r[-1] == 0:
                r.pop()
        return q

    divs = [d for d in range(1, n) if n % d == 0]
    prod = [1]
    for d in divs:
        prod = pmul(prod, cyclotomic_poly(d))
    xn1 = [-1] + [0] * (n - 1) + [1]
    return pdiv(xn1, prod)


def main():
    degrees = [int(x) for x in sys.argv[2].split(",")]
    results = [analyze(M) for M in degrees]
    out = {"schema": "wst-hodge-q4-conductor-twist-probe/v1",
           "work_id": "hodge-tameblock-qualify-wave1-20261230",
           "queue_item": "Q4",
           "results": results}
    with open(sys.argv[1], "w") as fh:
        fh.write(json.dumps(out, sort_keys=True, separators=(",", ":")) + "\n")
    for r in results:
        print(r["degree"], r["verdict"], "dimK", r["dim_K"], "quad", r["quad_rank"],
              "exc", r.get("exceptional_count"), "orbits", r.get("orbit_count"),
              "gamma^2", r.get("gamma_squared"))


if __name__ == "__main__":
    main()
