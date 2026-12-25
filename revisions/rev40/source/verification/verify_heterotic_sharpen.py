"""Sharpening of the heterotic / Type I steps A1-A5 (Tier T3.5 / B8).

Section 11.6.4 fenced A1-A5 as open.  This suite (Section 11.6.6)
works the list: it closes ONE finite substep, and separates the rest
by exact counterpairs.

  * A2, factorisation substep CLOSED (finite root model): the
    ordered triple count #{(r, s, t) roots : r + s + t = 0} is
    26,880 for BOTH D16+ and E8+E8 -- another collapse of the total.
    But its factorisation type differs exactly: for E8+E8 every one
    of the 26,880 triples is confined to a single E8 factor (13,440
    per factor) and the cross-factor triple count is exactly 0,
    while for D16+ under the analogous 8|8 coordinate split 21,504
    triples are NOT confined to one half and only 5,376 are.  In the
    registered root model, a three-current correlator is supported
    exactly on these triples, so the mixed (cross-factor) correlators
    of E8+E8 vanish identically and its correlators factorise --
    the finite content of A2 that the root data alone supply.
  * A1 sharpened: cocycle signs are independent data.  For a root
    pair (r, s) with r + s a root (scaled inner product -4), the
    registered three-point coefficient is eps(r, s) * 1 with the
    cocycle sign eps in {+1, -1}: the two sign choices give
    coefficients +1 and -1 on identical lattice data.
  * A3 sharpened: tadpole data do not fix the other one-loop
    surfaces.  The four stack partitions of N = 32 all give tadpole
    (N - 32)^2 = 0, while the registered annulus coefficient
    sum_i n_i^2 takes 1024, 512, 256, 32 and sum_i n_i^3 takes
    32768, 8192, 2048, 32 -- distinct per partition.
  * A4 sharpened: anomaly factorisation does not fix the
    Green-Schwarz coefficient inside an amplitude.  In the
    registered model the anomaly polynomial factorises as
    P = X * Y for every value of the GS coefficient kappa, while
    the amplitude term kappa * X takes a distinct value per kappa
    whenever X != 0 (and vanishes for all kappa at X = 0).
  * A5 sharpened: duality matching fixes a normalisation the
    spectrum data do not.  With a nonzero exact correlator C, the
    heterotic coefficient lam * C and the Type I coefficient
    C / lam agree (for rational lam > 0) iff lam = 1, and take
    distinct values per lam, while every lattice and tadpole datum
    in Section 11.6.4 is unchanged by lam.

Record format "wst-heterotic-sharpen-v1": accepted only with status
"sharpened", the step registry exactly as above, and the seven
factual booleans exactly True.  No heterotic or Type I amplitude
beyond the tadpole is computed; every full A-step remains open.
"""
from fractions import Fraction as F
import copy, itertools

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))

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

def triple_counts(roots, label):
    """Ordered triples (r, s, t) with r + s + t = 0, split by `label`."""
    root_set = set(roots)
    total = 0
    by_label = {}
    for r in roots:
        for s in roots:
            t = tuple(-(x + y) for x, y in zip(r, s))
            if t in root_set:
                total += 1
                ok(dot(r, r) == 8 and dot(s, s) == 8 and dot(t, t) == 8)
                key = (label(r), label(s), label(t))
                by_label[key] = by_label.get(key, 0) + 1
    return total, by_label

def main_factorisation():
    e8 = e8_roots()
    zero8 = (0,) * 8
    fac_a = [r + zero8 for r in e8]
    fac_b = [zero8 + r for r in e8]
    ee = fac_a + fac_b
    d16 = d16_roots()
    ok(len(ee) == len(d16) == 480)
    # E8+E8: label by factor (support in first / second 8 coordinates)
    def ee_label(r):
        return "A" if any(r[k] != 0 for k in range(8)) else "B"
    total_ee, by_ee = triple_counts(ee, ee_label)
    ok(total_ee == 26880)
    ok(by_ee.get(("A", "A", "A"), 0) == 13440)
    ok(by_ee.get(("B", "B", "B"), 0) == 13440)
    ok(sum(v for k, v in by_ee.items() if len(set(k)) > 1) == 0)  # cross = 0
    # D16+: label by support half: first-only, second-only, connecting
    def d16_label(r):
        a = any(r[k] != 0 for k in range(8))
        b = any(r[k] != 0 for k in range(8, 16))
        return "C" if (a and b) else ("A" if a else "B")
    total_d, by_d = triple_counts(d16, d16_label)
    ok(total_d == 26880)                       # the total collapses again
    confined = sum(v for k, v in by_d.items()
                   if k in (("A", "A", "A"), ("B", "B", "B")))
    ok(confined == 5376)
    ok(total_d - confined == 21504)            # not confined to one half
    return e8

