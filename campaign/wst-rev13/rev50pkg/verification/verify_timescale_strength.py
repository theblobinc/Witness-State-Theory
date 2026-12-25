"""The timescale record, fifth attempt (Tier T15.3, from T14.3):
supply a bath-ratio record value or a four-field timescale
record (tau value, step interval, discretisation prescription,
re-equilibration schedule as period AND phase), the two records
proved independent; or further decided regimes.

Section 8.7 (Rev 27).  Rev 26 refined the fourth field to the
FULL schedule (period m AND phase p, equivalently the set of
re-equilibration steps).  That refinement still silently assumes
each re-equilibration is COMPLETE: at a re-equilibration step the
target is reset exactly to c = rho/2 + ell/4.  This suite shows
the schedule alone is still not the record:

  (i) PARTIAL RE-EQUILIBRATION DECIDED: let the target at each
      re-equilibration step after the initial one move only a
      fraction phi in (0,1] of the way to the complete target,
      c+ = (1-phi) c + phi (rho/2 + ell/4) (phi = 1 is the
      Rev 25/26 case; the initial target at step 0 is the
      complete one).  Writing e = rho - ell/2, d = c - ell/2 and
      a = (1-theta)^L for a block of length L, the block map is
      e_L = a e + (1-a) d, d+ = phi e_L/2 + (1-phi) d.  All
      coefficients are nonnegative, so e and d keep the sign of
      e_0 (with d_0 = e_0/2) and neither attains 0 in finite
      steps from rho_0 != ell/2; over two blocks the max norm
      contracts by the factor 1 - (1-a) phi/2 in (0,1), so the
      limit is ell/2 for every phi, selecting S if and only if
      ell = 0.
  (ii) SAME SCHEDULE, DIFFERENT TRAJECTORY AND CERTIFICATE: at
      theta = 1/2, rho_0 = 5, ell = 2, m = 2, p = 2 the complete
      schedule (phi = 1) iterates 5, 4, 7/2, 23/8, 41/16,
      139/64, ... while phi = 1/2 iterates 5, 4, 7/2, 49/16,
      91/32, 655/256, ... -- agreement through the first
      re-equilibration step, divergence from step 3.  The
      tolerance certificate at eps = 2 differs: minimal
      certifying step n = 3 at phi = 1 against n = 4 at
      phi = 1/2.  At theta = 1, m = 2, p = 2: phi = 1 gives
      5, 3, 3, 2, 2, 3/2, ... against phi = 1/2 giving
      5, 3, 3, 5/2, 5/2, 17/8, ....
  (iii) TYPE REFINEMENT: two records sharing (tau, h,
      prescription) and the same full schedule (m, p) therefore
      do not determine the step: the fourth field must carry
      the re-equilibration STRENGTH phi as well -- period,
      phase AND strength.  The field count stays four; the
      fourth field's value type refines again.

Neither record is supplied: no bath ratio is computed, no
relaxation step is derived, and the dynamics does not select
S unconditionally.  The block coefficients are functions of
theta, L and phi alone, free of ell, so the records remain
independent.

A `wst-timescale-strength-v1` record may assert this outcome
only with status
"full-schedule-insufficient-re-equilibration-strength-required",
strength_decided True, schedule_alone_sufficient False,
timescale_record_supplied, bath_ratio_supplied,
relaxation_step_derived and dynamics_selects_s all False,
fourth_field exactly
"re-equilibration-schedule-period-phase-and-strength",
and missing_inputs exactly ["bath-ratio-record",
"timescale-record"].
"""
from fractions import Fraction as F

MISSING = ["bath-ratio-record", "timescale-record"]
STATUS = ("full-schedule-insufficient-"
          "re-equilibration-strength-required")
FOURTH = "re-equilibration-schedule-period-phase-and-strength"

def check_record(rec):
    if set(rec) != {"format", "status", "strength_decided",
                    "schedule_alone_sufficient",
                    "timescale_record_supplied",
                    "bath_ratio_supplied",
                    "relaxation_step_derived",
                    "dynamics_selects_s", "fourth_field",
                    "missing_inputs"}:
        return False
    if rec["format"] != "wst-timescale-strength-v1":
        return False
    if rec["strength_decided"] is not True:
        return False
    for k in ("schedule_alone_sufficient",
              "timescale_record_supplied", "bath_ratio_supplied",
              "relaxation_step_derived", "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    if rec["fourth_field"] != FOURTH:
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-timescale-strength-v1",
            "status": STATUS,
            "strength_decided": True,
            "schedule_alone_sufficient": False,
            "timescale_record_supplied": False,
            "bath_ratio_supplied": False,
            "relaxation_step_derived": False,
            "dynamics_selects_s": False,
            "fourth_field": FOURTH,
            "missing_inputs": list(MISSING)}
    return [dict(base, missing_inputs=list(MISSING))
            for _ in range(4)]

def run_schedule(theta, rho0, ell, m, p, phi, steps):
    """Re-equilibration at 0, p, p+m, ...; the step-0 target is
    complete, later re-equilibrations move the target a
    fraction phi of the way to rho/2 + ell/4."""
    rho = rho0
    c = rho / 2 + ell / 4
    out = [rho]
    nxt = p
    for s in range(1, steps + 1):
        rho = (1 - theta) * rho + theta * c
        out.append(rho)
        if s == nxt:
            c = (1 - phi) * c + phi * (rho / 2 + ell / 4)
            nxt += m
    return out

