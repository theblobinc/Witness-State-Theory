"""Nineteenth pass over the heterotic / Type I steps A1-A5 (Tier T21.5).

Section 11.6.60 and Proposition 11.6bd.  Section 11.6.57 closed
A2's tetradecuple-profile substep (distinguishing), counted A1's
twelfth quadruple fibre (>= 22,894,455,523,045,125,364,586,640
over Q4 - 26), extended A3's sharpness to eighteen stacks, and
separated A4 (seventeen-sector hyperplane) and A5 (symmetric sums
to degree 30 inversion-blind).  This suite works those forms a
nineteenth time:

  * A2, pentadecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of fifteenth powers of the pair
    multiplicities 16543163447983898466946886457313874412000 for
    D16+ vs 16543163447983898008453902938338759803360 for E8+E8
    (D16+ the larger, as at the seventh through fourteenth
    powers); pentadecuple-sum first-coordinate projections take
    31 values for D16+ (central count
    5130167577044841933080976000000000000000) vs 61 values for
    E8+E8 (central count
    2453123087991327361881441421441723006976), totals
    480^15 = 16543163447903718821855232000000000000000 for both;
    first-two-coordinate projection supports 961 vs 1861.
  * A1 separated further, by a thirteenth fibre: the signed
    quadruple sum takes the value Q4 - 28 on at least
    1193146496093523601875638760 distinct sign configurations
    (flip sets whose multiplicities sum to 14: fourteen 1s; one 2
    with twelve 1s; two 2s with ten 1s; three 2s with eight 1s;
    four 2s with six 1s; five 2s with four 1s; six 2s with two
    1s; seven 2s).
  * A3 sharpness EXTENDED to nineteen stacks, and SHARPENED in
    kind: over ALL 101 nineteen-part partitions of 32, the key
    (p2, p3) ALONE is injective -- no pair shares even (p2, p3),
    where eighteen stacks still had exactly one such pair; the
    key therefore terminates at p3, sixteen orders earlier than
    Newton's general bound for nineteen parts (p19).
  * A4 separated further: eighteen-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 18).
  * A5 separated further: p31 and p32 are functions of (S, P)
    alone (explicit formulas in Section 11.6.60), hence
    inversion-invariant like p2..p30; the symmetric algebra
    at every degree 2..32 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI19-v1": accepted only with
status "nineteenth-pass-pentadecuple-profile-distinguishes-thirteenth-fibre-counted",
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

def main_pentadecuple_profile():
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
    ok(16543163447983898466946886457313874412000 > 16543163447983898008453902938338759803360)
    for roots, P, expected, nvals in (
            (d16, Pd, {-30: 14348907000000000000000, -28: 3013270470000000000000000, -26: 295515739665000000000000000, -24: 17957083154220000000000000000, -22: 756266102654895000000000000000, -20: 23389964210803554000000000000000, -18: 549042984696920805000000000000000, -16: 9966309311011730040000000000000000, -14: 141175459308254982975000000000000000, -12: 1562713347373584235830000000000000000, -10: 13437378128416268543517000000000000000, -8: 88493949934907642454420000000000000000, -6: 435367396576929445693155000000000000000, -4: 1535908900384175532749730000000000000000, -2: 3631575882081546067104945000000000000000, 0: 5130167577044841933080976000000000000000, 2: 3631575882081546067104945000000000000000, 4: 1535908900384175532749730000000000000000, 6: 435367396576929445693155000000000000000, 8: 88493949934907642454420000000000000000, 10: 13437378128416268543517000000000000000, 12: 1562713347373584235830000000000000000, 14: 141175459308254982975000000000000000, 16: 9966309311011730040000000000000000, 18: 549042984696920805000000000000000, 20: 23389964210803554000000000000000, 22: 756266102654895000000000000000, 24: 17957083154220000000000000000, 26: 295515739665000000000000000, 28: 3013270470000000000000000, 30: 14348907000000000000000}, 31),
            (ee, Pe, {-30: 155568095557812224, -29: 10667526552535695360, -28: 395365202853354209280, -27: 10229142008971966545920, -26: 204873296699076942397440, -25: 3354459879797453657997312, -24: 46434808865812238971043840, -23: 555748217540089406155653120, -22: 5842573206053350927480750080, -21: 54582481987755229031521320960, -20: 457087280547188177482997366784, -19: 3453861790578804392601767116800, -18: 23667414453141358343807776358400, -17: 147631671199841864801966987673600, -16: 840616221209095258358562599731200, -15: 4377664817330869983331566716190720, -14: 20875038642311325675233284524441600, -13: 91194843536338000905040195407052800, -12: 364931383351614431989653000000307200, -11: 1336646074912007358694540564522598400, -10: 4474828595408516078527657903285370880, -9: 13664497233660320735651178995043532800, -8: 37954663745007657346809059532187238400, -7: 95555730357898082991687261516831129600, -6: 217108709071866223229526499324519219200, -5: 442845315852993469660308356776923758592, -4: 805968894906749153671429258891362631680, -3: 1299733552871633406548124222954945904640, -2: 1843380389943328226025737164866907176960, -1: 2282514556485104330318651470875690270720, 0: 2453123087991327361881441421441723006976, 1: 2282514556485104330318651470875690270720, 2: 1843380389943328226025737164866907176960, 3: 1299733552871633406548124222954945904640, 4: 805968894906749153671429258891362631680, 5: 442845315852993469660308356776923758592, 6: 217108709071866223229526499324519219200, 7: 95555730357898082991687261516831129600, 8: 37954663745007657346809059532187238400, 9: 13664497233660320735651178995043532800, 10: 4474828595408516078527657903285370880, 11: 1336646074912007358694540564522598400, 12: 364931383351614431989653000000307200, 13: 91194843536338000905040195407052800, 14: 20875038642311325675233284524441600, 15: 4377664817330869983331566716190720, 16: 840616221209095258358562599731200, 17: 147631671199841864801966987673600, 18: 23667414453141358343807776358400, 19: 3453861790578804392601767116800, 20: 457087280547188177482997366784, 21: 54582481987755229031521320960, 22: 5842573206053350927480750080, 23: 555748217540089406155653120, 24: 46434808865812238971043840, 25: 3354459879797453657997312, 26: 204873296699076942397440, 27: 10229142008971966545920, 28: 395365202853354209280, 29: 10667526552535695360, 30: 155568095557812224}, 61)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(13):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 16543163447903718821855232000000000000000)
    for roots, expected_support in ((d16, 961), (ee, 1861)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(13):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 16543163447903718821855232000000000000000)
    return e8


def main_cocycle_thirteenth_fibre(e8):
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
    fibre = comb(classes[2], 0) * comb(classes[1], 14) + comb(classes[2], 1) * comb(classes[1], 12) + comb(classes[2], 2) * comb(classes[1], 10) + comb(classes[2], 3) * comb(classes[1], 8) + comb(classes[2], 4) * comb(classes[1], 6) + comb(classes[2], 5) * comb(classes[1], 4) + comb(classes[2], 6) * comb(classes[1], 2) + comb(classes[2], 7) * comb(classes[1], 0)
    ok(fibre == 16394633958895724110440 + 774839366144517598579200 + 13048459691411948974410240 + 98155620988129069815340800 + 338667677433785707705555200 + 492283330039705528532113920 + 234507908346042753459878400 + 15692265594345180065650560 == 1193146496093523601875638760)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(14)}) == 1260720 - 28)
    ok(qsum({twos[i] for i in range(1)} | {ones[i] for i in range(12)}) == 1260720 - 28)
    ok(qsum({twos[i] for i in range(2)} | {ones[i] for i in range(10)}) == 1260720 - 28)
    ok(qsum({twos[i] for i in range(3)} | {ones[i] for i in range(8)}) == 1260720 - 28)
    ok(qsum({twos[i] for i in range(4)} | {ones[i] for i in range(6)}) == 1260720 - 28)
    ok(qsum({twos[i] for i in range(5)} | {ones[i] for i in range(4)}) == 1260720 - 28)
    ok(qsum({twos[i] for i in range(6)} | {ones[i] for i in range(2)}) == 1260720 - 28)
    ok(qsum({twos[i] for i in range(7)}) == 1260720 - 28)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(13)}) == 1260720 - 26)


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

def main_surfaces_nineteen_stacks():
    parts = list(gen_partitions(32, 19))
    ok(len(parts) == 101)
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
    ok(len(seen23) == 101)
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 14),
                 (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3, 3, 4, 6),
                 (1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2)]:
        ok(tuple(sorted(part)) in parts)
        ps = [sum(F(n) ** k for n in part) for k in range(1, 20)]
        e = [F(1)]
        for k in range(1, 20):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 20):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (19 - k) for k in range(20))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)


def main_anomaly_eighteen_sector():
    for c in (tuple(F(i) for i in range(1, 19)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2), F(1), F(2), F(1), F(3)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3), F(-1), F(1), F(2), F(-1))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:17]) + (c[17] - 17,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 16,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1), F(2), F(1), F(1), F(-1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3), F(-1), F(1), F(2), F(1))):
            kk = tuple(c[i] + t[i] for i in range(17)) + (c[17] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:17]) + (c[17],)) != 0)


def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 31 + ti ** 31 == S ** 31 - 31 * P * S ** 29 + 434 * P ** 2 * S ** 27 - 3627 * P ** 3 * S ** 25 + 20150 * P ** 4 * S ** 23 - 78430 * P ** 5 * S ** 21 + 219604 * P ** 6 * S ** 19 - 447051 * P ** 7 * S ** 17 + 660858 * P ** 8 * S ** 15 - 700910 * P ** 9 * S ** 13 + 520676 * P ** 10 * S ** 11 - 260338 * P ** 11 * S ** 9 + 82212 * P ** 12 * S ** 7 - 14756 * P ** 13 * S ** 5 + 1240 * P ** 14 * S ** 3 - 31 * P ** 15 * S)
            ok(het ** 32 + ti ** 32 == S ** 32 - 32 * P * S ** 30 + 464 * P ** 2 * S ** 28 - 4032 * P ** 3 * S ** 26 + 23400 * P ** 4 * S ** 24 - 95680 * P ** 5 * S ** 22 + 283360 * P ** 6 * S ** 20 - 615296 * P ** 7 * S ** 18 + 980628 * P ** 8 * S ** 16 - 1136960 * P ** 9 * S ** 14 + 940576 * P ** 10 * S ** 12 - 537472 * P ** 11 * S ** 10 + 201552 * P ** 12 * S ** 8 - 45696 * P ** 13 * S ** 6 + 5440 * P ** 14 * S ** 4 - 256 * P ** 15 * S ** 2 + 2 * P ** 16)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 31 + ti2 ** 31 == het ** 31 + ti ** 31)
            ok(het2 ** 32 + ti2 ** 32 == het ** 32 + ti ** 32)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)


STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-thirteenth-fibre-at-least-1193146496093523601875638760",
    "A2_current_correlators": "pentadecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p3-nineteen-stacks-full-open",
    "A4_anomaly_descent": "open-separated-eighteen-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-32-inversion-blind",
}
FACTS = {
    "pentadecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_fifteenth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_28_at_least_1193146496093523601875638760": True,
    "nineteen_stack_key_p23_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI19-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "nineteenth-pass-pentadecuple-profile-distinguishes-thirteenth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI19-v1",
            "status": "nineteenth-pass-pentadecuple-profile-distinguishes-thirteenth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_pentadecuple_profile()
    main_cocycle_thirteenth_fibre(e8)
    main_surfaces_nineteen_stacks()
    main_anomaly_eighteen_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["pentadecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_28_at_least_1193146496093523601875638760"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["nineteen_stack_key_p23_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI18-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_NINETEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_nineteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.60 "
                 f"nineteenth pass over A1-A5: A2 pentadecuple-profile substep closed and "
                 f"distinguishing (sum of fifteenth powers 16543163447983898466946886457313874412000 for D16+ vs "
                 f"16543163447983898008453902938338759803360 for E8+E8; first-coordinate projections 31 vs 61 values, "
                 f"first-two-coordinate supports 961 vs 1861); A1 separated further "
                 f"(fibre over Q4 - 28 has at least 1193146496093523601875638760 sign configurations); "
                 f"A3 sharpness extended to nineteen stacks ((p2, p3) alone injective over "
                 f"all 101 nineteen-part partitions of 32; no pair shares (p2, p3)); A4 separated further (eighteen-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 32 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
