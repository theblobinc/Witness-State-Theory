"""Twelfth pass over the heterotic / Type I steps A1-A5 (Tier T14.5).

Section 11.6.39 and Proposition 11.6am.  Section 11.6.36 closed
A2's septuple-profile substep (distinguishing, order reversed),
counted A1's fifth quadruple fibre (>= 5,055,692,397,560 over
Q4 - 12), extended A3's sharpness to eleven stacks, and separated
A4 (ten-sector hyperplane) and A5 (symmetric sums to degree 16
inversion-blind).  This suite works those forms a twelfth time:

  * A2, octuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed through seventh powers distinguish (seventh through
    eleventh passes), and the sums of EIGHTH powers of the
    multiplicities distinguish again --
    2,817,974,488,259,269,386,720 for D16+ vs
    2,817,974,473,590,582,436,320 for E8+E8 (D16+ the larger,
    as at the seventh powers).  The octuple-sum
    first-coordinate projections distinguish likewise: 17 values
    for D16+ (central count 1,255,570,448,794,200,000,000) vs
    33 values for E8+E8 (central count
    586,972,993,686,875,850,240), totals
    480^8 = 2,817,928,042,905,600,000,000 for both; and the
    octuple-sum first-two-coordinate projection supports are
    289 vs 545.
  * A1 separated further, by a sixth fibre: the signed
    quadruple sum takes the value Q4 - 14 on at least
    396,418,080,899,280 distinct sign configurations -- the
    C(13,440, 3) x 240 = 97,086,948,403,200 flips of three
    multiplicity-2 pairs with one multiplicity-1 pair, the
    C(13,440, 2) x C(240, 3) = 205,480,718,822,400 flips of two
    multiplicity-2 pairs with three multiplicity-1 pairs, the
    13,440 x C(240, 5) = 85,519,365,765,120 flips of one
    multiplicity-2 pair with five multiplicity-1 pairs, and the
    C(240, 7) = 8,331,047,908,560 flips of seven multiplicity-1
    pairs (a flip set changes the sum by -2 * (sum of its
    multiplicities), and the only flip sets with multiplicity
    sum 7 are those four kinds, since the remaining classes
    are 14, 56, 240).  A sixth large fibre, counted.
  * A3 sharpness EXTENDED to twelve stacks: over ALL 582
    twelve-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, eight orders earlier
    than Newton's general bound for twelve parts (which
    requires p12).  Exactly 33 pairs share (p2, p3) and every
    one splits at p4; worked pair
    (1,1,1,1,1,1,1,1,1,6,6,11) vs (1,1,1,1,1,1,1,1,2,3,9,10),
    both (p2, p3) = (202, 1772), with p4 = 17,242 vs 16,666.
  * A4 separated further, by dimension: in an eleven-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k11 = c1+...+c11 (a ten-parameter family), e.g.
    at (c1+1, ..., c10+1, c11-10) where no kappa equals its
    sector coefficient -- the unidentified set has dimension
    n - 1 at n sectors, now at n = 11.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p17 and p18 are also functions of
    (S, P) alone -- p17 = S^17 - 17 P S^15 + 119 P^2 S^13
    - 442 P^3 S^11 + 935 P^4 S^9 - 1122 P^5 S^7 + 714 P^6 S^5
    - 204 P^7 S^3 + 17 P^8 S and p18 = S^18 - 18 P S^16
    + 135 P^2 S^14 - 546 P^3 S^12 + 1287 P^4 S^10
    - 1782 P^5 S^8 + 1386 P^6 S^6 - 540 P^7 S^4 + 81 P^8 S^2
    - 2 P^9 -- hence inversion-invariant like p2..p16; the
    symmetric algebra at every degree checked (2..18) is
    blind, and only the ratio het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI12-v1": accepted only with
status "twelfth-pass-octuple-profile-distinguishes-sixth-fibre-counted",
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

def main_octuple_profile():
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
    ok(sum(v ** 7 for v in Pd.values()) == 5871513136241234400)
    ok(sum(v ** 7 for v in Pe.values()) == 5871512883643208160)
    # the sums of eighth powers distinguish again, D16+ larger
    ok(sum(v ** 8 for v in Pd.values()) == 2817974488259269386720)
    ok(sum(v ** 8 for v in Pe.values()) == 2817974473590582436320)
    ok(2817974488259269386720 > 2817974473590582436320)
    # octuple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-16: 656100000000, -14: 73483200000000,
                       -12: 3605925600000000, -10: 101333332800000000,
                       -8: 1785954063600000000, -6: 20266152177600000000,
                       -4: 145434973370400000000, -2: 613586704046400000000,
                       0: 1255570448794200000000, 2: 613586704046400000000,
                       4: 145434973370400000000, 6: 20266152177600000000,
                       8: 1785954063600000000, 10: 101333332800000000,
                       12: 3605925600000000, 14: 73483200000000,
                       16: 656100000000}, 17),
            (ee, Pe, {-16: 1475789056, -15: 53971714048,
                      -14: 1136779227136, -13: 16692680130560,
                      -12: 188896352368640, -11: 1718443482742784,
                      -10: 12943840191270912, -9: 81937843634110464,
                      -8: 440586954084326400, -7: 2019774822014976000,
                      -6: 7904255200579645440, -5: 26291843616299089920,
                      -4: 73838447507762595840, -3: 172652331037502668800,
                      -2: 330383706778565529600, -1: 501849771783985889280,
                      0: 586972993686875850240, 1: 501849771783985889280,
                      2: 330383706778565529600, 3: 172652331037502668800,
                      4: 73838447507762595840, 5: 26291843616299089920,
                      6: 7904255200579645440, 7: 2019774822014976000,
                      8: 440586954084326400, 9: 81937843634110464,
                      10: 12943840191270912, 11: 1718443482742784,
                      12: 188896352368640, 13: 16692680130560,
                      14: 1136779227136, 15: 53971714048,
                      16: 1475789056}, 33)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(6):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 2817928042905600000000)   # 480^8
    # octuple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 289), (ee, 545)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(6):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 2817928042905600000000)
    return e8

def main_cocycle_sixth_fibre(e8):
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
    # Q4 - 14 is taken iff sum_F m = 7.  The multiplicity
    # classes are 1, 2, 14, 56, 240, so the only such flip
    # sets are three multiplicity-2 pairs with one
    # multiplicity-1 pair, two multiplicity-2 pairs with three
    # multiplicity-1 pairs, one multiplicity-2 pair with five
    # multiplicity-1 pairs, or seven multiplicity-1 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[2], 3) * classes[1] \
        + comb(classes[2], 2) * comb(classes[1], 3) \
        + classes[2] * comb(classes[1], 5) + comb(classes[1], 7)
    ok(fibre == 97086948403200 + 205480718822400 + 85519365765120
       + 8331047908560 == 396418080899280)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({twos[0], twos[1], twos[2], ones[0]}) == 1260720 - 14)   # 2+2+2+1 flip
    ok(qsum({twos[0], twos[1], ones[0], ones[1], ones[2]}) == 1260720 - 14)
    ok(qsum({twos[0], ones[0], ones[1], ones[2], ones[3], ones[4]}) == 1260720 - 14)
    ok(qsum({ones[0], ones[1], ones[2], ones[3], ones[4], ones[5], ones[6]}) == 1260720 - 14)
    ok(qsum({ones[0]}) == 1260720 - 2)                             # a different value
    ok(qsum({twos[0], twos[1], twos[2]}) == 1260720 - 12)          # the eleventh-pass value
    ok({twos[0], twos[1], twos[2], ones[0]} != {ones[0], ones[1], ones[2], ones[3], ones[4], ones[5], ones[6]})

def gen_partitions(total, k, lo=1):
    if k == 0:
        if total == 0:
            yield ()
        return
    for v in range(lo, total - k + 2):
        if v * k > total:
            break
        for rest in gen_partitions(total - v, k - 1, v):
            yield (v,) + rest

def main_surfaces_twelve_stacks():
    parts = list(gen_partitions(32, 12))
    ok(len(parts) == 582)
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
    ok(len(collisions23) == 33)             # exactly 33 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 1, 1, 6, 6, 11), (1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 9, 10)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [202, 1772])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [202, 1772])
    ok(sum(n ** 4 for n in a) == 17242 and sum(n ** 4 for n in b) == 16666)
    # Newton reconstruction for twelve parts uses p1..p12 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 6, 6, 11), (1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 9, 10),
                 (8, 8, 8, 2, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 21)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 13)]
        e = [F(1)]
        for k in range(1, 13):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 13):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (12 - k) for k in range(13))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_eleven_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:10]) + (c[10] - 10,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1),) + (F(0),) * 9,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1))):
            kk = tuple(c[i] + t[i] for i in range(10)) + (c[10] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:10]) + (c[10],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 17 + ti ** 17 ==
               S ** 17 - 17 * P * S ** 15 + 119 * P * P * S ** 13
               - 442 * P ** 3 * S ** 11 + 935 * P ** 4 * S ** 9
               - 1122 * P ** 5 * S ** 7 + 714 * P ** 6 * S ** 5
               - 204 * P ** 7 * S ** 3 + 17 * P ** 8 * S)
            ok(het ** 18 + ti ** 18 ==
               S ** 18 - 18 * P * S ** 16 + 135 * P * P * S ** 14
               - 546 * P ** 3 * S ** 12 + 1287 * P ** 4 * S ** 10
               - 1782 * P ** 5 * S ** 8 + 1386 * P ** 6 * S ** 6
               - 540 * P ** 7 * S ** 4 + 81 * P ** 8 * S ** 2
               - 2 * P ** 9)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 17 + ti2 ** 17 == het ** 17 + ti ** 17)
            ok(het2 ** 18 + ti2 ** 18 == het ** 18 + ti ** 18)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-sixth-fibre-at-least-396418080899280",
    "A2_current_correlators": "octuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-twelve-stacks-full-open",
    "A4_anomaly_descent": "open-separated-eleven-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-18-inversion-blind",
}
FACTS = {
    "octuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_eighth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_14_at_least_396418080899280": True,
    "twelve_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI12-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twelfth-pass-octuple-profile-distinguishes-sixth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI12-v1",
            "status": "twelfth-pass-octuple-profile-distinguishes-sixth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_octuple_profile()
    main_cocycle_sixth_fibre(e8)
    main_surfaces_twelve_stacks()
    main_anomaly_eleven_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["octuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_14_at_least_396418080899280"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["twelve_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI12-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_TWELFTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_twelfth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.39 "
                 f"twelfth pass over A1-A5: A2 octuple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of eighth powers of the "
                 f"multiplicities is 2,817,974,488,259,269,386,720 for D16+ vs "
                 f"2,817,974,473,590,582,436,320 for E8+E8; octuple-sum first-coordinate "
                 f"projections take 17 vs 33 values, first-two-coordinate projection "
                 f"supports 289 vs 545, totals 2,817,928,042,905,600,000,000 for both); "
                 f"A1 separated further (the signed quadruple sum's fibre over Q4 - 14 "
                 f"has at least 396,418,080,899,280 sign configurations); A3 sharpness "
                 f"extended to twelve stacks ((p2, p3, p4) injective over all 582 "
                 f"twelve-part partitions of 32; exactly 33 pairs share (p2, p3), all "
                 f"split at p4); A4 separated further (eleven-sector total cancellation "
                 f"holds on the hyperplane, fixing no sector kappa); A5 separated "
                 f"further (symmetric power sums to degree 18 are functions of (S, P) "
                 f"alone and inversion-invariant; only the ratio fixes lambda). No "
                 f"amplitude beyond the tadpole is claimed; every full A-step remains "
                 f"open.\n")

if __name__ == "__main__":
    main()
