"""The timescale record, fourth attempt (Tier T14.3, from T13.3):
supply a bath-ratio record value or a four-field timescale
record (tau value, step interval, discretisation prescription,
re-equilibration schedule), the two records proved independent;
or further decided regimes.

Section 8.7 (Rev 26).  Rev 25 refined the timescale record's
fourth field to the re-equilibration SCHEDULE, stated there as
the period m (re-equilibration at steps 0, m, 2m, ...).  This
suite shows the period alone is still not the schedule:

  (i) PHASE-SHIFTED SCHEDULES DECIDED: fix the period m and let
      the first block have length p (1 <= p <= m), with
      re-equilibration at steps 0, p, p+m, p+2m, ...  From a
      re-equilibration point the error toward ell/2 contracts
      over a block of length L by exactly
      Q_L = (1 + (1-theta)^L)/2 in (0,1); the first block uses
      Q_p and every later block Q_m, so the limit is ell/2 for
      every phase, selecting S if and only if ell = 0, with no
      finite attainment from rho_0 != ell/2.  Q_L is pairwise
      distinct across L for theta < 1; at theta = 1 all Q_L
      equal 1/2 yet the phases still give different
      trajectories, because the phase decides WHEN the next
      target is set.
  (ii) SAME PERIOD, DIFFERENT TRAJECTORY AND CERTIFICATE: at
      theta = 1/2, rho_0 = 5, ell = 2, m = 2, the aligned
      schedule (p = 2) iterates 5, 4, 7/2, 23/8, 41/16, ...
      while the phase-1 schedule iterates 5, 4, 13/4, 23/8,
      77/32, ... -- agreement at the first step, divergence
      from the second.  The finite-time tolerance certificate
      differs: at eps = 12/5 the minimal certifying step is
      n = 2 for phase 1 against n = 3 for the aligned
      schedule.  At theta = 1, m = 2 the schedules give
      5, 3, 3, 2, ... (aligned) against 5, 3, 2, 2, ...
      (phase 1).
  (iii) TYPE REFINEMENT: two records sharing (tau, h,
      prescription) and the same period m therefore do not
      determine the step: the fourth field must carry the
      FULL schedule -- period m AND phase p (equivalently the
      set of re-equilibration steps), not the period alone.
      The field count stays four; the fourth field's value
      type refines again.

Neither record is supplied: no bath ratio is computed, no
relaxation step is derived, and the dynamics does not select
S unconditionally.  Q_L is a function of theta and L alone,
free of ell, so the records remain independent.

A `wst-timescale-phase-v1` record may assert this outcome only
with status
"period-insufficient-phase-required-full-schedule",
phase_decided True, period_alone_sufficient False,
timescale_record_supplied, bath_ratio_supplied,
relaxation_step_derived and dynamics_selects_s all False,
fourth_field exactly "re-equilibration-schedule-period-and-phase",
and missing_inputs exactly ["bath-ratio-record",
"timescale-record"].
"""
from fractions import Fraction as F

MISSING = ["bath-ratio-record", "timescale-record"]
STATUS = "period-insufficient-phase-required-full-schedule"
FOURTH = "re-equilibration-schedule-period-and-phase"

