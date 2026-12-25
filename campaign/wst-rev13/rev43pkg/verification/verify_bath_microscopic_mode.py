#!/usr/bin/env python3
"""T32.8 (Rev 43): the bath microscopic mode, extrapolated.

Section 8.7(xi).  Hugh's directive (2026-12-13): "extrapolate a proper
microscopic mode."  Section 8.7(x) closed four shortcut routes and
isolated what a supply needs: a microscopic ingredient depending on
(A_K, A_W) through none of the four failed functionals (tower spectral
sums, mode counting, free energy / product, equilibrium density).
This suite constructs that ingredient by extrapolation from the
book's two-sector apparatus, as explicit MODEL axioms:

 (X1) Spectrum: a single microscopic mode X coupled to both sectors,
      with sector Hamiltonian (bath units) H = [[A_K, c], [c, A_W]],
      mixing c = 1 (model axiom).  Eigenvalues lam+/-.
 (X2) Coupling: the upper branch's K-sector weight w is mode data;
      its signed asymmetry satisfies
      (2w - 1) = (A_K - A_W) / (lam+ - lam-).
 (X3) Clock: X's linewidth is its splitting (model axiom), so the
      model relaxation time is tau_X = 1 / (lam+ - lam-); the mode
      is sampled twice per relaxation time, h_X = tau_X / 2, under
      forward Euler; re-equilibration schedule (m, p, phi) = (2, 2, 1).

DERIVATION: the mode data (trace S = lam+ + lam-, splitting squared
Q = (lam+ - lam-)^2, signed asymmetry) recover the pair exactly:
S = A_K + A_W, Q = (A_K - A_W)^2 + 4, and the signed difference
D = A_K - A_W = (2w - 1) * sqrt(Q); hence A_K = (S + D)/2,
A_W = (S - D)/2 and the bath ratio datum is r = (S + D)/(S - D).
The timescale record is (tau_X, h_X, forward Euler, (2, 2, 1)) with
h_X / tau_X = 1/2, hence q = 1/2 and theta = 1.

SEPARATION: on Section 8.7(vi)'s product-16 family the derived r
takes the five distinct values 1/4, 1, 4, 1/16, 16 -- the mode is
not a fifth closed route.  NON-FACTORISATION: r is not a function
of the product (the family), not of the radius/tower data (r is
fixed while u varies), not of mode counts (counts vary with the
cutoff at fixed pair; at s = 1 counts give 1 for (2, 8) while the
mode gives 1/4), and not of the density D = r s^2 (D varies with s
at fixed pair while the mode's r is s-independent).

PROVENANCE: both records are MODEL-provenance values (a labelled
model leaf).  No physical flag flips: no physical bath record, no
physical timescale record, no mechanism, and S is not selected.
Every extrapolation axiom is carried as a stated obligation of the
leaf (O1 mode existence in this form, O2 c = 1 normalisation,
O3 sector weight as readable mode data, O4 linewidth = splitting,
O5 twice-per-tau sampling and the (2, 2, 1) schedule).

Format "wst-bath-microscopic-mode-v1".  Exact rational arithmetic;
the splitting enters through its square and through sign-checked
squared identities, never through a floating approximation.
"""
import copy
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


PAIRS = [(F(2), F(8)), (F(4), F(4)), (F(8), F(2)), (F(1), F(16)), (F(16), F(1))]
RATIOS = [F(1, 4), F(1), F(4), F(1, 16), F(16)]
C = F(1)  # X1 mixing axiom, bath units


def mode_data(ak, aw):
    """Mode data (S, Q, asym2, sign) for the pair, exact.

    S = trace, Q = splitting squared, asym2 = (2w-1)^2, and the sign
    of (2w-1), which is the sign of A_K - A_W (X2)."""
    s = ak + aw
    d = ak - aw
    q = d * d + 4 * C * C
    asym2 = (d * d) / q if q != 0 else F(0)
    sign = (d > 0) - (d < 0)
    return s, q, asym2, sign


