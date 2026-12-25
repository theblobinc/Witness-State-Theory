"""Eighth pass over the heterotic / Type I steps A1-A5 (Tier T10.5).

Section 11.6.27 and Proposition 11.6aa.  Section 11.6.24 closed
A2's triple-profile substep (distinguishing), counted A1's
quadruple fibre over Q4 - 4 (>= 42,120), extended A3's sharpness
to seven stacks, and separated A4 (six-sector hyperplane) and A5
(symmetric sums to degree 8 inversion-blind).  This suite works
those forms an eighth time:

  * A2, quadruple-profile substep CLOSED and DISTINGUISHING
    (finite root model): the pair-sum distributions of D16+ and
    E8+E8 still share the total (230,400) and the sum of squared
    multiplicities (2,867,040, which collapses), the sums of
    cubed multiplicities distinguish (202,149,600 vs
    207,310,560, the seventh pass), and the sums of FOURTH
    powers of the multiplicities distinguish again:
    57,868,593,120 for D16+ vs 57,971,812,320 for E8+E8.  The
    quadruple-sum first-coordinate projections distinguish
    likewise: 9 values for D16+ (central count 33,026,940,000)
    vs 17 values for E8+E8 (central count 16,992,712,800; every
    integer -8..8 present, from the half-integer roots), totals
    480^4 = 53,084,160,000 for both; and the quadruple-sum
    first-two-coordinate projection supports are 81 vs 145.
  * A1 separated further, by a second fibre: the signed
    quadruple sum takes the value Q4 - 6 on at least 5,500,880
    distinct sign configurations -- the 13,440 x 240 =
    3,225,600 mixed flips (one multiplicity-2 pair and one
    multiplicity-1 pair) plus the C(240, 3) = 2,275,280 triple
    flips of multiplicity-1 pairs (a flip set changes the sum
    by -2 * (sum of its multiplicities), and the only flip sets
    with multiplicity sum 3 are those two kinds, since the
    remaining classes are 14, 56, 240).  A second large fibre,
    counted: non-recoverability is a property of the whole
    fibre structure, not of one value.
  * A3 sharpness EXTENDED to eight stacks: over ALL 919
    eight-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, four orders earlier
    than Newton's general bound for eight parts (which requires
    p8).  Exactly 61 pairs share (p2, p3) and every one splits
    at p4; worked pair (1,1,1,1,2,7,7,12) vs (1,1,1,1,3,4,10,11),
    both (p2, p3) = (250, 2426), with p4 = 25,558 vs 24,982.
  * A4 separated further, by dimension: in a seven-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k7 = c1+...+c7 (a six-parameter family), e.g. at
    (c1+1, ..., c6+1, c7-6) where no kappa equals its sector
    coefficient -- the unidentified set has dimension n - 1
    at n sectors, now at n = 7.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p9 and p10 are also functions of
    (S, P) alone -- p9 = S^9 - 9 P S^7 + 27 P^2 S^5 - 30 P^3 S^3
    + 9 P^4 S and p10 = S^10 - 10 P S^8 + 35 P^2 S^6
    - 50 P^3 S^4 + 25 P^4 S^2 - 2 P^5 -- hence
    inversion-invariant like p2..p8; the symmetric algebra at
    every degree checked (2..10) is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI8-v1": accepted only with
status "eighth-pass-quadruple-profile-distinguishes-second-fibre-counted",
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

def main_quadruple_profile():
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
    # the sums of cubed multiplicities distinguish (seventh pass)
    ok(sum(v ** 3 for v in Pd.values()) == 202149600)
    ok(sum(v ** 3 for v in Pe.values()) == 207310560)
    # and the sums of fourth powers distinguish again
    ok(sum(v ** 4 for v in Pd.values()) == 57868593120)
    ok(sum(v ** 4 for v in Pe.values()) == 57971812320)
    ok(57868593120 != 57971812320)
    # quadruple-sum first-coordinate projections
    for roots, P, expected, nvals in (
            (d16, Pd, {-8: 810000, -6: 45360000, -4: 955800000,
                       -2: 9026640000, 0: 33026940000, 2: 9026640000,
                       4: 955800000, 6: 45360000, 8: 810000}, 9),
            (ee, Pe, {-8: 38416, -7: 702464, -6: 8373120,
                      -5: 64153600, -4: 372969920, -3: 1563359232,
                      -2: 5022709888, -1: 11013416960,
                      0: 16992712800, 1: 11013416960, 2: 5022709888,
                      3: 1563359232, 4: 372969920, 5: 64153600,
                      6: 8373120, 7: 702464, 8: 38416}, 17)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        trip1 = convolve(pair1, root1)
        quad1 = convolve(trip1, root1)
        ok(quad1 == Counter(expected))
        ok(len(quad1) == nvals)
        ok(sum(quad1.values()) == 53084160000)   # 480^4
    # quadruple-sum first-two-coordinate projection supports
    for roots, expected_support in ((d16, 81), (ee, 145)):
        root2 = Counter((r[0], r[1]) for r in roots)
        pair2 = convolve2(root2, root2)
        trip2 = convolve2(pair2, root2)
        quad2 = convolve2(trip2, root2)
        ok(len(quad2) == expected_support)
        ok(sum(quad2.values()) == 53084160000)
    return e8

def main_cocycle_second_fibre(e8):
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
    # Q4 - 6 is taken iff sum_F m = 3.  The multiplicity classes
    # are 1, 2, 14, 56, 240, so the only such flip sets are one
    # multiplicity-2 pair with one multiplicity-1 pair, or three
    # multiplicity-1 pairs:
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = classes[2] * classes[1] + comb(classes[1], 3)
    ok(fibre == 3225600 + 2275280 == 5500880)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({twos[0], ones[0]}) == 1260720 - 6)        # mixed flip
    ok(qsum({ones[0], ones[1], ones[2]}) == 1260720 - 6)  # triple flip
    ok(qsum({ones[0]}) == 1260720 - 2)                 # a different value
    ok(qsum({twos[0]}) == 1260720 - 4)                 # the seventh-pass value
    ok({twos[0], ones[0]} != {ones[0], ones[1], ones[2]})

def main_surfaces_eight_stacks():
    parts = []
    for part in itertools.combinations_with_replacement(range(1, 26), 8):
        if sum(part) == 32:
            parts.append(part)
    ok(len(parts) == 919)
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
    ok(len(collisions23) == 61)             # exactly 61 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 2, 7, 7, 12), (1, 1, 1, 1, 3, 4, 10, 11)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [250, 2426])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [250, 2426])
    ok(sum(n ** 4 for n in a) == 25558 and sum(n ** 4 for n in b) == 24982)
    # Newton reconstruction for eight parts uses p1..p8 in
    # general: verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 1, 2, 7, 7, 12), (1, 1, 1, 1, 3, 4, 10, 11),
                 (8, 8, 8, 4, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 25)]:
        ps = [sum(F(n) ** k for n in part) for k in (1, 2, 3, 4, 5, 6, 7, 8)]
        e = [F(1)]
        for k in range(1, 9):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 9):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (8 - k) for k in range(9))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_seven_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5), F(6), F(7)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:6]) + (c[6] - 6,)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t in ((F(1), F(0), F(0), F(0), F(0), F(0)),
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4))):
            kk = tuple(c[i] + t[i] for i in range(6)) + (c[6] - sum(t),)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total(tuple(ci + 1 for ci in c[:6]) + (c[6],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 9 + ti ** 9 ==
               S ** 9 - 9 * P * S ** 7 + 27 * P * P * S ** 5
               - 30 * P ** 3 * S ** 3 + 9 * P ** 4 * S)
            ok(het ** 10 + ti ** 10 ==
               S ** 10 - 10 * P * S ** 8 + 35 * P * P * S ** 6
               - 50 * P ** 3 * S ** 4 + 25 * P ** 4 * S ** 2 - 2 * P ** 5)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 9 + ti2 ** 9 == het ** 9 + ti ** 9)
            ok(het2 ** 10 + ti2 ** 10 == het ** 10 + ti ** 10)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-second-fibre-at-least-5500880",
    "A2_current_correlators": "quadruple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-eight-stacks-full-open",
    "A4_anomaly_descent": "open-separated-seven-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-10-inversion-blind",
}
FACTS = {
    "quadruple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_fourth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_6_at_least_5500880": True,
    "eight_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI8-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "eighth-pass-quadruple-profile-distinguishes-second-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI8-v1",
            "status": "eighth-pass-quadruple-profile-distinguishes-second-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_quadruple_profile()
    main_cocycle_second_fibre(e8)
    main_surfaces_eight_stacks()
    main_anomaly_seven_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_6_at_least_5500880"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["eight_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI8-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_EIGHTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_eighth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.27 "
                 f"eighth pass over A1-A5: A2 quadruple-profile substep closed and "
                 f"distinguishing (the sum of squared pair multiplicities collapses at "
                 f"2,867,040 for both lattices, but the sum of fourth powers of the "
                 f"multiplicities is 57,868,593,120 for D16+ vs 57,971,812,320 for "
                 f"E8+E8; quadruple-sum first-coordinate projections take 9 vs 17 "
                 f"values, first-two-coordinate projection supports 81 vs 145, totals "
                 f"53,084,160,000 for both); A1 separated further (the signed quadruple "
                 f"sum's fibre over Q4 - 6 has at least 5,500,880 sign configurations: "
                 f"3,225,600 mixed flips plus 2,275,280 triple multiplicity-1 flips); "
                 f"A3 sharpness extended to eight stacks ((p2, p3, p4) injective over "
                 f"all 919 eight-part partitions of 32; exactly 61 pairs share "
                 f"(p2, p3), all split at p4); A4 separated further (seven-sector total "
                 f"cancellation holds on the hyperplane, fixing no sector kappa); A5 "
                 f"separated further (symmetric power sums to degree 10 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes "
                 f"lambda). No amplitude beyond the tadpole is claimed; every full "
                 f"A-step remains open.\n")

if __name__ == "__main__":
    main()
