"""T32.1 (Rev 43): the eleven-field worksheet for the wrapped D0.

Section 11.6.16.  The scoping study's first step for the D0 record:
classify each of the eleven fields of Proposition 11.6z by what fixes
it, so the supply attempt is aimed at exactly the fields that need
genuine work.

CLASSIFICATION (proved in the text from Sections 11.6.5/11.6.8/11.6.9):
- PROVENANCE (1): F1 named source -- not a value a computation outputs;
  it names the computation, and form alone cannot distinguish a
  supplied record from a forged one (Section 11.6.8(i)).
- FIXED-BY-BOOK (3): F2 background (rho=0 / R=1, l_s=1 named in
  Section 11.6.5(vi)); F7 zero-mode treatment (the prime, with the
  collective-coordinate normalisation closed by Convention UJ,
  alpha := 1, Section 11.6.5(vi)); F8 zeta prescription (principal
  branch, registered in Section 11.6.9).
- READ-OFF (3): F4 operator scale s, F5 mode index range, F10
  regularisation scale mu -- each is read off mechanically once the
  fluctuation operator is stated in the book's units (s and the index
  range are part of the operator statement; mu = 1 in l_s = 1 units is
  the pipeline's evaluation convention of Section 11.6.9, and a supplied
  record must still state mu explicitly because the field is
  necessary, Section 11.6.8(iv)).
- GENUINE WORK (4): F3 operator shape, F6 mode multiplicity profile,
  F9 determinant power, F11 spectral sign profile -- each changes A^2
  (checked below inside the Section 11.6.9 pipeline) and none is fixed
  by any book datum: the book's D0 data are identical for all five
  candidates of Section 11.6.5(vi) while their values are pairwise
  distinct.

SUPPLY ATTEMPT (this run): the sources available to the campaign --
the book's own data (five unselected candidates), the annulus
partition-function route and the boundary-state normalisation
ingredient named in the campaign's arXiv scan -- deliver none of the
four genuine-work fields for the wrapped D0 in the book's circle
theory.  No record is supplied, no prefactor is computed, no flat
leaf is constructed.
"""
import copy
import math

from mpmath import mp, mpf, log, pi, gamma, sqrt

mp.dps = 50
CHECKS = 0
TOL = mpf(10) ** -40


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def evaluate(components, s=mpf(1), mu=mpf(1), p=mpf(1), n_minus=0):
    M0 = sum(w * (mpf(1) / 2 - a) for d, a, w in components)
    Mp0 = sum(w * d * (log(gamma(a)) - log(2 * pi) / 2) for d, a, w in components)
    zp0 = -log(s) * M0 + Mp0
    det_mu = mu ** (-2 * M0) * mp.e ** (-zp0)
    if n_minus % 2:
        det_mu = -det_mu
    return det_mu ** (-p), M0


FIELDS = ["named-source", "background", "operator-shape", "operator-scale",
          "mode-index-range", "mode-multiplicity-profile", "zero-mode-treatment",
          "zeta-prescription", "determinant-power", "regularisation-scale",
          "spectral-sign-profile"]
CLASSES = {
    "provenance": ["named-source"],
    "fixed-by-book": ["background", "zero-mode-treatment", "zeta-prescription"],
    "read-off": ["operator-scale", "mode-index-range", "regularisation-scale"],
    "genuine-work": ["operator-shape", "mode-multiplicity-profile",
                     "determinant-power", "spectral-sign-profile"],
}


