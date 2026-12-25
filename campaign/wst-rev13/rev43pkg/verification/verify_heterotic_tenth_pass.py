"""Tenth pass over the heterotic / Type I steps A1-A5 (Tier T12.5).

Section 11.6.33 and Proposition 11.6ag.  Section 11.6.30 closed
A2's quintuple-profile substep (distinguishing), counted A1's
third quadruple fibre (>= 610,579,620 over Q4 - 8), extended
A3's sharpness to nine stacks, and separated A4 (eight-sector
hyperplane) and A5 (symmetric sums to degree 12 inversion-blind).
This suite works those forms a tenth time:

  * A2, sextuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed, fourth and fifth powers distinguish (seventh, eighth
    and ninth passes), and the sums of SIXTH powers of the
    multiplicities distinguish again: 12,245,418,821,622,240
    for D16+ vs 12,245,426,666,281,440 for E8+E8.  The
    sextuple-sum first-coordinate projections distinguish
    likewise: 13 values for D16+ (central count
    6,342,063,804,000,000) vs 25 values for E8+E8 (central
    count 3,020,688,779,589,376), totals 480^6 =
    12,230,590,464,000,000 for both; and the sextuple-sum
    first-two-coordinate projection supports are 169 vs 313.
  * A1 separated further, by a fourth fibre: the signed
    quadruple sum takes the value Q4 - 10 on at least
    58,617,230,448 distinct sign configurations -- the
    C(13,440, 2) x 240 = 21,674,419,200 flips of two
    multiplicity-2 pairs with one multiplicity-1 pair, the
    13,440 x C(240, 3) = 30,579,763,200 flips of one
    multiplicity-2 pair with three multiplicity-1 pairs, and
    the C(240, 5) = 6,363,048,048 flips of five
    multiplicity-1 pairs (a flip set changes the sum by
    -2 * (sum of its multiplicities), and the only flip sets
    with multiplicity sum 5 are those three kinds, since the
    remaining classes are 14, 56, 240).  A fourth large fibre,
    counted.
  * A3 sharpness EXTENDED to ten stacks: over ALL 807
    ten-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, six orders earlier
    than Newton's general bound for ten parts (which requires
    p10).  Exactly 55 pairs share (p2, p3) and every one
    splits at p4; worked pair (1,1,1,1,1,1,1,5,8,12) vs
    (1,1,1,1,1,1,2,3,10,11), both (p2, p3) = (240, 2372),
    with p4 = 25,464 vs 24,744.
  * A4 separated further, by dimension: in a nine-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k9 = c1+...+c9 (an eight-parameter family), e.g.
    at (c1+1, ..., c8+1, c9-8) where no kappa equals its
    sector coefficient -- the unidentified set has dimension
    n - 1 at n sectors, now at n = 9.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p13 and p14 are also functions of
    (S, P) alone -- p13 = S^13 - 13 P S^11 + 65 P^2 S^9
    - 156 P^3 S^7 + 182 P^4 S^5 - 91 P^5 S^3 + 13 P^6 S and
    p14 = S^14 - 14 P S^12 + 77 P^2 S^10 - 210 P^3 S^8
    + 294 P^4 S^6 - 196 P^5 S^4 + 49 P^6 S^2 - 2 P^7 --
    hence inversion-invariant like p2..p12; the symmetric
    algebra at every degree checked (2..14) is blind, and
    only the ratio het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI10-v1": accepted only with
status "tenth-pass-sextuple-profile-distinguishes-fourth-fibre-counted",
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

def main_sextuple_profile():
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
    ok(sum(v ** 5 for v in Pd.values()) == 25745752520160)
    ok(sum(v ** 5 for v in Pe.values()) == 25747073725920)
    # the sums of sixth powers distinguish again
    ok(sum(v ** 6 for v in Pd.values()) == 12245418821622240)
    ok(sum(v ** 6 for v in Pe.values()) == 12245426666281440)
    ok(12245418821622240 != 12245426666281440)
    # sextuple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-12: 729000000, -10: 61236000000,
                       -8: 2147634000000, -6: 40313700000000,
                       -4: 428662935000000, -2: 2473077096000000,
                       0: 6342063804000000, 2: 2473077096000000,
                       4: 428662935000000, 6: 40313700000000,
                       8: 2147634000000, 10: 61236000000,
                       12: 729000000}, 13),
            (ee, Pe, {-12: 7529536, -11: 206524416,
                      -10: 3405808896, -9: 38490812416,
                      -8: 333076523136, -7: 2263243616256,
                      -6: 12454548910336, -5: 55538667196416,
                      -4: 202084361574336, -3: 589467928109056,
                      -2: 1364008988822016, -1: 2378757916778496,
                      0: 3020688779589376, 1: 2378757916778496,
                      2: 1364008988822016, 3: 589467928109056,
                      4: 202084361574336, 5: 55538667196416,
                      6: 12454548910336, 7: 2263243616256,
                      8: 333076523136, 9: 38490812416,
                      10: 3405808896, 11: 206524416,
                      12: 7529536}, 25)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        trip1 = convolve(pair1, root1)
        quad1 = convolve(trip1, root1)
        quin1 = convolve(quad1, root1)
        sex1 = convolve(quin1, root1)
        ok(sex1 == Counter(expected))
        ok(len(sex1) == nvals)
        ok(sum(sex1.values()) == 12230590464000000)   # 480^6
    # sextuple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 169), (ee, 313)):
        root2 = Counter((r[0], r[1]) for r in roots)
        pair2 = convolve2(root2, root2)
        trip2 = convolve2(pair2, root2)
        quad2 = convolve2(trip2, root2)
        quin2 = convolve2(quad2, root2)
        sex2 = convolve2(quin2, root2)
        ok(len(sex2) == expected_support)
        ok(sum(sex2.values()) == 12230590464000000)
    return e8

def main_cocycle_fourth_fibre(e8):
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
    # Q4 - 10 is taken iff sum_F m = 5.  The multiplicity
    # classes are 1, 2, 14, 56, 240, so the only such flip
    # sets are two multiplicity-2 pairs with one multiplicity-1
    # pair, one multiplicity-2 pair with three multiplicity-1
    # pairs, or five multiplicity-1 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[2], 2) * classes[1] \
        + classes[2] * comb(classes[1], 3) + comb(classes[1], 5)
    ok(fibre == 21674419200 + 30579763200 + 6363048048 == 58617230448)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({twos[0], twos[1], ones[0]}) == 1260720 - 10)     # 2+2+1 flip
    ok(qsum({twos[0], ones[0], ones[1], ones[2]}) == 1260720 - 10)
    ok(qsum({ones[0], ones[1], ones[2], ones[3], ones[4]}) == 1260720 - 10)
    ok(qsum({ones[0]}) == 1260720 - 2)                       # a different value
    ok(qsum({twos[0], twos[1]}) == 1260720 - 8)              # the ninth-pass value
    ok({twos[0], twos[1], ones[0]} != {ones[0], ones[1], ones[2], ones[3], ones[4]})

def main_surfaces_ten_stacks():
    parts = []
    for part in itertools.combinations_with_replacement(range(1, 24), 10):
        if sum(part) == 32:
            parts.append(part)
    ok(len(parts) == 807)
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
    ok(len(collisions23) == 55)             # exactly 55 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 5, 8, 12), (1, 1, 1, 1, 1, 1, 2, 3, 10, 11)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [240, 2372])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [240, 2372])
    ok(sum(n ** 4 for n in a) == 25464 and sum(n ** 4 for n in b) == 24744)
    # Newton reconstruction for ten parts uses p1..p10 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 5, 8, 12), (1, 1, 1, 1, 1, 1, 2, 3, 10, 11),
                 (8, 8, 8, 3, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 23)]:
        ps = [sum(F(n) ** k for n in part) for k in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10)]
        e = [F(1)]
        for k in range(1, 11):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 11):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (10 - k) for k in range(11))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_nine_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:8]) + (c[8] - 8,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2))):
            kk = tuple(c[i] + t[i] for i in range(8)) + (c[8] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:8]) + (c[8],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 13 + ti ** 13 ==
               S ** 13 - 13 * P * S ** 11 + 65 * P * P * S ** 9
               - 156 * P ** 3 * S ** 7 + 182 * P ** 4 * S ** 5
               - 91 * P ** 5 * S ** 3 + 13 * P ** 6 * S)
            ok(het ** 14 + ti ** 14 ==
               S ** 14 - 14 * P * S ** 12 + 77 * P * P * S ** 10
               - 210 * P ** 3 * S ** 8 + 294 * P ** 4 * S ** 6
               - 196 * P ** 5 * S ** 4 + 49 * P ** 6 * S ** 2
               - 2 * P ** 7)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 13 + ti2 ** 13 == het ** 13 + ti ** 13)
            ok(het2 ** 14 + ti2 ** 14 == het ** 14 + ti ** 14)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-fourth-fibre-at-least-58617230448",
    "A2_current_correlators": "sextuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-ten-stacks-full-open",
    "A4_anomaly_descent": "open-separated-nine-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-14-inversion-blind",
}
FACTS = {
    "sextuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_sixth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_10_at_least_58617230448": True,
    "ten_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI10-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "tenth-pass-sextuple-profile-distinguishes-fourth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI10-v1",
            "status": "tenth-pass-sextuple-profile-distinguishes-fourth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_sextuple_profile()
    main_cocycle_fourth_fibre(e8)
    main_surfaces_ten_stacks()
    main_anomaly_nine_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["sextuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_10_at_least_58617230448"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["ten_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI10-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_TENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_tenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.33 "
                 f"tenth pass over A1-A5: A2 sextuple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of sixth powers of the "
                 f"multiplicities is 12,245,418,821,622,240 for D16+ vs "
                 f"12,245,426,666,281,440 for E8+E8; sextuple-sum first-coordinate "
                 f"projections take 13 vs 25 values, first-two-coordinate projection "
                 f"supports 169 vs 313, totals 12,230,590,464,000,000 for both); A1 "
                 f"separated further (the signed quadruple sum's fibre over Q4 - 10 "
                 f"has at least 58,617,230,448 sign configurations: 21,674,419,200 "
                 f"two-multiplicity-2-plus-one-multiplicity-1 flips plus "
                 f"30,579,763,200 mixed flips plus 6,363,048,048 quintuple "
                 f"multiplicity-1 flips); A3 sharpness extended to ten stacks "
                 f"((p2, p3, p4) injective over all 807 ten-part partitions of 32; "
                 f"exactly 55 pairs share (p2, p3), all split at p4); A4 separated "
                 f"further (nine-sector total cancellation holds on the hyperplane, "
                 f"fixing no sector kappa); A5 separated further (symmetric power "
                 f"sums to degree 14 are functions of (S, P) alone and "
                 f"inversion-invariant; only the ratio fixes lambda). No amplitude "
                 f"beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