def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    phis = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    rhos = [F(5), F(-3), F(0), F(7, 2)]
    ells = [F(2), F(-10), F(0), F(1, 3)]
    # (i) Block map: from a re-equilibration point with error
    # e and target offset d, a block of length L then a partial
    # update give e_L = a e + (1-a) d, d+ = phi e_L/2 + (1-phi) d,
    # with a = (1-theta)^L; ell-free.
    for theta in thetas:
        for phi in phis:
            for L in range(1, 6):
                a = (1 - theta) ** L
                for rho in rhos:
                    for ell in ells:
                        for d0 in (F(1, 2), F(-3, 2), F(2)):
                            e0 = rho - ell / 2
                            r = rho
                            c = ell / 2 + d0
                            for _ in range(L):
                                r = (1 - theta) * r + theta * c
                            eL = r - ell / 2
                            assert eL == a * e0 + (1 - a) * d0
                            n += 1
                            dnew = ((1 - phi) * d0
                                    + phi * eL / 2)
                            assert dnew == (phi * eL / 2
                                            + (1 - phi) * d0)
                            n += 1
    # Two-block max-norm contraction factor in (0,1).
    for theta in thetas:
        for phi in phis:
            for L in range(1, 6):
                a = (1 - theta) ** L
                factor = 1 - (1 - a) * phi / 2
                assert F(0) < factor < 1; n += 1
    # Sign preservation and no finite attainment from
    # rho_0 != ell/2 (initial target complete, d_0 = e_0/2).
    for theta in thetas:
        for phi in phis:
            for m in range(1, 5):
                for p in range(1, m + 1):
                    for rho in rhos:
                        for ell in ells:
                            if rho == ell / 2:
                                continue
                            seq = run_schedule(
                                theta, rho, ell, m, p, phi,
                                3 * m + p)
                            errs = [v - ell / 2 for v in seq]
                            assert all(e != 0 for e in errs)
                            n += 1
                            s0 = 1 if errs[0] > 0 else -1
                            assert all(
                                (e > 0) == (s0 > 0) for e in errs)
                            n += 1
                            assert abs(errs[-1]) < abs(errs[0])
                            n += 1
    # S-selection iff ell = 0, every strength.
    for theta in thetas:
        for phi in phis:
            for m in (1, 2, 3):
                for p in range(1, m + 1):
                    s0 = run_schedule(theta, F(5), F(0),
                                      m, p, phi, 12)
                    assert abs(s0[-1]) < abs(s0[0]); n += 1
                    s2 = run_schedule(theta, F(5), F(2),
                                      m, p, phi, 12)
                    assert abs(s2[-1] - 1) < abs(s2[0] - 1)
                    n += 1
    # phi = 1 reproduces the Rev 26 complete-schedule iterates.
    full = run_schedule(F(1, 2), F(5), F(2), 2, 2, F(1), 6)
    assert full == [F(5), F(4), F(7, 2), F(23, 8), F(41, 16),
                    F(139, 64), F(253, 128)]; n += 1
    # (ii) Worked case: theta=1/2, rho0=5, ell=2, m=2, p=2.
    half = run_schedule(F(1, 2), F(5), F(2), 2, 2, F(1, 2), 6)
    assert half == [F(5), F(4), F(7, 2), F(49, 16), F(91, 32),
                    F(655, 256), F(1237, 512)]; n += 1
    assert full[:3] == half[:3] and full[3] != half[3]; n += 1
    # Tolerance certificate at eps = 2 differs by strength.
    def min_n(seq, eps):
        return next(i for i, v in enumerate(seq)
                    if abs(v - 1) <= eps)
    f_long = run_schedule(F(1, 2), F(5), F(2), 2, 2, F(1), 12)
    h_long = run_schedule(F(1, 2), F(5), F(2), 2, 2, F(1, 2), 12)
    assert min_n(f_long, F(2)) == 3; n += 1
    assert min_n(h_long, F(2)) == 4; n += 1
    # theta = 1: strengths still diverge (target timing/amount).
    a1 = run_schedule(F(1), F(5), F(2), 2, 2, F(1), 5)
    b1 = run_schedule(F(1), F(5), F(2), 2, 2, F(1, 2), 5)
    assert a1 == [F(5), F(3), F(3), F(2), F(2), F(3, 2)]; n += 1
    assert b1 == [F(5), F(3), F(3), F(5, 2), F(5, 2), F(17, 8)]
    n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]; r["strength_decided"] = False
    forged.append(r)
    r = honest_records()[0]
    r["schedule_alone_sufficient"] = True; forged.append(r)
    r = honest_records()[0]
    r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["bath_ratio_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]
    r["dynamics_selects_s"] = True; forged.append(r)
    r = honest_records()[0]
    r["fourth_field"] = ("re-equilibration-schedule-"
                         "period-and-phase")
    forged.append(r)
    r = honest_records()[0]; r["fourth_field"] = "period"
    forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["timescale-record"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_timescale_strength: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
