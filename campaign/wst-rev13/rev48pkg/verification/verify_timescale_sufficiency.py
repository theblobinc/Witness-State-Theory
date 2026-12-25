"""The timescale record, sixth attempt (Tier T16.3, from T15.3):
supply a bath-ratio record value or a four-field timescale
record (tau value, step interval, discretisation prescription,
re-equilibration schedule as period AND phase AND strength),
the two records proved independent; or further decided regimes.

Section 8.7 (Rev 28).  Attempts one to five (Rev 23-27) each
proved a component of the four-field type NECESSARY: tau, h and
the prescription (Rev 23), the schedule in place of a binary
regime (Rev 25), the phase (Rev 26), the strength phi (Rev 27).
This suite answers the converse question for the registered
class C_ts: records with tau, h rational and positive,
x = h/tau in (0, 1/2], prescription in {forward-Euler,
implicit-Euler, exact-flow}, and fourth field the schedule
(m, p, phi) with m >= 1, 1 <= p <= m, phi rational in (0,1].

  (i) SUFFICIENCY: the fields determine the step.  The
      contraction factor is q = 1 - x (forward Euler),
      q = 1/(1 + x) (implicit Euler), q = exp(-x) (exact flow,
      a unique real, enclosed by shrinking rational series
      bounds), and the Rev 19 step parameter is
      theta = 2(1 - q) in (0,1].  Given (rho_0, ell) the fields
      therefore determine the whole trajectory of the Rev 27
      dynamics (step rho+ = (1-theta) rho + theta c, target
      updated at steps p, p+m, ... by the fraction phi toward
      rho/2 + ell/4, the step-0 target complete), its limit
      ell/2, and every finite-time tolerance certificate.
      Verified on the suite grid by two independent computations
      (step iteration against the block-map closed form).
  (ii) DETERMINATION IS NOT INJECTIVITY ACROSS PRESCRIPTIONS:
      forward Euler at x = 1/4 and implicit Euler at x = 1/3
      both give q = 3/4, theta = 1/2 and the identical
      trajectory -- distinct records, one dynamics.  Sufficiency
      needs the fields-to-dynamics map to be a function, not a
      bijection between records and dynamics.
  (iii) NO FIFTH FIELD: theta is a function of the fields, not
      a field; the initial target offset is forced,
      d_0 = e_0/2, by the step-0 completeness that the
      prescription field's registered meaning includes; and a
      varying strength sequence (phi_j) is outside C_ts -- a
      constant-phi record stated for the process with
      (phi_1, phi_2) = (1/2, 1/4) is FALSE, not underdetermined:
      at theta = 1/2, rho_0 = 5, ell = 2, m = 2, p = 2 the two
      trajectories agree through step 4 and differ at step 5
      (655/256 against 1355/512).
  (iv) INDEPENDENCE KEPT: q, theta and the block coefficients
      are functions of (tau, h, prescription, m, phi) alone,
      free of ell -- the error trajectory e_n = rho_n - ell/2
      is identical for ell = 0 and ell = 2 at the same e_0.
      The limit is ell/2, so the timescale record selects S
      if and only if ell = 0, a bath-side datum: supplying the
      timescale record would not supply the bath-ratio record.

Neither record is supplied: the field VALUES (a microscopic
tau, h, prescription and schedule) are an external
computation's output, admitted as a cited trusted leaf; finite
checks validate the type, they do not originate values.  The
timescale record's typing therefore CLOSES at four fields
within C_ts; the remaining gap is supply alone, for both
records.

A `wst-timescale-sufficiency-v1` record may assert this
outcome only with status
"four-field-timescale-record-sufficient-typing-closed-
supply-external", fields_sufficient True, fifth_field_required,
timescale_record_supplied, bath_ratio_supplied,
relaxation_step_derived and dynamics_selects_s all False,
record_fields exactly ["tau-value", "step-interval",
"discretisation-prescription",
"re-equilibration-schedule-period-phase-and-strength"], and
missing_inputs exactly ["bath-ratio-record",
"timescale-record"].
"""
from fractions import Fraction as F
from math import factorial

FIELDS = ["tau-value", "step-interval",
          "discretisation-prescription",
          "re-equilibration-schedule-period-phase-and-strength"]
