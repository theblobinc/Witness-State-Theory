"""Fifth pass over the heterotic / Type I steps A1-A5 (Tier T7.5).

Section 11.6.18 and Proposition 11.6r.  Section 11.6.15 closed
A2's sextuple substep (distinguishing), closed A3's finite
surface sequence at p4 for four stacks, and separated A1
(triple-sum invisibility), A4 (three-sector plane) and A5
(sum+product inversion).  This suite works those forms a fifth
time:

  * A2, triple-support substep CLOSED and DISTINGUISHING
    (finite root model): the zero-sum COUNTS collapse at pair
    and triple level (Q2 = 480, Q3 = 26,880 for both lattices),
    but the SUPPORTS of the sum distributions do not: the pair
    sums take 43,553 distinct values for D16+ but 76,321 for
    E8+E8, and the triple sums take 1,578,945 distinct values
    for D16+ but 4,697,281 for E8+E8 (both computed directly
    over the 16-dimensional E8+E8 root system; the naive split
    formula 2*131,041 + 2*240*9,361 = 4,755,362 overcounts,
    since the split supports overlap -- already at pair level
    2*9,361 + 240^2 = 76,322 against the direct 76,321, the
    overlap being the zero vector).  The correlator support
    therefore separates the lattices at two and three points,
    where the counts separate only at five.
  * A1 separated further, by level-dependence of visibility:
    the signed QUADRUPLE sum over E8 (over (r, s, t) with
    r + s + t a root, weighted by the pair sign eps(r, s)) sees
    EVERY ordered pair sign: the multiplicity m(r, s) =
    #{t : r + s + t a root} is positive for all 57,600 pairs,
    with distribution {1: 240, 2: 13,440, 14: 30,240, 56: 13,440,
    240: 240}; the all-plus value is Q4 = 1,260,720, and the
    13,440 triple-visible pairs all carry multiplicity 56.
    The 44,160 signs invisible at triple level (Section
    11.6.15(ii)) are visible at quadruple level, each with its
    own weight -- invisibility is a property of the level, not
    of the sign.
  * A3 sharpness EXTENDED to five stacks: over ALL 480
    five-part partitions of 32, the key (p2, p3, p4) is already
    injective -- one order earlier than Newton's general bound
    for five parts (which requires p5).  Exactly 10 pairs share
    (p2, p3) (e.g. (1,2,7,8,14) and (2,2,4,11,13), both
    (314, 3608)) and every such pair splits at p4
    (44,930 vs 43,490 for the worked pair).  The finite model's
    surface sequence therefore terminates at p4 for five stacks
    as well; A3's remaining content is the continuum surfaces.
  * A4 separated further, by dimension: in a four-sector model
    with equal weights, total cancellation holds on the whole
    hyperplane k1 + k2 + k3 + k4 = c1 + c2 + c3 + c4 (a
    three-parameter family), e.g. at (c1+1, c2+1, c3+1, c4-3)
    where no kappa equals its sector coefficient -- the
    unidentified set has dimension n - 1 at n sectors.
  * A5 separated further, by symmetry: EVERY symmetric
    combination of the two coefficients is a function of
    (S, P) alone -- p2 = het^2 + ti^2 = S^2 - 2P,
    p3 = het^3 + ti^3 = S^3 - 3PS, p4 = het^4 + ti^4 =
    (S^2 - 2P)^2 - 2P^2 -- hence is exactly invariant under
    the inversion lambda -> 1/lambda; adding any symmetric
    measurement to (S, P) adds no information about lambda.
    Only a non-symmetric (ratio-type) combination, het/ti =
    lambda^2, breaks the inversion.

Record format "wst-heterotic-typeI5-v1": accepted only with
status "fifth-pass-triple-support-distinguishes-quadruple-visibility",
the step registry exactly as below, and the factual booleans
exactly True.  No amplitude beyond the tadpole is computed;
every full A-step remains open.
"""
from fractions import Fraction as F
from collections import Counter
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

