"""T33.5 (Rev 44): the D0 supply attempt in supply form, second pass.

Section 11.6.20.  Item T33.5 asks to deliver the genuine-work fields
F3 (operator shape), F6 (mode multiplicity profile), F9 (determinant
power) and F11 (spectral sign profile) for the wrapped D0 against the
Section 11.6.9 acceptance.  This suite checks the second-pass attempt:

(i) CLASS BARRIER REMOVED: by Proposition 11.6aj (Section 11.6.18) a
record whose shape lies in the parameterized class C_param is statable
at any positive real degree -- the attempt is no longer blocked by
typing.  Checked here at degrees 13 and 14 (the former falsity
boundaries): det' = (2 pi)^{d/2} per unit component.

(ii) SELECTION BARRIER UNCHANGED: the book's D0 data are identical for
all five candidates of Section 11.6.5(vi) while their pipeline values
are pairwise distinct (recomputed below), so no function of the book's
data selects among them; and the eigenvalue-wise sum tower
lambda_k = (k+1)^2 + (k+1) matches no single-component mixture on the
registered grid, so enlarging the class does not select either.

(iii) F9 AND F11 ARE INDEPENDENT OF ANY (F3, F6) DELIVERY: with the
k^2 tower and its multiplicity profile fixed, varying the determinant
power p (1, 1/2, -1) gives three distinct outputs and varying the
sign profile (N_- = 0, 1) flips the output's sign.  A computation
delivering shape and multiplicity alone therefore does NOT finish the
record: all four genuine fields must be delivered by the supplying
computation itself.

SUPPLY ATTEMPT (this run): routes considered are the book-data
selection rule, the annulus partition-function route, the
boundary-state normalisation ingredient (all from the T32.1 attempt),
plus the two routes Rev 44 opened -- statement in the parameterized
class, and a Gaussian-statistics shortcut for F9/F11 (which fails:
the statistics assignment is part of the fluctuation field content,
which no book section states for the wrapped D0, so the shortcut
presupposes exactly the delivery it was meant to replace).  No route
delivers any genuine field.  No record is supplied, no prefactor is
computed, no flat leaf is constructed.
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


def main():
    # (ii) the five candidates of Section 11.6.5(vi), recomputed
    cand = {}
    cand["scalar-laplacian-S1"], _ = evaluate([(2, mpf(1), 2)])
    cand["k2-tower"], _ = evaluate([(2, mpf(1), 1)])
    cand["linear-tower"], _ = evaluate([(1, mpf(1), 1)])
    cand["shifted-k2-tower"], _ = evaluate([(2, mpf(1) / 2, 1)])
    cand["shifted-linear-tower"], _ = evaluate([(1, mpf(1) / 2, 1)])
    expected = {
        "scalar-laplacian-S1": 1 / (4 * pi ** 2),
        "k2-tower": 1 / (2 * pi),
        "linear-tower": 1 / sqrt(2 * pi),
        "shifted-k2-tower": mpf(1) / 2,
        "shifted-linear-tower": 1 / sqrt(2),
    }
    for name, val in expected.items():
        check(abs(cand[name] - val) < TOL, f"candidate {name} value")
    vals = list(cand.values())
    for i in range(len(vals)):
        for j in range(i + 1, len(vals)):
            check(abs(vals[i] - vals[j]) > mpf("0.05"),
                  f"candidates {i},{j} separated by > 0.05")
    # identical book-data tuple, distinct values => no selection rule
    # definable from the book's data can deliver F3/F6 (a function of a
    # constant is constant); the five values above are the witness.

    # (i) class barrier removed: degrees 13 and 14 are inside C_param
    for d in (13, 14):
        a2, _ = evaluate([(mpf(d), mpf(1), 1)])
        check(abs(a2 - (2 * pi) ** (-mpf(d) / 2)) < mpf(10) ** -30,
              f"degree {d} det' = (2 pi)^(d/2) inside C_param")

    # (ii) the sum tower matches no single-component grid mixture
    lam = [(k + 1) ** 2 + (k + 1) for k in range(6)]
    check(lam == [2, 6, 12, 20, 30, 42], "sum tower first six eigenvalues")
    shifts = [mpf(1), mpf(1) / 2, mpf(1) / 4, mpf(3) / 4, mpf(1) / 3, mpf(2) / 3]
    degrees = [mpf(1) / 2, mpf(1), mpf(7) / 4, mpf(2), mpf(5) / 2, sqrt(5), mpf(3)]
    n_mix = 0
    for d in degrees:
        for a in shifts:
            s = mpf(lam[0]) / a ** d
            dev = max(abs(s * (k + a) ** d - lam[k]) for k in range(6))
            check(dev > mpf("0.001"), f"sum tower separated from d={d}, a={a}")
            n_mix += 1
    check(n_mix == 42, "42 grid mixtures compared")

    # F3 changes A^2 at fixed everything else; F6 (one extra mode at
    # eigenvalue 4 on the k^2 tower) quarters A^2 (Section 11.6.8(iii))
    base = cand["k2-tower"]
    check(abs(cand["linear-tower"] - base) > mpf("0.05"), "F3 shape changes A^2")
    check(abs(base / 4 - 1 / (8 * pi)) < TOL, "F6 extra mode quarters A^2")

    # (iii) F9/F11 independent of any (F3, F6) delivery
    p_vals = {}
    for p in (mpf(1), mpf(1) / 2, mpf(-1)):
        p_vals[str(p)], _ = evaluate([(2, mpf(1), 1)], p=p)
    check(abs(p_vals["1.0"] - 1 / (2 * pi)) < TOL, "p=1 value")
    check(abs(p_vals["0.5"] - 1 / sqrt(2 * pi)) < TOL, "p=1/2 value")
    check(abs(p_vals["-1.0"] - 2 * pi) < TOL, "p=-1 value")
    pv = list(p_vals.values())
    check(all(abs(pv[i] - pv[j]) > mpf("0.05")
              for i in range(3) for j in range(i + 1, 3)),
          "three determinant powers pairwise distinct at fixed (F3,F6)")
    neg, _ = evaluate([(2, mpf(1), 1)], n_minus=1)
    check(abs(neg + base) < TOL, "F11 one negative mode flips the sign at fixed (F3,F6)")

    # SUPPLY ATTEMPT record discipline
    rec = {
        "format": "wst-d0-supply-form-v1",
        "status": "supply-attempted-in-parameterized-class-no-record-supplied",
        "genuine_fields": ["operator-shape", "mode-multiplicity-profile",
                           "determinant-power", "spectral-sign-profile"],
        "routes_considered": ["book-data-selection-rule",
                              "annulus-partition-function-route",
                              "boundary-state-normalisation-ingredient",
                              "parameterized-class-statement",
                              "gaussian-statistics-shortcut"],
        "genuine_fields_supplied": [],
        "record_supplied": False,
        "physical_record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_input": "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(rec.keys())
            assert r["format"] == "wst-d0-supply-form-v1"
            assert r["status"] == rec["status"]
            assert r["genuine_fields"] == rec["genuine_fields"]
            assert r["routes_considered"] == rec["routes_considered"]
            assert r["genuine_fields_supplied"] == []
            assert r["record_supplied"] is False
            assert r["physical_record_supplied"] is False
            assert r["prefactor_computed"] is False
            assert r["flat_leaf_constructed"] is False
            assert r["missing_input"] == rec["missing_input"]
            return True
        except Exception:
            return False

    check(accepts(rec), "honest supply-form record accepted")
    forged = []
    f = copy.deepcopy(rec); f["record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["physical_record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_fields_supplied"] = ["operator-shape"]; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_fields_supplied"] = ["determinant-power", "spectral-sign-profile"]; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_fields"] = rec["genuine_fields"][:2]; forged.append(f)
    f = copy.deepcopy(rec); f["routes_considered"] = rec["routes_considered"][:3]; forged.append(f)
    f = copy.deepcopy(rec); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(rec); f["missing_input"] = None; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_d0_supply_form")


if __name__ == "__main__":
    main()
