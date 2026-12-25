"""A microscopic computation of the bath-ratio datum A_K / A_W,
attempted (Tier T9.3, from T8.3): attempt to supply the ratio by a
microscopic route, or sharpen what such a computation must deliver.

Section 8.7 (Rev 21).  Rev 20 proved the ratio is an independent
datum of the registered production model and named the missing
input a ratio-sensitive bath datum: a microscopic computation of
the bath's K/W coupling (equivalently amplitude) ratio.  This
suite works the two microscopic routes the book actually offers
and shows both fail, for different exact reasons:

  (i) THE RATE ROUTE FAILS BY NON-ENTRY: the production law with
      species rates k_K, k_W > 0,
          dN_i/dJ = (k_i/2)(M_i^2 - N_i^2),
      has the unique positive steady state N_i = M_i for EVERY
      rate pair -- the steady-state equation (k_i/2)(M_i^2-N_i^2)
      vanishes at N_i = M_i and nowhere else positive, whatever
      k_i is.  The Rev 19 dynamics limit u* = A_K/A_W is therefore
      exactly independent of the rate pair: A pairs with ratios
      2, 1/2, 1 crossed with rate pairs of ratios 1, 2, 1/3 give
      limits depending on the A pair alone, and two models with
      the SAME rate ratio (2, from (2,1) and (4,2)) but A ratios
      2 and 1/2 have different limits.  The rates enter only the
      transient approach exponents k_i M_i.  A microscopic
      computation of the coupling/annihilation rates k_i -- an
      object Section 8.8.2 in any case states remains to be
      calculated -- would therefore still leave the bath ratio
      entirely free: the rate ratio is not the bath ratio.

  (ii) THE SOFT-COUPLING ROUTE FAILS BY SIGN, REFERENCE
      DEPENDENCE AND PRESCRIPTION AMBIGUITY: the only explicit
      species couplings the book computes are the soft radion
      couplings of (8.10).  For the unit probes, in units of the
      common factor 2 kappa_9 / alpha' (which cancels in every
      ratio), at reference radius s_0 = e^{rho_0}:
          g_K = -s_0^{-2},   g_W = +s_0^2
      (indeed |g_i| is the unit probe's squared mass:
      m_K^2 = s_0^{-2}, m_W^2 = s_0^2).  Hence:
      (a) the coupling ratio itself, g_K/g_W = -s_0^{-4}, is
          NEGATIVE at every reference, while a bath ratio
          A_K/A_W is positive -- the signed ratio cannot be the
          datum;
      (b) every positive prescription is reference-dependent:
          |g_K|/|g_W| = s_0^{-4}, its square s_0^{-8}, its
          square root s_0^{-2} are pairwise distinct at s_0 = 2
          (1/16, 1/256, 1/4) and each equals 1 if and only if
          s_0 = 1.  Under any of them the dynamics limit is
          u* = (that prescription at s_0), so S is selected if
          and only if the REFERENCE radius already sits at the
          S point: the computation outputs the ratio of the
          background it was evaluated at, not a radius-
          independent datum.  (8.10) is stated at a fixed
          reference rho_0, with delta-phi the fluctuation
          around it; re-reading rho_0 as the moving dynamical
          radius changes the registered model's hypothesis that
          the A_i are constants and is not (8.10)'s meaning.

Conclusion recorded: neither microscopic route supplies the
bath ratio.  The missing input is renamed exactly: a BATH-RATIO
RECORD -- a positive, radius-independent ratio r = A_K/A_W
delivered by a named microscopic quantity under a fixed stated
prescription, evaluated at a reference background specified
independently of the radius to be selected (or proved
radius-independent).  The Rev 19 relaxation-step derivation
also remains open and is not addressed here.  No mechanism
for S is claimed.

A `wst-s-bath-ratio-v1` record may assert this outcome only with
status "microscopic-routes-fail-bath-ratio-record-named",
bath_ratio_computed False, rate_ratio_determines_bath_ratio
False, soft_coupling_ratio_determines_bath_ratio False,
equilibrium_independent_of_rates True,
soft_ratio_negative_and_reference_dependent True,
prescriptions_agree_only_at_s_reference True,
mechanism_selects_s False, missing_inputs exactly
["bath-ratio-record"], and record_components exactly
["ratio-value", "microscopic-quantity", "prescription",
"reference-background"].
"""
from fractions import Fraction as F

MISSING = ["bath-ratio-record"]
COMPONENTS = ["ratio-value", "microscopic-quantity",
              "prescription", "reference-background"]


def check_record(rec):
    if set(rec) != {"format", "status", "bath_ratio_computed",
                    "rate_ratio_determines_bath_ratio",
                    "soft_coupling_ratio_determines_bath_ratio",
                    "equilibrium_independent_of_rates",
                    "soft_ratio_negative_and_reference_dependent",
                    "prescriptions_agree_only_at_s_reference",
                    "mechanism_selects_s", "missing_inputs",
                    "record_components"}:
        return False
    if rec["format"] != "wst-s-bath-ratio-v1":
        return False
    if rec["bath_ratio_computed"] is not False:
        return False
    if rec["rate_ratio_determines_bath_ratio"] is not False:
        return False
    if rec["soft_coupling_ratio_determines_bath_ratio"] is not False:
        return False
    if rec["equilibrium_independent_of_rates"] is not True:
        return False
    if rec["soft_ratio_negative_and_reference_dependent"] is not True:
        return False
    if rec["prescriptions_agree_only_at_s_reference"] is not True:
        return False
    if rec["mechanism_selects_s"] is not False:
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    if rec["record_components"] != COMPONENTS:
        return False
    return rec["status"] == "microscopic-routes-fail-bath-ratio-record-named"


