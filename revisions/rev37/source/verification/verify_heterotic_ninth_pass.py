"""Ninth pass over the heterotic / Type I steps A1-A5 (Tier T11.5).

Section 11.6.30 and Proposition 11.6ad.  Section 11.6.27 closed
A2's quadruple-profile substep (distinguishing), counted A1's
second quadruple fibre (>= 5,500,880 over Q4 - 6), extended A3's
sharpness to eight stacks, and separated A4 (seven-sector
hyperplane) and A5 (symmetric sums to degree 10 inversion-blind).
This suite works those forms a ninth time:

  * A2, quintuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed and fourth powers distinguish (seventh and eighth
    passes), and the sums of FIFTH powers of the multiplicities
    distinguish again: 25,745,752,520,160 for D16+ vs
    25,747,073,725,920 for E8+E8.  The quintuple-sum
    first-coordinate projections distinguish likewise: 11 values
    for D16+ (central count 14,412,913,200,000) vs 21 values for
    E8+E8 (central count 7,055,992,194,944), totals
    480^5 = 25,480,396,800,000 for both; and the quintuple-sum
    first-two-coordinate projection supports are 121 vs 221.
  * A1 separated further, by a third fibre: the signed
    quadruple sum takes the value Q4 - 8 on at least
    610,579,620 distinct sign configurations -- the
    C(13,440, 2) = 90,310,080 double multiplicity-2 flips, the
    13,440 x C(240, 2) = 385,459,200 mixed flips (one
    multiplicity-2 pair with two multiplicity-1 pairs), and the
    C(240, 4) = 134,810,340 quadruple multiplicity-1 flips (a
    flip set changes the sum by -2 * (sum of its
    multiplicities), and the only flip sets with multiplicity
    sum 4 are those three kinds, since the remaining classes
    are 14, 56, 240).  A third large fibre, counted.
  * A3 sharpness EXTENDED to nine stacks: over ALL 887
    nine-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, five orders earlier
    than Newton's general bound for nine parts (which requires
    p9).  Exactly 56 pairs share (p2, p3) and every one splits
    at p4; worked pair (1,1,1,1,1,2,5,8,12) vs
    (1,1,1,1,2,2,3,10,11), both (p2, p3) = (242, 2378), with
    p4 = 25,478 vs 24,758.
  * A4 separated further, by dimension: in an eight-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k8 = c1+...+c8 (a seven-parameter family), e.g. at
    (c1+1, ..., c7+1, c8-7) where no kappa equals its sector
    coefficient -- the unidentified set has dimension n - 1
    at n sectors, now at n = 8.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p11 and p12 are also functions of
    (S, P) alone -- p11 = S^11 - 11 P S^9 + 44 P^2 S^7
    - 77 P^3 S^5 + 55 P^4 S^3 - 11 P^5 S and
    p12 = S^12 - 12 P S^10 + 54 P^2 S^8 - 112 P^3 S^6
    + 105 P^4 S^4 - 36 P^5 S^2 + 2 P^6 -- hence
    inversion-invariant like p2..p10; the symmetric algebra at
    every degree checked (2..12) is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI9-v1": accepted only with
status "ninth-pass-quintuple-profile-distinguishes-third-fibre-counted",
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

def main_quintuple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    ok(sum(v ** 3 for v in Pd.values()) == 202149600)
    ok(sum(v ** 3 for v in Pe.values()) == 207310560)
    ok(sum(v ** 4 for v in Pd.values()) == 57868593120)
    ok(sum(v ** 4 for v in Pe.values()) == 57971812320)
    # the sums of fifth powers distinguish again
    ok(sum(v ** 5 for v in Pd.values()) == 25745752520160)
    ok(sum(v ** 5 for v in Pe.values()) == 25747073725920)
    ok(25745752520160 != 25747073725920)
    # quintuple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-10: 24300000, -8: 1701000000, -6: 47749500000,
                       -4: 673596000000, -2: 4810671000000,
                       0: 14412913200000, 2: 4810671000000,
                       4: 673596000000, 6: 47749500000, 8: 1701000000,
                       10: 24300000}, 11),
            (ee, Pe, {-10: 537824, -9: 12293120, -8: 174628160,
                      -7: 1664087040, -6: 12085795680, -5: 67088584704,
                      -4: 295438237440, -3: 1006937886720,
                      -2: 2675391238080, -1: 5153409013760,
                      0: 7055992194944, 1: 5153409013760,
                      2: 2675391238080, 3: 1006937886720,
                      4: 295438237440, 5: 67088584704, 6: 12085795680,
                      7: 1664087040, 8: 174628160, 9: 12293120,
                      10: 537824}, 21)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        trip1 = convolve(pair1, root1)
        quad1 = convolve(trip1, root1)
        quin1 = convolve(quad1, root1)
        ok(quin1 == Counter(expected))
        ok(len(quin1) == nvals)
        ok(sum(quin1.values()) == 25480396800000)   # 480^5
    # quintuple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 121), (ee, 221)):
        root2 = Counter((r[0], r[1]) for r in roots)
        pair2 = convolve2(root2, root2)
        trip2 = convolve2(pair2, root2)
        quad2 = convolve2(trip2, root2)
        quin2 = convolve2(quad2, root2)
        ok(len(quin2) == expected_support)
        ok(sum(quin2.values()) == 25480396800000)
    return e8

def main_cocycle_third_fibre(e8):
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
    # a flip set F changes the sum by -2 * sum_F m; the value
    # Q4 - 8 is taken iff sum_F m = 4.  The multiplicity classes
    # are 1, 2, 14, 56, 240, so the only such flip sets are two
    # multiplicity-2 pairs, one multiplicity-2 pair with two
    # multiplicity-1 pairs, or four multiplicity-1 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[2], 2) + classes[2] * comb(classes[1], 2) \
        + comb(classes[1], 4)
    ok(fibre == 90310080 + 385459200 + 134810340 == 610579620)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({twos[0], twos[1]}) == 1260720 - 8)              # double flip
    ok(qsum({twos[0], ones[0], ones[1]}) == 1260720 - 8)     # mixed flip
    ok(qsum({ones[0], ones[1], ones[2], ones[3]}) == 1260720 - 8)
    ok(qsum({ones[0]}) == 1260720 - 2)                       # a different value
    ok(qsum({twos[0], ones[0]}) == 1260720 - 6)              # the eighth-pass value
    ok({twos[0], twos[1]} != {ones[0], ones[1], ones[2], ones[3]})

def main_surfaces_nine_stacks():
    parts = []
    for part in itertools.combinations_with_replacement(range(1, 25), 9):
        if sum(part) == 32:
            parts.append(part)
    ok(len(parts) == 887)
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
    ok(len(collisions23) == 56)             # exactly 56 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 2, 5, 8, 12), (1, 1, 1, 1, 2, 2, 3, 10, 11)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [242, 2378])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [242, 2378])
    ok(sum(n ** 4 for n in a) == 25478 and sum(n ** 4 for n in b) == 24758)
    # Newton reconstruction for nine parts uses p1..p9 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 2, 5, 8, 12), (1, 1, 1, 1, 2, 2, 3, 10, 11),
                 (8, 8, 8, 3, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 24)]:
        ps = [sum(F(n) ** k for n in part) for k in (1, 2, 3, 4, 5, 6, 7, 8, 9)]
        e = [F(1)]
        for k in range(1, 10):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 10):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (9 - k) for k in range(10))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_eight_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:7]) + (c[7] - 7,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1), F(0), F(0), F(0), F(0), F(0), F(0)),
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1))):
            kk = tuple(c[i] + t[i] for i in range(7)) + (c[7] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:7]) + (c[7],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 11 + ti ** 11 ==
               S ** 11 - 11 * P * S ** 9 + 44 * P * P * S ** 7
               - 77 * P ** 3 * S ** 5 + 55 * P ** 4 * S ** 3
               - 11 * P ** 5 * S)
            ok(het ** 12 + ti ** 12 ==
               S ** 12 - 12 * P * S ** 10 + 54 * P * P * S ** 8
               - 112 * P ** 3 * S ** 6 + 105 * P ** 4 * S ** 4
               - 36 * P ** 5 * S ** 2 + 2 * P ** 6)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 11 + ti2 ** 11 == het ** 11 + ti ** 11)
            ok(het2 ** 12 + ti2 ** 12 == het ** 12 + ti ** 12)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-third-fibre-at-least-610579620",
    "A2_current_correlators": "quintuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-nine-stacks-full-open",
    "A4_anomaly_descent": "open-separated-eight-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-12-inversion-blind",
}
FACTS = {
    "quintuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_fifth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_8_at_least_610579620": True,
    "nine_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI9-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "ninth-pass-quintuple-profile-distinguishes-third-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI9-v1",
            "status": "ninth-pass-quintuple-profile-distinguishes-third-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_quintuple_profile()
    main_cocycle_third_fibre(e8)
    main_surfaces_nine_stacks()
    main_anomaly_eight_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quintuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_8_at_least_610579620"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["nine_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI9-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_NINTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_ninth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.30 "
                 f"ninth pass over A1-A5: A2 quintuple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of fifth powers of the "
                 f"multiplicities is 25,745,752,520,160 for D16+ vs 25,747,073,725,920 "
                 f"for E8+E8; quintuple-sum first-coordinate projections take 11 vs 21 "
                 f"values, first-two-coordinate projection supports 121 vs 221, totals "
                 f"25,480,396,800,000 for both); A1 separated further (the signed "
                 f"quadruple sum's fibre over Q4 - 8 has at least 610,579,620 sign "
                 f"configurations: 90,310,080 double multiplicity-2 flips plus "
                 f"385,459,200 mixed flips plus 134,810,340 quadruple multiplicity-1 "
                 f"flips); A3 sharpness extended to nine stacks ((p2, p3, p4) injective "
                 f"over all 887 nine-part partitions of 32; exactly 56 pairs share "
                 f"(p2, p3), all split at p4); A4 separated further (eight-sector total "
                 f"cancellation holds on the hyperplane, fixing no sector kappa); A5 "
                 f"separated further (symmetric power sums to degree 12 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes "
                 f"lambda). No amplitude beyond the tadpole is claimed; every full "
                 f"A-step remains open.\n")

if __name__ == "__main__":
    main()