MISSING = ["bath-ratio-record", "timescale-record"]
STATUS = ("four-field-timescale-record-sufficient-"
          "typing-closed-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "fields_sufficient",
            "fifth_field_required", "timescale_record_supplied",
            "bath_ratio_supplied", "relaxation_step_derived",
            "dynamics_selects_s", "record_fields",
            "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-timescale-sufficiency-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["fields_sufficient"] is not True:
        return False
    for k in ("fifth_field_required", "timescale_record_supplied",
              "bath_ratio_supplied", "relaxation_step_derived",
              "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    if rec["record_fields"] != FIELDS:
        return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-timescale-sufficiency-v1",
            "status": STATUS,
            "fields_sufficient": True,
            "fifth_field_required": False,
            "timescale_record_supplied": False,
            "bath_ratio_supplied": False,
            "relaxation_step_derived": False,
            "dynamics_selects_s": False,
            "record_fields": list(FIELDS),
            "missing_inputs": list(MISSING)}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(MISSING)) for _ in range(4)]


def q_rational(prescription, x):
    if prescription == "forward-Euler":
        return 1 - x
    if prescription == "implicit-Euler":
        return 1 / (1 + x)
    raise ValueError(prescription)


def exp_neg_bounds(x, order):
    """Alternating-series rational bounds for exp(-x), x > 0:
    consecutive partial sums bracket the limit."""
    def s(k):
        return sum(F(-1) ** j * x ** j / factorial(j)
                   for j in range(k + 1))
    a, b = s(order), s(order + 1)
    return (a, b) if a < b else (b, a)


def run_schedule(theta, rho0, ell, m, p, phi, steps,
                 phi_seq=None):
    """Step iteration: re-equilibration at 0, p, p+m, ...; the
    step-0 target is complete, later ones move the target a
    fraction phi (or phi_seq[j]) toward rho/2 + ell/4."""
    rho = rho0
    c = rho / 2 + ell / 4
    out = [rho]
    nxt = p
    j = 0
    for s in range(1, steps + 1):
        rho = (1 - theta) * rho + theta * c
        out.append(rho)
        if s == nxt:
            ph = phi if phi_seq is None else phi_seq[j]
            j += 1
            c = (1 - ph) * c + ph * (rho / 2 + ell / 4)
            nxt += m
    return out


def run_blockmap(theta, rho0, ell, m, p, phi, steps):
    """Independent computation: within a block the target is
    frozen, rho_k = c + (1-theta)^k (rho_start - c); at a block
    end the target updates by the fraction phi.  The first
    block has length p, later blocks length m."""
    out = [rho0]
    rho = rho0
    c = rho0 / 2 + ell / 4
    remaining = steps
    first = True
    while remaining > 0:
        L = p if first else m
        L = min(L, remaining)
        for k in range(1, L + 1):
            out.append(c + (1 - theta) ** k * (rho - c))
        rho = out[-1]
        remaining -= L
        if remaining > 0 or (first and steps >= p):
            if len(out) - 1 in _reeq_steps(p, m, steps):
                c = (1 - phi) * c + phi * (rho / 2 + ell / 4)
        first = False
    return out


def _reeq_steps(p, m, steps):
    s = set()
    t = p
    while t <= steps:
        s.add(t)
        t += m
    return s