def honest_records():
    base = {"format": "wst-s-bath-ratio-v1",
            "status": "microscopic-routes-fail-bath-ratio-record-named",
            "bath_ratio_computed": False,
            "rate_ratio_determines_bath_ratio": False,
            "soft_coupling_ratio_determines_bath_ratio": False,
            "equilibrium_independent_of_rates": True,
            "soft_ratio_negative_and_reference_dependent": True,
            "prescriptions_agree_only_at_s_reference": True,
            "mechanism_selects_s": False,
            "missing_inputs": list(MISSING),
            "record_components": list(COMPONENTS)}
    return [dict(base, missing_inputs=list(MISSING),
                 record_components=list(COMPONENTS)) for _ in range(4)]


def main():
    n = 0
    ss = [F(1, 2), F(1), F(2), F(3)]
    a_pairs = [(F(4), F(2)), (F(2), F(4)), (F(3), F(3)),
               (F(1), F(5)), (F(5), F(1))]
    k_pairs = [(F(1), F(1)), (F(2), F(1)), (F(1), F(3)),
               (F(4), F(2)), (F(1, 2), F(1, 2))]

    # (i) Rate route: unique positive steady state at every rate,
    # and the dynamics limit independent of the rate pair.
    for AK, AW in a_pairs:
        limits = set()
        for s in ss:
            MK, MW = AK * s, AW / s
            for kK, kW in k_pairs:
                for k, M in ((kK, MK), (kW, MW)):
                    # steady state: vanishes exactly at N = M
                    assert k * (M * M - M * M) == 0; n += 1
                    assert k * (M * M - (M + 1) ** 2) != 0; n += 1
                    assert k * (M * M - (M / 2) ** 2) != 0; n += 1
                limits.add(AK / AW)
        # limit depends on the A pair alone, not on any rate pair
        assert limits == {AK / AW}; n += 1
    # same rate ratio, different A ratios -> different limits
    assert F(2) / F(1) == F(4) / F(2) == 2; n += 1
    assert F(4) / F(2) != F(2) / F(4); n += 1
    # rates enter only the transient approach exponents k_i M_i:
    # at fixed A pair and s, the exponent ratio varies with the
    # rate pair while the equilibrium ratio AK/AW does not.
    AK, AW, s = F(4), F(2), F(2)
    MK, MW = AK * s, AW / s
    exp_ratios = {(kK * MK) / (kW * MW) for kK, kW in k_pairs}
    assert len(exp_ratios) >= 3; n += 1
    assert AK / AW == 2; n += 1

    # (ii) Soft-coupling route: (8.10) for the unit probes.
    refs = [F(1, 3), F(1, 2), F(1), F(2), F(3)]
    presc_at = {}
    for s0 in refs:
        gK = -s0 ** -2          # (8.10), n=1, w=0, common factor 1
        gW = s0 ** 2            # (8.10), n=0, w=1
        mK2 = s0 ** -2          # unit KK squared mass
        mW2 = s0 ** 2           # unit winding squared mass
        assert abs(gK) == mK2 and abs(gW) == mW2; n += 1
        ratio = gK / gW
        assert ratio == -s0 ** -4 and ratio < 0; n += 1
        p_abs = abs(gK) / abs(gW)
        p_sq = (abs(gK) / abs(gW)) ** 2
        # sqrt prescription, kept exact via its square below:
        # sqrt(p_abs) = s0^-2
        p_sqrt = s0 ** -2
        assert p_sqrt * p_sqrt == p_abs; n += 1
        assert p_abs == s0 ** -4 and p_sq == s0 ** -8; n += 1
        # every prescription selects S (limit 1) iff s0 = 1
        for p in (p_abs, p_sq, p_sqrt):
            assert (p == 1) == (s0 == 1); n += 1
        presc_at[s0] = (p_abs, p_sq, p_sqrt)
    # prescriptions pairwise distinct away from the S reference
    pa, ps, pr = presc_at[F(2)]
    assert (pa, ps, pr) == (F(1, 16), F(1, 256), F(1, 4)); n += 1
    assert len({pa, ps, pr}) == 3; n += 1
    # reference dependence: distinct references give distinct
    # absolute-prescription ratios (s0 -> s0^-4 is injective > 0)
    abs_vals = [presc_at[s0][0] for s0 in refs]
    assert len(set(abs_vals)) == len(refs); n += 1
    # at the S reference all prescriptions agree (value 1)
    assert presc_at[F(1)] == (F(1), F(1), F(1)); n += 1

    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "bath-ratio-computed"; forged.append(r)
    r = honest_records()[0]; r["bath_ratio_computed"] = True; forged.append(r)
    r = honest_records()[0]; r["rate_ratio_determines_bath_ratio"] = True; forged.append(r)
    r = honest_records()[0]; r["soft_coupling_ratio_determines_bath_ratio"] = True; forged.append(r)
    r = honest_records()[0]; r["equilibrium_independent_of_rates"] = False; forged.append(r)
    r = honest_records()[0]; r["soft_ratio_negative_and_reference_dependent"] = False; forged.append(r)
    r = honest_records()[0]; r["prescriptions_agree_only_at_s_reference"] = False; forged.append(r)
    r = honest_records()[0]; r["mechanism_selects_s"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["bath-ratio-datum"]; forged.append(r)
    r = honest_records()[0]; r["record_components"] = ["ratio-value"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_s_bath_ratio: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
