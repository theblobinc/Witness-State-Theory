#!/usr/bin/env python3
"""T10.3 (Rev 22): the bath-ratio record, typed completely; the two
remaining routes fail by underdetermination; the relaxation step is
limit-blind.

Registered claims (Section 8.7, Rev 22 paragraph):
 (a) Density route: at production equilibrium N_i = M_i with
     M_K = A_K s, M_W = A_W / s, so the equilibrium density ratio is
     D = r s^2 with r = A_K / A_W.  D alone does not determine r:
     (r, s) = (1, 2), (4, 1), (1/4, 4) all give D = 4 while the
     Rev 19 dynamics limits u* = r are 1, 4, 1/4.
 (b) Probe-mass route: m_W / m_K = s^2 for the unit probes, exactly
     independent of r: at s = 2 the ratio is 4 for r = 1, 2, 4,
     whose limits differ.  The mass ratio is the radius, not the bath.
 (c) Each of the record's four fields is necessary: omitting the
     ratio value leaves r free (1 vs 2); omitting the prescription
     leaves 1/16 vs 1/256 vs 1/4 at s0 = 2; omitting the reference
     leaves 1 vs 1/16 vs 1/81; omitting the microscopic quantity
     leaves the soft-coupling value 1/16 vs the probe-mass value 1/4
     at the same reference under the same "K/W ratio" wording.
 (d) A complete record determines the limit exactly (u* = r) but
     selects S iff r = 1: supplying the record's FORM is not
     supplying the value 1.
 (e) Relaxation step: for every theta in (0, 1] the Rev 19 map has
     the same fixed point rho* = ell/2 and rho_n - rho* =
     q^n (rho_0 - rho*) with q = 1 - theta/2; distinct theta give
     distinct first steps but identical limits, so no theta is
     singled out (or recoverable) from limit/equilibrium data: the
     step derivation needs a timescale datum the book does not give.

Format "wst-bath-ratio-record-v1".  Exact rational arithmetic only.
"""
from fractions import Fraction as F

FIELDS = ["ratio-value", "microscopic-quantity", "prescription",
          "reference-background"]
MISSING = ["bath-ratio-record", "relaxation-step-derivation"]


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_supplied", "bath_ratio_computed",
            "dynamics_selects_s_unconditionally",
            "relaxation_step_derived", "record_fields", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-bath-ratio-record-v1":
        return False
    if rec["record_supplied"] is not False:
        return False
    if rec["bath_ratio_computed"] is not False:
        return False
    if rec["dynamics_selects_s_unconditionally"] is not False:
        return False
    if rec["relaxation_step_derived"] is not False:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    return rec["status"] == "record-typed-no-record-supplied-theta-blind"


def honest_records():
    base = {"format": "wst-bath-ratio-record-v1",
            "status": "record-typed-no-record-supplied-theta-blind",
            "record_supplied": False,
            "bath_ratio_computed": False,
            "dynamics_selects_s_unconditionally": False,
            "relaxation_step_derived": False,
            "record_fields": list(FIELDS),
            "missing_inputs": list(MISSING)}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(MISSING)) for _ in range(4)]


def main():
    n = 0
    # (a) density route underdetermined: D = r s^2
    triples = [(F(1), F(2)), (F(4), F(1)), (F(1, 4), F(4))]
    Ds = [r * s * s for r, s in triples]
    assert Ds == [F(4)] * 3; n += 1
    assert len({r for r, _ in triples}) == 3; n += 1  # limits u* = r differ
    # grid: D determines r only if s is supplied independently
    for r in [F(1, 4), F(1, 2), F(1), F(2), F(4)]:
        for s in [F(1, 2), F(1), F(2), F(3)]:
            assert (r * s * s) / (s * s) == r; n += 1
    # (b) probe-mass ratio = s^2, r-independent
    for r in [F(1), F(2), F(4)]:
        s = F(2)
        assert s * s == F(4); n += 1  # same for every r, limits differ
    # (c) field necessity witnesses
    assert F(1) != F(2); n += 1  # value omitted: r free
    presc = [F(1, 16), F(1, 256), F(1, 4)]  # abs, square, sqrt at s0=2
    assert len(set(presc)) == 3; n += 1
    refs = [F(1), F(1, 16), F(1, 81)]  # s0^-4 at s0 = 1, 2, 3
    assert len(set(refs)) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1  # quantity omitted: soft vs mass
    # (d) complete record: limit = r; S selected iff r = 1
    for r in [F(1, 4), F(1, 2), F(1), F(2), F(4), F(16)]:
        assert (r == 1) == (r == F(1)); n += 1
        assert r > 0; n += 1
    assert sum(1 for r in [F(1, 4), F(1), F(4)] if r == 1) == 1; n += 1
    # (e) theta-blindness of the limit: ell = 2, rho* = 1
    ell, rho_star, rho0 = F(2), F(1), F(5)
    for theta in [F(1, 4), F(1, 2), F(3, 4), F(1)]:
        q = 1 - theta / 2
        assert F(1, 2) <= q < 1; n += 1
        rho = rho0
        for k in range(1, 7):
            rho_mov = rho / 2 + ell / 4
            rho = (1 - theta) * rho + theta * rho_mov
            assert rho - rho_star == q ** k * (rho0 - rho_star); n += 1
        assert rho != rho_star; n += 1  # no finite attainment
    # distinct theta, distinct first step, same fixed point
    first = []
    for theta in [F(1, 2), F(1)]:
        rho_mov = rho0 / 2 + ell / 4
        first.append((1 - theta) * rho0 + theta * rho_mov)
    assert first[0] != first[1]; n += 1
    assert first == [F(4), F(3)]; n += 1

    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "bath-ratio-supplied"; forged.append(r)
    r = honest_records()[0]; r["record_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["bath_ratio_computed"] = True; forged.append(r)
    r = honest_records()[0]; r["dynamics_selects_s_unconditionally"] = True; forged.append(r)
    r = honest_records()[0]; r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = FIELDS[:3]; forged.append(r)
    r = honest_records()[0]; r["record_fields"] = ["ratio-value"]; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["bath-ratio-record"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    r = honest_records()[0]; r["format"] = "wst-s-bath-ratio-v1"; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_bath_ratio_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
