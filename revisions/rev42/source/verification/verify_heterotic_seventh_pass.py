"""Seventh pass over the heterotic / Type I steps A1-A5 (Tier T9.5).

Section 11.6.24 and Proposition 11.6x.  Section 11.6.21 closed
A2's pair-multiplicity-profile substep (distinguishing),
extended A3's sharpness to six stacks, and separated A1
(quadruple non-recoverability), A4 (five-sector hyperplane) and
A5 (symmetric sums to degree 6 inversion-blind).  This suite
works those forms a seventh time:

  * A2, triple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+
    and E8+E8 still share the total (230,400) and the sum of
    squared multiplicities (2,867,040, which collapses), but
    the sum of CUBED multiplicities distinguishes:
    202,149,600 for D16+ vs 207,310,560 for E8+E8.  The
    triple-sum first-coordinate projections distinguish
    likewise: 7 values for D16+ (counts -6: 27,000,
    -4: 1,134,000, -2: 15,957,000, 0: 76,356,000, 2: 15,957,000,
    4: 1,134,000, 6: 27,000) vs 13 values for E8+E8 (odd values
    present, from the half-integer roots), totals 480^3 =
    110,592,000 for both; and the triple-sum first-two-
    coordinate projection supports are 49 vs 85.
  * A1 separated further, by fibre size: the signed quadruple
    sum of Section 11.6.21 takes the value Q4 - 4 on at least
    42,120 distinct sign configurations -- the 13,440 single
    flips of a multiplicity-2 pair plus the C(240, 2) = 28,680
    double flips of multiplicity-1 pairs (a flip set changes
    the sum by -2 * (sum of its multiplicities), and the only
    flip sets with multiplicity sum 2 are those two kinds,
    since the remaining classes are 14, 56, 240).  Visibility
    is not recovery, now with the fibre counted.
  * A3 sharpness EXTENDED to seven stacks: over ALL 860
    seven-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, three orders earlier
    than Newton's general bound for seven parts (which
    requires p7).  Exactly 41 pairs share (p2, p3) and every
    one splits at p4; worked pair (1,1,1,4,5,8,12) vs
    (1,1,2,2,7,7,12), both (p2, p3) = (252, 2432), with
    p4 = 25,716 vs 25,572.
  * A4 separated further, by dimension: in a six-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k6 = c1+...+c6 (a five-parameter family), e.g. at
    (c1+1, ..., c5+1, c6-5) where no kappa equals its sector
    coefficient -- the unidentified set has dimension n - 1
    at n sectors, now at n = 6.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p7 and p8 are also functions of
    (S, P) alone -- p7 = S^7 - 7 P S^5 + 14 P^2 S^3 - 7 P^3 S
    and p8 = S^8 - 8 P S^6 + 20 P^2 S^4 - 16 P^3 S^2 + 2 P^4 --
    hence inversion-invariant like p2..p6; the symmetric
    algebra at every degree checked (2..8) is blind, and
    only the ratio het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI7-v1": accepted only with
status "seventh-pass-triple-profile-distinguishes-fibre-counted",
the step registry exactly as below, and the factual booleans
exactly True.  No amplitude beyond the tadpole is computed;
every full A-step remains open.
"""
from fractions import Fraction as F
from collections import Counter
from math import comb
import copy, itertools

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

def d16_roots():
    roots = []
    for i, j in itertools.combinations(range(16), 2):
        for si in (2, -2):
            for sj in (2, -2):
                v = [0] * 16; v[i] = si; v[j] = sj
                roots.append(tuple(v))
    return roots

def e8_roots():
    roots = []
    for i, j in itertools.combinations(range(8), 2):
        for si in (2, -2):
            for sj in (2, -2):
                v = [0] * 8; v[i] = si; v[j] = sj
                roots.append(tuple(v))
    for signs in itertools.product((1, -1), repeat=8):
        if sum(1 for s in signs if s == -1) % 2 == 0:
            roots.append(tuple(signs))
    return roots

