"""Rho-dynamics following the moving minimum for S (Tier T7.3,
from T6.3): attempt the second missing piece Section 8.7 (Rev 18)
named -- a rho-dynamics that follows the moving minimum -- with
general bath scales, so the role of the common scale is exact.

Registered iterated model. Production (Rev 18) equilibrates the
species at mass-tracking scales M_K = A_K / m_K(u), M_W = A_W / m_W(u)
for the unit-probe masses m_K = u^{-1/2}, m_W = u^{1/2}, i.e.
M_K = A_K s, M_W = A_W / s with s = e^{rho}, u = s^2. Write
ell = log(A_K / A_W) (so ell = 0 iff the bath scales are common).
At production equilibrium the gas potential in the candidate
u-variable v, U(v) = M_K / v + M_W v, is minimised at
v* = sqrt(M_K / M_W); a relaxation step of fraction theta in (0, 1]
moves rho toward the moving minimum rho_mov = (1/2) log v*:
    rho_mov = rho / 2 + ell / 4,
    rho' = (1 - theta) rho + theta * rho_mov.

  (i) Convergence, conditional and geometric: the map has the unique
      fixed point rho* = ell / 2, and exactly
      rho_n - rho* = q^n (rho_0 - rho*) with q = 1 - theta / 2 in
      [1/2, 1). Hence rho_n -> rho* for every start and every
      theta in (0, 1], fastest at the full step theta = 1 (q = 1/2).
  (ii) No finite attainment: rho_n = rho* at any finite n iff
      rho_0 = rho* (q^n != 0). Exact S at finite steps is not
      attained from any other start -- the same finite/infinite
      pattern as the exposure results of Revs 17-18.
  (iii) Positive densities throughout: at every step the equilibrium
      product is M_K M_W = A_K A_W > 0 exactly (the s-dependence
      cancels), so the limiting gas does not empty -- the restoring
      factor sqrt(M_K M_W) = sqrt(A_K A_W) survives the limit.
  (iv) The limit selects S iff the scales are common: the limit
      radius is u* = e^{2 rho*} = A_K / A_W, so u* = 1 iff
      A_K = A_W. The dynamics transports a scale mismatch into a
      radius mismatch exactly; it does not repair it. Worked pair
      (A_K, A_W) = (4, 2): ell = log 2, rho* = (log 2)/2, u* = 2.

Conclusion: a rho-dynamics following the moving minimum now EXISTS
in a registered model and converges geometrically at positive
densities -- the Rev 18 gap of that name is closed at model
strength. What remains for a mechanism for S is exactly: a
derivation of the common bath scale A_K = A_W, and a derivation of
the relaxation step itself (theta, exact re-equilibration at each
step, no dilaton or expansion coupling -- Section 8.8.2's no-joint-
static-solution fence stands) from the book's equations. Neither is
in the book, so no record may claim the dynamics selects S
unconditionally.

A `wst-s-dynamics-v1` record may assert this outcome only with
status "relaxation-converges-common-scale-stipulated",
mechanism_selects_s False, conditional_convergence True,
finite_steps_attain_s False, positive_density_limit True,
limit_u_equals_scale_ratio True,
requires_common_bath_scale True, relaxation_step_derived False.
"""
from fractions import Fraction as F

def step(rho, ell, theta):
    rho_mov = rho / 2 + ell / 4
    return (1 - theta) * rho + theta * rho_mov

def check_record(rec):
    if set(rec) != {"format", "status", "mechanism_selects_s",
                    "conditional_convergence", "finite_steps_attain_s",
                    "positive_density_limit",
                    "limit_u_equals_scale_ratio",
                    "requires_common_bath_scale",
                    "relaxation_step_derived"}:
        return False
    if rec["format"] != "wst-s-dynamics-v1":
        return False
    if rec["mechanism_selects_s"] is not False:
        return False
    if rec["conditional_convergence"] is not True:
        return False
    if rec["finite_steps_attain_s"] is not False:
        return False
    if rec["positive_density_limit"] is not True:
        return False
    if rec["limit_u_equals_scale_ratio"] is not True:
        return False
    if rec["requires_common_bath_scale"] is not True:
        return False
    if rec["relaxation_step_derived"] is not False:
        return False
    return rec["status"] == "relaxation-converges-common-scale-stipulated"

