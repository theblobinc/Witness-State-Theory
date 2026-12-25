"""Fourteenth pass over the heterotic / Type I steps A1-A5 (Tier T16.5).

Section 11.6.45 and Proposition 11.6aq.  Section 11.6.42 closed
A2's nonuple-profile substep (distinguishing), counted A1's
seventh quadruple fibre (>= 28,727,687,068,144,650 over
Q4 - 16), extended A3's sharpness to thirteen stacks, and
separated A4 (twelve-sector hyperplane) and A5 (symmetric sums
to degree 20 inversion-blind).  This suite works those forms a
fourteenth time:

  * A2, decuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed through ninth powers distinguish (seventh through
    thirteenth passes), and the sums of TENTH powers of the
    multiplicities distinguish again --
    649,250,766,690,982,446,923,612,640 for D16+ vs
    649,250,766,673,334,586,317,046,240 for E8+E8 (D16+ the
    larger, as at the seventh, eighth and ninth powers).  The
    decuple-sum first-coordinate projections distinguish
    likewise: 21 values for D16+ (central count
    254,929,206,811,131,720,000,000,000) vs 41 values for E8+E8
    (central count 119,429,426,143,588,106,870,968,320), totals
    480^10 = 649,250,621,085,450,240,000,000,000 for both; and
    the decuple-sum first-two-coordinate projection supports
    are 441 vs 841.
  * A1 separated further, by an eighth fibre: the signed
    quadruple sum takes the value Q4 - 18 on at least
    1,939,427,392,387,039,120 distinct sign configurations --
    the C(240, 9) = 6,254,765,635,348,880 flips of nine
    multiplicity-1 pairs, the 13,440 x C(240, 7) =
    111,969,283,891,046,400 flips of one multiplicity-2 pair
    with seven multiplicity-1 pairs, the C(13,440, 2) x
    C(240, 5) = 574,647,378,258,723,840 flips of two
    multiplicity-2 pairs with five multiplicity-1 pairs, the
    C(13,440, 3) x C(240, 3) = 920,416,633,178,470,400 flips
    of three multiplicity-2 pairs with three multiplicity-1
    pairs, and the C(13,440, 4) x 240 =
    326,139,331,423,449,600 flips of four multiplicity-2 pairs
    with one multiplicity-1 pair (a flip set changes the sum
    by -2 * (sum of its multiplicities), and the only flip
    sets with multiplicity sum 9 are those five kinds, since
    the remaining classes are 14, 56, 240).  An eighth large
    fibre, counted.
  * A3 sharpness EXTENDED to fourteen stacks: over ALL 378
    fourteen-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, ten orders earlier
    than Newton's general bound for fourteen parts (which
    requires p14).  Exactly 14 pairs share (p2, p3) and every
    one splits at p4; worked pair
    (1,1,1,1,1,1,1,1,1,1,2,5,6,9) vs
    (1,1,1,1,1,1,1,1,1,1,3,3,8,8), both (p2, p3) = (156, 1088),
    with p4 = 8,508 vs 8,364.
  * A4 separated further, by dimension: in a thirteen-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k13 = c1+...+c13 (a twelve-parameter family), e.g.
    at (c1+1, ..., c12+1, c13-12) where no kappa equals its
    sector coefficient -- the unidentified set has dimension
    n - 1 at n sectors, now at n = 13.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p21 and p22 are also functions of
    (S, P) alone -- p21 = S^21 - 21 P S^19 + 189 P^2 S^17
    - 952 P^3 S^15 + 2940 P^4 S^13 - 5733 P^5 S^11
    + 7007 P^6 S^9 - 5148 P^7 S^7 + 2079 P^8 S^5 - 385 P^9 S^3
    + 21 P^10 S and p22 = S^22 - 22 P S^20 + 209 P^2 S^18
    - 1122 P^3 S^16 + 3740 P^4 S^14 - 8008 P^5 S^12
    + 11011 P^6 S^10 - 9438 P^7 S^8 + 4719 P^8 S^6
    - 1210 P^9 S^4 + 121 P^10 S^2 - 2 P^11 -- hence
    inversion-invariant like p2..p20; the symmetric algebra
    at every degree checked (2..22) is blind, and only the
    ratio het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI14-v1": accepted only with
status "fourteenth-pass-decuple-profile-distinguishes-eighth-fibre-counted",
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

def main_decuple_profile():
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
    # the sums of tenth powers distinguish again, D16+ larger
    ok(sum(v ** 10 for v in Pd.values()) == 649250766690982446923612640)
    ok(sum(v ** 10 for v in Pe.values()) == 649250766673334586317046240)
    ok(649250766690982446923612640 > 649250766673334586317046240)
    # decuple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-20: 590490000000000, -18: 82668600000000000,
                       -16: 5214026700000000000, -14: 195180564600000000000,
                       -12: 4805386952850000000000, -10: 81394114727520000000000,
                       -8: 962412370362000000000000, -6: 7873714923026400000000000,
                       -4: 43021224994022100000000000, -2: 145216954870218000000000000,
                       0: 254929206811131720000000000,
                       2: 145216954870218000000000000, 4: 43021224994022100000000000,
                       6: 7873714923026400000000000, 8: 962412370362000000000000,
                       10: 81394114727520000000000, 12: 4805386952850000000000,
                       14: 195180564600000000000, 16: 5214026700000000000,
                       18: 82668600000000000, 20: 590490000000000}, 21),
            (ee, Pe, {-20: 289254654976, -19: 13223069941760,
                      -18: 338959230382080, -17: 6083421748920320,
                      -16: 84408699562915840, -15: 950500890889224192,
                      -14: 8957469794183393280, -13: 72001570260930723840,
                      -12: 500167213272473564160, -11: 3027908224431097118720,
                      -10: 16062045132950633955328, -9: 74863409568965083791360,
                      -8: 306805664187665186529280, -7: 1103868721025609604792320,
                      -6: 3474884959842917997527040, -5: 9513516090454693786681344,
                      -4: 22464858043868565082982400, -3: 45214013248394552111923200,
                      -2: 76414331991239004713164800, -1: 106323783221392899922329600,
                      0: 119429426143588106870968320, 1: 106323783221392899922329600,
                      2: 76414331991239004713164800, 3: 45214013248394552111923200,
                      4: 22464858043868565082982400, 5: 9513516090454693786681344,
                      6: 3474884959842917997527040, 7: 1103868721025609604792320,
                      8: 306805664187665186529280, 9: 74863409568965083791360,
                      10: 16062045132950633955328, 11: 3027908224431097118720,
                      12: 500167213272473564160, 13: 72001570260930723840,
                      14: 8957469794183393280, 15: 950500890889224192,
                      16: 84408699562915840, 17: 6083421748920320,
                      18: 338959230382080, 19: 13223069941760,
                      20: 289254654976}, 41)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(8):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 649250621085450240000000000)   # 480^10
    # decuple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 441), (ee, 841)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(8):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 649250621085450240000000000)
    return e8


def main_cocycle_eighth_fibre(e8):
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
    # Q4 - 18 is taken iff sum_F m = 9.  The multiplicity
    # classes are 1, 2, 14, 56, 240, so the only such flip
    # sets are nine multiplicity-1 pairs, one multiplicity-2
    # pair with seven multiplicity-1 pairs, two multiplicity-2
    # pairs with five multiplicity-1 pairs, three
    # multiplicity-2 pairs with three multiplicity-1 pairs, or
    # four multiplicity-2 pairs with one multiplicity-1 pair:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[1], 9) \
        + classes[2] * comb(classes[1], 7) \
        + comb(classes[2], 2) * comb(classes[1], 5) \
        + comb(classes[2], 3) * comb(classes[1], 3) \
        + comb(classes[2], 4) * classes[1]
    ok(fibre == 6254765635348880 + 111969283891046400 + 574647378258723840
       + 920416633178470400 + 326139331423449600 == 1939427392387039120)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(9)}) == 1260720 - 18)          # nine 1s
    ok(qsum({twos[0]} | {ones[i] for i in range(7)}) == 1260720 - 18)
    ok(qsum({twos[0], twos[1]} | {ones[i] for i in range(5)}) == 1260720 - 18)
    ok(qsum({twos[0], twos[1], twos[2]} | {ones[i] for i in range(3)}) == 1260720 - 18)
    ok(qsum({twos[0], twos[1], twos[2], twos[3]} | {ones[0]}) == 1260720 - 18)
    ok(qsum({ones[0]}) == 1260720 - 2)                             # a different value
    ok(qsum({ones[i] for i in range(8)}) == 1260720 - 16)          # the thirteenth-pass value
    ok({twos[0], twos[1], twos[2], twos[3]} | {ones[0]} != {ones[i] for i in range(9)})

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

def main_surfaces_fourteen_stacks():
    parts = list(gen_partitions(32, 14))
    ok(len(parts) == 378)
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
    ok(len(collisions23) == 14)             # exactly 14 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 5, 6, 9), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 8, 8)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [156, 1088])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [156, 1088])
    ok(sum(n ** 4 for n in a) == 8508 and sum(n ** 4 for n in b) == 8364)
    # Newton reconstruction for fourteen parts uses p1..p14 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 5, 6, 9), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 8, 8),
                 (8, 8, 8, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 19)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 15)]
        e = [F(1)]
        for k in range(1, 15):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 15):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (14 - k) for k in range(15))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_thirteen_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11), F(12), F(13)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:12]) + (c[12] - 12,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1),) + (F(0),) * 11,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2))):
            kk = tuple(c[i] + t[i] for i in range(12)) + (c[12] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:12]) + (c[12],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 21 + ti ** 21 ==
               S ** 21 - 21 * P * S ** 19 + 189 * P * P * S ** 17
               - 952 * P ** 3 * S ** 15 + 2940 * P ** 4 * S ** 13
               - 5733 * P ** 5 * S ** 11 + 7007 * P ** 6 * S ** 9
               - 5148 * P ** 7 * S ** 7 + 2079 * P ** 8 * S ** 5
               - 385 * P ** 9 * S ** 3 + 21 * P ** 10 * S)
            ok(het ** 22 + ti ** 22 ==
               S ** 22 - 22 * P * S ** 20 + 209 * P * P * S ** 18
               - 1122 * P ** 3 * S ** 16 + 3740 * P ** 4 * S ** 14
               - 8008 * P ** 5 * S ** 12 + 11011 * P ** 6 * S ** 10
               - 9438 * P ** 7 * S ** 8 + 4719 * P ** 8 * S ** 6
               - 1210 * P ** 9 * S ** 4 + 121 * P ** 10 * S ** 2 - 2 * P ** 11)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 21 + ti2 ** 21 == het ** 21 + ti ** 21)
            ok(het2 ** 22 + ti2 ** 22 == het ** 22 + ti ** 22)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-eighth-fibre-at-least-1939427392387039120",
    "A2_current_correlators": "decuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-fourteen-stacks-full-open",
    "A4_anomaly_descent": "open-separated-thirteen-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-22-inversion-blind",
}
FACTS = {
    "decuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_tenth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_18_at_least_1939427392387039120": True,
    "fourteen_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI14-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "fourteenth-pass-decuple-profile-distinguishes-eighth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI14-v1",
            "status": "fourteenth-pass-decuple-profile-distinguishes-eighth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_decuple_profile()
    main_cocycle_eighth_fibre(e8)
    main_surfaces_fourteen_stacks()
    main_anomaly_thirteen_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["decuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_18_at_least_1939427392387039120"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["fourteen_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI13-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_FOURTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_fourteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.45 "
                 f"fourteenth pass over A1-A5: A2 decuple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of tenth powers of the "
                 f"multiplicities is 649,250,766,690,982,446,923,612,640 for D16+ vs "
                 f"649,250,766,673,334,586,317,046,240 for E8+E8; decuple-sum first-coordinate "
                 f"projections take 21 vs 41 values, first-two-coordinate projection "
                 f"supports 441 vs 841, totals 649,250,621,085,450,240,000,000,000 for both); "
                 f"A1 separated further (the signed quadruple sum's fibre over Q4 - 18 "
                 f"has at least 1,939,427,392,387,039,120 sign configurations); A3 sharpness "
                 f"extended to fourteen stacks ((p2, p3, p4) injective over all 378 "
                 f"fourteen-part partitions of 32; exactly 14 pairs share (p2, p3), all "
                 f"split at p4); A4 separated further (thirteen-sector total cancellation "
                 f"holds on the hyperplane, fixing no sector kappa); A5 separated "
                 f"further (symmetric power sums to degree 22 are functions of (S, P) "
                 f"alone and inversion-invariant; only the ratio fixes lambda). No "
                 f"amplitude beyond the tadpole is claimed; every full A-step remains "
                 f"open.\n")


if __name__ == "__main__":
    main()