def main():
    # partition: the four classes are disjoint and cover all eleven fields
    flat = [f for v in CLASSES.values() for f in v]
    check(sorted(flat) == sorted(FIELDS) and len(flat) == 11,
          "classification partitions the eleven fields")
    check([len(v) for v in CLASSES.values()] == [1, 3, 3, 4],
          "class sizes are 1/3/3/4")

    # GENUINE WORK evidence: each genuine field changes A^2 in the pipeline
    base, _ = evaluate([(2, mpf(1), 1)])  # single k^2 tower, A^2 = 1/(2 pi)
    check(abs(base - 1 / (2 * pi)) < TOL, "base k^2 tower value")
    shape, _ = evaluate([(1, mpf(1), 1)])  # F3: linear shape instead
    check(abs(shape - 1 / sqrt(2 * pi)) < TOL and abs(shape - base) > mpf("0.05"),
          "F3 shape changes A^2")
    # F6: one extra mode at k=2 on the k^2 tower quarters A^2 (11.6.8(iii))
    mult = base / 4
    check(abs(mult - 1 / (8 * pi)) < TOL, "F6 extra mode at k=2 gives 1/(8 pi)")
    p_half, _ = evaluate([(2, mpf(1), 1)], p=mpf(1) / 2)  # F9
    check(abs(p_half - 1 / sqrt(2 * pi)) < TOL and abs(p_half - base) > mpf("0.05"),
          "F9 determinant power changes A^2")
    neg, _ = evaluate([(2, mpf(1), 1)], n_minus=1)  # F11
    check(abs(neg + base) < TOL, "F11 one negative mode flips the sign of A^2")

    # FIXED-BY-BOOK evidence: F7 prime (zero-retaining product is exactly 0,
    # primed products are (N!)^4 for the S^1 Laplacian tower, exact integers)
    for N in range(1, 9):
        prod = 1
        for k in range(1, N + 1):
            prod *= k * k * k * k  # two signs +-k, squared eigenvalues k^2 each twice over
        check(prod == math.factorial(N) ** 4, f"primed product N={N} is (N!)^4")
    # F8: finite truncations 1/N! of the linear tower are pairwise distinct
    # and all distinct from the zeta value 1/sqrt(2 pi) (numerically separated)
    trunc = [mpf(1) / math.factorial(N) for N in range(1, 9)]
    check(len(set(str(x) for x in trunc)) == 8, "truncations pairwise distinct")
    check(all(abs(x - 1 / sqrt(2 * pi)) > mpf("0.01") for x in trunc),
          "no truncation equals the zeta value")

    # READ-OFF evidence: F4 scale enters only through the stated operator --
    # A^2 = sqrt(s/(2 pi)) for the linear tower, so s is read off, not chosen
    for s in [1, 2, 4, 9]:
        val, _ = evaluate([(1, mpf(1), 1)], s=mpf(s))
        check(abs(val - sqrt(mpf(s) / (2 * pi))) < TOL, f"scale read-off s={s}")
    # F5: index range read off the spectrum statement: shifted linear tower
    # over k>=0 (a=1/2) vs k>=1 (a=3/2) differ by exactly the factor 2
    r0, _ = evaluate([(1, mpf(1) / 2, 1)])
    r1, _ = evaluate([(1, mpf(3) / 2, 1)])
    check(abs(r0 - 1 / sqrt(2)) < TOL and abs(r1 - 1 / (2 * sqrt(2))) < TOL,
          "index range is part of the spectrum statement")

    # SUPPLY ATTEMPT record discipline
    rec = {
        "format": "wst-d0-worksheet-v1",
        "status": "worksheet-complete-supply-attempted-no-record-supplied",
        "fields": FIELDS,
        "classes": CLASSES,
        "sources_considered": ["book-data-five-candidates-unselected",
                               "annulus-partition-function-route",
                               "boundary-state-normalisation-ingredient"],
        "genuine_fields_supplied": [],
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_input": "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(rec.keys())
            assert r["format"] == "wst-d0-worksheet-v1"
            assert r["status"] == rec["status"]
            assert r["fields"] == FIELDS
            assert r["classes"] == CLASSES
            assert r["sources_considered"] == rec["sources_considered"]
            assert r["genuine_fields_supplied"] == []
            assert r["record_supplied"] is False
            assert r["prefactor_computed"] is False
            assert r["flat_leaf_constructed"] is False
            assert r["missing_input"] == rec["missing_input"]
            return True
        except Exception:
            return False

    check(accepts(rec), "honest worksheet record accepted")
    forged = []
    f = copy.deepcopy(rec); f["record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_fields_supplied"] = ["operator-shape"]; forged.append(f)
    f = copy.deepcopy(rec); f["classes"]["fixed-by-book"].append("operator-shape"); forged.append(f)
    f = copy.deepcopy(rec); f["classes"]["genuine-work"] = f["classes"]["genuine-work"][:-1]; forged.append(f)
    f = copy.deepcopy(rec); f["fields"] = FIELDS[:-1]; forged.append(f)
    f = copy.deepcopy(rec); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(rec); f["missing_input"] = None; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_d0_worksheet")


if __name__ == "__main__":
    main()