def main():
    n = 0
    xs = [F(1, 6), F(1, 4), F(1, 3), F(1, 2)]
    taus_hs = [(F(6), F(1)), (F(4), F(1)), (F(3), F(1)),
               (F(2), F(1)), (F(4), F(2)), (F(1), F(1, 4))]
    # x = h/tau reproduces the grid values.
    assert {h / t for t, h in taus_hs} == set(xs); n += 1
    # (i) q and theta are functions of (prescription, x) alone.
    for P in ("forward-Euler", "implicit-Euler"):
        for x in xs:
            q = q_rational(P, x)
            theta = 2 * (1 - q)
            assert F(0) < theta <= 1; n += 1
            assert F(1, 2) <= q < 1; n += 1
    assert q_rational("forward-Euler", F(1, 4)) == F(3, 4); n += 1
    assert q_rational("implicit-Euler", F(1, 4)) == F(4, 5); n += 1
    assert q_rational("implicit-Euler", F(1, 3)) == F(3, 4); n += 1
    # Exact flow: q enclosed by shrinking nested bounds, distinct
    # from both Euler factors at the same x; theta in (0, 4/5).
    for x in xs:
        lo6, hi6 = exp_neg_bounds(x, 6)
        lo12, hi12 = exp_neg_bounds(x, 12)
        assert lo6 <= lo12 < hi12 <= hi6; n += 1
        assert hi12 - lo12 < F(1, 10 ** 6); n += 1
        assert hi12 < q_rational("implicit-Euler", x); n += 1
        assert lo12 > q_rational("forward-Euler", x); n += 1
        assert F(0) < 2 * (1 - hi12) < 2 * (1 - lo12) < F(4, 5)
        n += 1
    # (i) Grid sufficiency: fields -> theta -> trajectory, by two
    # independent computations; limit and certificates follow.
    phis = [F(1, 4), F(1, 2), F(1)]
    trajs = set()
    for P in ("forward-Euler", "implicit-Euler"):
        for tau, h in taus_hs:
            theta = 2 * (1 - q_rational(P, h / tau))
            for m in (1, 2, 3):
                for p in range(1, m + 1):
                    for phi in phis:
                        a = run_schedule(theta, F(5), F(2),
                                         m, p, phi, 12)
                        b = run_blockmap(theta, F(5), F(2),
                                         m, p, phi, 12)
                        assert a == b; n += 1
                        trajs.add(tuple(a))
                        errs = [v - 1 for v in a]
                        assert all(e != 0 for e in errs); n += 1
                        assert abs(errs[-1]) < abs(errs[0]); n += 1
    assert len(trajs) >= 50; n += 1
    # Worked trajectories and certificates (m = 2, p = 2,
    # phi = 1/2, rho_0 = 5, ell = 2, eps = 2).
    fe = run_schedule(F(1, 2), F(5), F(2), 2, 2, F(1, 2), 6)
    assert fe == [F(5), F(4), F(7, 2), F(49, 16), F(91, 32),
                  F(655, 256), F(1237, 512)]; n += 1
    ie_theta = 2 * (1 - q_rational("implicit-Euler", F(1, 4)))
    assert ie_theta == F(2, 5); n += 1
    ie = run_schedule(ie_theta, F(5), F(2), 2, 2, F(1, 2), 6)
    assert ie == [F(5), F(21, 5), F(93, 25), F(413, 125),
                  F(1909, 625), F(8669, 3125), F(40717, 15625)]
    n += 1

    def min_n(seq, eps):
        return next(i for i, v in enumerate(seq)
                    if abs(v - 1) <= eps)
    assert min_n(run_schedule(F(1, 2), F(5), F(2), 2, 2,
                              F(1, 2), 30), F(2)) == 4; n += 1
    assert min_n(run_schedule(ie_theta, F(5), F(2), 2, 2,
                              F(1, 2), 30), F(2)) == 5; n += 1
    # (ii) Cross-prescription coincidence: FE at x = 1/4 and IE
    # at x = 1/3 give the same q, theta and trajectory.
    th_a = 2 * (1 - q_rational("forward-Euler", F(1, 4)))
    th_b = 2 * (1 - q_rational("implicit-Euler", F(1, 3)))
    assert th_a == th_b == F(1, 2); n += 1
    assert (run_schedule(th_a, F(5), F(2), 2, 2, F(1, 2), 10)
            == run_schedule(th_b, F(5), F(2), 2, 2, F(1, 2), 10))
    n += 1
    # (iii) Initial offset forced: d_0 = c_0 - ell/2 = e_0/2.
    for rho0 in (F(5), F(-3), F(0), F(7, 2)):
        for ell in (F(2), F(-10), F(0), F(1, 3)):
            e0 = rho0 - ell / 2
            d0 = rho0 / 2 + ell / 4 - ell / 2
            assert d0 == e0 / 2; n += 1
    # (iii) Falsity boundary: varying strength sequence.
    const = run_schedule(F(1, 2), F(5), F(2), 2, 2, F(1, 2), 7)
    var = run_schedule(F(1, 2), F(5), F(2), 2, 2, F(1, 2), 7,
                       phi_seq=[F(1, 2), F(1, 4), F(1, 2)])
    assert const[:5] == var[:5]; n += 1
    assert const[5] == F(655, 256); n += 1
    assert var[5] == F(1355, 512); n += 1
    assert const[5] != var[5]; n += 1
    # (iv) Independence: the error trajectory is ell-free.
    for P in ("forward-Euler", "implicit-Euler"):
        for x in xs:
            theta = 2 * (1 - q_rational(P, x))
            for phi in phis:
                e_a = [v - 0 for v in run_schedule(
                    theta, F(4), F(0), 2, 2, phi, 10)]
                e_b = [v - 1 for v in run_schedule(
                    theta, F(5), F(2), 2, 2, phi, 10)]
                assert e_a == e_b; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]; r["fields_sufficient"] = False
    forged.append(r)
    r = honest_records()[0]; r["fifth_field_required"] = True
    forged.append(r)
    r = honest_records()[0]
    r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["bath_ratio_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]
    r["dynamics_selects_s"] = True; forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS[:3]; forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS + ["step-parameter-theta"]
    forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = ["tau-value", "step-interval",
                          "discretisation-prescription",
                          "re-equilibration-schedule-period-and-phase"]
    forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["timescale-record"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_timescale_sufficiency: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
