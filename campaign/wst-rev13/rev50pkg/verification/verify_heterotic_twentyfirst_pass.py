"""Twenty-first pass over the heterotic / Type I steps A1-A5 (Tier T23.5).

Section 11.6.6 and Proposition 11.6f (consolidated form).  The
twentieth pass closed A2's hexadecuple-profile substep
(distinguishing through the sixteenth power), counted A1's
fourteenth quadruple fibre (>= 59,744,289,346,569,734,158,291,631,920
over Q4 - 30), extended A3's sharpness to twenty stacks ((p2, p3)
alone injective), and separated A4 (nineteen-sector hyperplane)
and A5 (symmetric sums to degree 34 inversion-blind).  This suite
works the separated remainder of Section 11.6.6 a twenty-first time:

  * A2, heptadecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of seventeenth powers of the pair
    multiplicities 3811544858397268258895759845069596003171041760 for
    D16+ vs 3811544858397268258482643045594562398456381920 for E8+E8
    (D16+ the larger, as at the seventh through sixteenth powers);
    heptadecuple-sum first-coordinate projections take 35 values for
    D16+ (central count
    1099991922706992270216068665200000000000000000) vs 69 values for
    E8+E8 (central count
    529599528225681114666990253749344600103321600), totals
    480^17 = 3811544858397016816555445452800000000000000000 for both;
    first-two-coordinate projection supports 1225 vs 2381.
  * A1 separated further, by a fifteenth fibre: the signed
    quadruple sum takes the value Q4 - 32 on at least
    2882383679555623717930195283715 distinct sign configurations
    (flip sets whose multiplicities sum to 16: sixteen 1s; one 2
    with fourteen 1s; two 2s with twelve 1s; three 2s with ten 1s;
    four 2s with eight 1s; five 2s with six 1s; six 2s with four
    1s; seven 2s with two 1s; eight 2s; one 14 with one 2; or one
    14 with two 1s).
  * A3 sharpness EXTENDED to twenty-one stacks: over ALL 56
    twenty-one-part partitions of 32, the key (p2, p3) ALONE remains
    injective -- no pair shares even (p2, p3), as at twenty stacks;
    the key therefore still terminates at p3, eighteen orders
    earlier than Newton's general bound for twenty-one parts
    (p21).
  * A4 separated further: twenty-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 20).
  * A5 separated further: p35 and p36 are functions of (S, P)
    alone (explicit formulas checked below), hence
    inversion-invariant like p2..p34; the symmetric algebra
    at every degree 2..36 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI21-v1": accepted only with
status "twentyfirst-pass-heptadecuple-profile-distinguishes-fifteenth-fibre-counted",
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

TOTAL17 = 3811544858397016816555445452800000000000000000

def main_heptadecuple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    ok(sum(v ** 16 for v in Pd.values()) == 7940718454998275082677352701020215642685920)
    ok(sum(v ** 16 for v in Pe.values()) == 7940718454998275068911810657288835395748320)
    ok(sum(v ** 17 for v in Pd.values()) == 3811544858397268258895759845069596003171041760)
    ok(sum(v ** 17 for v in Pe.values()) == 3811544858397268258482643045594562398456381920)
    ok(3811544858397268258895759845069596003171041760 > 3811544858397268258482643045594562398456381920)
    ok(TOTAL17 == 480 ** 17)
    for roots, P, expected, nvals in (
            (d16, Pd, {-34: 12914016300000000000000000, -32: 3073535879400000000000000000, -30: 344455556769900000000000000000, -28: 24145697868566400000000000000000, -26: 1185894840013912800000000000000000, -24: 43316275503291537600000000000000000, -22: 1218785188292232616800000000000000000, -20: 26992727283799896796800000000000000000, -18: 476638475625521008102800000000000000000, -16: 6753916840608693803829600000000000000000, -14: 76883128651443725223958800000000000000000, -12: 700308593532427492458518400000000000000000, -10: 5055926412029879897657546400000000000000000, -8: 28463226653333648089428782400000000000000000, -6: 121797933832238689339748416800000000000000000, -4: 380882732044935437476495862400000000000000000, -2: 818792198368935377258553280200000000000000000, 0: 1099991922706992270216068665200000000000000000, 2: 818792198368935377258553280200000000000000000, 4: 380882732044935437476495862400000000000000000, 6: 121797933832238689339748416800000000000000000, 8: 28463226653333648089428782400000000000000000, 10: 5055926412029879897657546400000000000000000, 12: 700308593532427492458518400000000000000000, 14: 76883128651443725223958800000000000000000, 16: 6753916840608693803829600000000000000000, 18: 476638475625521008102800000000000000000, 20: 26992727283799896796800000000000000000, 22: 1218785188292232616800000000000000000, 24: 43316275503291537600000000000000000, 26: 1185894840013912800000000000000000, 28: 24145697868566400000000000000000, 30: 344455556769900000000000000000, 32: 3073535879400000000000000000, 34: 12914016300000000000000000}, 35),
            (ee, Pe, {-34: 30491346729331195904, -33: 2369613231536595795968, -32: 98656308023706662469632, -31: 2860606765001719410589696, -30: 64171143805970262468198400, -29: 1177627641048829336483790848, -28: 18298101053931322245189206016, -27: 246351861326397565514110992384, -26: 2921339260091583038028279447552, -25: 30885037264371468321925837619200, -24: 293800789996997394466948683661312, -23: 2532736791515639650457111498850304, -22: 19896659381570028581855977297412096, -21: 143062252122029933062173031386841088, -20: 944743352259328704004403418261094400, -19: 5745092727848147845263085981774381056, -18: 32235871294289913507846379707736522752, -17: 167131078940133638737319437536589774848, -16: 801390956379241907593149069610051436544, -15: 3555414180816756887360733164813156352000, -14: 14594509445719353651095822115247407759360, -13: 55404885698733118702237898803680242565120, -12: 194349045515212653292947184711962596474880, -11: 629093803933364409281324548698713767280640, -10: 1875720116493529334526140433405704798208000, -9: 5139816995129744826939177970384812273303552, -8: 12907263071134592479737987531923238036701184, -7: 29605016631226584431042241475818981599215616, -6: 61776822214417752892114091295712057515573248, -5: 116746516319101600509738050700061575426867200, -4: 198799033531307753559423309802013737105752064, -3: 303357885679362980610473818832333103733669888, -2: 412520083270612975721703424868135698110349312, -1: 497346501984544275157418112744064046528987136, 0: 529599528225681114666990253749344600103321600, 1: 497346501984544275157418112744064046528987136, 2: 412520083270612975721703424868135698110349312, 3: 303357885679362980610473818832333103733669888, 4: 198799033531307753559423309802013737105752064, 5: 116746516319101600509738050700061575426867200, 6: 61776822214417752892114091295712057515573248, 7: 29605016631226584431042241475818981599215616, 8: 12907263071134592479737987531923238036701184, 9: 5139816995129744826939177970384812273303552, 10: 1875720116493529334526140433405704798208000, 11: 629093803933364409281324548698713767280640, 12: 194349045515212653292947184711962596474880, 13: 55404885698733118702237898803680242565120, 14: 14594509445719353651095822115247407759360, 15: 3555414180816756887360733164813156352000, 16: 801390956379241907593149069610051436544, 17: 167131078940133638737319437536589774848, 18: 32235871294289913507846379707736522752, 19: 5745092727848147845263085981774381056, 20: 944743352259328704004403418261094400, 21: 143062252122029933062173031386841088, 22: 19896659381570028581855977297412096, 23: 2532736791515639650457111498850304, 24: 293800789996997394466948683661312, 25: 30885037264371468321925837619200, 26: 2921339260091583038028279447552, 27: 246351861326397565514110992384, 28: 18298101053931322245189206016, 29: 1177627641048829336483790848, 30: 64171143805970262468198400, 31: 2860606765001719410589696, 32: 98656308023706662469632, 33: 2369613231536595795968, 34: 30491346729331195904}, 69)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(15):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == TOTAL17)
    for roots, expected_support in ((d16, 1225), (ee, 2381)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(15):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == TOTAL17)
    return e8


def main_cocycle_fifteenth_fibre(e8):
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
    fibre = (comb(classes[2], 0) * comb(classes[1], 16)
             + comb(classes[2], 1) * comb(classes[1], 14)
             + comb(classes[2], 2) * comb(classes[1], 12)
             + comb(classes[2], 3) * comb(classes[1], 10)
             + comb(classes[2], 4) * comb(classes[1], 8)
             + comb(classes[2], 5) * comb(classes[1], 6)
             + comb(classes[2], 6) * comb(classes[1], 4)
             + comb(classes[2], 7) * comb(classes[1], 2)
             + comb(classes[2], 8) * comb(classes[1], 0)
             + comb(classes[14], 1) * comb(classes[2], 1)
             + comb(classes[14], 1) * comb(classes[1], 2))
    ok(fibre == 3473613070041031545899475 + 220343880407558532044313600 + 5206533120808086003652934400 + 58448400444397923439374935040 + 329729269804372577777183582400 + 910067782800068953746367933440 + 1102304423180573962638158419200 + 450054177245819764282858060800 + 26349275466104850477735496560 + 406425600 + 867283200 == 2882383679555623717930195283715)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    fourteens = [pr for pr, m in mult.items() if m == 14]
    ok(len(ones) == 240 and len(twos) == 13440 and len(fourteens) == 30240)
    ok(qsum(set()) == 1260720)
    for k in range(9):
        ok(qsum({twos[i] for i in range(k)} | {ones[i] for i in range(16 - 2 * k)}) == 1260720 - 32)
    ok(qsum({fourteens[0], twos[0]}) == 1260720 - 32)
    ok(qsum({fourteens[0], ones[0], ones[1]}) == 1260720 - 32)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(15)}) == 1260720 - 30)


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

def main_surfaces_twentyone_stacks():
    parts = list(gen_partitions(32, 21))
    ok(len(parts) == 56)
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
    ok(len(seen23) == 56)
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 12),
                 (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 11),
                 (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 8)]:
        part = tuple(sorted(part))
        ok(len(part) == 21 and sum(part) == 32)
        ok(part in parts)
        ps = [sum(F(n) ** k for n in part) for k in range(1, 22)]
        e = [F(1)]
        for k in range(1, 22):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 22):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (21 - k) for k in range(22))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)


def main_anomaly_twenty_sector():
    for c in (tuple(F(i) for i in range(1, 21)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2), F(1), F(2), F(1), F(3), F(2), F(-1)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3), F(-1), F(1), F(2), F(-1), F(1), F(2))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:19]) + (c[19] - 19,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 18,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1), F(2), F(1), F(1), F(-1), F(1), F(-1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3), F(-1), F(1), F(2), F(1), F(-1), F(2))):
            kk = tuple(c[i] + t[i] for i in range(19)) + (c[19] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:19]) + (c[19],)) != 0)


def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 35 + ti ** 35 == S ** 35 - 35 * P * S ** 33 + 560 * P ** 2 * S ** 31 - 5425 * P ** 3 * S ** 29 + 35525 * P ** 4 * S ** 27 - 166257 * P ** 5 * S ** 25 + 573300 * P ** 6 * S ** 23 - 1480050 * P ** 7 * S ** 21 + 2877875 * P ** 8 * S ** 19 - 4206125 * P ** 9 * S ** 17 + 4576264 * P ** 10 * S ** 15 - 3640210 * P ** 11 * S ** 13 + 2057510 * P ** 12 * S ** 11 - 791350 * P ** 13 * S ** 9 + 193800 * P ** 14 * S ** 7 - 27132 * P ** 15 * S ** 5 + 1785 * P ** 16 * S ** 3 - 35 * P ** 17 * S)
            ok(het ** 36 + ti ** 36 == S ** 36 - 36 * P * S ** 34 + 594 * P ** 2 * S ** 32 - 5952 * P ** 3 * S ** 30 + 40455 * P ** 4 * S ** 28 - 197316 * P ** 5 * S ** 26 + 712530 * P ** 6 * S ** 24 - 1937520 * P ** 7 * S ** 22 + 3996135 * P ** 8 * S ** 20 - 6249100 * P ** 9 * S ** 18 + 7354710 * P ** 10 * S ** 16 - 6418656 * P ** 11 * S ** 14 + 4056234 * P ** 12 * S ** 12 - 1790712 * P ** 13 * S ** 10 + 523260 * P ** 14 * S ** 8 - 93024 * P ** 15 * S ** 6 + 8721 * P ** 16 * S ** 4 - 324 * P ** 17 * S ** 2 + 2 * P ** 18)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 35 + ti2 ** 35 == het ** 35 + ti ** 35)
            ok(het2 ** 36 + ti2 ** 36 == het ** 36 + ti ** 36)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)


STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-fifteenth-fibre-at-least-2882383679555623717930195283715",
    "A2_current_correlators": "heptadecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p3-twentyone-stacks-full-open",
    "A4_anomaly_descent": "open-separated-twenty-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-36-inversion-blind",
}
FACTS = {
    "heptadecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_seventeenth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_32_at_least_2882383679555623717930195283715": True,
    "twentyone_stack_key_p23_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI21-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twentyfirst-pass-heptadecuple-profile-distinguishes-fifteenth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI21-v1",
            "status": "twentyfirst-pass-heptadecuple-profile-distinguishes-fifteenth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_heptadecuple_profile()
    main_cocycle_fifteenth_fibre(e8)
    main_surfaces_twentyone_stacks()
    main_anomaly_twenty_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["heptadecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_32_at_least_2882383679555623717930195283715"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["twentyone_stack_key_p23_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI20-v1"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_TWENTYFIRST_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_twentyfirst_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.6 "
                 f"twenty-first pass over A1-A5: A2 heptadecuple-profile substep closed and "
                 f"distinguishing (sum of seventeenth powers 3811544858397268258895759845069596003171041760 for D16+ vs "
                 f"3811544858397268258482643045594562398456381920 for E8+E8; first-coordinate projections 35 vs 69 values, "
                 f"first-two-coordinate supports 1225 vs 2381); A1 separated further "
                 f"(fibre over Q4 - 32 has at least 2882383679555623717930195283715 sign configurations); "
                 f"A3 sharpness extended to twenty-one stacks ((p2, p3) alone injective over "
                 f"all 56 twenty-one-part partitions of 32; no pair shares (p2, p3)); A4 separated further (twenty-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 36 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