def conv_dist(roots, P):
    c = Counter()
    for v, pv in P.items():
        for r in roots:
            c[tuple(x + y for x, y in zip(v, r))] += pv
    return c

def zero_of(dist, dim):
    return dist.get((0,) * dim, 0)

def main_triple_support():
    e8 = e8_roots()
    d16 = d16_roots()
    ok(len(e8) == 240 and len(d16) == 480)
    # E8 sum-distribution supports and counts
    P8 = pair_dist(e8)
    T8 = conv_dist(e8, P8)
    ok(len(P8) == 9361)
    ok(len(T8) == 131041)
    ok(zero_of(P8, 8) == 240)
    ok(zero_of(T8, 8) == 13440)
    # E8+E8 built directly in 16 dimensions
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(ee) == 480)
    Pee = pair_dist(ee)
    ok(zero_of(Pee, 16) == 480)             # Q2 collapses
    ok(len(Pee) == 76321)                   # pair support does not
    ok(2 * 9361 + 240 * 240 - len(Pee) == 1)  # split overlap = {0}
    Tee = conv_dist(ee, Pee)
    ok(zero_of(Tee, 16) == 26880)           # Q3 collapses
    ok(len(Tee) == 4697281)                 # triple support does not
    # D16+ supports, direct
    Pd = pair_dist(d16)
    Td = conv_dist(d16, Pd)
    ok(zero_of(Pd, 16) == 480)
    ok(zero_of(Td, 16) == 26880)
    ok(len(Pd) == 43553)
    ok(len(Td) == 1578945)
    ok(len(Pee) != len(Pd))                 # distinction at two points
    ok(len(Tee) != len(Td))                 # and at three points
    return e8

def main_cocycle_quadruple_visibility(e8):
    root_set = set(e8)
    mult = Counter()
    total = 0
    for r in e8:
        for s in e8:
            p = tuple(x + y for x, y in zip(r, s))
            m = sum(1 for t in e8
                    if tuple(x + y for x, y in zip(p, t)) in root_set)
            mult[m] += 1
            total += m
    ok(sum(mult.values()) == 57600)
    ok(all(m > 0 for m in mult))            # every pair sign is seen
    ok(mult == Counter({1: 240, 2: 13440, 14: 30240, 56: 13440, 240: 240}))
    ok(total == 1260720)                    # the all-plus quadruple sum = Q4
    # the triple-visible pairs (r + s a root) all carry multiplicity 56
    trip_mults = set()
    for r in e8:
        for s in e8:
            if tuple(x + y for x, y in zip(r, s)) in root_set:
                p = tuple(x + y for x, y in zip(r, s))
                trip_mults.add(sum(1 for t in e8
                                   if tuple(x + y for x, y in zip(p, t))
                                   in root_set))
    ok(trip_mults == {56})

def main_surfaces_five_stacks():
    parts = []
    for part in itertools.combinations_with_replacement(range(1, 29), 5):
        if sum(part) == 32:
            parts.append(part)
    ok(len(parts) == 480)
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
    ok(len(collisions23) == 10)             # exactly 10 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    # the worked pair
    a, b = (1, 2, 7, 8, 14), (2, 2, 4, 11, 13)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [314, 3608])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [314, 3608])
    ok(sum(n ** 4 for n in a) == 44930 and sum(n ** 4 for n in b) == 43490)
    # Newton reconstruction for five parts uses p1..p5 in general:
    # verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 2, 7, 8, 14), (2, 2, 4, 11, 13), (8, 8, 8, 4, 4),
                 (1, 1, 1, 1, 28)]:
        ps = [sum(F(n) ** k for n in part) for k in (1, 2, 3, 4, 5)]
        e = [F(1)]
        for k in range(1, 6):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        # build the monic polynomial directly from the e_k
        coeffs = [F(1)]
        for k in range(1, 6):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (5 - k) for k in range(6))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_four_sector():
    for c in ((F(1), F(2), F(3), F(4)), (F(3, 2), F(-1, 2), F(5), F(0)),
              (F(0), F(5), F(-2), F(7, 3))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = (c[0] + 1, c[1] + 1, c[2] + 1, c[3] - 3)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t, u, v in ((F(1), F(0), F(0)), (F(-2), F(3, 2), F(1)),
                        (F(1, 3), F(-5), F(2, 7))):
            kk = (c[0] + t, c[1] + u, c[2] + v, c[3] - t - u - v)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total((c[0] + 1, c[1] + 1, c[2] + 1, c[3])) != 0)  # off it: no

