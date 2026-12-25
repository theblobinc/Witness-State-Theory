"""Sixteenth pass over the heterotic / Type I steps A1-A5 (Tier T18.5).

Section 11.6.51 and Proposition 11.6av.  Section 11.6.48 closed
A2's undecuple-profile substep (distinguishing), counted A1's
ninth quadruple fibre (>= 123,072,621,796,401,125,016 over
Q4 - 20), extended A3's sharpness to fifteen stacks, and
separated A4 (fourteen-sector hyperplane) and A5 (symmetric sums
to degree 24 inversion-blind).  This suite works those forms a
sixteenth time:

  * A2, duodecuple-profile substep CLOSED and DISTINGUISHING
    (finite root model): sums of twelfth powers of the pair
    multiplicities 149587343554664428097986703524320 for D16+ vs 149587343554647666840300499108320 for
    E8+E8 (D16+ the larger, as at the seventh through eleventh
    powers); duodecuple-sum first-coordinate projections take
    25 values for D16+ (central count 52824757384191899484000000000000) vs 49 values
    for E8+E8 (central count 24945691042603263241154068070400), totals
    480^12 = 149587343098087735296000000000000 for both; first-two-coordinate
    projection supports 625 vs 1201.
  * A1 separated further, by a tenth fibre: the signed
    quadruple sum takes the value Q4 - 22 on at least
    7381811047799629518000 distinct sign configurations (flip sets whose
    multiplicities sum to 11: eleven 1s; one 2 with nine 1s;
    two 2s with seven 1s; three 2s with five 1s; four 2s with
    three 1s; five 2s with one 1).
  * A3 sharpness EXTENDED to sixteen stacks: over ALL 231
    sixteen-part partitions of 32, the key (p2, p3, p4) is
    injective -- terminating at p4, twelve orders earlier than
    Newton's general bound for sixteen parts (p16).  Exactly
    5 pairs share (p2, p3), all split at p4; worked pair
    (1,1,1,1,1,1,1,1,1,1,1,1,3,4,5,8) vs
    (1,1,1,1,1,1,1,1,1,1,1,2,2,3,7,7), both (126, 740),
    p4 = 5,070 vs 4,926.
  * A4 separated further: fifteen-sector total cancellation
    holds on the hyperplane (dimension n - 1 at n = 15).
  * A5 separated further: p25 = S^25 - 25PS^23 + 275P^2S^21 - 1750P^3S^19 + 7125P^4S^17 - 19380P^5S^15 + 35700P^6S^13 - 44200P^7S^11 + 35750P^8S^9 - 17875P^9S^7 + 5005P^10S^5 - 650P^11S^3 + 25P^12S and
    p26 = S^26 - 26PS^24 + 299P^2S^22 - 2002P^3S^20 + 8645P^4S^18 - 25194P^5S^16 + 50388P^6S^14 - 68952P^7S^12 + 63206P^8S^10 - 37180P^9S^8 + 13013P^10S^6 - 2366P^11S^4 + 169P^12S^2 - 2P^13 are functions of (S, P) alone, hence
    inversion-invariant like p2..p24; the symmetric algebra
    at every degree 2..26 is blind, and only the ratio
    het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI16-v1": accepted only with
status "sixteenth-pass-duodecuple-profile-distinguishes-tenth-fibre-counted",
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

def main_duodecuple_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    ok(sum(v ** 11 for v in Pd.values()) == 311640306274434543068226847200)
    ok(sum(v ** 11 for v in Pe.values()) == 311640306273885156225227489760)
    ok(sum(v ** 12 for v in Pd.values()) == 149587343554664428097986703524320)
    ok(sum(v ** 12 for v in Pe.values()) == 149587343554647666840300499108320)
    ok(149587343554664428097986703524320 > 149587343554647666840300499108320)
    for roots, P, expected, nvals in (
            (d16, Pd, {-24: 531441000000000000, -22: 89282088000000000000, -20: 6881098068000000000000, -18: 321802405848000000000000, -16: 10174621823586000000000000, -14: 229263098952888000000000000, -12: 3778546022309124000000000000, -10: 45964837822010184000000000000, -8: 410694059492784639000000000000, -6: 2642252174952234768000000000000, -4: 11754569629987841448000000000000, -2: 33523793842176643824000000000000, 0: 52824757384191899484000000000000, 2: 33523793842176643824000000000000, 4: 11754569629987841448000000000000, 6: 2642252174952234768000000000000, 8: 410694059492784639000000000000, 10: 45964837822010184000000000000, 12: 3778546022309124000000000000, 14: 229263098952888000000000000, 16: 10174621823586000000000000, 18: 321802405848000000000000, 20: 6881098068000000000000, 22: 89282088000000000000, 24: 531441000000000000}, 25),
            (ee, Pe, {-24: 56693912375296, -23: 3110066050301952, -22: 93940655787245568, -21: 1986401302019047424, -20: 32513942690647326720, -19: 433843920100045357056, -18: 4872716692528645373952, -17: 47037820097118334353408, -16: 395987152750721924603904, -15: 2937093764195776386826240, -14: 19334905386434214253264896, -13: 113543845908572027774042112, -12: 596827308339791139908108288, -11: 2813316564424081359389589504, -10: 11899839988884005058076508160, -9: 45138205594384918184364343296, -8: 153263165339722208001362030592, -7: 464374525240226954475337678848, -6: 1249953764433529579979573100544, -5: 2970864211736126437897855303680, -4: 6186800971304672804030970494976, -3: 11179058524783050775882426744832, -2: 17325445428463658101104374120448, -1: 22730480982774026256413547823104, 0: 24945691042603263241154068070400, 1: 22730480982774026256413547823104, 2: 17325445428463658101104374120448, 3: 11179058524783050775882426744832, 4: 6186800971304672804030970494976, 5: 2970864211736126437897855303680, 6: 1249953764433529579979573100544, 7: 464374525240226954475337678848, 8: 153263165339722208001362030592, 9: 45138205594384918184364343296, 10: 11899839988884005058076508160, 11: 2813316564424081359389589504, 12: 596827308339791139908108288, 13: 113543845908572027774042112, 14: 19334905386434214253264896, 15: 2937093764195776386826240, 16: 395987152750721924603904, 17: 47037820097118334353408, 18: 4872716692528645373952, 19: 433843920100045357056, 20: 32513942690647326720, 21: 1986401302019047424, 22: 93940655787245568, 23: 3110066050301952, 24: 56693912375296}, 49)):
        root1 = Counter(r[0] for r in roots)
        pair1 = Counter()
        for v, c in P.items():
            pair1[v[0]] += c
        ok(pair1 == convolve(root1, root1))
        cur = pair1
        for _ in range(10):
            cur = convolve(cur, root1)
        ok(cur == Counter(expected))
        ok(len(cur) == nvals)
        ok(sum(cur.values()) == 149587343098087735296000000000000)
    for roots, expected_support in ((d16, 625), (ee, 1201)):
        root2 = Counter((r[0], r[1]) for r in roots)
        cur2 = convolve2(root2, root2)
        for _ in range(10):
            cur2 = convolve2(cur2, root2)
        ok(len(cur2) == expected_support)
        ok(sum(cur2.values()) == 149587343098087735296000000000000)
    return e8

def main_cocycle_tenth_fibre(e8):
    root_set = set(e8)
    mult = {}
    for r in e8:
        for s in e8:
            p = tuple(x + y for x, y in zip(r, s))
            mult[(r, s)] = sum(1 for t in e8
                               if tuple(x + y for x, y in zip(p, t))
                               in root_set)
    ok(len(mult) == 57600)
    ok(sum(mult.values()) == 1260720)
    classes = Counter(mult.values())
    ok(classes == Counter({1: 240, 2: 13440, 14: 30240,
                           56: 13440, 240: 240}))
    ok(sorted(classes) == [1, 2, 14, 56, 240])
    fibre = comb(classes[1], 11) \
        + classes[2] * comb(classes[1], 9) \
        + comb(classes[2], 2) * comb(classes[1], 7) \
        + comb(classes[2], 3) * comb(classes[1], 5) \
        + comb(classes[2], 4) * comb(classes[1], 3) \
        + comb(classes[2], 5) * classes[1]
    ok(fibre == 3021051801873509040 + 84064050139088947200 + 752377603105886284800 + 2574037156346910320640 + 3091909575004776691200 + 876401611401093765120 == 7381811047799629518000)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ones = [pr for pr, m in mult.items() if m == 1]
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(ones) == 240 and len(twos) == 13440)
    ok(qsum(set()) == 1260720)
    ok(qsum({ones[i] for i in range(11)}) == 1260720 - 22)
    ok(qsum({twos[0]} | {ones[i] for i in range(9)}) == 1260720 - 22)
    ok(qsum({twos[0], twos[1]} | {ones[i] for i in range(7)}) == 1260720 - 22)
    ok(qsum({twos[0], twos[1], twos[2]} | {ones[i] for i in range(5)}) == 1260720 - 22)
    ok(qsum({twos[0], twos[1], twos[2], twos[3]} | {ones[i] for i in range(3)}) == 1260720 - 22)
    ok(qsum({twos[i] for i in range(5)} | {ones[0]}) == 1260720 - 22)
    ok(qsum({ones[0]}) == 1260720 - 2)
    ok(qsum({ones[i] for i in range(10)}) == 1260720 - 20)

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

def main_surfaces_sixteen_stacks():
    parts = list(gen_partitions(32, 16))
    ok(len(parts) == 231)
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
    ok(len(collisions23) == 5)
    for a, b in collisions23:
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 7, 7)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [126, 740])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [126, 740])
    ok(sum(n ** 4 for n in a) == 5070 and sum(n ** 4 for n in b) == 4926)
    import sympy as sp
    for part in [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 4, 5, 8), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 7, 7),
                 (8, 8, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 17)]:
        ps = [sum(F(n) ** k for n in part) for k in range(1, 17)]
        e = [F(1)]
        for k in range(1, 17):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 17):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (16 - k) for k in range(17))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_fifteen_sector():
    for c in (tuple(F(i) for i in range(1, 16)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2), F(-3), F(1), F(4), F(2), F(-1), F(3), F(1), F(2), F(-2), F(1)),
              (F(0), F(5), F(-2), F(7, 3), F(1), F(4), F(-1), F(2), F(3), F(1, 2), F(-2), F(4), F(1), F(3), F(-1))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = tuple(ci + 1 for ci in c[:14]) + (c[14] - 14,)
        ok(total(shifted) == 0)
        ok(all(k != ci for k, ci in zip(shifted, c)))
        for t in ((F(1),) + (F(0),) * 13,
                  (F(-2), F(3, 2), F(1), F(-1), F(2), F(1, 2), F(-1), F(3), F(1), F(-1), F(2), F(1), F(-1), F(2)),
                  (F(1, 3), F(-5), F(2, 7), F(3), F(-1, 2), F(4), F(1), F(-2), F(2), F(1), F(-1), F(2), F(3), F(-1))):
            kk = tuple(c[i] + t[i] for i in range(14)) + (c[14] - sum(t),)
            ok(total(kk) == 0)
        ok(total(tuple(ci + 1 for ci in c[:14]) + (c[14],)) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            ok(het ** 25 + ti ** 25 == S ** 25 - 25 * P * S ** 23 + 275 * P ** 2 * S ** 21 - 1750 * P ** 3 * S ** 19 + 7125 * P ** 4 * S ** 17 - 19380 * P ** 5 * S ** 15 + 35700 * P ** 6 * S ** 13 - 44200 * P ** 7 * S ** 11 + 35750 * P ** 8 * S ** 9 - 17875 * P ** 9 * S ** 7 + 5005 * P ** 10 * S ** 5 - 650 * P ** 11 * S ** 3 + 25 * P ** 12 * S)
            ok(het ** 26 + ti ** 26 == S ** 26 - 26 * P * S ** 24 + 299 * P ** 2 * S ** 22 - 2002 * P ** 3 * S ** 20 + 8645 * P ** 4 * S ** 18 - 25194 * P ** 5 * S ** 16 + 50388 * P ** 6 * S ** 14 - 68952 * P ** 7 * S ** 12 + 63206 * P ** 8 * S ** 10 - 37180 * P ** 9 * S ** 8 + 13013 * P ** 10 * S ** 6 - 2366 * P ** 11 * S ** 4 + 169 * P ** 12 * S ** 2 - 2 * P ** 13)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 25 + ti2 ** 25 == het ** 25 + ti ** 25)
            ok(het2 ** 26 + ti2 ** 26 == het ** 26 + ti ** 26)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-sum-tenth-fibre-at-least-7381811047799629518000",
    "A2_current_correlators": "duodecuple-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-sixteen-stacks-full-open",
    "A4_anomaly_descent": "open-separated-fifteen-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-26-inversion-blind",
}
FACTS = {
    "duodecuple_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_twelfth_power_distinguishes": True,
    "quadruple_sum_fibre_at_Q4_minus_22_at_least_7381811047799629518000": True,
    "sixteen_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI16-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "sixteenth-pass-duodecuple-profile-distinguishes-tenth-fibre-counted"

def honest_records():
    base = {"format": "wst-heterotic-typeI16-v1",
            "status": "sixteenth-pass-duodecuple-profile-distinguishes-tenth-fibre-counted",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_duodecuple_profile()
    main_cocycle_tenth_fibre(e8)
    main_surfaces_sixteen_stacks()
    main_anomaly_fifteen_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["duodecuple_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_fibre_at_Q4_minus_22_at_least_7381811047799629518000"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["sixteen_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI15-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_SIXTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_sixteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.51 "
                 f"sixteenth pass over A1-A5: A2 duodecuple-profile substep closed and "
                 f"distinguishing (sum of twelfth powers 149587343554664428097986703524320 for D16+ vs "
                 f"149587343554647666840300499108320 for E8+E8; first-coordinate projections 25 vs 49 values, "
                 f"first-two-coordinate supports 625 vs 1201); A1 separated further "
                 f"(fibre over Q4 - 22 has at least 7381811047799629518000 sign configurations); "
                 f"A3 sharpness extended to sixteen stacks ((p2, p3, p4) injective over "
                 f"all 231 sixteen-part partitions of 32; exactly 5 pairs share (p2, p3), "
                 f"all split at p4); A4 separated further (fifteen-sector hyperplane); "
                 f"A5 separated further (symmetric power sums to degree 26 are functions "
                 f"of (S, P) alone and inversion-invariant; only the ratio fixes lambda). "
                 f"No amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
