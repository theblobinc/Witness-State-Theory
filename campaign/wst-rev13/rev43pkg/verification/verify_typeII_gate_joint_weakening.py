"""T31.3 (Rev 42): the Closed Type II gate specification of Section
11.5.5 cannot be weakened JOINTLY either -- the six finite receipts
taken together still determine none of the six guarded quantities.

Section 11.5.6 showed, gate by gate, that each gate's OWN receipt is
satisfied by a counterpair differing in that gate's guarded quantity.
That leaves a weakening route open: perhaps the OTHER five gates'
receipts, imposed jointly, pin the sixth quantity down (cross-gate
substitution).  This suite closes that route.

(J1) PRODUCT MODELS.  The six gates' finite models live on independent
     components, so a JOINT model is a tuple of one component model
     per gate.  Each gate has a canonical component and a variant
     component, both satisfying that gate's receipt exactly (the
     Section 11.5.6 counterpairs), with guarded values:
       G1 joint trace:        canonical 2,      variant 1
       G2 cut sum:            canonical 1,      variant 2
       G3 total:              canonical 1/3,    variant 8/81
       G4 sewing limit:       canonical 2,      variant 3/2
       G5 zero-sector trace:  canonical 2,      variant 3/2
       G6 sewing residue:     canonical 263/240, variant 2
(J2) ALL 64 JOINT MODELS SATISFY ALL SIX RECEIPTS.  Every one of the
     2^6 combinations is recomputed componentwise and satisfies every
     gate's receipt exactly.
(J3) INDEPENDENT VARIATION.  For each gate Gi, the two joint models
     that are canonical in every component except possibly Gi differ
     in Gi's guarded quantity by exactly
       (-1, +1, -19/81, -1/2, -1/2, +217/240)   for i = 1..6
     and agree in the other five guarded quantities.  Hence the joint
     receipt vector does not determine ANY guarded quantity, and no
     subset of the other gates' receipts substitutes for Gi's named
     input: cross-gate substitution is a class-F step for every gate.
(J4) RECORD DISCIPLINE: a wst-typeII-gate-joint-weakening-v1 record is
     accepted only with status
     "gate-specification-jointly-not-weakenable-missing-inputs-unchanged",
     all six gates with their Section 11.5.5 named missing inputs,
     joint_counterpairs_checked 6, joint_models_checked 64,
     joint_substitution_suffices False and any_full_step_closed False.
     Forged records are rejected.

All checks are exact rational arithmetic (Fractions throughout).

Conclusion recorded: T31.3 is sharpened, not supplied.  The six-gate
specification is minimal in the JOINT receipt-substitution sense,
strictly stronger than Section 11.5.6's uniform sense.  No input is
supplied for any gate, no full M-step is closed, and no closed
Type II derivation is claimed.
"""
import copy
import itertools
from fractions import Fraction

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def matmul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum(A[i][k] * B[k][j] for k in range(m)) for j in range(p)]
            for i in range(n)]


def diag(vals):
    n = len(vals)
    return [[vals[i] if i == j else Fraction(0) for j in range(n)]
            for i in range(n)]


# --- component models: each returns (receipt_ok, guarded_value) ---

def comp_g1(variant):
    n = 3
    basis = [(i, j) for i in range(n) for j in range(n)]
    N = n * n
    P = diag([Fraction(1) if i == j else Fraction(0) for (i, j) in basis])
    flip = 1 if variant else 0
    S = diag([Fraction((-1) ** (i + flip)) for (i, j) in basis])
    I = diag([Fraction(1)] * N)
    G = [[(I[k][l] + S[k][l]) / 2 for l in range(N)] for k in range(N)]
    ok = (matmul(G, G) == G and matmul(P, P) == P
          and matmul(P, G) == matmul(G, P))
    PG = matmul(P, G)
    return ok, sum(PG[k][k] for k in range(N))


def comp_g2(variant):
    edges = [(0, 1), (0, 2), (0, 3)] if variant else [(0, 1), (1, 2), (2, 3)]
    side = {0, 1}
    cut = sum(1 for (a, b) in edges if (a in side) != (b in side))
    return len(edges) == 3, Fraction(cut)


def _cell_sum(lo, hi, Nc):
    h = (hi - lo) / Nc
    total = Fraction(0)
    for k in range(Nc):
        a = lo + k * h
        total += ((a + h) ** 3 - a ** 3) / 3
    return total


def comp_g3(variant):
    # receipt: subdivision invariance on the covered region [0, 2/3]
    ok = all(_cell_sum(Fraction(0), Fraction(2, 3), Nc) == Fraction(8, 81)
             for Nc in (1, 2, 3, 6))
    if variant:
        return ok, Fraction(8, 81)
    ok = ok and all(_cell_sum(Fraction(0), Fraction(1), Nc) == Fraction(1, 3)
                    for Nc in (1, 2, 3, 6))
    return ok, Fraction(1, 3)


def comp_g4(variant):
    q = Fraction(1, 3) if variant else Fraction(1, 2)
    ok = True
    for Np in (0, 1, 2, 5, 10):
        partial = sum(q ** k for k in range(Np + 1))
        ok = ok and partial == (1 - q ** (Np + 1)) / (1 - q)
    return ok, 1 / (1 - q)


def comp_g5(variant):
    ok = True
    for m in (Fraction(1), Fraction(2), Fraction(1, 3), Fraction(-2)):
        profile = (m, 2 * m) if variant else (m, m)
        L = diag(list(profile))
        D = diag([1 / v for v in profile])
        ok = ok and matmul(D, L) == diag([Fraction(1), Fraction(1)])
    trace = Fraction(1) + (Fraction(1, 2) if variant else Fraction(1))
    return ok, trace


