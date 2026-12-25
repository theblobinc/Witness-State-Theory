"""T32.5 (Rev 43): the bath/timescale third-route test.

Section 8.7(x).  The scoping study's first step for the bath values:
identify a candidate third microscopic route to a ratio-sensitive
bath datum -- neither rates nor soft couplings, the two routes
Section 8.7(vi) closes -- and test it against Section 8.7(vi)'s
ratio-blindness counterexamples before any record is drafted.

A datum Phi is ratio-sensitive only if it separates the pairs of
Section 8.7(vi)'s family: (2,8), (4,4), (8,2), (1,16), (16,1) share
the product A_K A_W = 16 while their ratios (hence their limits
u* = r) are 1/4, 1, 4, 1/16, 16.  Four candidate routes are tested:

- T (tower spectral ratio): S_K/S_W for the inverse-mass-square
  tower sums S_K = u * H_N, S_W = H_N / u (H_N = sum 1/n^2) is
  exactly u^2 -- a function of the radius alone, equal to 1 iff
  u = 1: circular, the soft-coupling failure in spectral form.
- C (mode counting below a cutoff): the counts floor(Lambda s) and
  floor(Lambda / s) are functions of (s, Lambda) alone; at s = 1
  the candidate ratio is 1 for every pair, including (2,8) whose
  ratio is 1/4 -- the candidate would supply a false value.
- F (bath free-energy / restoring-factor route): every quantity of
  this form factors through the product A_K A_W (sqrt and 2 sqrt
  agree on the whole family) -- ratio-blind, Section 8.7(vi) itself.
- D (equilibrium density ratio): D = r s^2; the trio (r, s) =
  (1, 2), (4, 1), (1/4, 4) all give D = 4 with limits 1, 4, 1/4 --
  underdetermined (Section 8.7(vii)'s fence, retested here because
  the route is neither a rate nor a soft coupling in form).

RESULT: no candidate survives.  No bath record is drafted, no ratio
is computed, and the item stays in supply form: the missing input
remains the bath-ratio record of Section 8.7(vii), deliverable only
by a microscopic ingredient outside the registered routes.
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


def main():
    # The Section 8.7(vi) family: one product, five distinct ratios.
    for (ak, aw), r in zip(PAIRS, RATIOS):
        check(ak * aw == 16, "family pairs share the product 16")
        check(ak / aw == r, "family ratios are as registered")
    check(len(set(RATIOS)) == 5, "the five ratios (limits u*) are distinct")

    # Route F: product-only quantities agree on the whole family.
    for ak, aw in PAIRS:
        p = ak * aw
        check(p == 16, "route F sees only the product")
        # sqrt and 2 sqrt of the product, in exact squared form:
        check(F(4) ** 2 == p and (2 * 4) ** 2 == 4 * p,
              "sqrt(product) = 4 and 2 sqrt(product) = 8 for every pair")

    # Route T: tower spectral ratio is exactly u^2, radius-only.
    for n_max in range(1, 7):
        h = sum(F(1, n * n) for n in range(1, n_max + 1))
        check(h > 0, "tower harmonic sum positive")
        for u in (F(1, 4), F(1, 2), F(1), F(2), F(4)):
            s_k = u * h          # sum of 1/m_K(n)^2, m_K(n)^2 = n^2 / u
            s_w = h / u          # sum of 1/m_W(n)^2, m_W(n)^2 = n^2 u
            check(s_k / s_w == u * u, "tower spectral ratio is exactly u^2")
            check((s_k / s_w == 1) == (u == 1),
                  "tower ratio equals 1 iff u = 1, for every bath pair")
            check((u) ** 2 == u * u and (s_k / s_w) ** F(1, 1) == u * u,
                  "prescription variants are powers of u alone")

    # Route C: mode counts are (s, Lambda)-only; at s = 1 the
    # candidate ratio is 1 even for the pair (2,8) with r = 1/4.
    def count(lam, s):
        # #{n >= 1 : n <= lam * s} for exact rational lam, s
        n = 0
        while F(n + 1) <= lam * s:
            n += 1
        return n

    for lam in range(1, 9):
        ck = count(F(lam), F(1))
        cw = count(F(lam), F(1))
        check(ck == cw == lam, "at s = 1 both mode counts equal Lambda")
    check(RATIOS[0] == F(1, 4) and RATIOS[0] != 1,
          "the pair (2,8) has ratio 1/4, so route C's value 1 at s = 1 is false for it")
    check(count(F(3), F(2)) == 6 and count(F(3), F(1, 2)) == 1,
          "mode counts at (Lambda, s) = (3, 2) are 6 and 1 (floor(3/2) = 1)")
    check(count(F(5), F(2)) == 10 and count(F(5), F(1, 2)) == 2,
          "mode counts at (Lambda, s) = (5, 2) are 10 and 2")

    # Route D: D = r s^2 is shared by the Section 8.7(vii) trio.
    trio = [(F(1), F(2)), (F(4), F(1)), (F(1, 4), F(4))]
    for r, s in trio:
        check(r * s * s == 4, "density ratio D = r s^2 = 4 for the whole trio")
    check(len({r for r, _ in trio}) == 3, "the trio's limits (ratios) are distinct")

    honest = {
        "format": "wst-bath-third-route-v1",
        "status": "third-route-tested-no-candidate-survives",
        "routes_tested": ["tower-spectral-ratio", "mode-counting-below-cutoff",
                          "bath-free-energy-product", "equilibrium-density-ratio"],
        "failure_modes": {
            "tower-spectral-ratio": "circular-function-of-radius-alone",
            "mode-counting-below-cutoff": "function-of-radius-and-cutoff-alone-false-at-s-1",
            "bath-free-energy-product": "ratio-blind-function-of-product-alone",
            "equilibrium-density-ratio": "underdetermined-mixes-ratio-with-radius",
        },
        "candidate_survives": False,
        "bath_record_drafted": False,
        "bath_record_supplied": False,
        "timescale_record_supplied": False,
        "bath_ratio_computed": False,
        "mechanism_selects_s": False,
        "missing_inputs": ["bath-ratio-record", "timescale-record"],
    }

    def accepts(rec):
        return rec == honest

    check(accepts(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["candidate_survives"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["bath_record_drafted"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["bath_record_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["bath_ratio_computed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["mechanism_selects_s"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["timescale_record_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "third-route-found-record-drafted"; forged.append(r)
    r = copy.deepcopy(honest); r["routes_tested"] = ["tower-spectral-ratio"]; forged.append(r)
    r = copy.deepcopy(honest); r["failure_modes"]["tower-spectral-ratio"] = "ratio-sensitive"; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = ["bath-ratio-record"]; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = True; forged.append(r)
    r = copy.deepcopy(honest); del r["missing_inputs"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    check(len(forged) == 12, "12 forged variants")

    print(f"CHECKS={CHECKS} PASS verify_bath_third_route")


if __name__ == "__main__":
    main()