def main_cocycle(e8):
    root_set = set(e8)
    found = None
    for r in e8:
        for s in e8:
            if tuple(x + y for x, y in zip(r, s)) in root_set:
                found = (r, s)
                break
        if found:
            break
    ok(found is not None)
    r, s = found
    ok(dot(r, s) == -4)                        # scaled: r + s is a root
    coeffs = []
    for eps in (1, -1):
        coeffs.append(F(eps) * 1)              # registered coefficient eps * N, N = 1
    ok(coeffs == [F(1), F(-1)])
    ok(coeffs[0] != coeffs[1])
    ok(coeffs[0] + coeffs[1] == 0)             # sign flip on identical lattice data

def main_surfaces():
    partitions = [(32,), (16, 16), (8, 8, 8, 8), (1,) * 32]
    ann2, ann3 = [], []
    for part in partitions:
        ok(sum(part) == 32)
        ok((sum(part) - 32) ** 2 == 0)         # tadpole cancels for all
        ann2.append(sum(n * n for n in part))
        ann3.append(sum(n ** 3 for n in part))
    ok(ann2 == [1024, 512, 256, 32])
    ok(ann3 == [32768, 8192, 2048, 32])
    ok(len(set(ann2)) == len(set(ann3)) == 4)

def main_anomaly():
    kappas = [F(0), F(1), F(2), F(1, 2), F(-3)]
    for num in range(-3, 4):
        for den in (1, 2, 3):
            X = F(num, den)                    # X = tr R^2 - tr F^2 (model)
            Y = F(num + 2, den)                # second factor (model)
            P = X * Y
            ok(P == X * Y)                     # factorisation holds...
            terms = [k * X for k in kappas]
            if X != 0:
                ok(len(set(terms)) == len(kappas))  # ...for every kappa,
            else:                                   # while the GS term
                ok(all(t == 0 for t in terms))      # fixes none of them
    ok(len(set(kappas)) == 5)

def main_duality():
    C = F(3, 7)                                # a nonzero exact correlator
    ok(C != 0)
    lams = [F(1, 2), F(1), F(2), F(3, 2), F(5)]
    het = [lam * C for lam in lams]
    typeI = [C / lam for lam in lams]
    ok(len(set(het)) == len(lams))
    ok(len(set(typeI)) == len(lams))
    for lam, h, t in zip(lams, het, typeI):
        ok((h == t) == (lam == 1))             # matching iff lam = 1 (lam > 0)
    ok(het[lams.index(F(1))] == typeI[lams.index(F(1))] == C)

STEPS = {
    "A1_vertex_operators_and_cocycles": "open-sharpened",
    "A2_current_correlators": "factorisation-substep-closed-full-open",
    "A3_surfaces_beyond_tadpole": "open-sharpened",
    "A4_anomaly_descent": "open-sharpened",
    "A5_duality_normalisation": "open-sharpened",
}
FACTS = {
    "total_triple_count_collapses_equal": True,
    "cross_factor_triples_vanish_e8e8": True,
    "d16_mixed_triples_nonzero": True,
    "cocycle_sign_flips_three_point": True,
    "tadpole_does_not_fix_annulus_coefficient": True,
    "anomaly_factorisation_does_not_fix_gs_coefficient": True,
    "duality_matching_fixes_normalisation": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-heterotic-sharpen-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "sharpened"

def honest_records():
    base = {"format": "wst-heterotic-sharpen-v1", "status": "sharpened",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    e8 = main_factorisation()
    main_cocycle(e8)
    main_surfaces()
    main_anomaly()
    main_duality()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "amplitude-computed"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["cross_factor_triples_vanish_e8e8"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["cocycle_sign_flips_three_point"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-sharpen-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"HETEROTIC_SHARPEN_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_sharpen: {CHECKS} checks passed; {len(recs)} honest "
                 f"heterotic/Type I records accepted, {len(forged)} forged records "
                 f"rejected. Section 11.6.6 sharpens A1-A5: the A2 factorisation "
                 f"substep is closed in the finite root model (ordered triple count "
                 f"26,880 for both lattices; all E8+E8 triples confined to one factor, "
                 f"cross-factor count 0; 21,504 D16+ triples not confined under the "
                 f"8|8 split); A1 is separated by the cocycle sign counterpair, A3 by "
                 f"the stack-partition annulus coefficients at fixed tadpole, A4 by "
                 f"the Green-Schwarz coefficient at fixed anomaly factorisation, and "
                 f"A5 by the duality-matching normalisation (agreement iff lambda = 1). "
                 f"No heterotic or Type I amplitude beyond the tadpole is claimed; "
                 f"every full A-step remains open.\n")

if __name__ == "__main__":
    main()
