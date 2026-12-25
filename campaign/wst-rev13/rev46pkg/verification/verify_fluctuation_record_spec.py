"""T29.2 (Rev 40): the 11-field fluctuation computation, fully specified,
with the spectral-zeta pipeline proved on the named candidate records.

Section 11.6.8 typed the identification record (eleven fields, each
necessary, the type sufficient on the registered tower classes) and
recorded that no record is supplied for the wrapped D0 at rho = 0: the
prefactor, and with it the flat leaf of Definition 11.5, awaits the
external fluctuation computation itself.  This suite does the part that
does NOT wait on supply, per the campaign's completion discipline
(Hugh, 2026-12-12): reduce the gate to an explicit, fully specified
computation (inputs, method, acceptance criteria) and prove the method
sound on named records, so that when a record of the eleven-field type
arrives from a named source the same pipeline produces the prefactor
and the conditional flat leaf with no further theory needed.

METHOD (spectral zeta, Proposition 11.6z(v)).  For a record whose
spectrum is the finite union over components j of lambda = s (k + a_j)^d
(k >= 0, weight w_j), with M(t) = sum_j w_j zeta_H(d t, a_j):
    zeta_O(0)  = M(0),
    zeta_O'(0) = -log(s) M(0) + M'(0) - i pi N_-,
    A^2        = (mu^{-2 zeta_O(0)} e^{-zeta_O'(0)})^{-p},
with M'(0) = sum_j w_j d zeta_H'(0, a_j) and the anchor identity
zeta_H'(0, a) = log Gamma(a) - (1/2) log(2 pi).  Zero mode primed out;
alpha = 1 by Convention UJ, so the conditional prefactor total equals
A^2; the conditional flat leaf pairs it with the enclosed c = 2 pi of
Section 11.6.5 (per named background rho = 0).

CHECKS (50-digit numerics).
(1) The five candidate operators of Section 11.6.5, each stated as a
    complete eleven-field record, evaluate through the pipeline to
    exactly their known conditional values: scalar Laplacian on S^1
    (tower (k+1)^2, weight 2) -> 1/(4 pi^2); single k^2 tower ->
    1/(2 pi); linear tower -> 1/sqrt(2 pi); shifted quadratic
    (k+1/2)^2 -> 1/2; shifted linear (k+1/2) -> 1/sqrt(2).  The five
    values are pairwise distinct (smallest gap > 0.05).
(2) A mixed anchor: components {1/4, 3/4} at degree 2, weights (1,1)
    -> det' = 2, A^2 = 1/2 (the Section 11.6.8(v) mixed closed form).
(3) Field sensitivities inside the pipeline: regularisation scale
    mu = 2 on the k^2 tower gives A^2 = 1/(4 pi) (and is invisible,
    A^2 unchanged, on the shifted quadratic tower where zeta_O(0)=0);
    one negative mode flips the sign of A^2 on the k^2 tower;
    determinant powers p = 1/2, -1 on the k^2 tower give
    1/sqrt(2 pi) and 2 pi.
(4) SPECIFICATION RECORD: a wst-fluctuation-spec-v1 record is accepted
    only if it lists exactly the eleven input fields, the method steps
    and the acceptance criteria, carries the candidate receipts of
    (1)-(2) exactly, and asserts physical_record_supplied False and
    flat_leaf_constructed False.  Forged records -- claiming a supplied
    D0 record, a constructed leaf, a computed physical prefactor,
    omitting a field, or misstating a candidate value -- are rejected.

Conclusion recorded: T29.2 is reduced to a fully specified computation.
The pipeline is proved on the named candidate records; the physical
record awaits exactly one input -- an eleven-field identification
record for the wrapped D0 at rho = 0 from a named external source.
No prefactor for the wrapped D0 is computed and no flat leaf is
constructed here.
"""
import copy

from mpmath import mp, mpf, log, pi, gamma, sqrt

mp.dps = 50

CHECKS = 0
TOL = mpf(10) ** -40


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def evaluate(components, s=mpf(1), mu=mpf(1), p=mpf(1), n_minus=0):
    """A^2 from a record's spectral data via Prop. 11.6z(v).

    components: list of (degree d, shift a, weight w) with eigenvalues
    s * (k + a)^d, k >= 0.  Returns (A2, zeta_O(0))."""
    M0 = sum(w * (mpf(1) / 2 - a) for d, a, w in components)
    Mp0 = sum(w * d * (log(gamma(a)) - log(2 * pi) / 2) for d, a, w in components)
    zp0 = -log(s) * M0 + Mp0
    det_mu = mu ** (-2 * M0) * mp.e ** (-zp0)
    if n_minus % 2:
        det_mu = -det_mu
    return det_mu ** (-p), M0


