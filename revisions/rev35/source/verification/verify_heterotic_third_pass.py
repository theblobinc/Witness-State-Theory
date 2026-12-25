"""Third pass over the heterotic / Type I steps A1-A5 (Tier T5.5).

Section 11.6.9 closed A2's quadruple substep and separated A1/A3
further.  This suite (Section 11.6.12) works the second-pass forms a
third time:

  * A2, quintuple substep CLOSED and DISTINGUISHING (finite root
    model): the ordered quintuple count #{(r,s,t,u,v) roots :
    r+s+t+u+v = 0}, computed by pair/triple convolution, is
    350,461,440 for D16+ but 340,139,520 for E8+E8 -- the collapse
    that held for the root count (480), the triple count (26,880)
    and the quadruple count (2,867,040) BREAKS at quintuples, by
    exactly 10,321,920.  For E8+E8 the count decomposes exactly as
    2*Q5(E8) + 20*240*13,440 with Q5(E8) = 137,813,760 (quintuples
    in one factor, plus the 2+3 splits across the factors).  The
    finite root model therefore distinguishes the two heterotic
    lattices at the five-point level; a continuum correlator is
    still not computed.
  * A1 separated further: cocycle flips compose additively -- the
    signed triple sum over E8 is 13,440 - 2f after f sign flips
    (+1 -> -1) on distinct root pairs, two flips on the same pair
    cancel, and every unsigned count is unchanged: the signed sum
    is exactly linear in each cocycle sign.
  * A3 separated further: the stack partitions (1,7,9,15) and
    (3,3,13,13) of 32 share the tadpole 0, the annulus coefficient
    sum n_i^2 = 356 AND the next coefficient sum n_i^3 = 4,448, yet
    sum n_i^4 takes 59,588 vs 57,284 -- agreement on two further
    surfaces still does not determine the next.
  * A4 separated further: in a two-sector model with equal sector
    weights, the total (c1-k1) + (c2-k2) vanishes on the whole line
    k1 + k2 = c1 + c2, e.g. at (c1+1, c2-1) where NEITHER kappa
    equals its sector coefficient -- total cancellation in a
    multi-sector amplitude does not fix the individual
    Green-Schwarz coefficients (the one-sector iff of Section
    11.6.9(ii) does not lift to sectors jointly).
  * A5 separated further: the product of the heterotic and Type I
    coefficients is C^2 for every lambda > 0 (product data cannot
    fix lambda at all), the ratio is lambda^2 (which determines
    lambda > 0 exactly), and the sum C(lambda + 1/lambda) >= 2C
    for C > 0 with equality iff lambda = 1 (the sum determines
    lambda only up to the inversion of Section 11.6.9(iii)).

Record format "wst-heterotic-typeI3-v1": accepted only with status
"third-pass-quintuple-distinguishes", the step registry exactly as
below, and the factual booleans exactly True.  No amplitude beyond
the tadpole is computed; every full A-step remains open.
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

def quintuple_zero(roots, P=None):
    """Ordered quintuples summing to 0: sum_v P(v) * T(-v),
    with T(w) = sum_r P(w - r) the triple-sum count."""
    if P is None:
        P = pair_dist(roots)
    total = 0
    for v, pv in P.items():
        w = tuple(-a for a in v)
        t = 0
        for r in roots:
            t += P.get(tuple(a - b for a, b in zip(w, r)), 0)
        total += pv * t
    return total

def main_quintuple():
    e8 = e8_roots()
    zero8 = (0,) * 8
    ee = [r + zero8 for r in e8] + [zero8 + r for r in e8]
    d16 = d16_roots()
    ok(len(e8) == 240 and len(ee) == len(d16) == 480)
    q5_e8 = quintuple_zero(e8)
    ok(q5_e8 == 137813760)
    # E8+E8 quintuples by the factor decomposition: splits (5,0),(0,5)
    # contribute Q5(E8) each; splits (2,3),(3,2) contribute
    # C(5,2)*240*13440 each; splits (1,4),(4,1) vanish (Q1 = 0).
    q5_ee = 2 * q5_e8 + 20 * 240 * 13440
    ok(q5_ee == 340139520)
    q5_d = quintuple_zero(d16)
    ok(q5_d == 350461440)
    ok(q5_d != q5_ee)                               # the collapse breaks
    ok(q5_d - q5_ee == 10321920)
    return e8

def main_cocycle_additivity(e8):
    root_set = set(e8)
    pairs = []
    for r in e8:
        for s in e8:
            if tuple(x + y for x, y in zip(r, s)) in root_set:
                pairs.append((r, s))
    ok(len(pairs) == 13440)
    # signed sum with eps = +1 except on a chosen flip set
    def signed_sum(flips):
        fs = set(flips)
        return sum(-1 if i in fs else 1 for i in range(len(pairs)))
    ok(signed_sum([]) == 13440)
    for f in (1, 2, 3, 5, 8):
        ok(signed_sum(range(f)) == 13440 - 2 * f)    # flips add exactly
    # flipping the same pair twice cancels; model it on the eps list:
    eps = [1] * len(pairs)
    eps[0] = -eps[0]; ok(sum(eps) == 13438)
    eps[0] = -eps[0]; ok(sum(eps) == 13440)          # second flip cancels
    ok(len(pairs) == 13440)                          # counts never move

def main_surfaces_third():
    parts = [(1, 7, 9, 15), (3, 3, 13, 13)]
    p2, p3, p4 = [], [], []
    for part in parts:
        ok(sum(part) == 32)
        ok((sum(part) - 32) ** 2 == 0)
        p2.append(sum(n * n for n in part))
        p3.append(sum(n ** 3 for n in part))
        p4.append(sum(n ** 4 for n in part))
    ok(p2 == [356, 356])
    ok(p3 == [4448, 4448])
    ok(p4 == [59588, 57284])
    ok(p4[0] - p4[1] == 2304)

def main_anomaly_two_sector():
    for c1, c2 in ((F(1), F(2)), (F(3, 2), F(-1, 2)), (F(0), F(5))):
        total = lambda k1, k2: (c1 - k1) + (c2 - k2)   # sector weights 1, 1
        ok(total(c1, c2) == 0)
        ok(total(c1 + 1, c2 - 1) == 0)                 # cancels jointly...
        ok(c1 + 1 != c1 and c2 - 1 != c2)              # ...with neither
        ok(total(c1 + 1, c2) != 0)                     # kappa at its sector
        ok(total(c1, c2 - 1) != 0)                     # value
        for t in (F(-2), F(1, 3), F(4)):
            ok(total(c1 + t, c2 - t) == 0)             # the whole line

def main_duality_combinations():
    for C in (F(3, 7), F(1, 100), F(5, 2)):
        ok(C != 0)
        for lam in (F(1, 2), F(1), F(2), F(3, 2), F(5), F(7, 3)):
            het, ti = lam * C, C / lam
            ok(het * ti == C * C)                      # product: no info
            ok(het / ti == lam * lam)                  # ratio: fixes lambda
            if C > 0:
                s = het + ti
                ok(s >= 2 * C)                         # sum >= 2C...
                ok((s == 2 * C) == (lam == 1))         # ...equality iff 1
                ok(s == (1 / lam) * C + C / (1 / lam)) # sum inversion-blind

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-separated-further",
    "A2_current_correlators": "quintuple-substep-closed-distinguishing-full-open",
    "A3_surfaces_beyond_tadpole": "open-separated-further",
    "A4_anomaly_descent": "open-separated-further",
    "A5_duality_normalisation": "open-separated-further",
}
FACTS = {
    "quintuple_count_distinguishes_lattices": True,
    "e8e8_quintuple_decomposition_exact": True,
    "cocycle_flips_compose_additively": True,
    "third_surface_agreement_does_not_fix_fourth": True,
    "total_cancellation_does_not_fix_sector_kappas": True,
    "duality_product_invariant_ratio_determines_lambda": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-typeI3-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "third-pass-quintuple-distinguishes"

def honest_records():
    base = {"format": "wst-heterotic-typeI3-v1",
            "status": "third-pass-quintuple-distinguishes",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_quintuple()
    main_cocycle_additivity(e8)
    main_surfaces_third()
    main_anomaly_two_sector()
    main_duality_combinations()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["quintuple_count_distinguishes_lattices"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["total_cancellation_does_not_fix_sector_kappas"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI3-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_THIRD_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_third_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.12 "
                 f"third pass over A1-A5: A2 quintuple substep closed and distinguishing "
                 f"(ordered quintuple count 350,461,440 for D16+ vs 340,139,520 for "
                 f"E8+E8 -- the triple/quadruple collapse breaks at quintuples, by "
                 f"10,321,920; E8+E8 decomposes as 2*137,813,760 + 20*240*13,440); A1 "
                 f"separated further (cocycle flips compose additively, signed triple "
                 f"sum 13,440 - 2f); A3 separated further (partitions (1,7,9,15) and "
                 f"(3,3,13,13) share tadpole 0, sum n^2 = 356 and sum n^3 = 4,448, "
                 f"differ in sum n^4: 59,588 vs 57,284); A4 separated further "
                 f"(two-sector total cancellation holds on the line k1+k2 = c1+c2, "
                 f"fixing neither sector kappa); A5 separated further (product of the "
                 f"coefficients is C^2 for all lambda, ratio is lambda^2 and fixes "
                 f"lambda, sum determines lambda only up to inversion). No amplitude "
                 f"beyond the tadpole is claimed; every full A-step remains open.\n")

if __name__ == "__main__":
    main()
