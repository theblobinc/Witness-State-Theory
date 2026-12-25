"""Second physical exclusion (Tier T2.1 / B5, second instance).

Target stated BEFORE computing it (section 11.2.1): the charge-gas
mechanism of sections 8.8.1-8.8.2 is invoked as radius restoration in
an expanding universe.  That use requires the adiabatic regime
H << m_gas.  The physical question is whether the gas model itself
permits a regime that is simultaneously (i) gas-dominated and
(ii) parametrically adiabatic.  The bound is not constructed: it is
forced by the model's own two equations, both already in the book:

  * Prop. 8.4: at the instantaneous minimum,
    U_* = 2 M_* sqrt(n_K n_W) and m_gas^2 = 2 kappa_9^2 M_* sqrt(n_K n_W)
    = kappa_9^2 U_*.
  * Section 8.8.2: if the gas dominates a spatially flat
    nine-dimensional Friedmann solution (radius velocity and other
    sources negligible), 28 H^2 = kappa_9^2 U_*.

Dividing gives (H/m_gas)^2 = 1/28 exactly, for every positive choice
of densities, M_* and kappa_9.  Hence any claimed bound
H/m_gas <= b with 28 b^2 < 1 is EXCLUDED under gas domination, and in
particular a parametrically adiabatic gas-dominated regime
(e.g. b = 1/10, adiabatic error parameter b^2 = 1/100 < 1/28) does
not exist in this model.  The rule is excludes-or-silent: a bound
with 28 b^2 >= 1 is not excluded (the model is silent, it does not
confirm adiabatic stabilization), and no record may claim that gas
domination stabilizes the radius adiabatically.
"""
from fractions import Fraction as F
import copy

def U_over_M(nK, nW, u):
    """U/M_* = nK/u + nW*u with u = e^{rho} > 0 (section 8.8.1)."""
    return F(nK) / u + F(nW) * u

def q(x):
    return F(int(x[0]), int(x[1]))

def check_gas_record(rec):
    if set(rec) != {"format", "gas_dominated", "claimed_bound",
                    "decision", "stabilization_claimed", "strength"}:
        return False
    if rec["format"] != "wst-gas-regime-v1":
        return False
    if rec["strength"] != "excludes-or-silent":
        return False
    if rec["stabilization_claimed"] is not False:
        return False
    if not isinstance(rec["gas_dominated"], bool):
        return False
    try:
        b = q(rec["claimed_bound"])
        if b <= 0:
            return False
        forced_sq = F(1, 28)
        below_forced = b * b < forced_sq
        excluded = rec["gas_dominated"] and below_forced
        return rec["decision"] == ("excluded" if excluded else "not-excluded")
    except Exception:
        return False

def honest_records():
    return [
        # Parametrically adiabatic claim b=1/10: 28/100 < 1 -> excluded.
        {"format": "wst-gas-regime-v1", "gas_dominated": True,
         "claimed_bound": [1, 10], "decision": "excluded",
         "stabilization_claimed": False, "strength": "excludes-or-silent"},
        # b=3/16=0.1875 < 1/sqrt(28)=0.1890: 28*9/256=63/64 < 1 -> excluded.
        {"format": "wst-gas-regime-v1", "gas_dominated": True,
         "claimed_bound": [3, 16], "decision": "excluded",
         "stabilization_claimed": False, "strength": "excludes-or-silent"},
        # b=1/5: 28/25 > 1 -> not excluded; the model is silent.
        {"format": "wst-gas-regime-v1", "gas_dominated": True,
         "claimed_bound": [1, 5], "decision": "not-excluded",
         "stabilization_claimed": False, "strength": "excludes-or-silent"},
        # Same adiabatic bound but NOT gas-dominated: rule is silent.
        {"format": "wst-gas-regime-v1", "gas_dominated": False,
         "claimed_bound": [1, 10], "decision": "not-excluded",
         "stabilization_claimed": False, "strength": "excludes-or-silent"},
    ]

def main():
    n = 0
    # Minimum of U: with nK=a^2, nW=b^2 (so sqrt(nK nW)=ab exactly),
    # U/M - 2ab = (b u - a)^2 / u >= 0, equality iff u = a/b = u_*.
    for a in range(1, 9):
        for b in range(1, 9):
            nK, nW = a * a, b * b
            ustar = F(a, b)
            for p in range(1, 13):
                for qq in range(1, 13):
                    u = F(p, qq)
                    excess = U_over_M(nK, nW, u) - 2 * a * b
                    assert excess == (b * u - a) ** 2 / u >= 0; n += 1
                    assert (excess == 0) == (u == ustar); n += 1
    # Forced ratio: m_gas^2 = kappa^2 U_* and 28 H^2 = kappa^2 U_*
    # give H^2/m_gas^2 = 1/28 for every positive U_*, kappa.
    for Ustar in [F(p, qq) for p in range(1, 20) for qq in range(1, 8)]:
        for kap in (F(1), F(2), F(1, 3), F(7, 5)):
            mgas_sq = kap * kap * Ustar
            H_sq = kap * kap * Ustar / 28
            assert mgas_sq > 0 and H_sq / mgas_sq == F(1, 28); n += 1
    # The adiabatic error parameter under gas domination is 1/28,
    # which exceeds a 1% adiabatic tolerance: 1/28 > 1/100.
    assert F(1, 28) > F(1, 100); n += 1
    assert 28 * F(1, 10) ** 2 < 1 < 28 * F(1, 5) ** 2; n += 1
    recs = honest_records()
    for r in recs:
        assert check_gas_record(r), r["decision"]; n += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["decision"] = "not-excluded"; forged.append(r)
    r = copy.deepcopy(recs[2]); r["decision"] = "excluded"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["stabilization_claimed"] = True; forged.append(r)
    r = copy.deepcopy(recs[0]); r["strength"] = "confirms-stabilization"; forged.append(r)
    r = copy.deepcopy(recs[3]); r["decision"] = "excluded"; forged.append(r)
    r = copy.deepcopy(recs[1]); r["claimed_bound"] = [1, 5]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["claimed_bound"] = [0, 1]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["claimed_bound"] = [-1, 10]; forged.append(r)
    for r in forged:
        assert not check_gas_record(r); n += 1
    print(f"GAS_EXCLUSION_OK checks={n} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh: fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_gas_exclusion: {n} exact checks passed; {len(recs)} honest "
                 f"gas-regime records accepted, {len(forged)} forged records rejected. "
                 f"Gas domination forces (H/m_gas)^2 = 1/28 exactly; claimed bounds "
                 f"with 28 b^2 < 1 are excluded. Excludes-or-silent; adiabatic "
                 f"stabilization is never confirmed.\n")

if __name__ == "__main__":
    main()