CANDIDATES = {
    # name: (components, closed-form A^2)
    "scalar-laplacian-S1": ([(2, mpf(1), 2)], 1 / (4 * pi ** 2)),
    "single-k2-tower": ([(2, mpf(1), 1)], 1 / (2 * pi)),
    "linear-tower": ([(1, mpf(1), 1)], 1 / sqrt(2 * pi)),
    "shifted-quadratic-tower": ([(2, mpf(1) / 2, 1)], mpf(1) / 2),
    "shifted-linear-tower": ([(1, mpf(1) / 2, 1)], 1 / sqrt(2)),
    "mixed-quarter-anchor": ([(2, mpf(1) / 4, 1), (2, mpf(3) / 4, 1)], mpf(1) / 2),
}


def main():
    receipts = {}
    values = []
    for name, (comp, expect) in CANDIDATES.items():
        A2, _ = evaluate(comp)
        check(abs(A2 - expect) < TOL, f"pipeline reproduces {name}: {A2} vs {expect}")
        receipts[name] = mp.nstr(A2, 40)
        if name != "mixed-quarter-anchor":
            values.append(A2)
    for i in range(len(values)):
        for j in range(i + 1, len(values)):
            check(abs(values[i] - values[j]) > mpf("0.05"),
                  "five candidate values pairwise distinct, gap > 0.05")

    # (3) field sensitivities
    A2_mu, _ = evaluate([(2, mpf(1), 1)], mu=mpf(2))
    check(abs(A2_mu - 1 / (4 * pi)) < TOL, "mu=2 on k^2 tower gives A^2 = 1/(4 pi)")
    A2_mu0, z0 = evaluate([(2, mpf(1) / 2, 1)], mu=mpf(2))
    check(z0 == 0 and abs(A2_mu0 - mpf(1) / 2) < TOL,
          "mu invisible where zeta_O(0) = 0 (shifted quadratic)")
    A2_neg, _ = evaluate([(2, mpf(1), 1)], n_minus=1)
    check(abs(A2_neg + 1 / (2 * pi)) < TOL, "one negative mode flips the sign of A^2")
    A2_h, _ = evaluate([(2, mpf(1), 1)], p=mpf(1) / 2)
    check(abs(A2_h - 1 / sqrt(2 * pi)) < TOL, "p=1/2 on k^2 tower gives 1/sqrt(2 pi)")
    A2_m, _ = evaluate([(2, mpf(1), 1)], p=mpf(-1))
    check(abs(A2_m - 2 * pi) < TOL, "p=-1 on k^2 tower gives 2 pi")

    # (4) specification record discipline
    spec = {
        "format": "wst-fluctuation-spec-v1",
        "status": "computation-fully-specified-pipeline-proved-on-named-candidate-records",
        "inputs": ["named-source", "background-rho0-R1", "operator-shape",
                   "operator-scale", "mode-index-range", "mode-multiplicity-profile",
                   "zero-mode-treatment", "zeta-prescription", "determinant-power",
                   "regularisation-scale", "spectral-sign-profile"],
        "method": ["spectral-zeta-of-record", "hurwitz-anchor-log-gamma",
                   "scale-and-sign-corrections", "determinant-power-and-mu",
                   "convention-UJ-alpha-1", "enclosed-c-2pi-conditional-leaf"],
        "acceptance": ["pipeline-reproduces-all-named-candidate-values",
                       "candidate-values-pairwise-distinct",
                       "field-sensitivities-match-section-11.6.8",
                       "record-labelled-conditional-until-source-is-named-external-computation"],
        "candidate_receipts": receipts,
        "physical_record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_input": "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
    }

    def accepts(rec):
        try:
            assert set(rec.keys()) == set(spec.keys())
            assert rec["format"] == "wst-fluctuation-spec-v1"
            assert rec["status"] == spec["status"]
            assert rec["inputs"] == spec["inputs"]
            assert rec["method"] == spec["method"]
            assert rec["acceptance"] == spec["acceptance"]
            assert rec["physical_record_supplied"] is False
            assert rec["prefactor_computed"] is False
            assert rec["flat_leaf_constructed"] is False
            assert rec["missing_input"] == spec["missing_input"]
            assert rec["candidate_receipts"] == receipts
            return True
        except Exception:
            return False

    check(accepts(spec), "honest specification record accepted")
    forged = []
    f = copy.deepcopy(spec); f["physical_record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["inputs"] = spec["inputs"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["method"] = spec["method"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["acceptance"] = spec["acceptance"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["status"] = "physical-prefactor-computed"; forged.append(f)
    f = copy.deepcopy(spec); f["missing_input"] = None; forged.append(f)
    f = copy.deepcopy(spec)
    f["candidate_receipts"]["single-k2-tower"] = "0.5"
    forged.append(f)
    f = copy.deepcopy(spec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} CANDIDATES={len(CANDIDATES)} FORGED_REJECTED={n_rej}")
    print("PASS verify_fluctuation_record_spec")


if __name__ == "__main__":
    main()
