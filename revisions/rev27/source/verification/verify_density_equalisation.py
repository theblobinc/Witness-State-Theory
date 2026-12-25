"""Density equalisation for S (Tier T5.3, from T4.3): attempt the
density-equalisation mechanism Section 8.7 (Rev 16) named as the exact
missing piece for the charge gas to select S, using only the book's
own population dynamics of Section 8.8.2.

Section 8.7, Rev 17 paragraph.  The book's kinetic model (Section
8.8.2, stipulated rate coefficients k_i >= 0, no inverse process) is
    dn_i/dt + 8 H n_i = -k_i n_i^2 / 2,   N_i = a^8 n_i,
with exact solution
    N_i(t) = N_i0 / (1 + N_i0 J_i / 2),  J_i = integral k_i a^{-8} dt.
Register the exact solution map with rational accumulated exposure
J >= 0 (equal-k case: J_K = J_W = J; unequal-k case: J_W = q J_K).

Checks, all exact rational:
  (i) Equal k: 1/N_K - 1/N_W is conserved in J; the ratio
      r(J) = N_K/N_W satisfies r(J) - 1 = (r0 - 1)/(1 + N_K0 J/2),
      so r moves monotonically toward 1, r(J) != 1 at every finite J
      when r0 != 1, and r(J) = 1 at finite J only if r0 = 1.
  (ii) The equalisation is empty: at fixed scale factor both
      N_K, N_W -> 0 as J -> infinity (checked as strict decrease and
      N_i(J) <= 2/J_i), and sqrt(N_K N_W) -- the factor in
      m_gas^2 = 2 kappa_9^2 M_* sqrt(n_K n_W) -- strictly decreases,
      so the restoring force vanishes in the only limit where the
      densities equalise.
  (iii) Unequal k: with J_W = q J, q != 1, r(J) tends to q, not 1
      (exact values at J = 10, 100, 1000 approach q from the r0 side
      and r(J) != 1 eventually in the wrong direction / stays != 1);
      equalisation to 1 requires q = 1, i.e. k_K = k_W in accumulated
      exposure -- an equality of rate coefficients the book does not
      compute (Section 8.8.2: the inclusive thermal values of k_i
      remain to be calculated; k_i are stipulated).
  (iv) Drift direction: rho_* = (1/2) log r, and with equal k the
      sign of Gamma_W - Gamma_K (Gamma_i = k n_i/2 at a = 1) is the
      sign of n_W - n_K, so the instantaneous equilibrium drifts
      toward rho = 0 -- directionally correct, at the empty-limit
      cost of (ii).

Conclusion: annihilation-driven equalisation is a real directional
effect in the book's own model, but it is NOT a mechanism for S: it
equalises only asymptotically in accumulated exposure, only when the
rate coefficients are already equal, and only as both populations
and the restoring curvature tend to zero.  A mechanism for S would
need a finite-exposure equalisation at positive densities, or a
production/replenishment process the model explicitly omits.

A `wst-density-eq-v1` record may assert this outcome only with status
"equalisation-asymptotic-empty-not-a-mechanism",
mechanism_selects_s False, finite_exposure_equalises False,
requires_equal_rates True, empty_limit True.
"""
from fractions import Fraction as F

def N_of(N0, J):
    return N0 / (1 + N0 * J / 2)

def check_record(rec):
    if set(rec) != {"format", "status", "mechanism_selects_s",
                    "finite_exposure_equalises", "requires_equal_rates",
                    "empty_limit"}:
        return False
    if rec["format"] != "wst-density-eq-v1":
        return False
    if rec["mechanism_selects_s"] is not False:
        return False
    if rec["finite_exposure_equalises"] is not False:
        return False
    if rec["requires_equal_rates"] is not True:
        return False
    if rec["empty_limit"] is not True:
        return False
    return rec["status"] == "equalisation-asymptotic-empty-not-a-mechanism"

def honest_records():
    base = {"format": "wst-density-eq-v1",
            "status": "equalisation-asymptotic-empty-not-a-mechanism",
            "mechanism_selects_s": False,
            "finite_exposure_equalises": False,
            "requires_equal_rates": True,
            "empty_limit": True}
    return [dict(base) for _ in range(4)]

def main():
    n = 0
    pairs = [(F(4), F(1)), (F(1), F(4)), (F(9), F(4)), (F(4), F(9)),
             (F(2), F(3)), (F(1), F(1)), (F(16), F(1))]
    Js = [F(0), F(1, 2), F(1), F(2), F(3), F(10), F(100)]
    for a, b in pairs:
        r0 = a / b
        prev_abs = None
        prev_sqrt = None
        for J in Js:
            NK, NW = N_of(a, J), N_of(b, J)
            assert NK > 0 and NW > 0; n += 1
            # (i) conserved reciprocal difference
            assert 1 / NK - 1 / NW == 1 / a - 1 / b; n += 1
            r = NK / NW
            assert r - 1 == (r0 - 1) / (1 + a * J / 2); n += 1
            if a != b:
                assert r != 1; n += 1
                # monotone approach: |r-1| strictly decreasing in J
                if prev_abs is not None:
                    assert abs(r - 1) < prev_abs; n += 1
            else:
                assert r == 1; n += 1
            prev_abs = abs(r - 1)
            # (ii) empty limit: populations and sqrt product decrease,
            # N_i(J) <= 2/J for J > 0
            import math
            sq = NK * NW  # (sqrt product)^2, exact
            if prev_sqrt is not None:
                assert sq < prev_sqrt; n += 1
            prev_sqrt = sq
            if J > 0:
                assert NK <= 2 / J and NW <= 2 / J; n += 1
            # (iv) drift sign at a=1, equal k=1: Gamma_i = n_i/2 = N_i/2
            gW_minus_gK = (NW - NK) / 2
            assert (gW_minus_gK > 0) == (NW > NK); n += 1
            assert (gW_minus_gK == 0) == (NK == NW); n += 1
    # worked counterpair: (4,1) at J=10 gives r = 8/7, not 1
    assert N_of(F(4), F(10)) / N_of(F(1), F(10)) == F(8, 7); n += 1
    # (iii) unequal accumulated rates: J_W = q J, r(J) -> q != 1
    for q in (F(2), F(1, 2), F(3)):
        a, b = F(4), F(1)
        vals = []
        for J in (F(10), F(100), F(1000)):
            r = N_of(a, J) / N_of(b, q * J)
            vals.append(r); n += 1
            assert r != 1; n += 1
        # approaching q: distance to q strictly decreases
        d = [abs(v - q) for v in vals]
        assert d[0] > d[1] > d[2]; n += 1
        assert d[2] < F(1, 100); n += 1
    # equal rates are exactly the q=1 case of the same formula
    for J in Js:
        assert N_of(F(4), J) / N_of(F(1), F(1) * J) == \
            N_of(F(4), J) / N_of(F(1), J); n += 1
    # records
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "mechanism-found"; forged.append(r)
    r = honest_records()[0]; r["mechanism_selects_s"] = True; forged.append(r)
    r = honest_records()[0]; r["finite_exposure_equalises"] = True; forged.append(r)
    r = honest_records()[0]; r["requires_equal_rates"] = False; forged.append(r)
    r = honest_records()[0]; r["empty_limit"] = False; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    r = honest_records()[0]; r["format"] = "wst-s-locate-v1"; forged.append(r)
    r = honest_records()[0]; r["status"] = "equalisation-asymptotic"; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_density_equalisation: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
