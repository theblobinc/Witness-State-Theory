"""The timescale record, third attempt (Tier T13.3, from T12.3):
supply a bath-ratio record value or a four-field timescale
record, the two records proved independent; or further
decided regimes.

Section 8.7 (Rev 25).  Rev 24 refined the timescale record to
four fields (tau value, step interval, discretisation
prescription, re-equilibration regime), with the regime taking
the two values named there: moving (re-equilibrate at every
step) and frozen (equilibrate once, at the initial radius).
This suite works a THIRD regime and shows the regime field's
value type is still not sufficient as stated:

  (i) PERIODIC REGIME DECIDED: the bath re-equilibrates every
      m steps (m >= 1).  Within a block the target is frozen
      at c_j = rho_{jm}/2 + ell/4; the block map is exactly
      rho_{(j+1)m} - ell/2 = Q_m (rho_{jm} - ell/2) with
      Q_m = (1 + (1-theta)^m)/2 in (0,1) for theta in (0,1].
      At m = 1 it reduces to the moving regime (Q_1 =
      1 - theta/2); as a per-block contraction it differs
      from both the moving per-block contraction
      (1 - theta/2)^m and the frozen per-block contraction
      (1 - theta)^m at m >= 2 (worked case theta = 1/2,
      m = 2: 5/8 against 9/16 and 1/4).
  (ii) S-SELECTION: the periodic limit is ell/2 for every
      finite m, so it selects S if and only if ell = 0 --
      the moving regime's criterion, not the frozen regime's
      initial-condition relation ell = -2 rho_0.  No finite
      block attains the limit from rho_0 != ell/2.
  (iii) TYPE REFINEMENT: two records sharing (tau, h,
      prescription) and differing only in the schedule
      (m = 1 against m = 2, both "re-equilibrating") already
      diverge: at theta = 1/2, rho_0 = 5, ell = 2 the m = 2
      iterates are 4, 7/2, 23/8, 41/16, ... -> 1 while the
      m = 1 (moving) iterates are 4, 13/4, ... -> 1.  The
      regime field must therefore carry the re-equilibration
      SCHEDULE (period m, with m = 1 the moving case and the
      frozen case the no-further-equilibration limit), not a
      binary regime flag.  The field count stays four; the
      fourth field's value type refines.

Neither record is supplied: no bath ratio is computed, no
relaxation step is derived, and the dynamics does not select
S unconditionally.  The block contractions are functions of
theta and m alone, free of ell, so the records remain
independent.

A `wst-timescale-schedule-v1` record may assert this outcome
only with status
"periodic-regime-decided-regime-field-refined-to-schedule",
periodic_regime_decided True, regime_binary_sufficient
False, timescale_record_supplied, bath_ratio_supplied,
relaxation_step_derived and dynamics_selects_s all False,
fourth_field exactly "re-equilibration-schedule", and
missing_inputs exactly ["bath-ratio-record",
"timescale-record"].
"""
from fractions import Fraction as F

MISSING = ["bath-ratio-record", "timescale-record"]
STATUS = ("periodic-regime-decided-regime-field-refined-"
          "to-schedule")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "periodic_regime_decided",
                    "regime_binary_sufficient",
                    "timescale_record_supplied",
                    "bath_ratio_supplied",
                    "relaxation_step_derived",
                    "dynamics_selects_s", "fourth_field",
                    "missing_inputs"}:
        return False
    if rec["format"] != "wst-timescale-schedule-v1":
        return False
    if rec["periodic_regime_decided"] is not True:
        return False
    for k in ("regime_binary_sufficient",
              "timescale_record_supplied", "bath_ratio_supplied",
              "relaxation_step_derived", "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    if rec["fourth_field"] != "re-equilibration-schedule":
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-timescale-schedule-v1",
            "status": STATUS,
            "periodic_regime_decided": True,
            "regime_binary_sufficient": False,
            "timescale_record_supplied": False,
            "bath_ratio_supplied": False,
            "relaxation_step_derived": False,
            "dynamics_selects_s": False,
            "fourth_field": "re-equilibration-schedule",
            "missing_inputs": list(MISSING)}
    return [dict(base, missing_inputs=list(MISSING))
            for _ in range(4)]

def block_step(rho, ell, theta, m):
    """One block of m frozen steps toward the block target."""
    c = rho / 2 + ell / 4
    r = rho
    for _ in range(m):
        r = (1 - theta) * r + theta * c
    return r

def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    rhos = [F(5), F(-3), F(0), F(7, 2)]
    ells = [F(2), F(-10), F(0), F(1, 3)]
    # (i) Exact block formula and contraction range.
    for theta in thetas:
        for m in range(1, 7):
            Q = (1 + (1 - theta) ** m) / 2
            assert F(0) < Q < 1; n += 1
            # Block contraction is ell-free (independence).
            for rho in rhos:
                for ell in ells:
                    r = block_step(rho, ell, theta, m)
                    assert r - ell / 2 == Q * (rho - ell / 2)
                    n += 1
            # m = 1 reduces to the moving contraction.
            if m == 1:
                assert Q == 1 - theta / 2; n += 1
    # Per-block distinctness at m >= 2 (worked case + grid).
    assert (1 + F(1, 2) ** 2) / 2 == F(5, 8); n += 1
    assert (1 - F(1, 4)) ** 2 == F(9, 16); n += 1
    assert (1 - F(1, 2)) ** 2 == F(1, 4); n += 1
    for theta in thetas:
        for m in range(2, 7):
            Q = (1 + (1 - theta) ** m) / 2
            assert Q != (1 - theta / 2) ** m; n += 1
            assert Q != (1 - theta) ** m; n += 1
    # (ii) S-selection iff ell = 0; no finite block attainment.
    for theta in thetas:
        for m in range(1, 5):
            for rho in rhos:
                # ell = 0: block iterates tend to 0 (S).
                r = rho
                for _ in range(6):
                    r = block_step(r, F(0), theta, m)
                assert abs(r) < abs(rho) or rho == 0; n += 1
                # ell != 0: limit ell/2 != 0, never S.
                for ell in (F(2), F(-10)):
                    r = block_step(rho, ell, theta, m)
                    assert r - ell / 2 != 0 or rho == ell / 2
                    n += 1
    # Worked example: theta = 1/2, m = 2, rho_0 = 5, ell = 2.
    theta, ell, rho = F(1, 2), F(2), F(5)
    seq = [rho]
    c = rho / 2 + ell / 4
    for step in range(4):
        if step > 0 and step % 2 == 0:
            c = rho / 2 + ell / 4
        rho = (1 - theta) * rho + theta * c
        seq.append(rho)
    assert seq == [F(5), F(4), F(7, 2), F(23, 8), F(41, 16)]
    n += 1
    # (iii) Schedule divergence: m = 1 (moving) second iterate.
    mv = F(5)
    for _ in range(2):
        mv = (1 - theta) * mv + theta * (mv / 2 + ell / 4)
    assert mv == F(13, 4) and mv != seq[2]; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["periodic_regime_decided"] = False; forged.append(r)
    r = honest_records()[0]
    r["regime_binary_sufficient"] = True; forged.append(r)
    r = honest_records()[0]
    r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["bath_ratio_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]
    r["dynamics_selects_s"] = True; forged.append(r)
    r = honest_records()[0]
    r["fourth_field"] = "re-equilibration-regime"
    forged.append(r)
    r = honest_records()[0]
    r["fourth_field"] = "period"; forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["timescale-record"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_timescale_schedule: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
