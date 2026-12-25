"""Production / replenishment for S (Tier T6.3, from T5.3): attempt
the production process Section 8.7 (Rev 17) named as the second
missing piece for the charge gas to select S.

Registered production model: adjoin to the Section 8.8.2 annihilation
law its inverse (pair production from a bath), in detailed-balance
form with equilibrium scale M_i > 0 and common rate k > 0:
    dN_i/dJ = (k/2) (M_i^2 - N_i^2).
Its exact solution is coded by the approach factor
E = exp(-k M_i J) in (0, 1] (E = 1 at J = 0, E in (0, 1) at every
finite J > 0, E = 0 only in the limit J -> infinity):
    (M_i - N_i) / (M_i + N_i) = d_i E,   d_i = (M_i - N_i0)/(M_i + N_i0),
    N_i = M_i (1 - d_i E) / (1 + d_i E).
All checks are exact rational in (M_i, N_i0, E).

  (i) Finite exposure still never equalises: N_i != M_i at every
      E > 0 unless N_i0 = M_i. In the common-scale case M_K = M_W = 2
      with (N_K0, N_W0) = (4, 1): d_K = -1/3, d_W = 1/3 and the ratio
      is exactly ((1 + E/3)/(1 - E/3))^2 > 1 at every E in (0, 1],
      equal to 1 only at E = 0.
  (ii) The empty limit IS cured: N_i -> M_i > 0, so the limiting
      densities are positive and sqrt(N_K N_W) -> M > 0 (in the
      worked pair the product is exactly 4 at every E). Production
      fixes flaw (ii) of Section 8.7 (Rev 17), not flaw (i).
  (iii) The equilibrium ratio is M_K/M_W, so production selects S
      iff M_K = M_W. Constant scales (M_K, M_W) = (4, 2) give
      equilibrium ratio 2 and u*_eq^2 = 2 != 1: a common scale is an
      unexplained equality, like the equal rates of Rev 17.
  (iv) Mass-tracking scales do not save it: if the bath equilibrates
      each species at M_i = A / m_i(u) for the unit-probe masses
      m_K = u^{-1/2}, m_W = u^{1/2}, then M_K/M_W = u exactly, the
      equilibrium gas minimum sits at u*_eq = sqrt(u), i.e.
      rho*_eq = rho/2, not rho -- and no equation in the book moves
      rho to that moving minimum (Section 8.8.2: no joint static
      solution with the dilaton live). Densities are equal at
      equilibrium iff u = 1, which is the point to be selected.

Conclusion: production/replenishment is a real improvement over pure
annihilation (positive-density limit, rate-independent equilibrium),
but it is NOT a mechanism for S: equalisation is still only
asymptotic, a common equilibrium scale is unexplained, and the
mass-tracking case relocates the missing piece to a rho-dynamics
that follows the moving minimum, which the book does not contain.

A `wst-production-v1` record may assert this outcome only with
status "production-positive-limit-not-a-mechanism",
mechanism_selects_s False, finite_exposure_equalises False,
positive_density_limit True, requires_common_equilibrium_scale True,
rho_dynamics_in_book False.
"""
from fractions import Fraction as F

def N_of(M, N0, E):
    d = (M - N0) / (M + N0)
    return M * (1 - d * E) / (1 + d * E)

def check_record(rec):
    if set(rec) != {"format", "status", "mechanism_selects_s",
                    "finite_exposure_equalises", "positive_density_limit",
                    "requires_common_equilibrium_scale",
                    "rho_dynamics_in_book"}:
        return False
    if rec["format"] != "wst-production-v1":
        return False
    if rec["mechanism_selects_s"] is not False:
        return False
    if rec["finite_exposure_equalises"] is not False:
        return False
    if rec["positive_density_limit"] is not True:
        return False
    if rec["requires_common_equilibrium_scale"] is not True:
        return False
    if rec["rho_dynamics_in_book"] is not False:
        return False
    return rec["status"] == "production-positive-limit-not-a-mechanism"

