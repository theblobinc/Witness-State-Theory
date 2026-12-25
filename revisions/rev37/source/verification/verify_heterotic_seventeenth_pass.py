"""Seventeenth pass over the heterotic / Type I steps A1-A5 (Tier T19.5).

Section 11.6.54 and Proposition 11.6aw.  Section 11.6.51 closed
A2's duodecuple-profile substep (distinguishing), counted A1's
tenth quadruple fibre (>= 7,381,811,047,799,629,518,000 over
Q4 - 22), extended A3's sharpness to sixteen stacks, and
separated A4 (fifteen-sector hyperplane) and A5 (symmetric sums
to degree 26 inversion-blind).  This suite works those forms a
seventeenth time:

  * A2, tridecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of thirteenth powers of the pair
    multiplicities 71801924712649965576909857343406560 for D16+ vs
    71801924712649458822017350863421920 for E8+E8 (D16+ the larger,
    as at the seventh through twelfth powers); tridecuple-sum
    first-coordinate projections take 27 values for D16+ (central
    count 24197825731891196412720000000000000) vs 53 values for
    E8+E8 (central count 11477017935595515077785774651539456),
    totals 480^13 = 71801924687082112942080000000000000 for both;
    first-two-coordinate projection supports 729 vs 1405.
  * A1 separated further, by an eleventh fibre: the signed
    quadruple sum takes the value Q4 - 24 on at least
    420831324470868200532020 distinct sign configurations (flip
    sets whose multiplicities sum to 12: twelve 1s; one 2 with
    ten 1s; two 2s with eight 1s; three 2s with six 1s; four 2s
    with four 1s; five 2s with two 1s; six 2s).
  * A3 sharpness EXTENDED to seventeen stacks: over ALL 176
    seventeen-part partitions of 32, the key (p2, p3, p4) is
    injective -- terminating at p4, thirteen orders earlier than
    Newton's general bound for seventeen parts (p17).  Exactly
    2 pairs share (p2, p3), all split at p4; worked pair
    (1,1,1,1,1,1,1,1,1,1,1,1,1,2,4,5,8) vs
    (1,1,1,1,1,1,1,1,1,1,1,2,2,2,7,7), both (122, 722),
    p4 = 5,006 vs 4,862.
  * A4 separated further: sixteen-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 16).
  * A5 separated further: p27 and p28 are functions of (S, P)
    alone (explicit formulas in Section 11.6.54), hence
    inversion-invariant like p2..p26; the symmetric algebra
    at every degree 2..28 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI17-v1": accepted only with
status "seventeenth-pass-tridecuple-profile-distinguishes-eleventh-fibre-counted",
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

def main_tridecuple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    ok(sum(v ** 12 for v in Pd.values()) == 149587343554664428097986703524320)
    ok(sum(v ** 12 for v in Pe.values()) == 149587343554647666840300499108320)
    ok(sum(v ** 13 for v in Pd.values()) == 71801924712649965576909857343406560)
    ok(sum(v ** 13 for v in Pe.values()) == 71801924712649458822017350863421920)
    ok(71801924712649965576909857343406560 > 71801924712649458822017350863421920)
    for roots, P, expected, nvals in (
            (d16, Pd, {-26: 15943230000000000000, -24: 2901667860000000000000, -22: 243947362230000000000000, -20: 12546811826640000000000000, -18: 440602098105780000000000000, -16: 11160888206668200000000000000, -14: 209952120884194260000000000000, -12: 2972812356998724240000000000000, -10: 31739410050697090170000000000000, -8: 253138015370196896940000000000000, -6: 1474703824164357385170000000000000, -4: 6021900625108759765920000000000000, -2: 16017373224139582634040000000000000, 0: 24197825731891196412720000000000000, 2: 16017373224139582634040000000000000, 4: 6021900625108759765920000000000000, 6: 1474703824164357385170000000000000, 8: 253138015370196896940000000000000, 10: 31739410050697090170000000000000, 12: 2972812356998724240000000000000, 14: 209952120884194260000000000000, 16: 11160888206668200000000000000, 18: 440602098105780000000000000, 20: 12546811826640000000000000, 22: 243947362230000000000000, 24: 2901667860000000000000, 26: 15943230000000000000}, 27),
            (ee, Pe, {-26: 793714773254144, -25: 47169335096246272, -24: 1532582235850358784, -23: 34833110009340231680, -22: 612961491415341752320, -21: 8804356978351323217920, -20: 106647006866083912417280, -19: 1113057481744334376140800, -18: 10161222039189033409658880, -17: 82020671869456646859653120, -16: 590041152329753566308106240, -15: 3804667874308635510232842240, -14: 22080415621157410950011371520, -13: 115650138967491639565987348480, -12: 547559562683168295921316331520, -11: 2344825766059834180083179847680, -10: 9078485471635061597594822287360, -9: 31735840738876625629224295464960, -8: 99932030805398945433189321850880, -7: 282487263525948806665940331397120, -6: 713601196755971731193718690816000, -5: 1601520370390075806680588610437120, -4: 3170174158540501957723147752570880, -3: 5486617564338023767034927964487680, -2: 8219509735500589259457350127288320, -1: 10544762125672866551434673438851072, 0: 11477017935595515077785774651539456, 1: 10544762125672866551434673438851072, 2: 8219509735500589259457350127288320, 3: 5486617564338023767034927964487680, 4: 3170174158540501957723147752570880, 5: 1601520370390075806680588610437120, 6: 713601196755971731193718690816000, 7: 282487263525948806665940331397120, 8: 99932030805398945433189321850880, 9: 31735840738876625629224295464960, 10: 9078485471635061597594822287360, 11: 2344825766059834180083179847680, 12: 547559562683168295921316331520, 13: 115650138967491639565987348480, 14: 22080415621157410950011371520, 15: 3804667874308635510232842240, 16: 590041152329753566308106240, 17: 82020671869456646859653120, 18: 10161222039189033409658880, 19: 1113057481744334376140800, 20: 106647006866083912417280, 21: 8804356978351323217920, 22: 612961491415341752320, 23: 34833110009340231680, 24: 1532582235850358784, 25: 47169335096246272, 26: 793714773254144}, 53)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(11):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 71801924687082112942080000000000000)
    for roots, expected_support in ((d16, 729), (ee, 1405)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(11):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 71801924687082112942080000000000000)
    return e8


def main_cocycle_eleventh_fibre(e8):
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
    fibre = comb(classes[1], 12) \
        + classes[2] * comb(classes[1], 10) \
        + comb(classes[2], 2) * comb(classes[1], 8) \
        + comb(classes[2], 3) * comb(classes[1], 6) \
        + comb(classes[2], 4) * comb(classes[1], 4) \
        + comb(classes[2], 5) * comb(classes[1], 2) \
        + comb(classes[2], 6)
    ok(fibre == 57651738552419464180 + 1941879558212954680320 + 21912997690458938044800 + 100816455290253987558400 + 183195642319033018953600 + 104729992562430704931840 + 8176705311926176898880 == 420831324470868200532020)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(12)}) == 1260720 - 24)
    ok(qsum({twos[0]} | {ones[i] for i in range(10)}) == 1260720 - 24)
    ok(qsum({twos[0], twos[1]} | {ones[i] for i in range(8)}) == 1260720 - 24)
    ok(qsum({twos[0], twos[1], twos[2]} | {ones[i] for i in range(6)}) == 1260720 - 24)
    ok(qsum({twos[0], twos[1], twos[2], twos[3]} | {ones[i] for i in range(4)}) == 1260720 - 24)
    ok(qsum({twos[i] for i in range(5)} | {ones[i] for i in range(2)}) == 1260720 - 24)
    ok(qsum({twos[i] for i in range(6)}) == 1260720 - 24)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(11)}) == 1260720 - 22)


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

def main_surfaces_seventeen_stacks():
    parts = list(gen_partitions(32, 17))
    ok(len(parts) == 176)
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
    ok(len(collisions23) == 2)
    for a, b in collisions23:
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 7, 7)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [122, 722])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [122, 722])
    ok(sum(n ** 4 for n in a) == 5006 and sum(n ** 4 for n in b) == 4862)
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 7, 7),
                 (8, 8, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 16)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 18)]
        e = [F(1)]
        for k in range(1, 18):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 18):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (17 - k) for k in range(18))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)


def main_anomaly_sixteen_sector():
    for c in (tuple(F(i) for i in range(1, 17)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2), F(1), F(2)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3), F(-1), F(1))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:15]) + (c[15] - 15,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 14,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1), F(2), F(1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3), F(-1), F(1))):
            kk = tuple(c[i] + t[i] for i in range(15)) + (c[15] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:15]) + (c[15],)) != 0)


def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 27 + ti ** 27 == S ** 27 - 27 * P * S ** 25 + 324 * P ** 2 * S ** 23 - 2277 * P ** 3 * S ** 21 + 10395 * P ** 4 * S ** 19 - 32319 * P ** 5 * S ** 17 + 69768 * P ** 6 * S ** 15 - 104652 * P ** 7 * S ** 13 + 107406 * P ** 8 * S ** 11 - 72930 * P ** 9 * S ** 9 + 30888 * P ** 10 * S ** 7 - 7371 * P ** 11 * S ** 5 + 819 * P ** 12 * S ** 3 - 27 * P ** 13 * S)
            ok(het ** 28 + ti ** 28 == S ** 28 - 28 * P * S ** 26 + 350 * P ** 2 * S ** 24 - 2576 * P ** 3 * S ** 22 + 12397 * P ** 4 * S ** 20 - 40964 * P ** 5 * S ** 18 + 94962 * P ** 6 * S ** 16 - 155040 * P ** 7 * S ** 14 + 176358 * P ** 8 * S ** 12 - 136136 * P ** 9 * S ** 10 + 68068 * P ** 10 * S ** 8 - 20384 * P ** 11 * S ** 6 + 3185 * P ** 12 * S ** 4 - 196 * P ** 13 * S ** 2 + 2 * P ** 14)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 27 + ti2 ** 27 == het ** 27 + ti ** 27)
            ok(het2 ** 28 + ti2 ** 28 == het ** 28 + ti ** 28)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)


STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-eleventh-fibre-at-least-420831324470868200532020",
    "A2_current_correlators": "tridecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-seventeen-stacks-full-open",
    "A4_anomaly_descent": "open-separated-sixteen-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-28-inversion-blind",
}
FACTS = {
    "tridecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_thirteenth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_24_at_least_420831324470868200532020": True,
    "seventeen_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI17-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "seventeenth-pass-tridecuple-profile-distinguishes-eleventh-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI17-v1",
            "status": "seventeenth-pass-tridecuple-profile-distinguishes-eleventh-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_tridecuple_profile()
    main_cocycle_eleventh_fibre(e8)
    main_surfaces_seventeen_stacks()
    main_anomaly_sixteen_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["tridecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_24_at_least_420831324470868200532020"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["seventeen_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI16-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_SEVENTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_seventeenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.54 "
                 f"seventeenth pass over A1-A5: A2 tridecuple-profile substep closed and "
                 f"distinguishing (sum of thirteenth powers 71801924712649965576909857343406560 for D16+ vs "
                 f"71801924712649458822017350863421920 for E8+E8; first-coordinate projections 27 vs 53 values, "
                 f"first-two-coordinate supports 729 vs 1405); A1 separated further "
                 f"(fibre over Q4 - 24 has at least 420831324470868200532020 sign configurations); "
                 f"A3 sharpness extended to seventeen stacks ((p2, p3, p4) injective over "
                 f"all 176 seventeen-part partitions of 32; exactly 2 pairs share (p2, p3), "
                 f"all split at p4); A4 separated further (sixteen-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 28 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