def pair_dist(roots):
    c = Counter()
    for r in roots:
        for s in roots:
            c[tuple(x + y for x, y in zip(r, s))] += 1
    return c

def convolve(a, b):
    out = Counter()
    for x, cx in a.items():
        for y, cy in b.items():
            out[x + y] += cx * cy
    return out

def convolve2(a, b):
    out = Counter()
    for (x1, y1), c1 in a.items():
        for (x2, y2), c2 in b.items():
            out[(x1 + x2, y1 + y2)] += c1 * c2
    return out

def main_triple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    # the sum of squared multiplicities still collapses
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    # but the sum of cubed multiplicities distinguishes
    ok(sum(v ** 3 for v in Pd.values()) == 202149600)
    ok(sum(v ** 3 for v in Pe.values()) == 207310560)
    ok(202149600 != 207310560)
    # triple-sum first-coordinate projections (projection of a
    # sum is the sum of the projections: exact convolution)
    for roots, P, expected, nvals in (
            (d16, Pd, {-6: 27000, -4: 1134000, -2: 15957000, 0: 76356000,
                       2: 15957000, 4: 1134000, 6: 27000}, 7),
            (ee, Pe, {-6: 2744, -5: 37632, -4: 362544, -3: 2041600,
                      -2: 8742600, -1: 22758912, 0: 42699936, 1: 22758912,
                      2: 8742600, 3: 2041600, 4: 362544, 5: 37632,
                      6: 2744}, 13)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        trip1 = convolve(pair1, root1)
        ok(trip1 == Counter(expected))
        ok(len(trip1) == nvals)
        ok(sum(trip1.values()) == 110592000)   # 480^3
    # triple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 49), (ee, 85)):
        root2 = Counter((r[0], r[1]) for r in roots)
        pair2 = convolve2(root2, root2)
        trip2 = convolve2(pair2, root2)
        ok(len(trip2) == expected_support)
        ok(sum(trip2.values()) == 110592000)
    return e8

def main_cocycle_fibre(e8):
    root_set = set(e8)
    mult = {}
    for r in e8:
        for s in e8:
            p = tuple(x + y for x, y in zip(r, s))
            mult[(r, s)] = sum(1 for t in e8
                               if tuple(x + y for x, y in zip(p, t))
                               in root_set)
    ok(len(mult) == 57600)
    ok(sum(mult.values()) == 1260720)       # all-plus quadruple sum = Q4
    classes = Counter(mult.values())
    ok(classes == Counter({1: 240, 2: 13440, 14: 30240,
                           56: 13440, 240: 240}))
    # a flip set F changes the sum by -2 * sum_{F} m; the value
    # Q4 - 4 is taken iff sum_F m = 2.  The multiplicity classes
    # are 1, 2, 14, 56, 240, so the only such flip sets are one
    # multiplicity-2 pair or two multiplicity-1 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = classes[2] + comb(classes[1], 2)
    ok(fibre == 13440 + 28680 == 42120)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({twos[0]}) == 1260720 - 4)               # single m=2 flip
    ok(qsum({ones[0], ones[1]}) == 1260720 - 4)      # double m=1 flip
    ok(qsum({ones[0]}) == 1260720 - 2)               # a different value
    ok(qsum({twos[0], twos[1]}) == 1260720 - 8)      # and another
    ok({twos[0]} != {ones[0], ones[1]})              # distinct configurations