def main_duality_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            # every symmetric power sum is a function of (S, P) alone
            ok(het ** 2 + ti ** 2 == S * S - 2 * P)
            ok(het ** 3 + ti ** 3 == S ** 3 - 3 * P * S)
            ok(het ** 4 + ti ** 4 == (S * S - 2 * P) ** 2 - 2 * P * P)
            # hence all symmetric data are exactly inversion-invariant
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 2 + ti2 ** 2 == het ** 2 + ti ** 2)
            ok(het2 ** 3 + ti2 ** 3 == het ** 3 + ti ** 3)
            ok((het2 == het) == (lam == 1))
            # the ratio is not symmetric and fixes lambda exactly
            ok(het / ti == lam * lam)
            ok(ti / het == 1 / (lam * lam))

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-visible-triple-invisible",
    "A2_current_correlators": "triple-support-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-five-stacks-full-open",
    "A4_anomaly_descent": "open-separated-four-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-measurements-inversion-blind",
}
FACTS = {
    "triple_sum_support_distinguishes_lattices": True,
    "pair_sum_support_distinguishes_lattices": True,
    "quadruple_sum_sees_all_pair_signs": True,
    "five_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI5-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "fifth-pass-triple-support-distinguishes-quadruple-visibility"

def honest_records():
    base = {"format": "wst-heterotic-typeI5-v1",
            "status": "fifth-pass-triple-support-distinguishes-quadruple-visibility",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_triple_support()
    main_cocycle_quadruple_visibility(e8)
    main_surfaces_five_stacks()
    main_anomaly_four_sector()
    main_duality_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["triple_sum_support_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_sees_all_pair_signs"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["five_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI5-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_FIFTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_fifth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.18 "
                 f"fifth pass over A1-A5: A2 triple-support substep closed and "
                 f"distinguishing (the zero-sum counts collapse at pair and triple "
                 f"level -- Q2 = 480, Q3 = 26,880 for both lattices -- but the sum "
                 f"supports do not: pair sums take 43,553 distinct values for D16+ "
                 f"vs 76,321 for E8+E8, triple sums 1,578,945 vs 4,697,281, both "
                 f"E8+E8 values computed directly; the naive split formula "
                 f"overcounts by the split-support overlaps); A1 separated further "
                 f"(the signed quadruple sum sees every one of the 57,600 ordered pair "
                 f"signs -- multiplicities {{1: 240, 2: 13,440, 14: 30,240, 56: 13,440, "
                 f"240: 240}}, all-plus value 1,260,720; the 44,160 triple-invisible "
                 f"signs are quadruple-visible, so invisibility is level-dependent); "
                 f"A3 sharpness extended to five stacks ((p2, p3, p4) injective over "
                 f"all 480 five-part partitions of 32, one order earlier than Newton's "
                 f"general bound; exactly 10 pairs share (p2, p3), all split at p4); "
                 f"A4 separated further (four-sector total cancellation holds on the "
                 f"hyperplane k1+k2+k3+k4 = c1+c2+c3+c4, fixing no sector kappa); A5 "
                 f"separated further (every symmetric combination of the coefficients "
                 f"is a function of (S, P) alone and hence inversion-invariant; only a "
                 f"ratio-type combination fixes lambda). No amplitude beyond the "
                 f"tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