def honest_records():
    base = {"format": "wst-s-dynamics-v1",
            "status": "relaxation-converges-common-scale-stipulated",
            "mechanism_selects_s": False,
            "conditional_convergence": True,
            "finite_steps_attain_s": False,
            "positive_density_limit": True,
            "limit_u_equals_scale_ratio": True,
            "requires_common_bath_scale": True,
            "relaxation_step_derived": False}
    return [dict(base) for _ in range(4)]

def main():
    n = 0
    # gas minimiser identity on square densities: U(v) - 2ab =
    # (b v - a)^2 / v >= 0, equality iff v = a / b
    for a in (F(1), F(2), F(3, 2), F(1, 3)):
        for b in (F(1), F(2), F(1, 2)):
            NK, NW = a * a, b * b
            for v in (F(1, 2), F(1), F(2), F(3), F(5, 3)):
                U = NK / v + NW * v
                assert U - 2 * a * b == (b * v - a) ** 2 / v; n += 1
                assert (U == 2 * a * b) == (v == a / b); n += 1
    # (iii) equilibrium product is scale-only, s cancels exactly
    for AK in (F(2), F(4), F(5), F(1, 2)):
        for AW in (F(3), F(2), F(1, 2), F(7)):
            for s in (F(2), F(3), F(1, 3), F(1)):
                assert (AK * s) * (AW / s) == AK * AW; n += 1
                assert AK * AW > 0; n += 1
    # (i)+(ii)+(iv) iteration: exact error formula, no finite attainment
    thetas = [F(1), F(1, 2), F(1, 4), F(3, 4)]
    starts = [F(2), F(-3), F(1, 2), F(0), F(-1, 3)]
    ells = [F(0), F(2), F(-1), F(1, 3)]
    for theta in thetas:
        q = 1 - theta / 2
        assert F(1, 2) <= q < 1; n += 1
        for r0 in starts:
            for ell in ells:
                star = ell / 2
                r = r0
                for k in range(1, 9):
                    r = step(r, ell, theta)
                    assert r - star == q ** k * (r0 - star); n += 1
                    assert (r == star) == (r0 == star); n += 1
                    # error strictly shrinks when off the fixed point
                    if r0 != star:
                        assert abs(r - star) < abs(r0 - star); n += 1
                # S is the fixed point iff ell = 0 (common scales)
                assert (star == 0) == (ell == 0); n += 1
    # full step is fastest: q(theta=1) = 1/2 < q(theta<1)
    assert (1 - F(1) / 2) < (1 - F(1, 2) / 2) < (1 - F(1, 4) / 2); n += 1
    # worked pair (A_K, A_W) = (4, 2): ratio 2, so u* = 2 != 1 and
    # rho* = ell/2 with ell = log 2 (encoded by the ratio u* = 2)
    AK, AW = F(4), F(2)
    assert AK / AW == 2 and AK / AW != 1; n += 1
    # common scales: ratio 1, u* = 1, rho* = 0 = S
    assert F(3) / F(3) == 1; n += 1
    # records
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "mechanism-found"; forged.append(r)
    r = honest_records()[0]; r["mechanism_selects_s"] = True; forged.append(r)
    r = honest_records()[0]; r["conditional_convergence"] = False; forged.append(r)
    r = honest_records()[0]; r["finite_steps_attain_s"] = True; forged.append(r)
    r = honest_records()[0]; r["positive_density_limit"] = False; forged.append(r)
    r = honest_records()[0]; r["limit_u_equals_scale_ratio"] = False; forged.append(r)
    r = honest_records()[0]; r["requires_common_bath_scale"] = False; forged.append(r)
    r = honest_records()[0]; r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    r = honest_records()[0]; r["format"] = "wst-production-v1"; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_s_dynamics: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
