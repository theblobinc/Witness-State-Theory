"""Twenty-third pass over the heterotic / Type I steps A1-A5 (Tier T25.5).

Section 11.6.6 and Proposition 11.6f (consolidated form).  The
twenty-second pass closed A2's octadecuple-profile substep
(distinguishing through the eighteenth power), counted A1's
sixteenth quadruple fibre (>= 134295629790539215984332770912160
over Q4 - 34), extended A3's sharpness to twenty-two stacks ((p2, p3)
alone injective), and separated A4 (twenty-one-sector hyperplane)
and A5 (symmetric sums to degree 38 inversion-blind).  This suite
works the separated remainder of Section 11.6.6 a twenty-third time:

  * A2, nonadecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of nineteenth powers of the pair
    multiplicities 878179935374673463056629834563451849659031822008800 for
    D16+ vs 878179935374673463056257936711627207762743111188960 for E8+E8
    (D16+ the larger, as at the seventh through eighteenth powers);
    nonadecuple-sum first-coordinate projections take 39 values for
    D16+ (central count
    237971276341861249353792214013040000000000000000000) vs 77 values for
    E8+E8 (central count
    115205013345460967312914501176758639579954486968320), totals
    480^19 = 878179935374672674534374632325120000000000000000000 for both;
    first-two-coordinate projection supports 1521 vs 2965.
  * A1 separated further, by a seventeenth fibre: the signed
    quadruple sum takes the value Q4 - 36 on at least
    6055536087422849631533572804018480 distinct sign configurations
    (flip sets whose multiplicities sum to 18: eighteen 1s; one 2
    with sixteen 1s; two 2s with fourteen 1s; three 2s with twelve
    1s; four 2s with ten 1s; five 2s with eight 1s; six 2s with
    six 1s; seven 2s with four 1s; eight 2s with two 1s; nine 2s;
    one 14 with two 2s; one 14 with one 2 and two 1s; or one 14
    with four 1s).
  * A3 sharpness EXTENDED to twenty-three stacks: over ALL 30
    twenty-three-part partitions of 32, the key (p2, p3) ALONE remains
    injective -- no pair shares even (p2, p3), as at twenty-two stacks;
    the key therefore still terminates at p3, twenty orders
    earlier than Newton's general bound for twenty-three parts
    (p23).
  * A4 separated further: twenty-two-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 22).
  * A5 separated further: p39 and p40 are functions of (S, P)
    alone (explicit formulas checked below), hence
    inversion-invariant like p2..p38; the symmetric algebra
    at every degree 2..40 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI23-v1": accepted only with
status "twentythird-pass-nonadecuple-profile-distinguishes-seventeenth-fibre-counted",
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

TOTAL19 = 878179935374672674534374632325120000000000000000000

def main_nonadecuple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    ok(sum(v ** 18 for v in Pd.values()) == 1829541532030582152706926961724852159930915881440)
    ok(sum(v ** 18 for v in Pe.values()) == 1829541532030582152694531350190544923958559375840)
    ok(sum(v ** 19 for v in Pd.values()) == 878179935374673463056629834563451849659031822008800)
    ok(sum(v ** 19 for v in Pe.values()) == 878179935374673463056257936711627207762743111188960)
    ok(878179935374673463056629834563451849659031822008800 > 878179935374673463056257936711627207762743111188960)
    ok(TOTAL19 == 480 ** 19)
    for roots, P, expected, nvals in (
            (d16, Pd, {-38: 11622614670000000000000000000, -36: 3091615502220000000000000000000, -34: 389764382958450000000000000000000, -32: 30959437639231080000000000000000000, -30: 1737236387243566530000000000000000000, -28: 73180644327704411820000000000000000000, -26: 2400412054232724329790000000000000000000, -24: 62755707876167153373120000000000000000000, -22: 1327471513616441118154680000000000000000000, -20: 22930671115677012661154160000000000000000000, -18: 325011810160327500610622280000000000000000000, -16: 3783316140232354404010170720000000000000000000, -14: 36069311532542738605519712040000000000000000000, -12: 279764774305804765557631260720000000000000000000, -10: 1745574510109550822184609886680000000000000000000, -8: 8612289004354245112790898239040000000000000000000, -6: 32761373280404184128045058666660000000000000000000, -4: 92591783816301374763063713146920000000000000000000, -2: 184073342168073919121265292154460000000000000000000, 0: 237971276341861249353792214013040000000000000000000, 2: 184073342168073919121265292154460000000000000000000, 4: 92591783816301374763063713146920000000000000000000, 6: 32761373280404184128045058666660000000000000000000, 8: 8612289004354245112790898239040000000000000000000, 10: 1745574510109550822184609886680000000000000000000, 12: 279764774305804765557631260720000000000000000000, 14: 36069311532542738605519712040000000000000000000, 16: 3783316140232354404010170720000000000000000000, 18: 325011810160327500610622280000000000000000000, 20: 22930671115677012661154160000000000000000000, 22: 1327471513616441118154680000000000000000000, 24: 62755707876167153373120000000000000000000, 26: 2400412054232724329790000000000000000000, 28: 73180644327704411820000000000000000000, 30: 1737236387243566530000000000000000000, 32: 30959437639231080000000000000000000, 34: 389764382958450000000000000000000, 36: 3091615502220000000000000000000, 38: 11622614670000000000000000000}, 39),
            (ee, Pe, {-38: 5976303958948914397184, -37: 519084686720134279069696, -36: 23984493337291918698086400, -35: 769993274576591021922058240, -34: 19108839317093204090067353600, -33: 388016856193947740141015531520, -32: 6676809782844167195500782551040, -31: 99687613080022793556554101555200, -30: 1313355647155633205029444205936640, -29: 15460663152853768734941054291148800, -28: 164187035311588764046293116570828800, -27: 1584773408229899395283889282833448960, -26: 13986037149655361298680056047665152000, -25: 113394061112612074775146994281050275840, -24: 847851929338757816997100932846059520000, -23: 5864411634252652171941285013580477890560, -22: 37616228331634225657485969122329047859200, -21: 224189972309101347369207829448895548620800, -20: 1243350261710281364179167649998550744432640, -19: 6423594657964073488299390381762337256243200, -18: 30937263059973197995351666533723349387837440, -17: 138953221254914053470022818549291918945157120, -16: 582051585927961256675277922047435179923865600, -15: 2273248154152080461887850880164271961134858240, -14: 8273234910708212865430473818666244160251494400, -13: 28032401115992571325604982203698209087006179328, -12: 88322995903372999900205466207569472541050273792, -11: 258369295231868242705465826029340556713472819200, -10: 700377554627923592825695760666251791227441643520, -9: 1755316884260603830697460709542037111303883980800, -8: 4056465750107700273889327673269963219073876623360, -7: 8617267798033611936120160450449808886538457579520, -6: 16768926626549803263324935816601212379775343001600, -5: 29776596836970517207605767680729685533536257310720, -4: 48047185199757402025162986127464909513694013030400, -3: 70146837549726515659674439491349177219065839616000, -2: 92272424427593321885307983338651010045391515156480, -1: 108960031333999587162175785784877835565429424128000, 0: 115205013345460967312914501176758639579954486968320, 1: 108960031333999587162175785784877835565429424128000, 2: 92272424427593321885307983338651010045391515156480, 3: 70146837549726515659674439491349177219065839616000, 4: 48047185199757402025162986127464909513694013030400, 5: 29776596836970517207605767680729685533536257310720, 6: 16768926626549803263324935816601212379775343001600, 7: 8617267798033611936120160450449808886538457579520, 8: 4056465750107700273889327673269963219073876623360, 9: 1755316884260603830697460709542037111303883980800, 10: 700377554627923592825695760666251791227441643520, 11: 258369295231868242705465826029340556713472819200, 12: 88322995903372999900205466207569472541050273792, 13: 28032401115992571325604982203698209087006179328, 14: 8273234910708212865430473818666244160251494400, 15: 2273248154152080461887850880164271961134858240, 16: 582051585927961256675277922047435179923865600, 17: 138953221254914053470022818549291918945157120, 18: 30937263059973197995351666533723349387837440, 19: 6423594657964073488299390381762337256243200, 20: 1243350261710281364179167649998550744432640, 21: 224189972309101347369207829448895548620800, 22: 37616228331634225657485969122329047859200, 23: 5864411634252652171941285013580477890560, 24: 847851929338757816997100932846059520000, 25: 113394061112612074775146994281050275840, 26: 13986037149655361298680056047665152000, 27: 1584773408229899395283889282833448960, 28: 164187035311588764046293116570828800, 29: 15460663152853768734941054291148800, 30: 1313355647155633205029444205936640, 31: 99687613080022793556554101555200, 32: 6676809782844167195500782551040, 33: 388016856193947740141015531520, 34: 19108839317093204090067353600, 35: 769993274576591021922058240, 36: 23984493337291918698086400, 37: 519084686720134279069696, 38: 5976303958948914397184}, 77)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(17):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == TOTAL19)
    for roots, expected_support in ((d16, 1521), (ee, 2965)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(17):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == TOTAL19)
    return e8


def main_cocycle_seventeenth_fibre(e8):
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
    fibre = (comb(classes[2], 0) * comb(classes[1], 18)
             + comb(classes[2], 1) * comb(classes[1], 16)
             + comb(classes[2], 2) * comb(classes[1], 14)
             + comb(classes[2], 3) * comb(classes[1], 12)
             + comb(classes[2], 4) * comb(classes[1], 10)
             + comb(classes[2], 5) * comb(classes[1], 8)
             + comb(classes[2], 6) * comb(classes[1], 6)
             + comb(classes[2], 7) * comb(classes[1], 4)
             + comb(classes[2], 8) * comb(classes[1], 2)
             + comb(classes[2], 9) * comb(classes[1], 0)
             + comb(classes[14], 1) * comb(classes[2], 2)
             + comb(classes[14], 1) * comb(classes[2], 1) * comb(classes[1], 2)
             + comb(classes[14], 1) * comb(classes[1], 4))
    ok(fibre == 567038954492449698629969200 + 46685359661351463976888944000 + 1480600704398589556071765235200 + 23321797359139686572362710822400 + 196342789192843724313720250533120 + 886048493818309991002847722625280 + 2037793443653154398930408864294400 + 2115479660143975802011574314790400 + 755697220367887111701454041340800 + 39324829784524483512993687754880 + 2730976819200 + 11656286208000 + 4076664681600 == 6055536087422849631533572804018480)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    fourteens = [pr for pr, m in mult.items() if m == 14]
    ok(len(ones) == 240 and len(twos) == 13440 and len(fourteens) == 30240)
    ok(qsum(set()) == 1260720)
    for k in range(10):
        ok(qsum({twos[i] for i in range(k)} | {ones[i] for i in range(18 - 2 * k)}) == 1260720 - 36)
    ok(qsum({fourteens[0], twos[0], twos[1]}) == 1260720 - 36)
    ok(qsum({fourteens[0], twos[0], ones[0], ones[1]}) == 1260720 - 36)
    ok(qsum({fourteens[0], ones[0], ones[1], ones[2], ones[3]}) == 1260720 - 36)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(16)}) == 1260720 - 32)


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

def main_surfaces_twentythree_stacks():
    parts = list(gen_partitions(32, 23))
    ok(len(parts) == 30)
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
    ok(len(seen23) == 30)
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 6),
                 (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 5, 5),
                 (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 6)]:
        part = tuple(sorted(part))
        ok(len(part) == 23 and sum(part) == 32)
        ok(part in parts)
        ps = [sum(F(n) ** k for n in part) for k in range(1, 24)]
        e = [F(1)]
        for k in range(1, 24):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 24):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (23 - k) for k in range(24))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)


def main_anomaly_twentytwo_sector():
    for c in (tuple(F(i) for i in range(1, 23)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2), F(1), F(2), F(1), F(3), F(2), F(-1), F(2), F(3)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3), F(-1), F(1), F(2), F(-1), F(1), F(2), F(-1), F(2))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:21]) + (c[21] - 21,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 20,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1), F(2), F(1), F(1), F(-1), F(1), F(-1), F(1), F(1)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3), F(-1), F(1), F(2), F(1), F(-1), F(2), F(-1), F(2))):
            kk = tuple(c[i] + t[i] for i in range(21)) + (c[21] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:21]) + (c[21],)) != 0)


def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 39 + ti ** 39 == S ** 39 - 39 * P ** 1 * S ** 37 + 702 * P ** 2 * S ** 35 - 7735 * P ** 3 * S ** 33 + 58344 * P ** 4 * S ** 31 - 319176 * P ** 5 * S ** 29 + 1308944 * P ** 6 * S ** 27 - 4102137 * P ** 7 * S ** 25 + 9924525 * P ** 8 * S ** 23 - 18599295 * P ** 9 * S ** 21 + 26936910 * P ** 10 * S ** 19 - 29910465 * P ** 11 * S ** 17 + 25110020 * P ** 12 * S ** 15 - 15600900 * P ** 13 * S ** 13 + 6953544 * P ** 14 * S ** 11 - 2124694 * P ** 15 * S ** 9 + 415701 * P ** 16 * S ** 7 - 46683 * P ** 17 * S ** 5 + 2470 * P ** 18 * S ** 3 - 39 * P ** 19 * S ** 1)
            ok(het ** 40 + ti ** 40 == S ** 40 - 40 * P ** 1 * S ** 38 + 740 * P ** 2 * S ** 36 - 8400 * P ** 3 * S ** 34 + 65450 * P ** 4 * S ** 32 - 371008 * P ** 5 * S ** 30 + 1582240 * P ** 6 * S ** 28 - 5178240 * P ** 7 * S ** 26 + 13147875 * P ** 8 * S ** 24 - 26013000 * P ** 9 * S ** 22 + 40060020 * P ** 10 * S ** 20 - 47720400 * P ** 11 * S ** 18 + 43459650 * P ** 12 * S ** 16 - 29716000 * P ** 13 * S ** 14 + 14858000 * P ** 14 * S ** 12 - 5230016 * P ** 15 * S ** 10 + 1225785 * P ** 16 * S ** 8 - 175560 * P ** 17 * S ** 6 + 13300 * P ** 18 * S ** 4 - 400 * P ** 19 * S ** 2 + 2 * P ** 20)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 39 + ti2 ** 39 == het ** 39 + ti ** 39)
            ok(het2 ** 40 + ti2 ** 40 == het ** 40 + ti ** 40)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)


STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-seventeenth-fibre-at-least-6055536087422849631533572804018480",
    "A2_current_correlators": "nonadecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p3-twentythree-stacks-full-open",
    "A4_anomaly_descent": "open-separated-twentytwo-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-40-inversion-blind",
}
FACTS = {
    "nonadecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_nineteenth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_36_at_least_6055536087422849631533572804018480": True,
    "twentythree_stack_key_p23_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI23-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twentythird-pass-nonadecuple-profile-distinguishes-seventeenth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI23-v1",
            "status": "twentythird-pass-nonadecuple-profile-distinguishes-seventeenth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_nonadecuple_profile()
    main_cocycle_seventeenth_fibre(e8)
    main_surfaces_twentythree_stacks()
    main_anomaly_twentytwo_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["nonadecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_36_at_least_6055536087422849631533572804018480"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["twentythree_stack_key_p23_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI22-v1"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_TWENTYTHIRD_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_twentythird_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.6 "
                 f"twenty-third pass over A1-A5: A2 nonadecuple-profile substep closed and "
                 f"distinguishing (sum of nineteenth powers 878179935374673463056629834563451849659031822008800 for D16+ vs "
                 f"878179935374673463056257936711627207762743111188960 for E8+E8; first-coordinate projections 39 vs 77 values, "
                 f"first-two-coordinate supports 1521 vs 2965); A1 separated further "
                 f"(fibre over Q4 - 36 has at least 6055536087422849631533572804018480 sign configurations); "
                 f"A3 sharpness extended to twenty-three stacks ((p2, p3) alone injective over "
                 f"all 30 twenty-three-part partitions of 32; no pair shares (p2, p3)); A4 separated further (twenty-two-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 40 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
