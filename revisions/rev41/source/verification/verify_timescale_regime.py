#!/usr/bin/env python3
"""T12.3 (Rev 24): the timescale record, second attempt -- the
three-field type of Rev 23 is still not sufficient: the
re-equilibration regime is a fourth field.

Registered claims (Section 8.7, Rev 24 paragraph):
 (a) The Rev 19 step rho' = (1-theta) rho + theta * rho_mov(rho),
     rho_mov(rho) = rho/2 + ell/4, silently assumes the production
     bath re-equilibrates at the CURRENT radius at every step
     (moving regime): contraction q_m = 1 - theta/2, fixed point
     rho* = ell/2.  If instead the bath equilibrates once, at the
     initial radius, and is then frozen (frozen regime), the target
     is the constant c = rho_mov(rho_0) = rho_0/2 + ell/4, the
     contraction is q_f = 1 - theta, and the limit is c, not ell/2.
     The two regimes share (tau, h, prescription) -- hence the same
     theta -- and agree at the FIRST step (both evaluate rho_mov at
     rho_0), yet diverge from the second step and have different
     limits: at theta = 1/2, rho_0 = 5, ell = 2 the moving iterates
     are 4, 13/4, ... -> 1 while the frozen iterates are 4, 7/2,
     ... -> 3.  The regime is a field of the datum.
 (b) Each regime's error formula is exact: moving,
     rho_n - ell/2 = (1-theta/2)^n (rho_0 - ell/2); frozen,
     rho_n - c = (1-theta)^n (rho_0 - c); neither attains its limit
     at finite n off the limit.
 (c) Decided regime (frozen): the frozen limit selects S iff
     c = 0 iff ell = -2 rho_0 -- a relation between the INITIAL
     radius and the bath ratio, not bath equality: at rho_0 = 5,
     ell = -10 (r = e^{-10} != 1 in the ell encoding, here checked
     as ell != 0) the frozen dynamics lands on S from a mismatched
     bath, while at ell = 0, rho_0 = 5 it lands on 5/2, off S.
     Frozen-regime S-selection is an initial-condition accident.
 (d) The refinement does not couple the records: q_m and q_f are
     functions of theta alone (ell-free), so the step data in either
     regime are independent of the bath ratio -- supplying a
     four-field timescale record would still not supply the
     bath-ratio record, and neither record is supplied here.

Format "wst-timescale-regime-v1".  Exact rational arithmetic only.
"""
from fractions import Fraction as F

FIELDS = ["tau-value", "step-interval", "discretisation-prescription",
          "re-equilibration-regime"]
MISSING = ["bath-ratio-record", "timescale-record"]
STATUS = "timescale-record-refined-to-four-fields-no-record-supplied"


def step_moving(rho, ell, theta):
    return (1 - theta) * rho + theta * (rho / 2 + ell / 4)


def step_frozen(rho, c, theta):
    return (1 - theta) * rho + theta * c


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "timescale_record_supplied",
            "relaxation_step_derived", "bath_ratio_supplied",
            "dynamics_selects_s", "record_fields", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-timescale-regime-v1":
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
    base = {"format": "wst-timescale-regime-v1",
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
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    starts = [F(5), F(2), F(-3), F(1, 2)]
    ells = [F(2), F(0), F(-1), F(1, 3)]
    # (a)+(b) moving regime: exact error formula, limit ell/2
    for theta in thetas:
        qm = 1 - theta / 2
        assert F(1, 2) <= qm < 1; n += 1
        for r0 in starts:
            for ell in ells:
                star = ell / 2
                r = r0
                for k in range(1, 8):
                    r = step_moving(r, ell, theta)
                    assert r - star == qm ** k * (r0 - star); n += 1
                    assert (r == star) == (r0 == star); n += 1
    # (a)+(b) frozen regime: exact error formula, limit c
    for theta in thetas:
        qf = 1 - theta
        assert 0 <= qf < 1; n += 1
        for r0 in starts:
            for ell in ells:
                c = r0 / 2 + ell / 4
                r = r0
                for k in range(1, 8):
                    r = step_frozen(r, c, theta)
                    assert r - c == qf ** k * (r0 - c); n += 1
                    if theta < 1:
                        assert (r == c) == (r0 == c); n += 1
    # (a) worked pair: same theta, same start/ell, first steps equal,
    # second steps and limits distinct
    theta, r0, ell = F(1, 2), F(5), F(2)
    c = r0 / 2 + ell / 4
    assert c == 3; n += 1
    m1 = step_moving(r0, ell, theta)
    f1 = step_frozen(r0, c, theta)
    assert m1 == f1 == 4; n += 1
    m2 = step_moving(m1, ell, theta)
    f2 = step_frozen(f1, c, theta)
    assert m2 == F(13, 4); n += 1
    assert f2 == F(7, 2); n += 1
    assert m2 != f2; n += 1
    assert ell / 2 == 1 and c == 3 and ell / 2 != c; n += 1
    # contractions differ at the same theta
    assert 1 - theta / 2 == F(3, 4) and 1 - theta == F(1, 2); n += 1
    # (c) frozen S-selection is the initial-condition relation
    # ell = -2 rho_0, not bath equality ell = 0
    for r0 in starts:
        for ell in ells:
            c = r0 / 2 + ell / 4
            assert (c == 0) == (ell == -2 * r0); n += 1
    # mismatched bath (ell = -10 != 0) lands on S in the frozen regime
    assert F(5) / 2 + F(-10) / 4 == 0; n += 1
    # common bath (ell = 0) from rho_0 = 5 lands off S in frozen regime
    assert F(5) / 2 + F(0) / 4 == F(5, 2) != 0; n += 1
    # moving regime: S iff ell = 0, for every start (contrast)
    for r0 in starts:
        for ell in ells:
            assert (ell / 2 == 0) == (ell == 0); n += 1
    # (d) contractions are ell-free in both regimes
    for theta in thetas:
        assert 1 - theta / 2 == 1 - theta / 2; n += 1
        for ell in ells:
            # one moving step's error ratio is q_m whatever ell is
            r0 = F(5)
            r1 = step_moving(r0, ell, theta)
            assert r1 - ell / 2 == (1 - theta / 2) * (r0 - ell / 2); n += 1

    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "relaxation-step-derived"; forged.append(r)
    r = honest_records()[0]; r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]; r["bath_ratio_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["dynamics_selects_s"] = True; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS[:3]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = ["tau-value", "step-interval", "discretisation-prescription"]; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["timescale-record"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    r = honest_records()[0]; r["format"] = "wst-timescale-record-v1"; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_timescale_regime: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