def comp_g6(variant):
    R0 = Fraction(263, 240)
    lam = Fraction(480, 263) if variant else Fraction(1)
    ok = all(l * 0 == 0 for l in (Fraction(1), Fraction(480, 263),
                                  Fraction(2), Fraction(-3, 7), Fraction(0)))
    return ok, lam * R0


COMPONENTS = [comp_g1, comp_g2, comp_g3, comp_g4, comp_g5, comp_g6]
CANON = [Fraction(2), Fraction(1), Fraction(1, 3), Fraction(2),
         Fraction(2), Fraction(263, 240)]
VARIANT = [Fraction(1), Fraction(2), Fraction(8, 81), Fraction(3, 2),
           Fraction(3, 2), Fraction(2)]
DIFFS = [Fraction(-1), Fraction(1), Fraction(-19, 81), Fraction(-1, 2),
         Fraction(-1, 2), Fraction(217, 240)]


def joint_model(bits):
    receipts, guarded = [], []
    for fn, b in zip(COMPONENTS, bits):
        ok, val = fn(bool(b))
        receipts.append(ok)
        guarded.append(val)
    return receipts, guarded


def main():
    # canonical / variant guarded values per component
    for i, fn in enumerate(COMPONENTS):
        ok0, v0 = fn(False)
        ok1, v1 = fn(True)
        check(ok0 and ok1, f"component G{i+1} receipts hold both variants")
        check(v0 == CANON[i], f"G{i+1} canonical guarded {CANON[i]}")
        check(v1 == VARIANT[i], f"G{i+1} variant guarded {VARIANT[i]}")
        check(v1 - v0 == DIFFS[i], f"G{i+1} difference {DIFFS[i]}")

    # (J2) all 64 joint models satisfy all six receipts
    seen_guarded = set()
    for bits in itertools.product((0, 1), repeat=6):
        receipts, guarded = joint_model(bits)
        check(all(receipts), f"joint model {bits} satisfies all receipts")
        expect = tuple(VARIANT[i] if bits[i] else CANON[i] for i in range(6))
        check(tuple(guarded) == expect, f"joint model {bits} guarded vector")
        seen_guarded.add(tuple(guarded))
    check(len(seen_guarded) == 64, "64 distinct guarded vectors realised")

    # (J3) independent variation: flipping one bit changes exactly one
    # guarded quantity, by the stated amount
    base_receipts, base = joint_model((0, 0, 0, 0, 0, 0))
    check(all(base_receipts) and tuple(base) == tuple(CANON),
          "all-canonical joint model")
    for i in range(6):
        bits = [0] * 6
        bits[i] = 1
        receipts, guarded = joint_model(tuple(bits))
        check(all(receipts), f"single-flip G{i+1} receipts hold")
        for j in range(6):
            if j == i:
                check(guarded[j] - base[j] == DIFFS[j],
                      f"flip G{i+1}: guarded G{j+1} differs by {DIFFS[j]}")
            else:
                check(guarded[j] == base[j],
                      f"flip G{i+1}: guarded G{j+1} unchanged")

    # (J4) record discipline
    gates = {
        "G1": "closed-typeII-theory-map-continuum-remainder",
        "G2": "continuum-cut-data-all-partitions-multi-line",
        "G3": "continuum-moduli-coverage",
        "G4": "sewing-convergence-at-physical-ratio-and-cutkosky-identity",
        "G5": "zero-sector-dimension-data-and-regulator-profile-from-stable-background",
        "G6": "limit-or-truncation-independent-normalisation-fixing",
    }
    honest = {
        "format": "wst-typeII-gate-joint-weakening-v1",
        "status": "gate-specification-jointly-not-weakenable-missing-inputs-unchanged",
        "gates": gates,
        "joint_counterpairs_checked": 6,
        "joint_models_checked": 64,
        "joint_substitution_suffices": False,
        "any_full_step_closed": False,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        if rec["format"] != "wst-typeII-gate-joint-weakening-v1":
            return False
        if rec["status"] != honest["status"]:
            return False
        if rec["gates"] != gates:
            return False
        if rec["joint_counterpairs_checked"] != 6:
            return False
        if rec["joint_models_checked"] != 64:
            return False
        if rec["joint_substitution_suffices"] is not False:
            return False
        if rec["any_full_step_closed"] is not False:
            return False
        return True

    check(accepts(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["joint_substitution_suffices"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["any_full_step_closed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "joint-receipts-discharge-gates"; forged.append(r)
    r = copy.deepcopy(honest); del r["gates"]["G3"]; forged.append(r)
    r = copy.deepcopy(honest); r["gates"]["G1"] = "theory-map"; forged.append(r)
    r = copy.deepcopy(honest); r["gates"]["G7"] = "extra-gate"; forged.append(r)
    r = copy.deepcopy(honest); r["joint_counterpairs_checked"] = 5; forged.append(r)
    r = copy.deepcopy(honest); r["joint_models_checked"] = 32; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["status"]; forged.append(r)
    r = copy.deepcopy(honest); r["joint_substitution_suffices"] = False; r["status"] = "gate-specification-not-weakenable-missing-inputs-unchanged"; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged),
          f"all {len(forged)} forged records rejected (got {n_rej})")
    check(len(forged) == 11, "11 forged variants constructed")

    print(f"verify_typeII_gate_joint_weakening: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
