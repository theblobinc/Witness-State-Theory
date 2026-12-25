"""Twentieth pass over the heterotic / Type I steps A1-A5 (Tier T22.5).

Section 11.6.63 and Proposition 11.6bg.  Section 11.6.60 closed
A2's pentadecuple-profile substep (distinguishing), counted A1's
thirteenth quadruple fibre (>= 1,193,146,496,093,523,601,875,638,760
over Q4 - 28), extended A3's sharpness to nineteen stacks ((p2, p3)
alone injective), and separated A4 (eighteen-sector hyperplane)
and A5 (symmetric sums to degree 32 inversion-blind).  This suite
works those forms a twentieth time:

  * A2, hexadecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of sixteenth powers of the pair
    multiplicities 7940718454998275082677352701020215642685920 for
    D16+ vs 7940718454998275068911810657288835395748320 for E8+E8
    (D16+ the larger, as at the seventh through fifteenth
    powers); hexadecuple-sum first-coordinate projections take
    33 values for D16+ (central count
    2372564935283726375920306620000000000000000) vs 65 values for
    E8+E8 (central count
    1138588394657696609859095049435480009867264), totals
    480^16 = 7940718454993785034490511360000000000000000 for both;
    first-two-coordinate projection supports 1089 vs 2113.
  * A1 separated further, by a fourteenth fibre: the signed
    quadruple sum takes the value Q4 - 30 on at least
    59744289346569734158291631920 distinct sign configurations
    (flip sets whose multiplicities sum to 15: fifteen 1s; one 2
    with thirteen 1s; two 2s with eleven 1s; three 2s with nine
    1s; four 2s with seven 1s; five 2s with five 1s; six 2s with
    three 1s; seven 2s with one 1; or one 14 with one 1).
  * A3 sharpness EXTENDED to twenty stacks: over ALL 77
    twenty-part partitions of 32, the key (p2, p3) ALONE remains
    injective -- no pair shares even (p2, p3), as at nineteen
    stacks; the key therefore still terminates at p3, seventeen
    orders earlier than Newton's general bound for twenty parts
    (p20).
  * A4 separated further: nineteen-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 19).
  * A5 separated further: p33 and p34 are functions of (S, P)
    alone (explicit formulas in Section 11.6.63), hence
    inversion-invariant like p2..p32; the symmetric algebra
    at every degree 2..34 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI20-v1": accepted only with
status "twentieth-pass-hexadecuple-profile-distinguishes-fourteenth-fibre-counted",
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

def main_hexadecuple_profile():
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
    ok(sum(v ** 15 for v in Pd.values()) == 16543163447983898466946886457313874412000)
    ok(sum(v ** 15 for v in Pe.values()) == 16543163447983898008453902938338759803360)
    ok(sum(v ** 16 for v in Pd.values()) == 7940718454998275082677352701020215642685920)
    ok(sum(v ** 16 for v in Pe.values()) == 7940718454998275068911810657288835395748320)
    ok(7940718454998275082677352701020215642685920 > 7940718454998275068911810657288835395748320)
    for roots, P, expected, nvals in (
            (d16, Pd, {-32: 430467210000000000000000, -30: 96424655040000000000000000, -28: 10131476254560000000000000000, -26: 662919503400000000000000000000, -24: 30238823476609200000000000000000, -22: 1019869401933789120000000000000000, -20: 26317762492524763680000000000000000, -18: 530289031829382745920000000000000000, -16: 8437584979413483730200000000000000000, -14: 106474082610004971825600000000000000000, -12: 1063696213528641084843360000000000000000, -10: 8345398712403269588984640000000000000000, -8: 50631602213821581257956560000000000000000, -6: 231586392071882862447249600000000000000000, -4: 767090036521107989138829600000000000000000, -2: 1725244164797119872158998080000000000000000, 0: 2372564935283726375920306620000000000000000, 2: 1725244164797119872158998080000000000000000, 4: 767090036521107989138829600000000000000000, 6: 231586392071882862447249600000000000000000, 8: 50631602213821581257956560000000000000000, 10: 8345398712403269588984640000000000000000, 12: 1063696213528641084843360000000000000000, 14: 106474082610004971825600000000000000000, 16: 8437584979413483730200000000000000000, 18: 530289031829382745920000000000000000, 20: 26317762492524763680000000000000000, 22: 1019869401933789120000000000000000, 24: 30238823476609200000000000000000, 26: 662919503400000000000000000000, 28: 10131476254560000000000000000, 30: 96424655040000000000000000, 32: 430467210000000000000000}, 33),
            (ee, Pe, {-32: 2177953337809371136, -31: 159301729851199717376, -30: 6268238602269974593536, -29: 171977596069359466315776, -28: 3651674467738469910183936, -27: 63414024035166542855405568, -26: 931811904760323461861081088, -25: 11852402913004476497362157568, -24: 132626342538296624516615897088, -23: 1321160645704705781039856877568, -22: 11821712466884941936622647115776, -21: 95674080347388974772594426249216, -20: 704062310710412549015315206373376, -19: 4730626882649214280999561190178816, -18: 29112742713059717183350758206078976, -17: 164482475658832190692927366842286080, -16: 854560515732414960458799731571425280, -15: 4086959964986038613127096105519022080, -14: 18000961048763206637103538838207201280, -13: 73013072669595495985275955358812078080, -12: 272559437863328762637861217264934584320, -11: 935397655992891959201926109381913477120, -10: 2946391968458018012384269187927318200320, -9: 8499277883551920282477877139403303813120, -8: 22389575146584065169228553682377907896320, -7: 53675249879452060311735581999090041356288, -6: 116615818517906311050349641809874238046208, -5: 228492898956214709145158436904144614719488, -4: 401505816934375568156456456282321120657408, -3: 628827063573547545221916336945068337266688, -2: 872146413101042631609552675346701839499264, -1: 1064662412419986088965437365801104885940224, 0: 1138588394657696609859095049435480009867264, 1: 1064662412419986088965437365801104885940224, 2: 872146413101042631609552675346701839499264, 3: 628827063573547545221916336945068337266688, 4: 401505816934375568156456456282321120657408, 5: 228492898956214709145158436904144614719488, 6: 116615818517906311050349641809874238046208, 7: 53675249879452060311735581999090041356288, 8: 22389575146584065169228553682377907896320, 9: 8499277883551920282477877139403303813120, 10: 2946391968458018012384269187927318200320, 11: 935397655992891959201926109381913477120, 12: 272559437863328762637861217264934584320, 13: 73013072669595495985275955358812078080, 14: 18000961048763206637103538838207201280, 15: 4086959964986038613127096105519022080, 16: 854560515732414960458799731571425280, 17: 164482475658832190692927366842286080, 18: 29112742713059717183350758206078976, 19: 4730626882649214280999561190178816, 20: 704062310710412549015315206373376, 21: 95674080347388974772594426249216, 22: 11821712466884941936622647115776, 23: 1321160645704705781039856877568, 24: 132626342538296624516615897088, 25: 11852402913004476497362157568, 26: 931811904760323461861081088, 27: 63414024035166542855405568, 28: 3651674467738469910183936, 29: 171977596069359466315776, 30: 6268238602269974593536, 31: 159301729851199717376, 32: 2177953337809371136}, 65)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(14):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 7940718454993785034490511360000000000000000)
    for roots, expected_support in ((d16, 1089), (ee, 2113)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(14):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 7940718454993785034490511360000000000000000)
    return e8


def main_cocycle_fourteenth_fibre(e8):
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
    fibre = comb(classes[2], 0) * comb(classes[1], 15) + comb(classes[2], 1) * comb(classes[1], 13) + comb(classes[2], 2) * comb(classes[1], 11) + comb(classes[2], 3) * comb(classes[1], 9) + comb(classes[2], 4) * comb(classes[1], 7) + comb(classes[2], 5) * comb(classes[1], 5) + comb(classes[2], 6) * comb(classes[1], 3) + comb(classes[2], 7) * comb(classes[1], 1) + comb(classes[14], 1) * comb(classes[1], 1)
    ok(fibre == 247012484980695576597296 + 13589490421611539421235200 + 272831429911340751283123200 + 2530233785471771577462118400 + 11321176645643693657585702400 + 23235773177874100946715777024 + 18604294062119391774483686400 + 3766143742642843215756134400 + 7257600 == 59744289346569734158291631920)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(15)}) == 1260720 - 30)
    ok(qsum({twos[i] for i in range(1)} | {ones[i] for i in range(13)}) == 1260720 - 30)
    ok(qsum({twos[i] for i in range(2)} | {ones[i] for i in range(11)}) == 1260720 - 30)
    ok(qsum({twos[i] for i in range(3)} | {ones[i] for i in range(9)}) == 1260720 - 30)
    ok(qsum({twos[i] for i in range(4)} | {ones[i] for i in range(7)}) == 1260720 - 30)
    ok(qsum({twos[i] for i in range(5)} | {ones[i] for i in range(5)}) == 1260720 - 30)
    ok(qsum({twos[i] for i in range(6)} | {ones[i] for i in range(3)}) == 1260720 - 30)
    ok(qsum({twos[i] for i in range(7)} | {ones[i] for i in range(1)}) == 1260720 - 30)
    fourteens = [pr for pr, m in mult.items() if m == 14]
    ok(len(fourteens) == 30240)
    ok(qsum({fourteens[0], ones[0]}) == 1260720 - 30)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(14)}) == 1260720 - 28)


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

def main_surfaces_twenty_stacks():
    parts = list(gen_partitions(32, 20))
    ok(len(parts) == 77)
    seen = {}
    seen23 = {}
    for part in parts:
        p2 = sum(n * n for n in part)
        p3 = sum(n ** 3 for n in part)
        p4 = sum(n ** 4 for n in part)
        key = (p2, p3, p4)
        ok(key not in seen)
        seen[key] = part
        ok((p2, p3) not in seen23)
        seen23[(p2, p3)] = part
    ok(len(seen23) == 77)
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 13),
                 (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 12),
                 (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 9)]:
        ok(tuple(sorted(part)) in parts)
        ps = [sum(F(n) ** k for n in part) for k in range(1, 21)]
        e = [F(1)]
        for k in range(1, 21):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 21):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (20 - k) for k in range(21))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)


def main_anomaly_nineteen_sector():
    for c in (tuple(F(i) for i in range(1, 20)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2), F(1), F(2), F(1), F(3), F(2)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3), F(-1), F(1), F(2), F(-1), F(1))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:18]) + (c[18] - 18,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 17,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1), F(2), F(1), F(1), F(-1), F(1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3), F(-1), F(1), F(2), F(1), F(-1))):
            kk = tuple(c[i] + t[i] for i in range(18)) + (c[18] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:18]) + (c[18],)) != 0)


def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 33 + ti ** 33 == S ** 33 - 33 * P * S ** 31 + 495 * P ** 2 * S ** 29 - 4466 * P ** 3 * S ** 27 + 27027 * P ** 4 * S ** 25 - 115830 * P ** 5 * S ** 23 + 361790 * P ** 6 * S ** 21 - 834900 * P ** 7 * S ** 19 + 1427679 * P ** 8 * S ** 17 - 1797818 * P ** 9 * S ** 15 + 1641486 * P ** 10 * S ** 13 - 1058148 * P ** 11 * S ** 11 + 461890 * P ** 12 * S ** 9 - 127908 * P ** 13 * S ** 7 + 20196 * P ** 14 * S ** 5 - 1496 * P ** 15 * S ** 3 + 33 * P ** 16 * S)
            ok(het ** 34 + ti ** 34 == S ** 34 - 34 * P * S ** 32 + 527 * P ** 2 * S ** 30 - 4930 * P ** 3 * S ** 28 + 31059 * P ** 4 * S ** 26 - 139230 * P ** 5 * S ** 24 + 457470 * P ** 6 * S ** 22 - 1118260 * P ** 7 * S ** 20 + 2042975 * P ** 8 * S ** 18 - 2778446 * P ** 9 * S ** 16 + 2778446 * P ** 10 * S ** 14 - 1998724 * P ** 11 * S ** 12 + 999362 * P ** 12 * S ** 10 - 329460 * P ** 13 * S ** 8 + 65892 * P ** 14 * S ** 6 - 6936 * P ** 15 * S ** 4 + 289 * P ** 16 * S ** 2 - 2 * P ** 17)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 33 + ti2 ** 33 == het ** 33 + ti ** 33)
            ok(het2 ** 34 + ti2 ** 34 == het ** 34 + ti ** 34)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)


STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-fourteenth-fibre-at-least-59744289346569734158291631920",
    "A2_current_correlators": "hexadecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p3-twenty-stacks-full-open",
    "A4_anomaly_descent": "open-separated-nineteen-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-34-inversion-blind",
}
FACTS = {
    "hexadecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_sixteenth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_30_at_least_59744289346569734158291631920": True,
    "twenty_stack_key_p23_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI20-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twentieth-pass-hexadecuple-profile-distinguishes-fourteenth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI20-v1",
            "status": "twentieth-pass-hexadecuple-profile-distinguishes-fourteenth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_hexadecuple_profile()
    main_cocycle_fourteenth_fibre(e8)
    main_surfaces_twenty_stacks()
    main_anomaly_nineteen_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["hexadecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_30_at_least_59744289346569734158291631920"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["twenty_stack_key_p23_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI18-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_TWENTIETH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_twentieth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.63 "
                 f"twentieth pass over A1-A5: A2 hexadecuple-profile substep closed and "
                 f"distinguishing (sum of sixteenth powers 7940718454998275082677352701020215642685920 for D16+ vs "
                 f"7940718454998275068911810657288835395748320 for E8+E8; first-coordinate projections 33 vs 65 values, "
                 f"first-two-coordinate supports 1089 vs 2113); A1 separated further "
                 f"(fibre over Q4 - 30 has at least 59744289346569734158291631920 sign configurations); "
                 f"A3 sharpness extended to twenty stacks ((p2, p3) alone injective over "
                 f"all 77 twenty-part partitions of 32; no pair shares (p2, p3)); A4 separated further (nineteen-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 34 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
