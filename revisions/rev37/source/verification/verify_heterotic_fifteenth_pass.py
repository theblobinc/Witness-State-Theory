"""Fifteenth pass over the heterotic / Type I steps A1-A5 (Tier T17.5).

Section 11.6.48 and Proposition 11.6au.  Section 11.6.45 closed
A2's decuple-profile substep (distinguishing), counted A1's
eighth quadruple fibre (>= 1,939,427,392,387,039,120 over
Q4 - 18), extended A3's sharpness to fourteen stacks, and
separated A4 (thirteen-sector hyperplane) and A5 (symmetric sums
to degree 22 inversion-blind).  This suite works those forms a
fifteenth time:

  * A2, undecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed through tenth powers distinguish (seventh through
    fourteenth passes), and the sums of ELEVENTH powers of the
    multiplicities distinguish again --
    311,640,306,274,434,543,068,226,847,200 for D16+ vs
    311,640,306,273,885,156,225,227,489,760 for E8+E8 (D16+ the
    larger, as at the seventh through tenth powers).  The
    undecuple-sum first-coordinate projections distinguish
    likewise: 23 values for D16+ (central count
    115,783,284,152,888,402,400,000,000,000) vs 45 values for
    E8+E8 (central count 54,444,179,618,615,529,948,220,538,880),
    totals 480^11 = 311,640,298,121,016,115,200,000,000,000 for
    both; and the undecuple-sum first-two-coordinate projection
    supports are 529 vs 1013.
  * A1 separated further, by a ninth fibre: the signed
    quadruple sum takes the value Q4 - 20 on at least
    123,072,621,796,401,125,016 distinct sign configurations --
    the C(240, 10) = 144,485,086,176,559,128 flips of ten
    multiplicity-1 pairs, the 13,440 x C(240, 8) =
    3,261,105,393,326,726,400 flips of one multiplicity-2 pair
    with eight multiplicity-1 pairs, the C(13,440, 2) x
    C(240, 6) = 22,507,022,315,133,350,400 flips of two
    multiplicity-2 pairs with six multiplicity-1 pairs, the
    C(13,440, 3) x C(240, 4) = 54,534,685,515,824,371,200 flips
    of three multiplicity-2 pairs with four multiplicity-1
    pairs, the C(13,440, 4) x C(240, 2) =
    38,973,650,105,102,227,200 flips of four multiplicity-2
    pairs with two multiplicity-1 pairs, and the C(13,440, 5) =
    3,651,673,380,837,890,688 flips of five multiplicity-2 pairs
    (a flip set changes the sum by -2 * (sum of its
    multiplicities), and the only flip sets with multiplicity
    sum 10 are those six kinds, since the remaining classes are
    14, 56, 240).  A ninth large fibre, counted.
  * A3 sharpness EXTENDED to fifteen stacks: over ALL 295
    fifteen-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, eleven orders earlier
    than Newton's general bound for fifteen parts (which
    requires p15).  Exactly 7 pairs share (p2, p3) and every
    one splits at p4; worked pair
    (1,1,1,1,1,1,1,1,1,1,1,4,4,5,8) vs
    (1,1,1,1,1,1,1,1,1,1,2,2,4,7,7), both (p2, p3) = (132, 776),
    with p4 = 5,244 vs 5,100.
  * A4 separated further, by dimension: in a fourteen-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k14 = c1+...+c14 (a thirteen-parameter family), e.g.
    at (c1+1, ..., c13+1, c14-13) where no kappa equals its
    sector coefficient -- the unidentified set has dimension
    n - 1 at n sectors, now at n = 14.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p23 and p24 are also functions of
    (S, P) alone -- p23 = S^23 - 23 P S^21 + 230 P^2 S^19
    - 1311 P^3 S^17 + 4692 P^4 S^15 - 10948 P^5 S^13
    + 16744 P^6 S^11 - 16445 P^7 S^9 + 9867 P^8 S^7
    - 3289 P^9 S^5 + 506 P^10 S^3 - 23 P^11 S and
    p24 = S^24 - 24 P S^22 + 252 P^2 S^20 - 1520 P^3 S^18
    + 5814 P^4 S^16 - 14688 P^5 S^14 + 24752 P^6 S^12
    - 27456 P^7 S^10 + 19305 P^8 S^8 - 8008 P^9 S^6
    + 1716 P^10 S^4 - 144 P^11 S^2 + 2 P^12 -- hence
    inversion-invariant like p2..p22; the symmetric algebra
    at every degree checked (2..24) is blind, and only the
    ratio het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI15-v1": accepted only with
status "fifteenth-pass-undecuple-profile-distinguishes-ninth-fibre-counted",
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

def main_undecuple_profile():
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
    ok(sum(v ** 9 for v in Pd.values()) == 1352608060986172578939360)
    ok(sum(v ** 9 for v in Pe.values()) == 1352608060445278868029920)
    ok(sum(v ** 10 for v in Pd.values()) == 649250766690982446923612640)
    ok(sum(v ** 10 for v in Pe.values()) == 649250766673334586317046240)
    # the sums of eleventh powers distinguish again, D16+ larger
    ok(sum(v ** 11 for v in Pd.values()) == 311640306274434543068226847200)
    ok(sum(v ** 11 for v in Pe.values()) == 311640306273885156225227489760)
    ok(311640306274434543068226847200 > 311640306273885156225227489760)
    # undecuple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-22: 17714700000000000, -20: 2728063800000000000, -18: 191159327700000000000, -16: 8047788210000000000000, -14: 226293866518500000000000, -12: 4465941378960600000000000, -10: 63202060905003900000000000, -8: 642866466684657600000000000, -6: 4626469388602611000000000000, -4: 22661634591286614000000000000, -2: 69929633999646174600000000000, 0: 115783284152888402400000000000, 2: 69929633999646174600000000000, 4: 22661634591286614000000000000, 6: 4626469388602611000000000000, 8: 642866466684657600000000000, 10: 63202060905003900000000000, 12: 4465941378960600000000000, 14: 226293866518500000000000, 16: 8047788210000000000000, 18: 191159327700000000000, 20: 2728063800000000000, 22: 17714700000000000}, 23),
            (ee, Pe, {-22: 4049565169664, -21: 203635277103104, -20: 5685424209833984, -19: 111164082188386304, -18: 1681733902496958464, -17: 20702076404849573888, -16: 213979137215018835968, -15: 1894749663805387440128, -14: 14574675474640406816768, -13: 98316510635315408601088, -12: 585442440398998659592192, -11: 3090119610823118550925312, -10: 14491428601466488221079552, -9: 60415830906364669486170112, -8: 223717149624518461345595392, -7: 733918978550586059918934016, -6: 2124178646836632072026238976, -5: 5390973113116737968071376896, -4: 11899624921214913742346674176, -3: 22599330645092585663142690816, -2: 36443182517852227864612884480, -1: 49104435434937259044698849280, 0: 54444179618615529948220538880, 1: 49104435434937259044698849280, 2: 36443182517852227864612884480, 3: 22599330645092585663142690816, 4: 11899624921214913742346674176, 5: 5390973113116737968071376896, 6: 2124178646836632072026238976, 7: 733918978550586059918934016, 8: 223717149624518461345595392, 9: 60415830906364669486170112, 10: 14491428601466488221079552, 11: 3090119610823118550925312, 12: 585442440398998659592192, 13: 98316510635315408601088, 14: 14574675474640406816768, 15: 1894749663805387440128, 16: 213979137215018835968, 17: 20702076404849573888, 18: 1681733902496958464, 19: 111164082188386304, 20: 5685424209833984, 21: 203635277103104, 22: 4049565169664}, 45)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(9):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 311640298121016115200000000000)   # 480^11
    # undecuple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 529), (ee, 1013)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(9):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 311640298121016115200000000000)
    return e8


def main_cocycle_ninth_fibre(e8):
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
    # Q4 - 20 is taken iff sum_F m = 10.  The multiplicity
    # classes are 1, 2, 14, 56, 240, so the only such flip
    # sets are ten multiplicity-1 pairs, one multiplicity-2
    # pair with eight multiplicity-1 pairs, two multiplicity-2
    # pairs with six multiplicity-1 pairs, three
    # multiplicity-2 pairs with four multiplicity-1 pairs,
    # four multiplicity-2 pairs with two multiplicity-1 pairs,
    # or five multiplicity-2 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[1], 10) \
        + classes[2] * comb(classes[1], 8) \
        + comb(classes[2], 2) * comb(classes[1], 6) \
        + comb(classes[2], 3) * comb(classes[1], 4) \
        + comb(classes[2], 4) * comb(classes[1], 2) \
        + comb(classes[2], 5)
    ok(fibre == 144485086176559128 + 3261105393326726400 + 22507022315133350400
       + 54534685515824371200 + 38973650105102227200 + 3651673380837890688
       == 123072621796401125016)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(10)}) == 1260720 - 20)         # ten 1s
    ok(qsum({twos[0]} | {ones[i] for i in range(8)}) == 1260720 - 20)
    ok(qsum({twos[0], twos[1]} | {ones[i] for i in range(6)}) == 1260720 - 20)
    ok(qsum({twos[0], twos[1], twos[2]} | {ones[i] for i in range(4)}) == 1260720 - 20)
    ok(qsum({twos[0], twos[1], twos[2], twos[3]} | {ones[i] for i in range(2)}) == 1260720 - 20)
    ok(qsum({twos[i] for i in range(5)}) == 1260720 - 20)
    ok(qsum({ones[0]}) == 1260720 - 2)                             # a different value
    ok(qsum({ones[i] for i in range(9)}) == 1260720 - 18)          # the fourteenth-pass value
    ok({twos[i] for i in range(5)} != {ones[i] for i in range(10)})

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

def main_surfaces_fifteen_stacks():
    parts = list(gen_partitions(32, 15))
    ok(len(parts) == 295)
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
    ok(len(collisions23) == 7)              # exactly 7 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 4, 7, 7)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [132, 776])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [132, 776])
    ok(sum(n ** 4 for n in a) == 5244 and sum(n ** 4 for n in b) == 5100)
    # Newton reconstruction for fifteen parts uses p1..p15 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 4, 7, 7),
                 (8, 8, 8, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 18)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 16)]
        e = [F(1)]
        for k in range(1, 16):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 16):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (15 - k) for k in range(16))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_fourteen_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11), F(12), F(13), F(14)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:13]) + (c[13] - 13,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1),) + (F(0),) * 12,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3))):
            kk = tuple(c[i] + t[i] for i in range(13)) + (c[13] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:13]) + (c[13],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 23 + ti ** 23 ==
               S ** 23 - 23 * P * S ** 21 + 230 * P * P * S ** 19
               - 1311 * P ** 3 * S ** 17 + 4692 * P ** 4 * S ** 15
               - 10948 * P ** 5 * S ** 13 + 16744 * P ** 6 * S ** 11
               - 16445 * P ** 7 * S ** 9 + 9867 * P ** 8 * S ** 7
               - 3289 * P ** 9 * S ** 5 + 506 * P ** 10 * S ** 3
               - 23 * P ** 11 * S)
            ok(het ** 24 + ti ** 24 ==
               S ** 24 - 24 * P * S ** 22 + 252 * P * P * S ** 20
               - 1520 * P ** 3 * S ** 18 + 5814 * P ** 4 * S ** 16
               - 14688 * P ** 5 * S ** 14 + 24752 * P ** 6 * S ** 12
               - 27456 * P ** 7 * S ** 10 + 19305 * P ** 8 * S ** 8
               - 8008 * P ** 9 * S ** 6 + 1716 * P ** 10 * S ** 4
               - 144 * P ** 11 * S ** 2 + 2 * P ** 12)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 23 + ti2 ** 23 == het ** 23 + ti ** 23)
            ok(het2 ** 24 + ti2 ** 24 == het ** 24 + ti ** 24)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-ninth-fibre-at-least-123072621796401125016",
    "A2_current_correlators": "undecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-fifteen-stacks-full-open",
    "A4_anomaly_descent": "open-separated-fourteen-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-24-inversion-blind",
}
FACTS = {
    "undecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_eleventh_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_20_at_least_123072621796401125016": True,
    "fifteen_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI15-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "fifteenth-pass-undecuple-profile-distinguishes-ninth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI15-v1",
            "status": "fifteenth-pass-undecuple-profile-distinguishes-ninth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_undecuple_profile()
    main_cocycle_ninth_fibre(e8)
    main_surfaces_fifteen_stacks()
    main_anomaly_fourteen_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["undecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_20_at_least_123072621796401125016"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["fifteen_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI14-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_FIFTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_fifteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.48 "
                 f"fifteenth pass over A1-A5: A2 undecuple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of eleventh powers of the "
                 f"multiplicities is 311,640,306,274,434,543,068,226,847,200 for D16+ vs "
                 f"311,640,306,273,885,156,225,227,489,760 for E8+E8; undecuple-sum first-coordinate "
                 f"projections take 23 vs 45 values, first-two-coordinate projection "
                 f"supports 529 vs 1013, totals 311,640,298,121,016,115,200,000,000,000 for both); "
                 f"A1 separated further (the signed quadruple sum's fibre over Q4 - 20 "
                 f"has at least 123,072,621,796,401,125,016 sign configurations); A3 sharpness "
                 f"extended to fifteen stacks ((p2, p3, p4) injective over all 295 "
                 f"fifteen-part partitions of 32; exactly 7 pairs share (p2, p3), all "
                 f"split at p4); A4 separated further (fourteen-sector total cancellation "
                 f"holds on the hyperplane, fixing no sector kappa); A5 separated "
                 f"further (symmetric power sums to degree 24 are functions of (S, P) "
                 f"alone and inversion-invariant; only the ratio fixes lambda). No "
                 f"amplitude beyond the tadpole is claimed; every full A-step remains "
                 f"open.\n")


if __name__ == "__main__":
    main()
