"""Thirteenth pass over the heterotic / Type I steps A1-A5 (Tier T15.5).

Section 11.6.42 and Proposition 11.6ap.  Section 11.6.39 closed
A2's octuple-profile substep (distinguishing), counted A1's
sixth quadruple fibre (>= 396,418,080,899,280 over Q4 - 14),
extended A3's sharpness to twelve stacks, and separated A4
(eleven-sector hyperplane) and A5 (symmetric sums to degree 18
inversion-blind).  This suite works those forms a thirteenth
time:

  * A2, nonuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed through eighth powers distinguish (seventh through
    twelfth passes), and the sums of NINTH powers of the
    multiplicities distinguish again --
    1,352,608,060,986,172,578,939,360 for D16+ vs
    1,352,608,060,445,278,868,029,920 for E8+E8 (D16+ the
    larger, as at the seventh and eighth powers).  The
    nonuple-sum first-coordinate projections distinguish
    likewise: 19 values for D16+ (central count
    564,154,790,736,348,000,000,000) vs 37 values for E8+E8
    (central count 263,666,764,532,697,804,134,400), totals
    480^9 = 1,352,605,460,594,688,000,000,000 for both; and
    the nonuple-sum first-two-coordinate projection supports
    are 361 vs 685.
  * A1 separated further, by a seventh fibre: the signed
    quadruple sum takes the value Q4 - 16 on at least
    28,727,687,068,144,650 distinct sign configurations -- the
    C(240, 8) = 242,641,770,336,810 flips of eight
    multiplicity-1 pairs, the 13,440 x C(240, 6) =
    3,349,508,492,467,200 flips of one multiplicity-2 pair
    with six multiplicity-1 pairs, the C(13,440, 2) x
    C(240, 4) = 12,174,732,590,227,200 flips of two
    multiplicity-2 pairs with four multiplicity-1 pairs, the
    C(13,440, 3) x C(240, 2) = 11,601,890,334,182,400 flips
    of three multiplicity-2 pairs with two multiplicity-1
    pairs, and the C(13,440, 4) = 1,358,913,880,931,040
    flips of four multiplicity-2 pairs (a flip set changes
    the sum by -2 * (sum of its multiplicities), and the only
    flip sets with multiplicity sum 8 are those five kinds,
    since the remaining classes are 14, 56, 240).  A seventh
    large fibre, counted.
  * A3 sharpness EXTENDED to thirteen stacks: over ALL 471
    thirteen-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, nine orders earlier
    than Newton's general bound for thirteen parts (which
    requires p13).  Exactly 20 pairs share (p2, p3) and every
    one splits at p4; worked pair
    (1,1,1,1,1,1,1,1,1,4,5,6,8) vs (1,1,1,1,1,1,1,1,2,2,6,7,7),
    both (p2, p3) = (150, 926), with p4 = 6,282 vs 6,138.
  * A4 separated further, by dimension: in a twelve-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k12 = c1+...+c12 (an eleven-parameter family),
    e.g. at (c1+1, ..., c11+1, c12-11) where no kappa equals
    its sector coefficient -- the unidentified set has
    dimension n - 1 at n sectors, now at n = 12.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p19 and p20 are also functions of
    (S, P) alone -- p19 = S^19 - 19 P S^17 + 152 P^2 S^15
    - 665 P^3 S^13 + 1729 P^4 S^11 - 2717 P^5 S^9
    + 2508 P^6 S^7 - 1254 P^7 S^5 + 285 P^8 S^3 - 19 P^9 S
    and p20 = S^20 - 20 P S^18 + 170 P^2 S^16 - 800 P^3 S^14
    + 2275 P^4 S^12 - 4004 P^5 S^10 + 4290 P^6 S^8
    - 2640 P^7 S^6 + 825 P^8 S^4 - 100 P^9 S^2 + 2 P^10 --
    hence inversion-invariant like p2..p18; the symmetric
    algebra at every degree checked (2..20) is blind, and
    only the ratio het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI13-v1": accepted only with
status "thirteenth-pass-nonuple-profile-distinguishes-seventh-fibre-counted",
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

def main_nonuple_profile():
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
    ok(sum(v ** 8 for v in Pd.values()) == 2817974488259269386720)
    ok(sum(v ** 8 for v in Pe.values()) == 2817974473590582436320)
    # the sums of ninth powers distinguish again, D16+ larger
    ok(sum(v ** 9 for v in Pd.values()) == 1352608060986172578939360)
    ok(sum(v ** 9 for v in Pe.values()) == 1352608060445278868029920)
    ok(1352608060986172578939360 > 1352608060445278868029920)
    # nonuple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-18: 19683000000000, -16: 2480058000000000,
                       -14: 139060395000000000, -12: 4556693232000000000,
                       -10: 96246799452000000000, -8: 1361125272024000000000,
                       -6: 12928411737612000000000, -4: 80098274502288000000000,
                       -2: 299736578364426000000000, 0: 564154790736348000000000,
                       2: 299736578364426000000000, 4: 80098274502288000000000,
                       6: 12928411737612000000000, 8: 1361125272024000000000,
                       10: 96246799452000000000, 12: 4556693232000000000,
                       14: 139060395000000000, 16: 2480058000000000,
                       18: 19683000000000}, 19),
            (ee, Pe, {-18: 20661046784, -17: 850054496256,
                      -16: 19847254533120, -15: 324032678215680,
                      -14: 4084671781854720, -13: 41629513146826752,
                      -12: 353480810178306048, -11: 2544634335600967680,
                      -10: 15718668503564113920, -9: 83874737888058081280,
                      -8: 388100570295656116224, -7: 1557709880670411227136,
                      -6: 5412828747505762252800, -5: 16195499787048055603200,
                      -4: 41392115638066426060800, -3: 89203555746079854428160,
                      -2: 159463815753555437552640, -1: 230753184327300516249600,
                      0: 263666764532697804134400, 1: 230753184327300516249600,
                      2: 159463815753555437552640, 3: 89203555746079854428160,
                      4: 41392115638066426060800, 5: 16195499787048055603200,
                      6: 5412828747505762252800, 7: 1557709880670411227136,
                      8: 388100570295656116224, 9: 83874737888058081280,
                      10: 15718668503564113920, 11: 2544634335600967680,
                      12: 353480810178306048, 13: 41629513146826752,
                      14: 4084671781854720, 15: 324032678215680,
                      16: 19847254533120, 17: 850054496256,
                      18: 20661046784}, 37)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(7):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 1352605460594688000000000)   # 480^9
    # nonuple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 361), (ee, 685)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(7):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 1352605460594688000000000)
    return e8


def main_cocycle_seventh_fibre(e8):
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
    # Q4 - 16 is taken iff sum_F m = 8.  The multiplicity
    # classes are 1, 2, 14, 56, 240, so the only such flip
    # sets are eight multiplicity-1 pairs, one multiplicity-2
    # pair with six multiplicity-1 pairs, two multiplicity-2
    # pairs with four multiplicity-1 pairs, three
    # multiplicity-2 pairs with two multiplicity-1 pairs, or
    # four multiplicity-2 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[1], 8) \
        + classes[2] * comb(classes[1], 6) \
        + comb(classes[2], 2) * comb(classes[1], 4) \
        + comb(classes[2], 3) * comb(classes[1], 2) \
        + comb(classes[2], 4)
    ok(fibre == 242641770336810 + 3349508492467200 + 12174732590227200
       + 11601890334182400 + 1358913880931040 == 28727687068144650)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(8)}) == 1260720 - 16)          # eight 1s
    ok(qsum({twos[0]} | {ones[i] for i in range(6)}) == 1260720 - 16)
    ok(qsum({twos[0], twos[1]} | {ones[i] for i in range(4)}) == 1260720 - 16)
    ok(qsum({twos[0], twos[1], twos[2]} | {ones[0], ones[1]}) == 1260720 - 16)
    ok(qsum({twos[0], twos[1], twos[2], twos[3]}) == 1260720 - 16)  # four 2s
    ok(qsum({ones[0]}) == 1260720 - 2)                             # a different value
    ok(qsum({twos[0], twos[1], twos[2], ones[0]}) == 1260720 - 14)  # the twelfth-pass value
    ok({twos[0], twos[1], twos[2], twos[3]} != {ones[i] for i in range(8)})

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

def main_surfaces_thirteen_stacks():
    parts = list(gen_partitions(32, 13))
    ok(len(parts) == 471)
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
    ok(len(collisions23) == 20)             # exactly 20 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 5, 6, 8), (1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 6, 7, 7)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [150, 926])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [150, 926])
    ok(sum(n ** 4 for n in a) == 6282 and sum(n ** 4 for n in b) == 6138)
    # Newton reconstruction for thirteen parts uses p1..p13 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 5, 6, 8), (1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 6, 7, 7),
                 (8, 8, 8, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 20)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 14)]
        e = [F(1)]
        for k in range(1, 14):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 14):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (13 - k) for k in range(14))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_twelve_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11), F(12)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:11]) + (c[11] - 11,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1),) + (F(0),) * 10,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1))):
            kk = tuple(c[i] + t[i] for i in range(11)) + (c[11] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:11]) + (c[11],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 19 + ti ** 19 ==
               S ** 19 - 19 * P * S ** 17 + 152 * P * P * S ** 15
               - 665 * P ** 3 * S ** 13 + 1729 * P ** 4 * S ** 11
               - 2717 * P ** 5 * S ** 9 + 2508 * P ** 6 * S ** 7
               - 1254 * P ** 7 * S ** 5 + 285 * P ** 8 * S ** 3
               - 19 * P ** 9 * S)
            ok(het ** 20 + ti ** 20 ==
               S ** 20 - 20 * P * S ** 18 + 170 * P * P * S ** 16
               - 800 * P ** 3 * S ** 14 + 2275 * P ** 4 * S ** 12
               - 4004 * P ** 5 * S ** 10 + 4290 * P ** 6 * S ** 8
               - 2640 * P ** 7 * S ** 6 + 825 * P ** 8 * S ** 4
               - 100 * P ** 9 * S ** 2 + 2 * P ** 10)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 19 + ti2 ** 19 == het ** 19 + ti ** 19)
            ok(het2 ** 20 + ti2 ** 20 == het ** 20 + ti ** 20)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-seventh-fibre-at-least-28727687068144650",
    "A2_current_correlators": "nonuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-thirteen-stacks-full-open",
    "A4_anomaly_descent": "open-separated-twelve-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-20-inversion-blind",
}
FACTS = {
    "nonuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_ninth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_16_at_least_28727687068144650": True,
    "thirteen_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI13-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "thirteenth-pass-nonuple-profile-distinguishes-seventh-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI13-v1",
            "status": "thirteenth-pass-nonuple-profile-distinguishes-seventh-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_nonuple_profile()
    main_cocycle_seventh_fibre(e8)
    main_surfaces_thirteen_stacks()
    main_anomaly_twelve_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["nonuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_16_at_least_28727687068144650"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["thirteen_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI12-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_THIRTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_thirteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.42 "
                 f"thirteenth pass over A1-A5: A2 nonuple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of ninth powers of the "
                 f"multiplicities is 1,352,608,060,986,172,578,939,360 for D16+ vs "
                 f"1,352,608,060,445,278,868,029,920 for E8+E8; nonuple-sum first-coordinate "
                 f"projections take 19 vs 37 values, first-two-coordinate projection "
                 f"supports 361 vs 685, totals 1,352,605,460,594,688,000,000,000 for both); "
                 f"A1 separated further (the signed quadruple sum's fibre over Q4 - 16 "
                 f"has at least 28,727,687,068,144,650 sign configurations); A3 sharpness "
                 f"extended to thirteen stacks ((p2, p3, p4) injective over all 471 "
                 f"thirteen-part partitions of 32; exactly 20 pairs share (p2, p3), all "
                 f"split at p4); A4 separated further (twelve-sector total cancellation "
                 f"holds on the hyperplane, fixing no sector kappa); A5 separated "
                 f"further (symmetric power sums to degree 20 are functions of (S, P) "
                 f"alone and inversion-invariant; only the ratio fixes lambda). No "
                 f"amplitude beyond the tadpole is claimed; every full A-step remains "
                 f"open.\n")


if __name__ == "__main__":
    main()