def check_record(rec):
    if set(rec) != {"format", "status", "phase_decided",
                    "period_alone_sufficient",
                    "timescale_record_supplied",
                    "bath_ratio_supplied",
                    "relaxation_step_derived",
                    "dynamics_selects_s", "fourth_field",
                    "missing_inputs"}:
        return False
    if rec["format"] != "wst-timescale-phase-v1":
        return False
    if rec["phase_decided"] is not True:
        return False
    for k in ("period_alone_sufficient",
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
    base = {"format": "wst-timescale-phase-v1",
            "status": STATUS,
            "phase_decided": True,
            "period_alone_sufficient": False,
            "timescale_record_supplied": False,
            "bath_ratio_supplied": False,
            "relaxation_step_derived": False,
            "dynamics_selects_s": False,
            "fourth_field": FOURTH,
            "missing_inputs": list(MISSING)}
    return [dict(base, missing_inputs=list(MISSING))
            for _ in range(4)]

def run_schedule(theta, rho0, ell, m, p, steps):
    """Steps with re-equilibration at 0, p, p+m, p+2m, ...;
    the target is frozen between re-equilibrations."""
    rho = rho0
    c = rho / 2 + ell / 4
    out = [rho]
    nxt = p
    for s in range(1, steps + 1):
        rho = (1 - theta) * rho + theta * c
        out.append(rho)
        if s == nxt:
            c = rho / 2 + ell / 4
            nxt += m
    return out

def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    rhos = [F(5), F(-3), F(0), F(7, 2)]
    ells = [F(2), F(-10), F(0), F(1, 3)]
    # (i) Block contraction from a re-equilibration point,
    # for every block length L; ell-free.
    for theta in thetas:
        for L in range(1, 7):
            Q = (1 + (1 - theta) ** L) / 2
            assert F(0) < Q < 1; n += 1
            for rho in rhos:
                for ell in ells:
                    c = rho / 2 + ell / 4
                    r = rho
                    for _ in range(L):
                        r = (1 - theta) * r + theta * c
                    assert r - ell / 2 == Q * (rho - ell / 2)
                    n += 1
    # Q_L pairwise distinct for theta < 1; all 1/2 at theta=1.
    for theta in thetas[:-1]:
        qs = [(1 + (1 - theta) ** L) / 2 for L in range(1, 7)]
        assert len(set(qs)) == 6; n += 1
    assert all((1 + (1 - F(1)) ** L) / 2 == F(1, 2)
               for L in range(1, 7)); n += 1
    # Limit is ell/2 for every phase: error strictly shrinks
    # over each re-equilibration block and never attains 0.
    for theta in thetas:
        for m in range(1, 5):
            for p in range(1, m + 1):
                for rho in rhos:
                    for ell in ells:
                        if rho == ell / 2:
                            continue
                        seq = run_schedule(theta, rho, ell,
                                           m, p, 3 * m + p)
                        errs = [abs(v - ell / 2) for v in seq]
                        assert all(e > 0 for e in errs); n += 1
                        assert errs[-1] < errs[0]; n += 1
    # S-selection iff ell = 0, every phase.
    for theta in thetas:
        for m in (1, 2, 3):
            for p in range(1, m + 1):
                seq0 = run_schedule(theta, F(5), F(0), m, p, 12)
                assert abs(seq0[-1]) < abs(seq0[0]); n += 1
                seq2 = run_schedule(theta, F(5), F(2), m, p, 12)
                assert abs(seq2[-1] - 1) < abs(seq2[0] - 1)
                n += 1
    # (ii) Worked case: theta=1/2, rho0=5, ell=2, m=2.
    aligned = run_schedule(F(1, 2), F(5), F(2), 2, 2, 5)
    phase1 = run_schedule(F(1, 2), F(5), F(2), 2, 1, 5)
    assert aligned == [F(5), F(4), F(7, 2), F(23, 8),
                       F(41, 16), F(139, 64)]; n += 1
    assert phase1 == [F(5), F(4), F(13, 4), F(23, 8),
                      F(77, 32), F(139, 64)]; n += 1
    assert aligned[1] == phase1[1] and aligned[2] != phase1[2]
    n += 1
    # Tolerance certificate at eps = 12/5 differs by phase.
    def min_n(seq, eps):
        return next(i for i, v in enumerate(seq)
                    if abs(v - 1) <= eps)
    a_long = run_schedule(F(1, 2), F(5), F(2), 2, 2, 10)
    p_long = run_schedule(F(1, 2), F(5), F(2), 2, 1, 10)
    assert min_n(p_long, F(12, 5)) == 2; n += 1
    assert min_n(a_long, F(12, 5)) == 3; n += 1
    # theta = 1: phases still diverge (target timing).
    a1 = run_schedule(F(1), F(5), F(2), 2, 2, 4)
    p1 = run_schedule(F(1), F(5), F(2), 2, 1, 4)
    assert a1 == [F(5), F(3), F(3), F(2), F(2)]; n += 1
    assert p1 == [F(5), F(3), F(2), F(2), F(3, 2)]; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]; r["phase_decided"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period_alone_sufficient"] = True; forged.append(r)
    r = honest_records()[0]
    r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["bath_ratio_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]
    r["dynamics_selects_s"] = True; forged.append(r)
    r = honest_records()[0]
    r["fourth_field"] = "re-equilibration-schedule"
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
    print(f"verify_timescale_phase: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
