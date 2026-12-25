"""T29.3 (Rev 40): the Closed Type II gates M1-M6, fully specified.

Sections 11.5.3/11.5.4 fence the closed Type II case: the finite
substeps that close are closed (Proposition 11.5a(i)), each remaining
step is separated by an exact counterpair (11.5a(ii)-(vii)), and no
full M-step is closed.  This suite does the part that does not wait
on a continuum construction, per the campaign's completion
discipline (Hugh, 2026-12-12): state each gate as a fully specified
check (finite substep receipt, acceptance criteria for a future
discharge, and the single named missing input), and re-verify every
gate's finite substep here in exact rational arithmetic, so a future
discharge attempt is judged against fixed criteria, not taste.

FINITE SUBSTEP RECEIPTS (all exact, Fractions throughout).
(M1) Projector substep: on the (i, j) pair basis for grid sizes
    n = 2, 3, 4, the level-matching projector P (i = j) and the GSO
    projector G = (1 + S)/2, S = diag((-1)^i), are idempotent and
    commuting, and P L0 = P Lbar0; joint trace tr(PG) at n = 4 is 2.
(M2) Ward substep: with I the inclusion Q^2 -> Q^3, P the projection
    back, and ell(v) = v_1, ell(I P v) = ell(v) for every rational v
    on a grid; insertion of IP on any subset of the internal edges
    of every full binary tree with up to 4 leaves leaves the tree's
    total ell-value unchanged.
(M3) Cell substep: subdivision invariance of the exact cell integral
    of x^2 over [0, 1] (value 1/3) for N = 1..6, and of x^2 y^2 over
    the unit square (value 1/9) for N = 1..3.
(M4) Sewing-behaviour substep: the same formal geometric sewing
    series has exact partial sums 2 - 2^-N at ratio 1/2, N + 1 at
    ratio 1, and alternating 1, 0 at ratio -1 -- convergence is
    ratio data, not a consequence of the sewing algebra.
(M5) Propagator substep: for L0 = diag(0, 1, 2) the pseudoinverse
    Delta = diag(0, 1, 1/2) satisfies Delta L0 = L0 Delta =
    1 - P_zero and Delta L0 Delta = Delta exactly, while det L0 = 0,
    so no inverse exists and the construction works precisely after
    the zero mode is projected out.
(M6) Normalisation substep: the Ward difference is homogeneous in
    the pairing scale lam (lam * 0 = 0 for every rational lam), while
    the sewing residue lam * R0 with R0 = 263/240 takes a distinct
    value for each lam; a matching datum fixes lam uniquely (target
    R0 gives lam = 1; target 2 gives lam = 480/263 != 1).

GATE RECORD: a wst-typeII-gate-spec-v1 record is accepted only if it
carries exactly the six gates, each with its verified finite substep
name, its named missing input, full_step_closed False, and the exact
acceptance list.  Forged records -- claiming any full step closed,
omitting a gate, renaming a missing input, or dropping an acceptance
criterion -- are rejected.

Conclusion recorded: T29.3's gates are closed at finite strength and
fully specified; every full M-step remains open, each awaiting
exactly its named continuum input.  No closed Type II derivation,
amplitude, or discharge of Section 10.1's hypotheses is claimed.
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
    return [[sum(A[i][k] * B[k][j] for k in range(m)) for j in range(p)] for i in range(n)]


def diag(vals):
    n = len(vals)
    return [[vals[i] if i == j else Fraction(0) for j in range(n)] for i in range(n)]


def main():
    # (M1) projector substep on pair bases, n = 2, 3, 4
    for n in (2, 3, 4):
        basis = [(i, j) for i in range(n) for j in range(n)]
        idx = {b: k for k, b in enumerate(basis)}
        N = n * n
        P = [[Fraction(0)] * N for _ in range(N)]
        G = [[Fraction(0)] * N for _ in range(N)]
        L0 = [[Fraction(0)] * N for _ in range(N)]
        Lb = [[Fraction(0)] * N for _ in range(N)]
        for (i, j), k in idx.items():
            if i == j:
                P[k][k] = Fraction(1)
            G[k][k] = Fraction(1) if i % 2 == 0 else Fraction(0)
            L0[k][k] = Fraction(i)
            Lb[k][k] = Fraction(j)
        check(matmul(P, P) == P, f"P idempotent n={n}")
        check(matmul(G, G) == G, f"G idempotent n={n}")
        check(matmul(P, G) == matmul(G, P), f"P,G commute n={n}")
        check(matmul(P, L0) == matmul(P, Lb), f"P L0 = P Lbar0 n={n}")
        if n == 4:
            PG = matmul(P, G)
            check(sum(PG[k][k] for k in range(N)) == 2, "tr(PG) = 2 at n=4")

    # (M2) Ward insertion invariance on finite trees
    def IP(v):
        return (v[0], v[1], Fraction(0))

    def ell(v):
        return v[0]

    grid = [Fraction(a, b) for a in (-2, -1, 0, 1, 2) for b in (1, 2)]
    for x in grid:
        for y in grid:
            for z in grid:
                check(ell(IP((x, y, z))) == ell((x, y, z)), "ell(IP v) = ell(v)")

    def trees(leaves):
        if len(leaves) == 1:
            yield ("L", leaves[0])
            return
        for k in range(1, len(leaves)):
            for l in trees(leaves[:k]):
                for r in trees(leaves[k:]):
                    yield ("N", l, r)

    def ev(t, inserts, path=()):
        if t[0] == "L":
            return t[1]
        l = ev(t[1], inserts, path + (0,))
        r = ev(t[2], inserts, path + (1,))
        s = (l[0] + r[0], l[1] + r[1], l[2] + r[2])
        return IP(s) if path in inserts else s

    def internal_paths(t, path=()):
        if t[0] == "L":
            return []
        return [path] + internal_paths(t[1], path + (0,)) + internal_paths(t[2], path + (1,))

    leafvecs = [(Fraction(1), Fraction(2), Fraction(3)), (Fraction(-1), Fraction(1, 2), Fraction(2)),
                (Fraction(3), Fraction(-2), Fraction(1)), (Fraction(1, 3), Fraction(1), Fraction(-1))]
    for nleaf in (2, 3, 4):
        for t in trees(leafvecs[:nleaf]):
            paths = internal_paths(t)
            base = ell(ev(t, set()))
            for mask in range(2 ** len(paths)):
                ins = {paths[k] for k in range(len(paths)) if mask >> k & 1}
                check(ell(ev(t, ins)) == base, "tree total invariant under IP insertions")

    # (M3) cell subdivision invariance
    for N in range(1, 7):
        tot = sum((Fraction(k + 1, N) ** 3 - Fraction(k, N) ** 3) / 3 for k in range(N))
        check(tot == Fraction(1, 3), f"int x^2 = 1/3 at N={N}")
    for N in range(1, 4):
        tot = Fraction(0)
        for a in range(N):
            for b in range(N):
                cx = (Fraction(a + 1, N) ** 3 - Fraction(a, N) ** 3) / 3
                cy = (Fraction(b + 1, N) ** 3 - Fraction(b, N) ** 3) / 3
                tot += cx * cy
        check(tot == Fraction(1, 9), f"int x^2 y^2 = 1/9 at N={N}")

    # (M4) sewing series behaviour by ratio
    for N in range(0, 11):
        check(sum(Fraction(1, 2) ** k for k in range(N + 1)) == 2 - Fraction(1, 2) ** N,
              "ratio 1/2 partial sum")
        check(sum(Fraction(1) for _ in range(N + 1)) == N + 1, "ratio 1 partial sum")
        check(sum(Fraction(-1) ** k for k in range(N + 1)) == (1 if N % 2 == 0 else 0),
              "ratio -1 partial sum alternates")

    # (M5) pseudoinverse propagator
    L0 = diag([Fraction(0), Fraction(1), Fraction(2)])
    D = diag([Fraction(0), Fraction(1), Fraction(1, 2)])
    Pz = diag([Fraction(1), Fraction(0), Fraction(0)])
    I3 = diag([Fraction(1)] * 3)
    one_minus_Pz = [[I3[i][j] - Pz[i][j] for j in range(3)] for i in range(3)]
    check(matmul(D, L0) == one_minus_Pz, "Delta L0 = 1 - P_zero")
    check(matmul(L0, D) == one_minus_Pz, "L0 Delta = 1 - P_zero")
    check(matmul(matmul(D, L0), D) == D, "Delta L0 Delta = Delta")
    det = (L0[0][0] * (L0[1][1] * L0[2][2] - L0[1][2] * L0[2][1])
           - L0[0][1] * (L0[1][0] * L0[2][2] - L0[1][2] * L0[2][0])
           + L0[0][2] * (L0[1][0] * L0[2][1] - L0[1][1] * L0[2][0]))
    check(det == 0, "det L0 = 0: no inverse exists")

    # (M6) normalisation homogeneous in lam; matching datum fixes lam
    R0 = Fraction(263, 240)
    lams = [Fraction(1), Fraction(2), Fraction(1, 2), Fraction(-3), Fraction(480, 263)]
    residues = [lam * R0 for lam in lams]
    check(len(set(residues)) == len(lams), "lam R0 distinct per lam")
    for lam in lams:
        check(lam * Fraction(0) == 0, "Ward difference homogeneous in lam")
    check(R0 / R0 == 1, "matching projected trace fixes lam = 1")
    check(Fraction(2) / R0 == Fraction(480, 263) != 1, "matching unprojected limit fixes lam = 480/263")

    # gate specification record discipline
    gates = [
        {"gate": "M1", "finite_substep": "level-matching-gso-projector-substep",
         "missing_input": "closed-typeII-theory-map-continuum-remainder", "full_step_closed": False},
        {"gate": "M2", "finite_substep": "ward-insertion-invariance-finite-trees",
         "missing_input": "continuum-cut-data-all-partitions-multi-line", "full_step_closed": False},
        {"gate": "M3", "finite_substep": "cell-subdivision-invariance-substep",
         "missing_input": "continuum-moduli-coverage", "full_step_closed": False},
        {"gate": "M4", "finite_substep": "sewing-series-behaviour-by-ratio",
         "missing_input": "sewing-convergence-at-physical-ratio-and-cutkosky-identity",
         "full_step_closed": False},
        {"gate": "M5", "finite_substep": "nonzero-mode-pseudoinverse-propagator",
         "missing_input": "zero-sector-dimension-data-and-regulator-profile-from-stable-background",
         "full_step_closed": False},
        {"gate": "M6", "finite_substep": "normalisation-fixed-only-by-external-matching-datum",
         "missing_input": "limit-or-truncation-independent-normalisation-fixing",
         "full_step_closed": False},
    ]
    spec = {
        "format": "wst-typeII-gate-spec-v1",
        "status": "gates-fully-specified-finite-substeps-closed-full-steps-open",
        "gates": gates,
        "acceptance": ["finite-substep-receipt-recomputed-exactly",
                       "full-step-marked-open-unless-named-input-supplied",
                       "discharge-requires-all-six-gates",
                       "no-hypothesis-of-10.1-discharged-by-a-finite-substep"],
        "any_full_step_closed": False,
        "section_10_1_hypotheses_discharged": False,
    }

    def accepts(rec):
        try:
            assert set(rec.keys()) == set(spec.keys())
            assert rec["format"] == spec["format"]
            assert rec["status"] == spec["status"]
            assert rec["gates"] == gates
            assert rec["acceptance"] == spec["acceptance"]
            assert rec["any_full_step_closed"] is False
            assert rec["section_10_1_hypotheses_discharged"] is False
            return True
        except Exception:
            return False

    check(accepts(spec), "honest gate specification record accepted")
    forged = []
    f = copy.deepcopy(spec); f["any_full_step_closed"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["gates"][0]["full_step_closed"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["gates"] = f["gates"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["gates"][2]["missing_input"] = "none"; forged.append(f)
    f = copy.deepcopy(spec); f["acceptance"] = f["acceptance"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["status"] = "closed-typeII-discharged"; forged.append(f)
    f = copy.deepcopy(spec); f["section_10_1_hypotheses_discharged"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["gates"][4]["finite_substep"] = "propagator-via-inverse"; forged.append(f)
    f = copy.deepcopy(spec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} GATES=6 FORGED_REJECTED={n_rej}")
    print("PASS verify_typeII_gate_spec")


if __name__ == "__main__":
    main()
