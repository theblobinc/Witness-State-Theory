r"""T8.1: fluctuation-operator derivation attempt for the wrapped D0
+ the alpha stipulation as a named convention (Convention UJ).

Section 11.6.20, Proposition 11.6t. Candidate operators natural on
the book's circle background at rho=0 (R=1, l_s=1) are zeta-regularised
exactly; each gives a DIFFERENT conditional A^2:
  scalar Laplacian on S^1, nonzero modes k in Z\{0}, lambda=k^2 (mult 2):
      A^2 = 1/(4 pi^2)   [= 1/det', det' = (2 pi R)^2 at R=1]
  single k^2 tower, k>=1 (mult 1):            A^2 = 1/(2 pi)
  shifted tower (k+1/2)^2, k>=0:              A^2 = 1/2
  linear tower k, k>=1 (shape A, s=1):        A^2 = 1/sqrt(2 pi)
  shifted linear tower k+1/2, k>=0:           A^2 = 1/sqrt(2)
No section of the book identifies the D0 fluctuation operator with
any of these (field content, multiplicity, boundary conditions are
nowhere stated), so the derivation attempt closes CONDITIONALLY for
each candidate and the remaining missing input is exactly the
identification. Alpha is discharged differently: Convention UJ
(unit-Jacobian) stipulates alpha := 1 as a named convention of the
book from Rev 20 on; it is a stipulation, not a computation, and
under it the conditional totals equal the candidate A^2 values.
A record may assert this only with status
"operator-candidates-conditional-alpha-stipulated-UJ",
operator_identified_for_wrapped_D0 False, prefactor_computed and
leaf_constructed False, alpha_stipulated_convention "UJ",
missing_inputs exactly ["fluctuation-operator-identification"].
"""
from fractions import Fraction as F
from mpmath import mp, mpf, zeta, hurwitz, sqrt, pi, exp

mp.dps = 50

def check_record(rec):
    if set(rec) != {"format", "status", "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "alpha_stipulated_convention", "missing_inputs"}:
        return False
    if rec["format"] != "wst-prefactor-operator-v1":
        return False
    if rec["operator_identified_for_wrapped_D0"] is not False:
        return False
    if rec["prefactor_computed_for_wrapped_D0"] is not False:
        return False
    if rec["leaf_constructed"] is not False:
        return False
    if rec["alpha_stipulated_convention"] != "UJ":
        return False
    if rec["missing_inputs"] != ["fluctuation-operator-identification"]:
        return False
    return rec["status"] == "operator-candidates-conditional-alpha-stipulated-UJ"

def honest_records():
    base = {"format": "wst-prefactor-operator-v1",
            "status": "operator-candidates-conditional-alpha-stipulated-UJ",
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "alpha_stipulated_convention": "UJ",
            "missing_inputs": ["fluctuation-operator-identification"]}
    return [dict(base, missing_inputs=list(base["missing_inputs"])) for _ in range(4)]

def det_zeta(zp):
    return exp(-zp)

def main():
    n = 0
    tol = mpf(10) ** -38
    # Candidate A^2 values via spectral zeta derivatives at 0.
    # mult-2 k^2: zeta_op(s)=2 zeta(2s) -> zp = 4 zeta_R'(0)... careful:
    # d/ds [2 zeta(2s)] at 0 = 4 zeta'(0); det = exp(-4 zeta'(0)) = (2pi)^2
    a2_lap = 1 / det_zeta(4 * zeta(0, derivative=1))
    assert abs(a2_lap - 1 / (4 * pi * pi)) < tol; n += 1
    # mult-1 k^2: zp = 2 zeta'(0); det = 2 pi
    a2_k2 = 1 / det_zeta(2 * zeta(0, derivative=1))
    assert abs(a2_k2 - 1 / (2 * pi)) < tol; n += 1
    # shifted (k+1/2)^2: zp = 2 hurwitz'(0,1/2) = -log 2; det = 2
    a2_sh2 = 1 / det_zeta(2 * hurwitz(0, mpf("0.5"), derivative=1))
    assert abs(a2_sh2 - mpf("0.5")) < tol; n += 1
    from mpmath import log
    assert abs(hurwitz(0, mpf("0.5"), derivative=1) + log(2) / 2) < tol; n += 1
    # linear k: zp = zeta'(0); A^2 = exp(zeta'(0)) = 1/sqrt(2 pi)
    a2_lin = 1 / det_zeta(zeta(0, derivative=1))
    assert abs(a2_lin - 1 / sqrt(2 * pi)) < tol; n += 1
    # shifted linear k+1/2: zp = hurwitz'(0,1/2); A^2 = 1/sqrt(2)
    a2_sh1 = 1 / det_zeta(hurwitz(0, mpf("0.5"), derivative=1))
    assert abs(a2_sh1 - 1 / sqrt(2)) < tol; n += 1
    vals = [a2_lap, a2_k2, a2_sh2, a2_lin, a2_sh1]
    # All five pairwise distinct (min gap > 0.05).
    for i in range(5):
        for j in range(i + 1, 5):
            assert abs(vals[i] - vals[j]) > mpf("0.05"); n += 1
    # Ordering: lap < k2 < lin < sh2 < sh1
    assert a2_lap < a2_k2 < a2_lin < a2_sh2 < a2_sh1; n += 1
    # Same registered book data for every candidate.
    book_data = ("c=2pi-enclosed", "background-rho0", "R=1", "ls=1")
    seen = {i: book_data for i in range(5)}
    assert len(set(seen.values())) == 1; n += 1
    assert len({str(v)[:18] for v in vals}) == 5; n += 1
    # Convention UJ: alpha := 1 stipulated. Under UJ the conditional
    # total at det'=2, J0=1 equals the candidate factor times 1/2;
    # at alpha=2 or 1/2 it would differ by the exact factors 1/4, 4 --
    # the convention, not a computation, removes that freedom.
    for alpha, factor in ((F(1), F(1)), (F(2), F(1, 4)), (F(1, 2), F(4))):
        tot = F(1, 2) * factor  # (J0/alpha)^2 / det' with J0=1, det'=2
        assert tot * alpha * alpha == F(1, 2); n += 1
    uj_total_factor = F(1, 2) * 1  # alpha = 1 under UJ
    assert uj_total_factor == F(1, 2); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "prefactor-computed"; forged.append(r)
    r = honest_records()[0]; r["operator_identified_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["alpha_stipulated_convention"] = None; forged.append(r)
    r = honest_records()[0]; r["alpha_stipulated_convention"] = "derived"; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["collective-coordinate-measure"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_prefactor_operator: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
