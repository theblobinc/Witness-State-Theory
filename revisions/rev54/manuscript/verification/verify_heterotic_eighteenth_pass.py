"""Eighteenth pass over the heterotic / Type I steps A1-A5 (Tier T20.5).

Section 11.6.57 and Proposition 11.6ba.  Section 11.6.54 closed
A2's tridecuple-profile substep (distinguishing), counted A1's
eleventh quadruple fibre (>= 420,831,324,470,868,200,532,020 over
Q4 - 24), extended A3's sharpness to seventeen stacks, and
separated A4 (sixteen-sector hyperplane) and A5 (symmetric sums
to degree 28 inversion-blind).  This suite works those forms an
eighteenth time:

  * A2, tetradecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of fourteenth powers of the pair
    multiplicities 34464923851231200694962495634798019040 for D16+
    vs 34464923851231185437463283157693891040 for E8+E8 (D16+ the
    larger, as at the seventh through thirteenth powers);
    tetradecuple-sum first-coordinate projections take 29 values
    for D16+ (central count
    11124129200842677451384800000000000000) vs 57 values for E8+E8
    (central count 5298429635813090303051034990835793920), totals
    480^14 = 34464923849799414212198400000000000000 for both;
    first-two-coordinate projection supports 841 vs 1625.
  * A1 separated further, by a twelfth fibre: the signed
    quadruple sum takes the value Q4 - 26 on at least
    22894455523045125364586640 distinct sign configurations (flip
    sets whose multiplicities sum to 13: thirteen 1s; one 2 with
    eleven 1s; two 2s with nine 1s; three 2s with seven 1s; four
    2s with five 1s; five 2s with three 1s; six 2s with one 1).
  * A3 sharpness EXTENDED to eighteen stacks: over ALL 135
    eighteen-part partitions of 32, the key (p2, p3, p4) is
    injective -- terminating at p4, fourteen orders earlier than
    Newton's general bound for eighteen parts (p18).  Exactly
    1 pair shares (p2, p3), split at p4; worked pair
    (1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,4,5,8) vs
    (1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,7,7), both (120, 716),
    p4 = 4,992 vs 4,848.
  * A4 separated further: seventeen-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 17).
  * A5 separated further: p29 and p30 are functions of (S, P)
    alone (explicit formulas in Section 11.6.57), hence
    inversion-invariant like p2..p28; the symmetric algebra
    at every degree 2..30 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI18-v1": accepted only with
status "eighteenth-pass-tetradecuple-profile-distinguishes-twelfth-fibre-counted",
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

def main_tetradecuple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    ok(sum(v ** 13 for v in Pd.values()) == 71801924712649965576909857343406560)
    ok(sum(v ** 13 for v in Pe.values()) == 71801924712649458822017350863421920)
    ok(sum(v ** 14 for v in Pd.values()) == 34464923851231200694962495634798019040)
    ok(sum(v ** 14 for v in Pe.values()) == 34464923851231185437463283157693891040)
    ok(34464923851231200694962495634798019040 > 34464923851231185437463283157693891040)
    for roots, P, expected, nvals in (
            (d16, Pd, {-28: 478296900000000000000, -26: 93746192400000000000000, -24: 8537599665000000000000000, -22: 478949296971600000000000000, -20: 18495042331229100000000000000, -18: 520255931759272800000000000000, -16: 10999354736269645200000000000000, -14: 177699088127523362400000000000000, -12: 2207062055086902713700000000000000, -10: 21013877053108646506800000000000000, -8: 151511263481934330975000000000000000, -6: 807626765363398801657200000000000000, -4: 3053960573994797302262700000000000000, -2: 7633888544848623391656000000000000000, 0: 11124129200842677451384800000000000000, 2: 7633888544848623391656000000000000000, 4: 3053960573994797302262700000000000000, 6: 807626765363398801657200000000000000, 8: 151511263481934330975000000000000000, 10: 21013877053108646506800000000000000, 12: 2207062055086902713700000000000000, 14: 177699088127523362400000000000000, 16: 10999354736269645200000000000000, 18: 520255931759272800000000000000, 20: 18495042331229100000000000000, 22: 478949296971600000000000000, 24: 8537599665000000000000000, 26: 93746192400000000000000, 28: 478296900000000000000}, 29),
            (ee, Pe, {-28: 11112006825558016, -27: 711168436835713024, -26: 24732152334599127040, -25: 601082465541858263040, -24: 11310366514281060925440, -23: 173875206424312402673664, -22: 2257387241150129867390976, -21: 25300542043826593018675200, -20: 248618477912389354901913600, -19: 2166186910202781821042688000, -18: 16874863809886784726907617280, -17: 118268582690381597788990341120, -16: 749189476114990453305640550400, -15: 4303871859730231781339745484800, -14: 22473256752827191445508518707200, -13: 106808429712022135877452651560960, -12: 462287678652682446455680863191040, -11: 1821711302689570629295047101644800, -10: 6529306214278842977623949775667200, -9: 21246734691214324125683186112921600, -8: 62605772205084581086322265582305280, -7: 166457586902140470716224160865976320, -6: 397564762970403028805131427143680000, -5: 848221690335454493487002318300774400, -4: 1605840808241312860889207896081612800, -3: 2676651815009030731432482193495031808, -2: 3894190143780792138943360844712640512, -1: 4901520015328311904706968599679467520, 0: 5298429635813090303051034990835793920, 1: 4901520015328311904706968599679467520, 2: 3894190143780792138943360844712640512, 3: 2676651815009030731432482193495031808, 4: 1605840808241312860889207896081612800, 5: 848221690335454493487002318300774400, 6: 397564762970403028805131427143680000, 7: 166457586902140470716224160865976320, 8: 62605772205084581086322265582305280, 9: 21246734691214324125683186112921600, 10: 6529306214278842977623949775667200, 11: 1821711302689570629295047101644800, 12: 462287678652682446455680863191040, 13: 106808429712022135877452651560960, 14: 22473256752827191445508518707200, 15: 4303871859730231781339745484800, 16: 749189476114990453305640550400, 17: 118268582690381597788990341120, 18: 16874863809886784726907617280, 19: 2166186910202781821042688000, 20: 248618477912389354901913600, 21: 25300542043826593018675200, 22: 2257387241150129867390976, 23: 173875206424312402673664, 24: 11310366514281060925440, 25: 601082465541858263040, 26: 24732152334599127040, 27: 711168436835713024, 28: 11112006825558016}, 57)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(12):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 34464923849799414212198400000000000000)
    for roots, expected_support in ((d16, 841), (ee, 1625)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(12):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 34464923849799414212198400000000000000)
    return e8


def main_cocycle_twelfth_fibre(e8):
    root_set = set(e8)
    mult = {}
    for r in e8:
        for s_ in e8:
            pp = tuple(x + y for x, y in zip(r, s_))
            mult[(r, s_)] = sum(1 for t in e8
                               if tuple(x + y for x, y in zip(pp, t))
                               in root_set)
    ok(len(mult) == 57600)
    ok(sum(mult.values()) == 1260720)
    classes = Counter(mult.values())
    ok(classes == Counter({1: 240, 2: 13440, 14: 30240,
                           56: 13440, 240: 240}))
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[1], 13) \
        + classes[2] * comb(classes[1], 11) \
        + comb(classes[2], 2) * comb(classes[1], 9) \
        + comb(classes[2], 3) * comb(classes[1], 7) \
        + comb(classes[2], 4) * comb(classes[1], 5) \
        + comb(classes[2], 5) * comb(classes[1], 3) \
        + comb(classes[2], 6) * comb(classes[1], 1)
    ok(fibre == 1011122799227049064080 + 40602936217179961497600 + 564868384909608180710400 + 3370150076845633298380800 + 8646834317458358494609920 + 8308579409952835924592640 + 1962409274862282455731200 == 22894455523045125364586640)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(13)}) == 1260720 - 26)
    ok(qsum({twos[0]} | {ones[i] for i in range(11)}) == 1260720 - 26)
    ok(qsum({twos[0], twos[1]} | {ones[i] for i in range(9)}) == 1260720 - 26)
    ok(qsum({twos[0], twos[1], twos[2]} | {ones[i] for i in range(7)}) == 1260720 - 26)
    ok(qsum({twos[0], twos[1], twos[2], twos[3]} | {ones[i] for i in range(5)}) == 1260720 - 26)
    ok(qsum({twos[i] for i in range(5)} | {ones[i] for i in range(3)}) == 1260720 - 26)
    ok(qsum({twos[i] for i in range(6)} | {ones[i] for i in range(1)}) == 1260720 - 26)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(12)}) == 1260720 - 24)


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

def main_surfaces_eighteen_stacks():
    parts = list(gen_partitions(32, 18))
    ok(len(parts) == 135)
    seen = {}
    seen23 = {}
    collisions23 = []
    for part in parts:
        p2 = sum(n * n for n in part)
        p3 = sum(n ** 3 for n in part)
        p4 = sum(n ** 4 for n in part)
        key = (p2, p3, p4)
        ok(key not in seen)
        seen[key] = part
        if (p2, p3) in seen23:
            collisions23.append((seen23[(p2, p3)], part))
        else:
            seen23[(p2, p3)] = part
    ok(len(collisions23) == 1)
    for a, b in collisions23:
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 7, 7)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [120, 716])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [120, 716])
    ok(sum(n ** 4 for n in a) == 4992 and sum(n ** 4 for n in b) == 4848)
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 7, 7),
                 (2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 15)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 19)]
        e = [F(1)]
        for k in range(1, 19):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 19):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (18 - k) for k in range(19))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)


def main_anomaly_seventeen_sector():
    for c in (tuple(F(i) for i in range(1, 18)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2), F(1), F(2), F(1)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3), F(-1), F(1), F(2))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:16]) + (c[16] - 16,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 15,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1), F(2), F(1), F(1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3), F(-1), F(1), F(2))):
            kk = tuple(c[i] + t[i] for i in range(16)) + (c[16] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:16]) + (c[16],)) != 0)


def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 29 + ti ** 29 == S ** 29 - 29 * P * S ** 27 + 377 * P ** 2 * S ** 25 - 2900 * P ** 3 * S ** 23 + 14674 * P ** 4 * S ** 21 - 51359 * P ** 5 * S ** 19 + 127281 * P ** 6 * S ** 17 - 224808 * P ** 7 * S ** 15 + 281010 * P ** 8 * S ** 13 - 243542 * P ** 9 * S ** 11 + 140998 * P ** 10 * S ** 9 - 51272 * P ** 11 * S ** 7 + 10556 * P ** 12 * S ** 5 - 1015 * P ** 13 * S ** 3 + 29 * P ** 14 * S)
            ok(het ** 30 + ti ** 30 == S ** 30 - 30 * P * S ** 28 + 405 * P ** 2 * S ** 26 - 3250 * P ** 3 * S ** 24 + 17250 * P ** 4 * S ** 22 - 63756 * P ** 5 * S ** 20 + 168245 * P ** 6 * S ** 18 - 319770 * P ** 7 * S ** 16 + 436050 * P ** 8 * S ** 14 - 419900 * P ** 9 * S ** 12 + 277134 * P ** 10 * S ** 10 - 119340 * P ** 11 * S ** 8 + 30940 * P ** 12 * S ** 6 - 4200 * P ** 13 * S ** 4 + 225 * P ** 14 * S ** 2 - 2 * P ** 15)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 29 + ti2 ** 29 == het ** 29 + ti ** 29)
            ok(het2 ** 30 + ti2 ** 30 == het ** 30 + ti ** 30)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)


STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-twelfth-fibre-at-least-22894455523045125364586640",
    "A2_current_correlators": "tetradecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-eighteen-stacks-full-open",
    "A4_anomaly_descent": "open-separated-seventeen-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-30-inversion-blind",
}
FACTS = {
    "tetradecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_fourteenth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_26_at_least_22894455523045125364586640": True,
    "eighteen_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI18-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "eighteenth-pass-tetradecuple-profile-distinguishes-twelfth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI18-v1",
            "status": "eighteenth-pass-tetradecuple-profile-distinguishes-twelfth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_tetradecuple_profile()
    main_cocycle_twelfth_fibre(e8)
    main_surfaces_eighteen_stacks()
    main_anomaly_seventeen_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["tetradecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_26_at_least_22894455523045125364586640"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["eighteen_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI17-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_EIGHTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_eighteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.57 "
                 f"eighteenth pass over A1-A5: A2 tetradecuple-profile substep closed and "
                 f"distinguishing (sum of fourteenth powers 34464923851231200694962495634798019040 for D16+ vs "
                 f"34464923851231185437463283157693891040 for E8+E8; first-coordinate projections 29 vs 57 values, "
                 f"first-two-coordinate supports 841 vs 1625); A1 separated further "
                 f"(fibre over Q4 - 26 has at least 22894455523045125364586640 sign configurations); "
                 f"A3 sharpness extended to eighteen stacks ((p2, p3, p4) injective over "
                 f"all 135 eighteen-part partitions of 32; exactly 1 pair shares (p2, p3), "
                 f"split at p4); A4 separated further (seventeen-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 30 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
