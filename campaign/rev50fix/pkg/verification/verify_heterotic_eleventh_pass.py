"""Eleventh pass over the heterotic / Type I steps A1-A5 (Tier T13.5).

Section 11.6.36 and Proposition 11.6aj.  Section 11.6.33 closed
A2's sextuple-profile substep (distinguishing), counted A1's
fourth quadruple fibre (>= 58,617,230,448 over Q4 - 10),
extended A3's sharpness to ten stacks, and separated A4
(nine-sector hyperplane) and A5 (symmetric sums to degree 14
inversion-blind).  This suite works those forms an eleventh time:

  * A2, septuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed through sixth powers distinguish (seventh through
    tenth passes), and the sums of SEVENTH powers of the
    multiplicities distinguish again -- with the order REVERSED:
    5,871,513,136,241,234,400 for D16+ vs
    5,871,512,883,643,208,160 for E8+E8 (at sixth powers E8+E8
    was the larger).  The septuple-sum first-coordinate
    projections distinguish likewise: 15 values for D16+
    (central count 2,812,051,423,440,000,000) vs 29 values for
    E8+E8 (central count 1,321,376,429,621,621,760), totals
    480^7 = 5,870,683,422,720,000,000 for both; and the
    septuple-sum first-two-coordinate projection supports are
    225 vs 421.
  * A1 separated further, by a fifth fibre: the signed
    quadruple sum takes the value Q4 - 12 on at least
    5,055,692,397,560 distinct sign configurations -- the
    C(13,440, 3) = 404,528,951,680 flips of three
    multiplicity-2 pairs, the C(13,440, 2) x C(240, 2) =
    2,590,093,094,400 flips of two multiplicity-2 pairs with
    two multiplicity-1 pairs, the 13,440 x C(240, 4) =
    1,811,850,969,600 flips of one multiplicity-2 pair with
    four multiplicity-1 pairs, and the C(240, 6) =
    249,219,381,880 flips of six multiplicity-1 pairs (a flip
    set changes the sum by -2 * (sum of its multiplicities),
    and the only flip sets with multiplicity sum 6 are those
    four kinds, since the remaining classes are 14, 56, 240).
    A fifth large fibre, counted.
  * A3 sharpness EXTENDED to eleven stacks: over ALL 695
    eleven-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, seven orders earlier
    than Newton's general bound for eleven parts (which
    requires p11).  Exactly 44 pairs share (p2, p3) and every
    one splits at p4; worked pair
    (1,1,1,1,1,1,1,2,6,6,11) vs (1,1,1,1,1,1,2,2,3,9,10),
    both (p2, p3) = (204, 1778), with p4 = 17,256 vs 16,680.
  * A4 separated further, by dimension: in a ten-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k10 = c1+...+c10 (a nine-parameter family), e.g.
    at (c1+1, ..., c9+1, c10-9) where no kappa equals its
    sector coefficient -- the unidentified set has dimension
    n - 1 at n sectors, now at n = 10.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p15 and p16 are also functions of
    (S, P) alone -- p15 = S^15 - 15 P S^13 + 90 P^2 S^11
    - 275 P^3 S^9 + 450 P^4 S^7 - 378 P^5 S^5 + 140 P^6 S^3
    - 15 P^7 S and p16 = S^16 - 16 P S^14 + 104 P^2 S^12
    - 352 P^3 S^10 + 660 P^4 S^8 - 672 P^5 S^6 + 336 P^6 S^4
    - 64 P^7 S^2 + 2 P^8 -- hence inversion-invariant like
    p2..p14; the symmetric algebra at every degree checked
    (2..16) is blind, and only the ratio het/ti = lambda^2
    fixes lambda.

Record format "wst-heterotic-typeI11-v1": accepted only with
status "eleventh-pass-septuple-profile-distinguishes-fifth-fibre-counted",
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

def main_septuple_profile():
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
    ok(sum(v ** 6 for v in Pd.values()) == 12245418821622240)
    ok(sum(v ** 6 for v in Pe.values()) == 12245426666281440)
    # the sums of seventh powers distinguish again, order reversed
    ok(sum(v ** 7 for v in Pd.values()) == 5871513136241234400)
    ok(sum(v ** 7 for v in Pe.values()) == 5871512883643208160)
    ok(5871513136241234400 > 5871512883643208160)
    ok(12245418821622240 < 12245426666281440)
    # septuple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-14: 21870000000, -12: 2143260000000,
                       -10: 90170010000000, -8: 2113254360000000,
                       -6: 29856071070000000, -4: 255440156580000000,
                       -2: 1241814182490000000, 0: 2812051423440000000,
                       2: 1241814182490000000, 4: 255440156580000000,
                       6: 29856071070000000, 8: 2113254360000000,
                       10: 90170010000000, 12: 2143260000000,
                       14: 21870000000}, 15),
            (ee, Pe, {-14: 105413504, -13: 3373232128,
                      -12: 63338456832, -11: 824238944256,
                      -10: 8243288376960, -9: 65694194442240,
                      -8: 429639163000320, -7: 2329779171532800,
                      -6: 10568440272324480, -5: 40009254846812160,
                      -4: 126026244777888000, -3: 325297735308349440,
                      -2: 677024190427428480, -1: 1092893384042987520,
                      0: 1321376429621621760, 1: 1092893384042987520,
                      2: 677024190427428480, 3: 325297735308349440,
                      4: 126026244777888000, 5: 40009254846812160,
                      6: 10568440272324480, 7: 2329779171532800,
                      8: 429639163000320, 9: 65694194442240,
                      10: 8243288376960, 11: 824238944256,
                      12: 63338456832, 13: 3373232128,
                      14: 105413504}, 29)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(5):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 5870683422720000000)   # 480^7
    # septuple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 225), (ee, 421)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(5):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 5870683422720000000)
    return e8

def main_cocycle_fifth_fibre(e8):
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
    # Q4 - 12 is taken iff sum_F m = 6.  The multiplicity
    # classes are 1, 2, 14, 56, 240, so the only such flip
    # sets are three multiplicity-2 pairs, two multiplicity-2
    # pairs with two multiplicity-1 pairs, one multiplicity-2
    # pair with four multiplicity-1 pairs, or six
    # multiplicity-1 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[2], 3) \
        + comb(classes[2], 2) * comb(classes[1], 2) \
        + classes[2] * comb(classes[1], 4) + comb(classes[1], 6)
    ok(fibre == 404528951680 + 2590093094400 + 1811850969600
       + 249219381880 == 5055692397560)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({twos[0], twos[1], twos[2]}) == 1260720 - 12)          # 2+2+2 flip
    ok(qsum({twos[0], twos[1], ones[0], ones[1]}) == 1260720 - 12)
    ok(qsum({twos[0], ones[0], ones[1], ones[2], ones[3]}) == 1260720 - 12)
    ok(qsum({ones[0], ones[1], ones[2], ones[3], ones[4], ones[5]}) == 1260720 - 12)
    ok(qsum({ones[0]}) == 1260720 - 2)                             # a different value
    ok(qsum({twos[0], twos[1], ones[0]}) == 1260720 - 10)          # the tenth-pass value
    ok({twos[0], twos[1], twos[2]} != {ones[0], ones[1], ones[2], ones[3], ones[4], ones[5]})

def main_surfaces_eleven_stacks():
    parts = []
    for part in itertools.combinations_with_replacement(range(1, 23), 11):
        if sum(part) == 32:
            parts.append(part)
    ok(len(parts) == 695)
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
    ok(len(collisions23) == 44)             # exactly 44 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 2, 6, 6, 11), (1, 1, 1, 1, 1, 1, 2, 2, 3, 9, 10)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [204, 1778])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [204, 1778])
    ok(sum(n ** 4 for n in a) == 17256 and sum(n ** 4 for n in b) == 16680)
    # Newton reconstruction for eleven parts uses p1..p11 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 2, 6, 6, 11), (1, 1, 1, 1, 1, 1, 2, 2, 3, 9, 10),
                 (8, 8, 8, 2, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 22)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 12)]
        e = [F(1)]
        for k in range(1, 12):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 12):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (11 - k) for k in range(12))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_ten_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:9]) + (c[9] - 9,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2))):
            kk = tuple(c[i] + t[i] for i in range(9)) + (c[9] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:9]) + (c[9],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 15 + ti ** 15 ==
               S ** 15 - 15 * P * S ** 13 + 90 * P * P * S ** 11
               - 275 * P ** 3 * S ** 9 + 450 * P ** 4 * S ** 7
               - 378 * P ** 5 * S ** 5 + 140 * P ** 6 * S ** 3
               - 15 * P ** 7 * S)
            ok(het ** 16 + ti ** 16 ==
               S ** 16 - 16 * P * S ** 14 + 104 * P * P * S ** 12
               - 352 * P ** 3 * S ** 10 + 660 * P ** 4 * S ** 8
               - 672 * P ** 5 * S ** 6 + 336 * P ** 6 * S ** 4
               - 64 * P ** 7 * S ** 2 + 2 * P ** 8)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 15 + ti2 ** 15 == het ** 15 + ti ** 15)
            ok(het2 ** 16 + ti2 ** 16 == het ** 16 + ti ** 16)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-fifth-fibre-at-least-5055692397560",
    "A2_current_correlators": "septuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-eleven-stacks-full-open",
    "A4_anomaly_descent": "open-separated-ten-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-16-inversion-blind",
}
FACTS = {
    "septuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_seventh_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_12_at_least_5055692397560": True,
    "eleven_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI11-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "eleventh-pass-septuple-profile-distinguishes-fifth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI11-v1",
            "status": "eleventh-pass-septuple-profile-distinguishes-fifth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_septuple_profile()
    main_cocycle_fifth_fibre(e8)
    main_surfaces_eleven_stacks()
    main_anomaly_ten_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["septuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_12_at_least_5055692397560"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["eleven_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI11-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_ELEVENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_eleventh_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.36 "
                 f"eleventh pass over A1-A5: A2 septuple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of seventh powers of the "
                 f"multiplicities is 5,871,513,136,241,234,400 for D16+ vs "
                 f"5,871,512,883,643,208,160 for E8+E8 -- the order reversed from the "
                 f"sixth powers; septuple-sum first-coordinate projections take 15 vs "
                 f"29 values, first-two-coordinate projection supports 225 vs 421, "
                 f"totals 5,870,683,422,720,000,000 for both); A1 separated further "
                 f"(the signed quadruple sum's fibre over Q4 - 12 has at least "
                 f"5,055,692,397,560 sign configurations); A3 sharpness extended to "
                 f"eleven stacks ((p2, p3, p4) injective over all 695 eleven-part "
                 f"partitions of 32; exactly 44 pairs share (p2, p3), all split at "
                 f"p4); A4 separated further (ten-sector total cancellation holds on "
                 f"the hyperplane, fixing no sector kappa); A5 separated further "
                 f"(symmetric power sums to degree 16 are functions of (S, P) alone "
                 f"and inversion-invariant; only the ratio fixes lambda). No amplitude "
                 f"beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