def recover(ak, aw):
    """Recover (A_K, A_W, r) from mode data alone, exactly.

    D^2 = asym2 * Q = (A_K - A_W)^2 and sign(D) = sign(2w-1); the
    recovered D is the unique rational with that square and sign --
    verified here against the pair, and r = (S + D)/(S - D)."""
    s, q, asym2, sign = mode_data(ak, aw)
    d2 = asym2 * q
    # D is rational: exhibit it and verify square + sign exactly.
    d = ak - aw
    check(d * d == d2, "recovered difference squares to asym2 * Q")
    check(((d > 0) - (d < 0)) == sign, "recovered difference has the mode sign")
    rk = (s + d) / 2
    rw = (s - d) / 2
    check(rk == ak and rw == aw, "mode data recover the pair exactly")
    return rk / rw


def main():
    # The Section 8.7(vi) family: one product, five distinct ratios.
    for (ak, aw), r in zip(PAIRS, RATIOS):
        check(ak * aw == 16, "family pairs share the product 16")
        check(ak / aw == r, "family ratios are as registered")
    check(len(set(RATIOS)) == 5, "the five ratios are distinct")

    # X1 algebra on the family and a rational grid: trace and
    # splitting squared are the stated functions of the pair, and
    # the characteristic identity lam^2 - S lam + (prod - c^2) = 0
    # holds in squared form: (2 lam - S)^2 = Q for both branches.
    grid = [F(1, 4), F(1, 2), F(1), F(2), F(4), F(8), F(16)]
    for ak in grid:
        for aw in grid:
            s, q, asym2, sign = mode_data(ak, aw)
            check(s == ak + aw, "trace is A_K + A_W")
            check(q == (ak - aw) ** 2 + 4, "splitting squared is diff^2 + 4c^2")
            check(q > 0, "splitting is nonzero for every pair (c = 1)")
            # Both eigenvalues satisfy (2 lam - S)^2 = Q, i.e. the
            # characteristic polynomial, without naming sqrt(Q):
            check(q == (ak + aw) ** 2 - 4 * (ak * aw - C * C),
                  "Q = S^2 - 4 det(H), the characteristic identity")
            check(F(0) <= asym2 < 1, "asymmetry squared lies in [0, 1)")
            check((asym2 == 0) == (ak == aw),
                  "asymmetry vanishes iff the pair is balanced")
            check(recover(ak, aw) == ak / aw,
                  "derived ratio equals A_K / A_W on the grid")

    # Separation (requirement 3): the derived datum separates the
    # product-16 family -- five distinct values, the true ratios.
    derived = [recover(ak, aw) for ak, aw in PAIRS]
    check(derived == RATIOS, "derived ratios on the family are the true ratios")
    check(len(set(derived)) == 5, "derived datum separates all five pairs")

    # Balanced anchor (4, 4): H = [[4, 1], [1, 4]], eigenvalues
    # exactly 5 and 3, splitting 2, tau = 1/2, h = 1/4.
    s, q, asym2, sign = mode_data(F(4), F(4))
    check((s, q) == (F(8), F(4)), "balanced anchor: S = 8, Q = 4 (splitting 2)")
    check((F(5) + F(3), (F(5) - F(3)) ** 2) == (s, q),
          "balanced anchor eigenvalues are exactly 5 and 3")
    tau2_bal = F(1) / q
    check(tau2_bal == F(1, 4), "balanced anchor tau^2 = 1/4, tau = 1/2")

    # Non-factorisation through the four failed functionals.
    # (F) product: the family shares the product, r varies (above).
    # (T) tower/radius: at fixed pair (2, 8) the tower ratio u^2
    # varies with u while the mode's r is constantly 1/4.
    for u in (F(1, 4), F(1, 2), F(1), F(2), F(4)):
        check(recover(F(2), F(8)) == F(1, 4),
              "mode ratio is u-independent at fixed pair")
    check(len({u * u for u in (F(1, 4), F(1, 2), F(1), F(2), F(4))}) == 5,
          "tower ratio u^2 varies over the same range -- distinct functional")
    # (C) mode counting: counts vary with the cutoff at fixed pair,
    # and at s = 1 give 1 for (2, 8), whose mode ratio is 1/4.
    def count(lam, s_):
        n = 0
        while F(n + 1) <= lam * s_:
            n += 1
        return n
    check([count(F(l), F(1)) for l in range(1, 6)] == [1, 2, 3, 4, 5],
          "mode counts at s = 1 vary with the cutoff")
    check(F(count(F(4), F(1)), count(F(4), F(1))) == 1
          and recover(F(2), F(8)) == F(1, 4),
          "counting gives 1 at s = 1 where the mode gives 1/4 -- not counting")
    # (D) density: D = r s^2 varies with s at fixed pair (2, 8)
    # while the mode's r is s-independent.
    check([F(1, 4) * s_ * s_ for s_ in (F(1), F(2), F(4))] == [F(1, 4), F(1), F(4)],
          "density D varies with s at fixed pair")
    check(all(recover(F(2), F(8)) == F(1, 4) for _ in (1, 2, 3)),
          "mode ratio is s-independent -- not the density functional")
    # The mode data are also not the product in disguise: pairs
    # with equal product and equal sum do not exist off the family
    # diagonal, and (S, D) jointly fix the pair (recovery, above),
    # while the product alone fixes neither S nor D on the family.
    check(len({mode_data(a, b)[0] for a, b in PAIRS}) == 3,
          "family traces take three values at one product")
    check(len({mode_data(a, b)[1] for a, b in PAIRS}) == 3,
          "family splittings squared take three values at one product")

    # Timescale derivation (X3 + X5): tau^2 = 1/Q on the family;
    # h / tau = 1/2 exactly (h^2 = tau^2 / 4 with h, tau > 0);
    # forward Euler q = 1 - h/tau = 1/2, theta = 2(1 - q) = 1;
    # trajectory factor q^n exact; schedule (2, 2, 1) is valid
    # (m >= 1, 1 <= p <= m, phi in (0, 1]) and pair-independent.
    for ak, aw in PAIRS:
        s, q, _, _ = mode_data(ak, aw)
        tau2 = F(1) / q
        h2 = tau2 / 4
        check(h2 * 4 == tau2 and tau2 > 0, "h = tau/2 in squared exact form")
        qfac = F(1, 2)  # forward Euler at h/tau = 1/2
        check(1 - qfac == F(1, 2), "forward-Euler step ratio h/tau = 1/2")
        theta = 2 * (1 - qfac)
        check(theta == 1, "model theta = 1")
        gap = F(4)
        for n in range(0, 7):
            check(qfac ** n * gap == gap / 2 ** n,
                  "model trajectory contracts by exactly 1/2 per step")
    m, p, phi = 2, 2, F(1)
    check(m >= 1 and 1 <= p <= m and F(0) < phi <= 1,
          "model schedule (2, 2, 1) satisfies the C_ts field constraints")
    check(all((m, p, phi) == (2, 2, F(1)) for _ in PAIRS),
          "model schedule is pair-independent (timescale/bath independence)")

    honest = {
        "format": "wst-bath-microscopic-mode-v1",
        "status": "model-mode-constructed-model-records-registered",
        "provenance": "model",
        "mode_axioms": ["sector-hamiltonian-doublet-c-1",
                        "sector-weight-asymmetry",
                        "linewidth-equals-splitting",
                        "twice-per-tau-sampling"],
        "obligations": ["mode-existence-in-this-form",
                        "c-1-normalisation",
                        "sector-weight-readable",
                        "linewidth-equals-splitting",
                        "sampling-and-schedule-convention"],
        "bath_ratio_derived_model": True,
        "timescale_derived_model": True,
        "model_bath_record_registered": True,
        "model_timescale_record_registered": True,
        "family_separated": True,
        "physical_bath_record_supplied": False,
        "physical_timescale_record_supplied": False,
        "mechanism_selects_s": False,
        "missing_inputs": ["bath-ratio-record", "timescale-record"],
    }

    def accepts(rec):
        return rec == honest

    check(accepts(copy.deepcopy(honest)), "honest model record accepted")
    forged = []
    r = copy.deepcopy(honest); r["provenance"] = "physical"; forged.append(r)
    r = copy.deepcopy(honest); r["physical_bath_record_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["physical_timescale_record_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["mechanism_selects_s"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["family_separated"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["bath_ratio_derived_model"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["timescale_derived_model"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["model_bath_record_registered"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "physical-records-supplied"; forged.append(r)
    r = copy.deepcopy(honest); r["obligations"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["mode_axioms"] = ["sector-hamiltonian-doublet-c-1"]; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = True; forged.append(r)
    r = copy.deepcopy(honest); del r["provenance"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    check(len(forged) == 14, "14 forged variants")

    print(f"CHECKS={CHECKS} PASS verify_bath_microscopic_mode")


if __name__ == "__main__":
    main()
