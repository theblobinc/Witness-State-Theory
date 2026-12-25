"""Sixth pass over the heterotic / Type I steps A1-A5 (Tier T8.5).

Section 11.6.21 and Proposition 11.6u.  Section 11.6.18 closed
A2's triple-support substep (distinguishing), extended A3's
sharpness to five stacks, and separated A1 (quadruple
visibility), A4 (four-sector hyperplane) and A5 (the whole
symmetric algebra is inversion-blind).  This suite works those
forms a sixth time:

  * A2, pair-multiplicity-profile substep CLOSED and
    DISTINGUISHING (finite root model): the pair-sum
    distributions of D16+ and E8+E8 have the same total
    (480^2 = 230,400 pairs) and even the same sum of squared
    multiplicities (2,867,040 = the Q4 zero-sum count, which
    collapses), but their multiplicity PROFILES differ:
    D16+ takes six distinct multiplicity values
    {1: 480, 2: 13,440, 6: 29,120, 30: 32, 56: 480, 480: 1}
    while E8+E8 takes five
    {1: 480, 2: 71,040, 14: 4,320, 56: 480, 480: 1}.
    The first-coordinate projections also differ (5 values
    with counts (-4: 900, -2: 25,200, 0: 178,200, 2: 25,200,
    4: 900) vs 9 values with counts (-4: 196, -3: 1,792,
    -2: 13,168, -1: 43,264, 0: 113,560, 1: 43,264, 2: 13,168,
    3: 1,792, 4: 196) -- the odd values are the half-integer
    E8 roots), and the first-two-coordinate projection
    supports are 25 vs 41.
  * A1 separated further, by quadruple non-recoverability:
    visibility is not recovery.  The signed quadruple sum is
    sum_{pairs} eps(r, s) * m(r, s) with the multiplicities of
    Section 11.6.18(ii); two sign assignments that differ
    exactly by swapping which of two equal-multiplicity pairs
    (m = 2, a class of 13,440 pairs in E8) carries the minus
    sign give the SAME quadruple sum (Q4 - 4), so the
    quadruple sum does not determine the sign configuration
    even though every sign is visible to it.
  * A3 sharpness EXTENDED to six stacks: over ALL 709
    six-part partitions of 32, the key (p2, p3, p4) is
    injective -- again terminating at p4, two orders earlier
    than Newton's general bound for six parts (which requires
    p6).  Exactly 26 pairs share (p2, p3) and every one
    splits at p4; worked pair (1,1,1,7,8,14) vs
    (1,1,2,4,11,13), both (p2, p3) = (312, 3602), with
    p4 = 44,916 vs 43,476.
  * A4 separated further, by dimension: in a five-sector
    model, total cancellation holds on the whole hyperplane
    k1+...+k5 = c1+...+c5 (a four-parameter family), e.g. at
    (c1+1, c2+1, c3+1, c4+1, c5-4) where no kappa equals its
    sector coefficient -- the unidentified set has dimension
    n - 1 at n sectors, now at n = 5.
  * A5 separated further, by higher symmetric sums: the
    symmetric power sums p5 and p6 are also functions of
    (S, P) alone -- p5 = S^5 - 5 P S^3 + 5 P^2 S and
    p6 = (S^2 - 2P)^3 - 3 P^2 (S^2 - 2P) -- hence
    inversion-invariant like p2, p3, p4; the symmetric
    algebra at every degree checked (2..6) is blind, and
    only the ratio het/ti = lambda^2 fixes lambda.

Record format "wst-heterotic-typeI6-v1": accepted only with
status "sixth-pass-pair-profile-distinguishes-quadruple-nonrecoverable",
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

def main_pair_profile():
    d16 = d16_roots()
    e8 = e8_roots()
    ee = [r + (0,) * 8 for r in e8] + [(0,) * 8 + r for r in e8]
    ok(len(d16) == 480 and len(ee) == 480)
    Pd = pair_dist(d16)
    Pe = pair_dist(ee)
    ok(len(Pd) == 43553 and len(Pe) == 76321)
    ok(sum(Pd.values()) == 230400 and sum(Pe.values()) == 230400)
    # the sum of squared multiplicities collapses (= Q4 count)
    ok(sum(v * v for v in Pd.values()) == 2867040)
    ok(sum(v * v for v in Pe.values()) == 2867040)
    # but the multiplicity profiles distinguish
    ok(Counter(Pd.values()) == Counter({1: 480, 2: 13440, 6: 29120,
                                        30: 32, 56: 480, 480: 1}))
    ok(Counter(Pe.values()) == Counter({1: 480, 2: 71040, 14: 4320,
                                        56: 480, 480: 1}))
    ok(len(set(Pd.values())) == 6 and len(set(Pe.values())) == 5)
    # first-coordinate projections
    projd = Counter(); proje = Counter()
    for v, c in Pd.items(): projd[v[0]] += c
    for v, c in Pe.items(): proje[v[0]] += c
    ok(projd == Counter({-4: 900, -2: 25200, 0: 178200, 2: 25200, 4: 900}))
    ok(proje == Counter({-4: 196, -3: 1792, -2: 13168, -1: 43264,
                         0: 113560, 1: 43264, 2: 13168, 3: 1792, 4: 196}))
    # first-two-coordinate projection supports
    ok(len({v[:2] for v in Pd}) == 25)
    ok(len({v[:2] for v in Pe}) == 41)
    return e8

def main_cocycle_nonrecoverable(e8):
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
    ok(Counter(mult.values()) == Counter({1: 240, 2: 13440, 14: 30240,
                                          56: 13440, 240: 240}))
    # two pairs of multiplicity 2
    twos = [pr for pr, m in mult.items() if m == 2]
    ok(len(twos) == 13440)
    a, b = twos[0], twos[1]
    ok(a != b)
    def qsum(flipped):
        return sum(((-1) if pr in flipped else 1) * m
                   for pr, m in mult.items())
    ok(qsum(set()) == 1260720)
    # assignments A (flip b only) and B (flip a only) differ as
    # configurations but give the same quadruple sum
    ok(qsum({b}) == qsum({a}) == 1260720 - 4)
    ok({b} != {a})
    # and flipping both moves the sum, so the equality is the swap
    ok(qsum({a, b}) == 1260720 - 8)

def main_surfaces_six_stacks():
    parts = []
    for part in itertools.combinations_with_replacement(range(1, 28), 6):
        if sum(part) == 32:
            parts.append(part)
    ok(len(parts) == 709)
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
    ok(len(collisions23) == 26)             # exactly 26 pairs share (p2, p3)
    for a, b in collisions23:               # and every one splits at p4
        ok(sum(n ** 4 for n in a) != sum(n ** 4 for n in b))
    a, b = (1, 1, 1, 7, 8, 14), (1, 1, 2, 4, 11, 13)
    ok(tuple(sorted(a)) in parts and tuple(sorted(b)) in parts)
    ok([sum(n ** k for n in a) for k in (2, 3)] == [312, 3602])
    ok([sum(n ** k for n in b) for k in (2, 3)] == [312, 3602])
    ok(sum(n ** 4 for n in a) == 44916 and sum(n ** 4 for n in b) == 43476)
    # Newton reconstruction for six parts uses p1..p6 in general:
    # verify the exact reconstruction on worked partitions
    import sympy as sp
    for part in [(1, 1, 1, 7, 8, 14), (1, 1, 2, 4, 11, 13),
                 (8, 8, 8, 4, 2, 2), (1, 1, 1, 1, 1, 27)]:
        ps = [sum(F(n) ** k for n in part) for k in (1, 2, 3, 4, 5, 6)]
        e = [F(1)]
        for k in range(1, 7):
            ek = sum(((-1) ** i) * e[k - 1 - i] * ps[i]
                     for i in range(k)) / k
            e.append(ek)
        x = sp.symbols("x")
        coeffs = [F(1)]
        for k in range(1, 7):
            coeffs.append(((-1) ** k) * e[k])
        poly = sum(coeffs[k] * x ** (6 - k) for k in range(7))
        prod = sp.expand(sp.prod(x - n for n in part))
        ok(sp.expand(poly - prod) == 0)

def main_anomaly_five_sector():
    for c in ((F(1), F(2), F(3), F(4), F(5)),
              (F(3, 2), F(-1, 2), F(5), F(0), F(2)),
              (F(0), F(5), F(-2), F(7, 3), F(1))):
        total = lambda k: sum(ci - ki for ci, ki in zip(c, k))
        ok(total(c) == 0)
        shifted = (c[0] + 1, c[1] + 1, c[2] + 1, c[3] + 1, c[4] - 4)
        ok(total(shifted) == 0)             # cancels jointly...
        ok(all(k != ci for k, ci in zip(shifted, c)))  # ...none at its value
        for t, u, v, w in ((F(1), F(0), F(0), F(0)),
                           (F(-2), F(3, 2), F(1), F(-1)),
                           (F(1, 3), F(-5), F(2, 7), F(3))):
            kk = (c[0] + t, c[1] + u, c[2] + v, c[3] + w,
                  c[4] - t - u - v - w)
            ok(total(kk) == 0)              # the whole hyperplane
        ok(total((c[0] + 1, c[1] + 1, c[2] + 1, c[3] + 1, c[4])) != 0)

def main_duality_higher_symmetric():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            S, P = het + ti, het * ti
            ok(P == C * C)
            p2 = S * S - 2 * P
            ok(het ** 2 + ti ** 2 == p2)
            ok(het ** 3 + ti ** 3 == S ** 3 - 3 * P * S)
            ok(het ** 4 + ti ** 4 == p2 * p2 - 2 * P * P)
            ok(het ** 5 + ti ** 5 == S ** 5 - 5 * P * S ** 3 + 5 * P * P * S)
            ok(het ** 6 + ti ** 6 == p2 ** 3 - 3 * P * P * p2)
            het2, ti2 = (1 / lam) * C, C / (1 / lam)
            ok((het2 + ti2, het2 * ti2) == (S, P))
            ok(het2 ** 5 + ti2 ** 5 == het ** 5 + ti ** 5)
            ok(het2 ** 6 + ti2 ** 6 == het ** 6 + ti ** 6)
            ok((het2 == het) == (lam == 1))
            ok(het / ti == lam * lam)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-quadruple-visible-not-recoverable",
    "A2_current_correlators": "pair-multiplicity-profile-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "finite-model-sharp-at-p4-six-stacks-full-open",
    "A4_anomaly_descent": "open-separated-five-sector-hyperplane",
    "A5_duality_normalisation": "open-separated-symmetric-sums-to-degree-6-inversion-blind",
}
FACTS = {
    "pair_multiplicity_profile_distinguishes_lattices": True,
    "squared_multiplicity_sum_collapses_at_Q4": True,
    "quadruple_sum_does_not_recover_sign_configuration": True,
    "six_stack_key_p234_injective": True,
    "total_cancellation_hyperplane_does_not_fix_sector_kappas": True,
    "symmetric_measurements_leave_inversion_ratio_fixes_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI6-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "sixth-pass-pair-profile-distinguishes-quadruple-nonrecoverable"

def honest_records():
    base = {"format": "wst-heterotic-typeI6-v1",
            "status": "sixth-pass-pair-profile-distinguishes-quadruple-nonrecoverable",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_pair_profile()
    main_cocycle_nonrecoverable(e8)
    main_surfaces_six_stacks()
    main_anomaly_five_sector()
    main_duality_higher_symmetric()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["pair_multiplicity_profile_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quadruple_sum_does_not_recover_sign_configuration"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["six_stack_key_p234_injective"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI6-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_SIXTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_sixth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.21 "
                 f"sixth pass over A1-A5: A2 pair-multiplicity-profile substep closed and "
                 f"distinguishing (D16+ takes six distinct pair-sum multiplicity values "
                 f"{{1: 480, 2: 13,440, 6: 29,120, 30: 32, 56: 480, 480: 1}} vs five for "
                 f"E8+E8 {{1: 480, 2: 71,040, 14: 4,320, 56: 480, 480: 1}}, while the sum "
                 f"of squared multiplicities collapses at 2,867,040 for both; first-coordinate "
                 f"projections 5 vs 9 values, first-two-coordinate supports 25 vs 41); A1 "
                 f"separated further (the signed quadruple sum does not recover the sign "
                 f"configuration: swapping which of two multiplicity-2 pairs carries the "
                 f"minus sign leaves the sum at Q4 - 4); A3 sharpness extended to six stacks "
                 f"((p2, p3, p4) injective over all 709 six-part partitions of 32; exactly 26 "
                 f"pairs share (p2, p3), all split at p4); A4 separated further (five-sector "
                 f"total cancellation holds on the hyperplane, fixing no sector kappa); A5 "
                 f"separated further (symmetric power sums to degree 6 are functions of "
                 f"(S, P) alone and inversion-invariant; only the ratio fixes lambda). No "
                 f"amplitude beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
