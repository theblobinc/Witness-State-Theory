"""Twenty-sixth pass over the heterotic / Type I steps A1-A5 (Tier T28.5).

Section 11.6.6 and Proposition 11.6f (consolidated form).  The
twenty-fifth pass closed A2's heneicosuple-profile substep
(distinguishing through the twenty-first power), counted A1's
nineteenth quadruple fibre (>= 11240544657045432526510658084069847672
over Q4 - 40), extended A3's sharpness to twenty-five stacks ((p2, p3)
alone injective), and separated A4 (twenty-four-sector hyperplane)
and A5 (symmetric sums to degree 44 inversion-blind).  This suite
works the separated remainder of Section 11.6.6 a twenty-sixth time:

  * A2, docosuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of twenty-second powers of the pair
    multiplicities 97119675412955800560582628433887897318674661949914333839840 for
    D16+ vs 97119675412955800560582618392019666020075535081446477660640 for E8+E8
    (D16+ the larger, as at the seventh through twenty-first powers);
    docosuple-sum first-coordinate projections take 45 values for
    D16+ (central count 24256818698163581954399761761582332880000000000000000000000) vs 89 values for
    E8+E8 (central count 11815867159785991629297731616773022602360851489946704281600), totals
    480^22 = 97119675412955800422105559338099671040000000000000000000000 for both;
    first-two-coordinate projection supports 2025 vs 3961.
  * A1 separated further, by a twentieth fibre: the signed
    quadruple sum takes the value Q4 - 42 on at least
    464199289577755917616485095856746160800 distinct sign configurations
    (flip sets whose multiplicities sum to 21: twenty-one 1s; one 2
    with nineteen 1s; two 2s with seventeen 1s; three 2s with fifteen
    1s; four 2s with thirteen 1s; five 2s with eleven 1s; six 2s with
    nine 1s; seven 2s with seven 1s; eight 2s with five 1s; nine 2s
    with three 1s; ten 2s with one 1; one 14 with seven 1s; one 14
    with one 2 and five 1s; one 14 with two 2s and three 1s; or one
    14 with three 2s and one 1).
  * A3 sharpness EXTENDED to twenty-six stacks: over ALL 11
    twenty-six-part partitions of 32, the key (p2, p3) ALONE remains
    injective -- no pair shares even (p2, p3), as at twenty-five stacks;
    the key therefore still terminates at p3, twenty-three orders
    earlier than Newton's general bound for twenty-six parts
    (p26).
  * A4 separated further: twenty-five-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 25).
  * A5 separated further: p45 and p46 are functions of (S, P)
    alone (explicit formulas checked below), hence
    inversion-invariant like p2..p44; the symmetric algebra
    at every degree 2..46 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI26-v1": accepted only with
status "twentysixth-pass-docosuple-profile-distinguishes-twentieth-fibre-counted",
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

TOTAL22 = 97119675412955800422105559338099671040000000000000000000000

def main_docosuple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    ok(sum(v ** 21 for v in Pd.values()) == 202332657110324586685524875980602133832408251496902164960)
    ok(sum(v ** 21 for v in Pe.values()) == 202332657110324586685524541254359893281725473768278589920)
    ok(sum(v ** 22 for v in Pd.values()) == 97119675412955800560582628433887897318674661949914333839840)
    ok(sum(v ** 22 for v in Pe.values()) == 97119675412955800560582618392019666020075535081446477660640)
    ok(97119675412955800560582628433887897318674661949914333839840 > 97119675412955800560582618392019666020075535081446477660640)
    ok(TOTAL22 == 480 ** 22)
    for roots, P, expected, nvals in (
            (d16, Pd, {-44: 313810596090000000000000000000000, -42: 96653663595720000000000000000000000, -40: 14214992381684820000000000000000000000, -38: 1328117991468788520000000000000000000000, -36: 88469103852682127190000000000000000000000, -34: 4469733401705223276240000000000000000000000, -32: 177889218959991737472120000000000000000000000, -30: 5717357807100664700218320000000000000000000000, -28: 150925616226452409133723470000000000000000000000, -26: 3310329224360821864901986440000000000000000000000, -24: 60791324101782186614097557700000000000000000000000, -22: 938982179268366919676359929000000000000000000000000, -20: 12222513385565758331253228835650000000000000000000000, -18: 134010637376543251901905531896000000000000000000000000, -16: 1234032909841611000445728595831200000000000000000000000, -14: 9491067710728884857258711614791360000000000000000000000, -12: 60446601434167440376545349757780580000000000000000000000, -10: 314867969651835450146488942146030480000000000000000000000, -8: 1318514595321398324488749763524443880000000000000000000000, -6: 4333592237820940175017115168174298960000000000000000000000, -4: 10814612673341792189371316545747804860000000000000000000000, -2: 19578521942813985032277368689776000480000000000000000000000, 0: 24256818698163581954399761761582332880000000000000000000000, 2: 19578521942813985032277368689776000480000000000000000000000, 4: 10814612673341792189371316545747804860000000000000000000000, 6: 4333592237820940175017115168174298960000000000000000000000, 8: 1318514595321398324488749763524443880000000000000000000000, 10: 314867969651835450146488942146030480000000000000000000000, 12: 60446601434167440376545349757780580000000000000000000000, 14: 9491067710728884857258711614791360000000000000000000000, 16: 1234032909841611000445728595831200000000000000000000000, 18: 134010637376543251901905531896000000000000000000000000, 20: 12222513385565758331253228835650000000000000000000000, 22: 938982179268366919676359929000000000000000000000000, 24: 60791324101782186614097557700000000000000000000000, 26: 3310329224360821864901986440000000000000000000000, 28: 150925616226452409133723470000000000000000000000, 30: 5717357807100664700218320000000000000000000000, 32: 177889218959991737472120000000000000000000000, 34: 4469733401705223276240000000000000000000000, 36: 88469103852682127190000000000000000000000, 38: 1328117991468788520000000000000000000000, 40: 14214992381684820000000000000000000000, 42: 96653663595720000000000000000000000, 44: 313810596090000000000000000000000}, 45),
            (ee, Pe, {-44: 16398978063355821105872896, -43: 1649268650943214008362074112, -42: 87514317790674293318712557568, -41: 3215838259531989714304849936384, -40: 91218487878844519655752261959680, -39: 2116619441870561267833540913922048, -38: 41644585509119626053793746597707776, -37: 711790210573949054910035380114817024, -36: 10753725840911429652077498941153738752, -35: 145481381888600120593355029758471045120, -34: 1780053541135699405411095580179091685376, -33: 19854318120968809064812643501488421732352, -32: 203150416788002025433164380259962603962368, -31: 1916699177986367808794349477508598930079744, -30: 16745475847096343108242056199382857521561600, -29: 135945242727438787233425062162159171346104320, -28: 1028513792994916185067761314441760944884285440, -27: 7269043171987751999893890163042915779461775360, -26: 48086684644150445570995292340909668718587412480, -25: 298232936515423093210586250395923549351260979200, -24: 1736340773371346618473973020400358034563064135680, -23: 9499612683354576246436766121467910676046162165760, -22: 48876528212532286643060344370429090492929057751040, -21: 236617993695147345780358956605962691181127265157120, -20: 1078155423948664912596179375580016870220009413017600, -19: 4624262499942374124523619991547980601286994954289152, -18: 18667371917351203654286931104832919915726611670892544, -17: 70903483842962810435948696077255694389478675831586816, -16: 253262985336609474073300905706646334074945474981265408, -15: 850124320864899943768133612470664448982918077622517760, -14: 2679138082699534186685516758105290739007522660318969856, -13: 7917909347008702083384130796281245647843346634739023872, -12: 21914486291827923428215977301856512577667096724088291328, -11: 56709739771439212772362862370830730122386269834622009344, -10: 136956812949548896898170918554211708460195258322848317440, -9: 308030804143033279888254038825057827458647551805679992832, -8: 643671374126205250845234339970332997707953729337519243264, -7: 1246413757159632189341683887693080115914685398449416830976, -6: 2230284700886304702586737038484295112884929402266827358208, -5: 3676671726239770266077023368921647932003528240897248460800, -4: 5566770203618323318518412986577635476602697225697031618560, -3: 7717593255296785328113172762878657884760082595131707883520, -2: 9769436767025837369738192958128880604303371684830647418880, -1: 11265654493981355332565771062887913961627563260299276451840, 0: 11815867159785991629297731616773022602360851489946704281600, 1: 11265654493981355332565771062887913961627563260299276451840, 2: 9769436767025837369738192958128880604303371684830647418880, 3: 7717593255296785328113172762878657884760082595131707883520, 4: 5566770203618323318518412986577635476602697225697031618560, 5: 3676671726239770266077023368921647932003528240897248460800, 6: 2230284700886304702586737038484295112884929402266827358208, 7: 1246413757159632189341683887693080115914685398449416830976, 8: 643671374126205250845234339970332997707953729337519243264, 9: 308030804143033279888254038825057827458647551805679992832, 10: 136956812949548896898170918554211708460195258322848317440, 11: 56709739771439212772362862370830730122386269834622009344, 12: 21914486291827923428215977301856512577667096724088291328, 13: 7917909347008702083384130796281245647843346634739023872, 14: 2679138082699534186685516758105290739007522660318969856, 15: 850124320864899943768133612470664448982918077622517760, 16: 253262985336609474073300905706646334074945474981265408, 17: 70903483842962810435948696077255694389478675831586816, 18: 18667371917351203654286931104832919915726611670892544, 19: 4624262499942374124523619991547980601286994954289152, 20: 1078155423948664912596179375580016870220009413017600, 21: 236617993695147345780358956605962691181127265157120, 22: 48876528212532286643060344370429090492929057751040, 23: 9499612683354576246436766121467910676046162165760, 24: 1736340773371346618473973020400358034563064135680, 25: 298232936515423093210586250395923549351260979200, 26: 48086684644150445570995292340909668718587412480, 27: 7269043171987751999893890163042915779461775360, 28: 1028513792994916185067761314441760944884285440, 29: 135945242727438787233425062162159171346104320, 30: 16745475847096343108242056199382857521561600, 31: 1916699177986367808794349477508598930079744, 32: 203150416788002025433164380259962603962368, 33: 19854318120968809064812643501488421732352, 34: 1780053541135699405411095580179091685376, 35: 145481381888600120593355029758471045120, 36: 10753725840911429652077498941153738752, 37: 711790210573949054910035380114817024, 38: 41644585509119626053793746597707776, 39: 2116619441870561267833540913922048, 40: 91218487878844519655752261959680, 41: 3215838259531989714304849936384, 42: 87514317790674293318712557568, 43: 1649268650943214008362074112, 44: 16398978063355821105872896}, 89)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(20):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == TOTAL22)
    for roots, expected_support in ((d16, 2025), (ee, 3961)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(20):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == TOTAL22)
    return e8


def main_cocycle_twentieth_fibre(e8):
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
    fibre = (comb(classes[2], 0) * comb(classes[1], 21) + comb(classes[2], 1) * comb(classes[1], 19) + comb(classes[2], 2) * comb(classes[1], 17) + comb(classes[2], 3) * comb(classes[1], 15) + comb(classes[2], 4) * comb(classes[1], 13) + comb(classes[2], 5) * comb(classes[1], 11) + comb(classes[2], 6) * comb(classes[1], 9) + comb(classes[2], 7) * comb(classes[1], 7) + comb(classes[2], 8) * comb(classes[1], 5) + comb(classes[2], 9) * comb(classes[1], 3) + comb(classes[2], 10) * comb(classes[1], 1) + comb(classes[14], 1) * comb(classes[2], 0) * comb(classes[1], 7) + comb(classes[14], 1) * comb(classes[2], 1) * comb(classes[1], 5) + comb(classes[14], 1) * comb(classes[2], 2) * comb(classes[1], 3) + comb(classes[14], 1) * comb(classes[2], 3) * comb(classes[1], 1))
    ok(fibre == 464199289577755917616485095856746160800)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    fourteens = [pr for pr, m in mult.items() if m == 14]
    ok(len(ones) == 240 and len(twos) == 13440 and len(fourteens) == 30240)
    ok(qsum(set()) == 1260720)
    for k in range(11):
        ok(qsum({twos[i] for i in range(k)} | {ones[i] for i in range(21 - 2 * k)}) == 1260720 - 42)
    ok(qsum({fourteens[0]} | {ones[i] for i in range(7)}) == 1260720 - 42)
    ok(qsum({fourteens[0], twos[0]} | {ones[i] for i in range(5)}) == 1260720 - 42)
    ok(qsum({fourteens[0], twos[0], twos[1]} | {ones[i] for i in range(3)}) == 1260720 - 42)
    ok(qsum({fourteens[0], twos[0], twos[1], twos[2]} | {ones[0]}) == 1260720 - 42)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(20)}) == 1260720 - 40)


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

def main_surfaces_twentysix_stacks():
    parts = list(gen_partitions(32, 26))
    ok(len(parts) == 11)
    seen = {}
    seen26 = {}
    for part in parts:
        p2 = sum(n * n for n in part)
        p3 = sum(n ** 3 for n in part)
        p4 = sum(n ** 4 for n in part)
        key = (p2, p3, p4)
        ok(key not in seen)
        seen[key] = part
        ok((p2, p3) not in seen26)
        seen26[(p2, p3)] = part
    ok(len(seen26) == 11)
    import sympy as sp
    for part in [(1,) * 25 + (7,),
                 (1,) * 24 + (3, 5),
                 (1,) * 22 + (2, 2, 2, 4)]:
        part = tuple(sorted(part))
        ok(len(part) == 26 and sum(part) == 32)
        ok(part in parts)
        ps = [sum(F(n) ** k for n in part) for k in range(1, 27)]
        e = [F(1)]
        for k in range(1, 27):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 27):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (26 - k) for k in range(27))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)


def main_anomaly_twentyfive_sector():
    base1 = tuple(F(i) for i in range(1, 26))
    base2 = tuple(F(v) for v in (3, -1, 5, 0, 2, -3, 1, 4, 2, -1, 3, 1, 2, -2, 1, 2, 1, 3, 2, -1, 2, 3, 1, 2, 1))
    base3 = tuple(F(v) for v in (0, 5, -2, 7, 1, 4, -1, 2, 3, 1, -2, 4, 1, 3, -1, 1, 2, -1, 1, 2, -1, 2, 2, 1, 2))
    for c in (base1, base2, base3):
        ok(len(c) == 25)
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:24]) + (c[24] - 24,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 23,
                  tuple(F(v) for v in (-2, 3, 1, -1, 2, 1, -1, 3, 1, -1, 2, 1, -1, 2, 1, 1, -1, 1, -1, 1, 1, 2, 1, 1)),
                  tuple(F(v) for v in (1, -5, 2, 3, -1, 4, 1, -2, 2, 1, -1, 2, 3, -1, 1, 2, 1, -1, 2, -1, 2, 1, 3, 1))):
            ok(len(t) == 24)
            kk = tuple(c[i] + t[i] for i in range(24)) + (c[24] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:24]) + (c[24],)) != 0)


def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 45 + ti ** 45 == S ** 45 - 45 * P * S ** 43 + 945 * P ** 2 * S ** 41 - 12300 * P ** 3 * S ** 39 + 111150 * P ** 4 * S ** 37 - 740259 * P ** 5 * S ** 35 + 3764565 * P ** 6 * S ** 33 - 14945040 * P ** 7 * S ** 31 + 46955700 * P ** 8 * S ** 29 - 117679100 * P ** 9 * S ** 27 + 236030652 * P ** 10 * S ** 25 - 378658800 * P ** 11 * S ** 23 + 483841800 * P ** 12 * S ** 21 - 488494125 * P ** 13 * S ** 19 + 384942375 * P ** 14 * S ** 17 - 232676280 * P ** 15 * S ** 15 + 105306075 * P ** 16 * S ** 13 - 34512075 * P ** 17 * S ** 11 + 7811375 * P ** 18 * S ** 9 - 1138500 * P ** 19 * S ** 7 + 95634 * P ** 20 * S ** 5 - 3795 * P ** 21 * S ** 3 + 45 * P ** 22 * S)
            ok(het ** 46 + ti ** 46 == S ** 46 - 46 * P * S ** 44 + 989 * P ** 2 * S ** 42 - 13202 * P ** 3 * S ** 40 + 122590 * P ** 4 * S ** 38 - 840788 * P ** 5 * S ** 36 + 4414137 * P ** 6 * S ** 34 - 18141618 * P ** 7 * S ** 32 + 59198964 * P ** 8 * S ** 30 - 154663960 * P ** 9 * S ** 28 + 324794316 * P ** 10 * S ** 26 - 548354040 * P ** 11 * S ** 24 + 741890760 * P ** 12 * S ** 22 - 798959280 * P ** 13 * S ** 20 + 677688675 * P ** 14 * S ** 18 - 445962870 * P ** 15 * S ** 16 + 222981435 * P ** 16 * S ** 14 - 82317690 * P ** 17 * S ** 12 + 21559395 * P ** 18 * S ** 10 - 3782350 * P ** 19 * S ** 8 + 407330 * P ** 20 * S ** 6 - 23276 * P ** 21 * S ** 4 + 529 * P ** 22 * S ** 2 - 2 * P ** 23)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 45 + ti2 ** 45 == het ** 45 + ti ** 45)
            ok(het2 ** 46 + ti2 ** 46 == het ** 46 + ti ** 46)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)


STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-twentieth-fibre-at-least-464199289577755917616485095856746160800",
    "A2_current_correlators": "docosuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p3-twentysix-stacks-full-open",
    "A4_anomaly_descent": "open-separated-twentyfive-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-46-inversion-blind",
}
FACTS = {
    "docosuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_twentysecond_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_42_at_least_464199289577755917616485095856746160800": True,
    "twentysix_stack_key_p26_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI26-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twentysixth-pass-docosuple-profile-distinguishes-twentieth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI26-v1",
            "status": "twentysixth-pass-docosuple-profile-distinguishes-twentieth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_docosuple_profile()
    main_cocycle_twentieth_fibre(e8)
    main_surfaces_twentysix_stacks()
    main_anomaly_twentyfive_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["docosuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_42_at_least_464199289577755917616485095856746160800"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["twentysix_stack_key_p26_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI25-v1"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_TWENTYSIXTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_twentysixth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.6 "
                 f"twenty-sixth pass over A1-A5: A2 docosuple-profile substep closed and "
                 f"distinguishing (sum of twenty-second powers 97119675412955800560582628433887897318674661949914333839840 for D16+ vs "
                 f"97119675412955800560582618392019666020075535081446477660640 for E8+E8; first-coordinate projections 45 vs 89 values, "
                 f"first-two-coordinate supports 2025 vs 3961); A1 separated further "
                 f"(fibre over Q4 - 42 has at least 464199289577755917616485095856746160800 sign configurations); "
                 f"A3 sharpness extended to twenty-six stacks ((p2, p3) alone injective over "
                 f"all 11 twenty-six-part partitions of 32; no pair shares (p2, p3)); A4 separated further (twenty-five-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 46 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