def main_surfaces_seven_stacks():
    parts = []
    for part in itertools.combinations_with_replacement(range(1, 27), 7):
        if sum(part) == 32:
            parts.append(part)
    ok(len(parts) == 860)
    seen = {}
    seen23 = {}
    collisions23 = []
    for part in parts:
        p2 = sum(n * n for n in part)
        p3 = sum(n ** 3 for n in part)
        p4 = sum(n ** 4 for n in part)
        key = (p2, p3, p4)
        ok(key not in seen)                 # (p2, p3, p4) injective
        seen[key] = part
        if (p2, p3) in seen23:
            collisions23.append((seen23[(p2, p3)], part))
        else:
            seen23[(p2, p3)] = part
    ok(len(collisions23) == 41)             # exactly 41 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 4, 5, 8, 12), (1, 1, 2, 2, 7, 7, 12)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [252, 2432])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [252, 2432])
    ok(sum(n ** 4 for n in a) == 25716 and sum(n ** 4 for n in b) == 25572)
    # Newton reconstruction for seven parts uses p1..p7 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 4, 5, 8, 12), (1, 1, 2, 2, 7, 7, 12),
                 (8, 8, 8, 4, 2, 1, 1), (1, 1, 1, 1, 1, 1, 26)]:
        ps = [sum(F(n) ** k for n in part) for k in (1, 2, 3, 4, 5, 6, 7)]
        e = [F(1)]
        for k in range(1, 8):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 8):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (7 - k) for k in range(8))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_six_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = (c[0] + 1, c[1] + 1, c[2] + 1, c[3] + 1, c[4] + 1,
                   c[5] - 5)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1), F(0), F(0), F(0), F(0)),
                  (F(-2), F(3, 2), F(1), F(-1), F(2)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2))):
            kk = (c[0] + t[0], c[1] + t[1], c[2] + t[2], c[3] + t[3],
                  c[4] + t[4], c[5] - sum(t))
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total((c[0] + 1, c[1] + 1, c[2] + 1, c[3] + 1, c[4] + 1,
                  c[5])) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            p2 = S * S - 2 * P
            ok(het ** 2 + ti ** 2 == p2)
            ok(het ** 7 + ti ** 7 ==
               S ** 7 - 7 * P * S ** 5 + 14 * P * P * S ** 3 - 7 * P ** 3 * S)
            ok(het ** 8 + ti ** 8 ==
               S ** 8 - 8 * P * S ** 6 + 20 * P * P * S ** 4
               - 16 * P ** 3 * S ** 2 + 2 * P ** 4)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 7 + ti2 ** 7 == het ** 7 + ti ** 7)
            ok(het2 ** 8 + ti2 ** 8 == het ** 8 + ti ** 8)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-fibre-at-least-42120",
    "A2_current_correlators": "triple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-seven-stacks-full-open",
    "A4_anomaly_descent": "open-separated-six-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-8-inversion-blind",
}
FACTS = {
    "triple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_cubed_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_4_at_least_42120": True,
    "seven_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI7-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "seventh-pass-triple-profile-distinguishes-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI7-v1",
            "status": "seventh-pass-triple-profile-distinguishes-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_triple_profile()
    main_cocycle_fibre(e8)
    main_surfaces_seven_stacks()
    main_anomaly_six_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["triple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_4_at_least_42120"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["seven_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI7-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_SEVENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_seventh_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.24 "
                 f"seventh pass over A1-A5: A2 triple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of cubed multiplicities is "
                 f"202,149,600 for D16+ vs 207,310,560 for E8+E8; triple-sum "
                 f"first-coordinate projections take 7 vs 13 values, first-two-coordinate "
                 f"projection supports 49 vs 85, totals 110,592,000 for both); A1 "
                 f"separated further (the signed quadruple sum's fibre over Q4 - 4 has "
                 f"at least 42,120 sign configurations: 13,440 single multiplicity-2 "
                 f"flips plus 28,680 double multiplicity-1 flips); A3 sharpness extended "
                 f"to seven stacks ((p2, p3, p4) injective over all 860 seven-part "
                 f"partitions of 32; exactly 41 pairs share (p2, p3), all split at p4); "
                 f"A4 separated further (six-sector total cancellation holds on the "
                 f"hyperplane, fixing no sector kappa); A5 separated further (symmetric "
                 f"power sums to degree 8 are functions of (S, P) alone and "
                 f"inversion-invariant; only the ratio fixes lambda). No amplitude "
                 f"beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
