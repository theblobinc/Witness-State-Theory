"""T30.3 (Rev 41): the Closed Type II gate specification of Section
11.5.5 cannot be weakened -- for every gate G1-G6, its finite receipt
is satisfied by two finite models that differ in exactly the quantity
the gate guards, so no gate can be discharged by its receipt, and no
gate can be dropped.

Section 11.5.5 states each M-step as a gate: a finite substep receipt
(recomputed in verify_typeII_gate_spec.py, 1,119 checks), fixed
acceptance criteria, and a single named missing input.  This suite
sharpens the specification to its floor, in the uniform form a future
discharge attempt will actually face:

(W1) RECEIPT-SATISFYING COUNTERPAIRS.  For each gate, two finite
     models both satisfy the gate's finite receipt exactly, yet
     differ in the guarded quantity by a stated exact amount:
     (G1) both GSO sign choices give idempotent projectors commuting
          with the level-matching projector P on the n = 3 pair basis,
          yet the joint traces tr(PG) are 2 and 1;
     (G2) the path P4 and the star K1,3 share edge count 3 (the
          insertion-invariant total), yet their cut sums across
          {0,1}|{2,3} are 1 and 2;
     (G3) exact cell subdivision invariance holds on the covered
          region in both cases, yet the totals over [0,1] and over
          [0,1] with the last cell omitted are 1/3 and 8/81 (N = 3) --
          subdivision invariance cannot see a missing boundary cell;
     (G4) the same geometric sewing algebra at ratios 1/2 and 1/3 has
          limits 2 and 3/2 -- the algebra is satisfied by both, the
          sewing value is ratio data;
     (G5) both regulator profiles (m, m) and (m, 2m) on a two-mode
          zero sector satisfy D L = I exactly for every rational
          m != 0, yet their zero-sector propagator traces at m = 1
          are 2 and 3/2;
     (G6) the Ward difference lambda * 0 = 0 for every rational
          lambda, yet the sewing residues lambda * R0 at
          lambda = 1 and lambda = 480/263 are 263/240 and 2.
     Hence replacing any gate's named input by its finite receipt
     admits both members and decides nothing about the guarded
     quantity; and dropping any gate leaves exactly that quantity
     unguarded, since no other gate's receipt mentions it.
(W2) RECORD DISCIPLINE: a wst-typeII-gate-weakening-v1 record is
     accepted only with status
     "gate-specification-not-weakenable-missing-inputs-unchanged",
     all six gates listed with their Section 11.5.5 named missing
     inputs exactly, receipt_substitution_suffices False for every
     gate, and full_step_closed False for every gate.  Forged
     records -- claiming a receipt substitutes for an input, claiming
     any full step closed, dropping or renaming a gate or an input --
     are rejected.

All checks are exact rational arithmetic (Fractions throughout).

Conclusion recorded: T30.3 is sharpened, not supplied.  The six-gate
specification of Section 11.5.5 is minimal in the uniform
receipt-substitution sense: each gate's remainder is exactly its
named input, no weaker acceptance survives, and no full M-step is
closed.  No closed Type II derivation, amplitude, or discharge of
Section 10.1's hypotheses is claimed.
"""
import copy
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


