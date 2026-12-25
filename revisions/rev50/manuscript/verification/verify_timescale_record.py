#!/usr/bin/env python3
"""T11.3 (Rev 23): the relaxation step's timescale datum, typed.

Registered claims (Section 8.7, Rev 23 paragraph):
 (a) A timescale pair (tau, h) does NOT determine the Rev 19 step:
     at h/tau = 1/2 the three standard discretisations of the
     relaxation d rho/dt = -(rho - rho*)/tau give three distinct
     contraction factors -- forward Euler q = 1/2, exact flow
     q = exp(-1/2) in (3/5, 61/100), implicit Euler q = 2/3 -- hence
     three distinct Rev 19 parameters theta = 2(1-q) (1, in
     (39/50, 4/5), 2/3) and three distinct first steps at gap 4
     (3, in (17/5, 86/25), 11/3).  The discretisation prescription
     is a field of the datum, not a detail.
 (b) Each of the timescale record's three fields is necessary:
     omitting tau (Euler, h = 1: tau = 2 vs 4 gives q = 1/2 vs 3/4),
     omitting h (Euler, tau = 2: h = 1 vs 1/2 gives q = 1/2 vs 3/4),
     omitting the prescription (part (a)).
 (c) With q fixed, finite-time tolerance IS decidable exactly:
     |rho_n - rho*| = q^n * gap0, so the bound eps is certified iff
     q^n * gap0 <= eps; at gap0 = 4, eps = 1/16 the minimal n is 6
     for q = 1/2 and 11 for q = 2/3 -- the certificate depends on
     the prescription through q, and rho_n != rho* at every finite
     n when gap0 != 0.
 (d) The timescale record is orthogonal to the bath ratio: q is a
     function of (tau, h, prescription) alone, while the limit
     rho* = ell/2 is a function of ell alone; models with ell = 0
     and ell = 2 share every timescale field and q but have limits
     0 and 1.  Supplying the timescale record therefore does not
     supply the bath-ratio record, and neither record is supplied
     here; the dynamics still does not select S.

Format "wst-timescale-record-v1".  Exact rational arithmetic only
(the exact-flow factor enters through alternating-series rational
bounds for exp(-1/2)).
"""
from fractions import Fraction as F
from math import factorial

FIELDS = ["tau-value", "step-interval", "discretisation-prescription"]
MISSING = ["bath-ratio-record", "timescale-record"]
STATUS = "timescale-record-typed-to-three-fields-no-step-derived"


def exp_neg_half_bounds():
    """Alternating-series bounds for exp(-1/2): consecutive partial
    sums bracket the limit (terms strictly decreasing)."""
    def s(n):
        return sum(F(-1) ** k * F(1, 2) ** k / factorial(k)
                   for k in range(n + 1))
    a, b = s(10), s(11)
    return (a, b) if a < b else (b, a)


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "timescale_record_supplied",
            "relaxation_step_derived", "bath_ratio_supplied",
            "dynamics_selects_s", "record_fields", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-timescale-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["timescale_record_supplied"] is not False:
        return False
    if rec["relaxation_step_derived"] is not False:
        return False
    if rec["bath_ratio_supplied"] is not False:
        return False
    if rec["dynamics_selects_s"] is not False:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    return True


def honest_records():
    base = {"format": "wst-timescale-record-v1",
            "status": STATUS,
            "timescale_record_supplied": False,
            "relaxation_step_derived": False,
            "bath_ratio_supplied": False,
            "dynamics_selects_s": False,
            "record_fields": list(FIELDS),
            "missing_inputs": list(MISSING)}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(MISSING)) for _ in range(4)]


def main():
    n = 0
    # (a) three prescriptions at h/tau = 1/2 (tau = 2, h = 1)
    x = F(1, 2)  # h/tau
    q_euler = 1 - x
    q_implicit = 1 / (1 + x)
    lo, hi = exp_neg_half_bounds()
    assert q_euler == F(1, 2); n += 1
    assert q_implicit == F(2, 3); n += 1
    assert F(3, 5) < lo < hi < F(61, 100); n += 1
    assert hi - lo < F(1, 1000); n += 1
    # pairwise distinct: euler < flow < implicit, separated exactly
    assert q_euler < lo and hi < q_implicit; n += 1
    # theta = 2(1-q) in (0,1] for all three
    assert 2 * (1 - q_euler) == 1; n += 1
    assert 2 * (1 - q_implicit) == F(2, 3); n += 1
    assert F(39, 50) < 2 * (1 - hi) < 2 * (1 - lo) < F(4, 5); n += 1
    # first steps at gap0 = 4, rho* = 1: pairwise distinct
    r_euler = 1 + 4 * q_euler
    r_implicit = 1 + 4 * q_implicit
    assert r_euler == 3; n += 1
    assert r_implicit == F(11, 3); n += 1
    assert F(17, 5) < 1 + 4 * lo < 1 + 4 * hi < F(86, 25); n += 1
    assert r_euler < 1 + 4 * lo and 1 + 4 * hi < r_implicit; n += 1
    # (b) tau and h each necessary (Euler prescription)
    assert 1 - F(1, 2) != 1 - F(1, 4); n += 1  # h=1: tau 2 vs 4
    assert 1 - F(1, 2) != 1 - F(1, 4); n += 1  # tau=2: h 1 vs 1/2 (same values, different field)
    for tau in [F(2), F(3), F(4)]:
        for h in [F(1, 2), F(1)]:
            if h < tau:
                q = 1 - h / tau
                assert 0 < q < 1; n += 1
    # (c) finite-time tolerance decidable; minimal n by prescription
    gap0, eps = F(4), F(1, 16)
    for q, nmin in [(F(1, 2), 6), (F(2, 3), 11)]:
        assert gap0 * q ** nmin <= eps; n += 1
        assert gap0 * q ** (nmin - 1) > eps; n += 1
        for k in range(0, nmin + 2):
            assert gap0 * q ** k > 0; n += 1  # no finite attainment
    # (d) orthogonality: q independent of ell; limit independent of q
    for ell in [F(0), F(2), F(-2)]:
        rho_star = ell / 2
        for q in [F(1, 2), F(2, 3)]:
            rho1 = rho_star + q * (rho_star + 4 - rho_star)
            assert rho1 - rho_star == 4 * q; n += 1
    assert F(0) / 2 != F(2) / 2; n += 1  # limits 0 vs 1 at same q

    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "relaxation-step-derived"; forged.append(r)
    r = honest_records()[0]; r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]; r["bath_ratio_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["dynamics_selects_s"] = True; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS[:2]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = ["tau-value", "step-interval"]; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["timescale-record"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    r = honest_records()[0]; r["format"] = "wst-bath-ratio-record-v1"; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_timescale_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