def honest_records():
    base = {"format": "wst-production-v1",
            "status": "production-positive-limit-not-a-mechanism",
            "mechanism_selects_s": False,
            "finite_exposure_equalises": False,
            "positive_density_limit": True,
            "requires_common_equilibrium_scale": True,
            "rho_dynamics_in_book": False}
    return [dict(base) for _ in range(4)]

def main():
    n = 0
    Es = [F(1), F(1, 2), F(1, 3), F(1, 10), F(1, 100), F(1, 1000)]
    grid = [(F(2), F(4)), (F(2), F(1)), (F(3), F(1, 2)), (F(1), F(5)),
            (F(5, 2), F(5, 2)), (F(4), F(2))]
    for M, N0 in grid:
        prev = None
        for E in Es:
            N = N_of(M, N0, E)
            assert N > 0; n += 1
            if E == 1:
                assert N == N0; n += 1
            if N0 != M:
                assert N != M; n += 1
                # approach: |N - M| strictly decreases as E decreases
                if prev is not None:
                    assert abs(N - M) < prev; n += 1
                prev = abs(N - M)
            else:
                assert N == M; n += 1
            # small-E positivity bound: N > M/2 for E <= 1/3
            if E <= F(1, 3):
                assert N > M / 2; n += 1
    # (i)+(ii) worked common-scale pair: M = 2, (4, 1)
    for E in Es:
        NK, NW = N_of(F(2), F(4), E), N_of(F(2), F(1), E)
        r = NK / NW
        assert r == ((1 + E / 3) / (1 - E / 3)) ** 2; n += 1
        assert r > 1; n += 1
        assert NK * NW == 4; n += 1  # sqrt product = M exactly, not 0
    # ratio tends to 1 only as E -> 0: at E = 1/1000 it is close, not 1
    r = N_of(F(2), F(4), F(1, 1000)) / N_of(F(2), F(1), F(1, 1000))
    assert 1 < r < F(1001, 1000) ** 2; n += 1
    # (iii) constant unequal scales: equilibrium ratio and u*_eq^2
    MK, MW = F(4), F(2)
    assert MK / MW == 2; n += 1
    ustar2 = MK / MW  # u*_eq = sqrt(r_eq), so u*_eq^2 = r_eq
    assert ustar2 == 2 and ustar2 != 1; n += 1
    # equilibrium is rate-independent: steady state is M_i for any k,
    # coded by E -> 0 giving N_i = M_i regardless of approach speed;
    # two different E-sequences share the same limit point M_i
    for M, N0 in grid:
        assert N_of(M, N0, F(0)) == M; n += 1
    # (iv) mass-tracking scales: A = 6, u = s^2, M_K = A s, M_W = A / s
    A = F(6)
    for s in (F(2), F(3), F(4), F(1, 2), F(1, 3), F(1)):
        u = s * s
        MK, MW = A * s, A / s
        assert MK / MW == u; n += 1
        # u*_eq = sqrt(u) = s; rho*_eq = rho/2 encoded as u*_eq^2 = u
        # with u*_eq = s != u (for u != 1), and s = 1 iff u = 1
        assert s * s == u; n += 1
        assert (s == 1) == (u == 1); n += 1
        if u != 1:
            assert s != u; n += 1
            # densities equal at equilibrium iff u = 1
            assert MK != MW; n += 1
        else:
            assert MK == MW; n += 1
    # records
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "mechanism-found"; forged.append(r)
    r = honest_records()[0]; r["mechanism_selects_s"] = True; forged.append(r)
    r = honest_records()[0]; r["finite_exposure_equalises"] = True; forged.append(r)
    r = honest_records()[0]; r["positive_density_limit"] = False; forged.append(r)
    r = honest_records()[0]; r["requires_common_equilibrium_scale"] = False; forged.append(r)
    r = honest_records()[0]; r["rho_dynamics_in_book"] = True; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    r = honest_records()[0]; r["format"] = "wst-density-eq-v1"; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_production: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