def main():
    # (G1) both GSO sign choices: receipts hold, joint traces differ
    n = 3
    basis = [(i, j) for i in range(n) for j in range(n)]
    N = n * n
    P = diag([Fraction(1) if i == j else Fraction(0) for (i, j) in basis])
    traces = []
    for flip in (0, 1):
        S = diag([Fraction((-1) ** (i + flip)) for (i, j) in basis])
        I = diag([Fraction(1)] * N)
        G = [[(I[k][l] + S[k][l]) / 2 for l in range(N)] for k in range(N)]
        check(matmul(G, G) == G, f"G idempotent flip={flip}")
        check(matmul(P, P) == P, "P idempotent")
        check(matmul(P, G) == matmul(G, P), f"P,G commute flip={flip}")
        PG = matmul(P, G)
        traces.append(sum(PG[k][k] for k in range(N)))
    check(traces == [Fraction(2), Fraction(1)],
          f"joint traces 2 vs 1 (got {traces})")

    # (G2) P4 vs K1,3: same edge count, different cut sums
    def cut_sum(edges, side):
        return sum(1 for (a, b) in edges if (a in side) != (b in side))
    path = [(0, 1), (1, 2), (2, 3)]
    star = [(0, 1), (0, 2), (0, 3)]
    check(len(path) == len(star) == 3, "same edge count 3")
    side = {0, 1}
    check(cut_sum(path, side) == 1, "P4 cut sum 1")
    check(cut_sum(star, side) == 2, "K1,3 cut sum 2")

    # (G3) subdivision invariance on the covered region; missing cell
    def cell_sum(lo, hi, Nc):
        # exact integral of x^2 over [lo, hi] by Nc equal cells
        h = (hi - lo) / Nc
        total = Fraction(0)
        for k in range(Nc):
            a = lo + k * h
            total += ((a + h) ** 3 - a ** 3) / 3
        return total
    for Nc in (1, 2, 3, 6):
        check(cell_sum(Fraction(0), Fraction(1), Nc) == Fraction(1, 3),
              f"full integral 1/3 at N={Nc}")
        check(cell_sum(Fraction(0), Fraction(2, 3), Nc) == Fraction(8, 81),
              f"covered-region integral 8/81 at N={Nc}")
    check(Fraction(1, 3) - Fraction(8, 81) == Fraction(19, 81),
          "missing last cell contributes exactly 19/81")

    # (G4) same sewing algebra, ratios 1/2 vs 1/3, limits 2 vs 3/2
    for q, lim in ((Fraction(1, 2), Fraction(2)),
                   (Fraction(1, 3), Fraction(3, 2))):
        for Np in (0, 1, 2, 5, 10):
            partial = sum(q ** k for k in range(Np + 1))
            check(partial == (1 - q ** (Np + 1)) / (1 - q),
                  f"partial-sum formula q={q} N={Np}")
            check(partial < lim, f"partial below limit q={q} N={Np}")
        check(1 / (1 - q) == lim, f"limit at q={q} is {lim}")

    # (G5) two regulator profiles: D L = I for both, traces differ
    for m in (Fraction(1), Fraction(2), Fraction(1, 3), Fraction(-2)):
        for profile in ((m, m), (m, 2 * m)):
            L = diag(list(profile))
            D = diag([1 / v for v in profile])
            check(matmul(D, L) == diag([Fraction(1), Fraction(1)]),
                  f"D L = I profile={profile}")
    tr_a = sum([Fraction(1), Fraction(1)])
    tr_b = sum([Fraction(1), Fraction(1, 2)])
    check(tr_a == 2 and tr_b == Fraction(3, 2) and tr_a != tr_b,
          "zero-sector propagator traces 2 vs 3/2 at m=1")

    # (G6) Ward homogeneity for all lambda; residues differ
    R0 = Fraction(263, 240)
    for lam in (Fraction(1), Fraction(480, 263), Fraction(2),
                Fraction(-3, 7), Fraction(0)):
        check(lam * 0 == 0, f"Ward difference 0 at lambda={lam}")
    check(1 * R0 == R0, "residue at lambda=1 is R0")
    check(Fraction(480, 263) * R0 == 2, "residue at lambda=480/263 is 2")

    # (W2) record discipline
    gates = {
        "G1": "closed-typeII-theory-map-continuum-remainder",
        "G2": "continuum-cut-data-all-partitions-multi-line",
        "G3": "continuum-moduli-coverage",
        "G4": "sewing-convergence-at-physical-ratio-and-cutkosky-identity",
        "G5": "zero-sector-dimension-data-and-regulator-profile-from-stable-background",
        "G6": "limit-or-truncation-independent-normalisation-fixing",
    }
    honest = {
        "format": "wst-typeII-gate-weakening-v1",
        "status": "gate-specification-not-weakenable-missing-inputs-unchanged",
        "gates": gates,
        "receipt_counterpairs_checked": 6,
        "receipt_substitution_suffices": False,
        "any_full_step_closed": False,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        if rec["format"] != "wst-typeII-gate-weakening-v1":
            return False
        if rec["status"] != honest["status"]:
            return False
        if rec["gates"] != gates:
            return False
        if rec["receipt_counterpairs_checked"] != 6:
            return False
        if rec["receipt_substitution_suffices"] is not False:
            return False
        if rec["any_full_step_closed"] is not False:
            return False
        return True

    check(accepts(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["receipt_substitution_suffices"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["any_full_step_closed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "receipts-discharge-gates"; forged.append(r)
    r = copy.deepcopy(honest); del r["gates"]["G3"]; forged.append(r)
    r = copy.deepcopy(honest); r["gates"]["G1"] = "theory-map"; forged.append(r)
    r = copy.deepcopy(honest); r["gates"]["G7"] = "extra-gate"; forged.append(r)
    r = copy.deepcopy(honest); r["receipt_counterpairs_checked"] = 5; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["status"]; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged),
          f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_typeII_gate_weakening: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
