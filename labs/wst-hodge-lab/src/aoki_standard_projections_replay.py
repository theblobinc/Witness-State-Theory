#!/usr/bin/env python3
"""Independent replay of the Aoki standard-cycle projections for W3-W6.

Generalizes the degree-25 pairing replay
(src/aoki_degree25_certificate.py, itself kept unchanged as the
positive control) to Aoki's parameters: odd prime p >= 3,
d = m/p > 1 (no coprimality assumed), r = (p-1)/2, standard
character alpha = (a, a+d, ..., a+(p-1)d, -pa) with (a, d) = 1
(Aoki 1987, J. Math. Soc. Japan 39, 385-396, J-STAGE full text
fetched 2026-12-29, PDF sha256 b11299f2...; Sec. 2-4 read from
the printed pages, including the Sec. 3 notation page image).

Notation resolved from Sec. 3 (p. 389), where the degree-25 case
p = d = 5 cannot distinguish p from d:
  G0 = {g in G : g^d = (1:1:...:1:*)}, i.e. in exponent gauge
  e_p = 0, e_i = e0 + p k_i with k_i in Z/d;
  GY = G0 cap Ker sigma, sigma = (1,...,1,-p), i.e.
  e0 + k_1 + ... + k_{p-1} = 0 (mod d).
Hence #G0 = m d^{p-1} = p d^p, #GY = p d^{p-1}, [G0:GY] = d,
and G0/GY is cyclic of order d through sigma.  Group orders are
recomputed below by explicit parametrized enumeration.

Replayed arithmetic (published geometric formulas as inputs):
  deg Y = p * r! * d^r                            (Prop. 3-1(iii))
  a'_j = p d^{r-1} (r-j-1)! (r+j)! / r!           (Lemma 3-3)
  s_t = sum_{j<t} (-1)^j a'_j
  Cor. 3-5 blocks:
    self (g in GY):   (-1)^r p! d^{p-1} + s_r degY
    other G0 cosets:  s_r degY
    distinguished:    (-1)^{r-1} p (p-2)! d^{p-1} + s_{r-1} degY
    remaining:        s_{r-1} degY
  Prop. 4-3(i): eta.eta-bar = [G0:GY] * sum_{cosets} sigma^a (Y.Yg)
    with the Fourier sum done exactly in Z[x]/(Phi_d):
    sum_{t in Z/d} zeta^{a t} = 0 for (a, d) = 1, so the weighted
    sum collapses to B_self - B_other and
    eta.eta-bar = (-1)^r p! d^p.
  Prop. 4-3(ii) repeated mode:
    (p-1)(-1)^{r-1} p (p-2)! d^{p-1} + (-1)^r p! d^{p-1} = 0
    (exact integer identity, checked).
  Thm 2-1 (p. 396 normalization):
    omega_alpha . omega-bar_alpha = (-1)^r p^{p-2} m^p,
    normalized projector pairing = (-1)^r d^{p-2}
    after dividing by (#G/#GY)^2 = (p^{p-1} d)^2.
Regression: (p, d) = (5, 5) reproduces the degree-25 values
(eta 375000, omega 1220703125, normalized 125) exactly.

Application to W3-W6 (degree-35 certificate): each Wi is the
lift (entries doubled, MMRV Prop. 3.2) of s_{p,j} at degree 35,
and s_{p,j} is a permutation of j * s_{p,1} (Galois multiple by
the unit j).  The only base projections needed are therefore
(p, d) = (5, 7) and (7, 5), replayed below; both have nonzero
normalized pairings (343 and -3125), so omega_{s_{p,1}} != 0.
The geometric intersection theorems behind Cor. 3-5 / Prop. 4-3
(empty intersections Prop. 3-4, rational equivalences Lemma 3-3,
Hodge index in Prop. 4-4) remain published inputs, not
independently geometrically verified or Lean-formalized.
"""
import argparse
import json
from math import factorial as F
from math import gcd
from pathlib import Path

import sympy as sp

from degree35_length_reduction import WORDS
from fermat_stickelberger_certificates import is_hodge_word, units


def cyclotomic_weighted_sum(d, a, b_self, b_other):
    """Exact value of sum_{t in Z/d} zeta^{a t} * block(t) in
    Z[x]/(Phi_d), block(0)=b_self else b_other.  Returns the
    constant remainder (the sum is rational by Galois invariance
    of the multiset of nontrivial roots when (a, d) = 1)."""
    x = sp.symbols("x")
    poly = sum((b_self if t == 0 else b_other) * x ** (a * t)
               for t in range(d))
    rem = sp.rem(sp.Poly(poly, x, domain="ZZ"),
                 sp.Poly(sp.cyclotomic_poly(d, x), x, domain="ZZ"))
    coeffs = rem.all_coeffs() if rem.degree() >= 0 else [0]
    return {"remainder_degree": int(rem.degree()),
            "remainder_is_constant": int(rem.degree()) == 0,
            "value": int(coeffs[-1]) if int(rem.degree()) == 0 else None}


def pairing_replay_general(p, d, a=1):
    """Replay Cor. 3-5 + Prop. 4-3 + Thm 2-1 normalization at (p, d)."""
    assert p >= 3 and all(p % q for q in range(2, p)), "p must be prime"
    assert d > 1 and gcd(a, d) == 1
    r = (p - 1) // 2
    m = p * d
    deg_y = p * F(r) * d ** r
    a_prime = [p * d ** (r - 1) * F(r - j - 1) * F(r + j) // F(r)
               for j in range(r)]
    s = {t: sum(((-1) ** j) * a_prime[j] for j in range(t))
         for t in range(r + 1)}
    blocks = {
        "self_g_in_GY": (-1) ** r * F(p) * d ** (p - 1) + s[r] * deg_y,
        "other_G0_cosets": s[r] * deg_y,
        "distinguished_Ker": (-1) ** (r - 1) * p * F(p - 2) * d ** (p - 1)
        + s[r - 1] * deg_y,
        "remaining": s[r - 1] * deg_y,
    }
    # Parametrized enumeration of G0 in gauge e_p = 0:
    # e_0 in Z/m, e_i = e_0 + p k_i, k_i in Z/d (i = 1..p-1).
    # GY iff e_0 + sum k_i = 0 (mod d).  Count by summing over
    # e_0 residue classes to keep the loop exact but factored:
    # for each e_0, k-vectors number d^{p-1}, and the mod-d sum
    # condition cuts exactly 1/d of them (checked by direct
    # enumeration over k-vectors for the actual parameters).
    from itertools import product as iproduct
    k_total = k_gy = 0
    for ks in iproduct(range(d), repeat=p - 1):
        k_total += 1
        if sum(ks) % d == 0:
            k_gy += 1
    # e_0 ranges over Z/m; condition e_0 + sum(k) = 0 (mod d):
    # for each k-vector exactly p values of e_0 mod m satisfy it
    # (e_0 fixed mod d, free mod p-part of Z/m in the gauge count:
    # m/d = p lifts).  Enumerate e_0 directly against k-sums.
    k_sum_counts = [0] * d
    for ks in iproduct(range(d), repeat=p - 1):
        k_sum_counts[sum(ks) % d] += 1
    gy_count = sum(k_sum_counts[(-e0) % d] for e0 in range(m))
    g0_count = m * k_total
    fourier = cyclotomic_weighted_sum(
        d, a, blocks["self_g_in_GY"], blocks["other_G0_cosets"])
    index = g0_count // gy_count
    eta = index * fourier["value"] if fourier["value"] is not None else None
    repeated = ((p - 1) * (-1) ** (r - 1) * p * F(p - 2) * d ** (p - 1)
                + (-1) ** r * F(p) * d ** (p - 1))
    omega = eta * p ** (2 * (p - 1)) // F(p) if eta is not None else None
    scale = m ** p // gy_count
    return {
        "p": p, "d": d, "m": m, "r": r, "a": a,
        "deg_Y_p_rfact_d_pow_r": deg_y,
        "a_prime_j_lemma_3_3": a_prime,
        "s_t": {str(t): v for t, v in s.items()},
        "intersection_blocks_corollary_3_5": blocks,
        "group_orders": {"G_m_to_p": m ** p, "G0": g0_count,
                         "GY": gy_count, "G0_over_GY": index,
                         "formulas": {"G0": "p d^p", "GY": "p d^{p-1}"},
                         "G0_formula_check": g0_count == p * d ** p,
                         "GY_formula_check": gy_count == p * d ** (p - 1)},
        "fourier_weighted_sum_cyclotomic": fourier,
        "eta_pairing_prop_4_3_i": eta,
        "eta_formula_check": eta == (-1) ** r * F(p) * d ** p,
        "repeated_character_mode_prop_4_3_ii": repeated,
        "omega_pairing_unnormalized_thm_2_1": omega,
        "omega_formula_check": omega == (-1) ** r * p ** (p - 2) * m ** p,
        "orbit_scale_G_over_GY": scale,
        "normalized_projector_pairing": (
            omega // scale ** 2 if omega is not None else None),
        "normalized_formula_check": (
            omega // scale ** 2 == (-1) ** r * d ** (p - 2)
            if omega is not None else False),
        "projection_nonzero": bool(omega),
    }


def standard_tuple(p, d_total, j):
    """s_{p,j} at degree d_total = p*k (MMRV Def. 3.7 ordering)."""
    k = d_total // p
    return [j + t * k for t in range(p)] + [d_total - p * j]


def wi_projection_chains():
    rows = []
    base_cache = {}
    for w in WORDS:
        if w["name"] in ("W1", "W2"):
            continue
        p = w["prime_type"]
        from degree35_length_reduction import classify_word
        cls = classify_word(w, 70)
        i = cls["a"]
        ell = gcd(i, 70)
        j = i // ell
        d_red_total = 70 // ell
        base = standard_tuple(p, d_red_total, j)
        unit_base = standard_tuple(p, d_red_total, 1)
        galois = sorted((j * x) % d_red_total for x in unit_base)
        key = (p, d_red_total // p)
        if key not in base_cache:
            base_cache[key] = pairing_replay_general(p, d_red_total // p)
        replay = base_cache[key]
        rows.append({
            "name": w["name"], "p": p, "i_at_70": i, "ell": ell,
            "reduced_degree": d_red_total, "reduced_j": j,
            "lift_equals_Wi_exactly": [ell * x for x in base] == w["word"],
            "s_p_j_is_permutation_of_j_times_s_p_1": (
                sorted(base) == galois),
            "s_p_j_is_hodge_at_reduced_degree": bool(
                is_hodge_word(d_red_total, base)),
            "base_projection_normalized_pairing": replay[
                "normalized_projector_pairing"],
            "base_projection_nonzero": replay["projection_nonzero"],
            "chain": ("omega of s_{p,1} != 0 by replay -> Galois "
                      "unit j (MMRV Remark 3.2) -> lift x"
                      + str(ell) + " (MMRV Prop. 3.2(18)) gives "
                      "V(Wi) algebraic"),
        })
    return rows, base_cache


def build_report():
    control = pairing_replay_general(5, 5)
    rows, bases = wi_projection_chains()
    return {
        "schema": "wst-aoki-standard-projections-replay/v1",
        "positive_control_degree25": control,
        "control_matches_degree25_certificate": bool(
            control["eta_pairing_prop_4_3_i"] == 375000
            and control["omega_pairing_unnormalized_thm_2_1"]
            == 1220703125
            and control["normalized_projector_pairing"] == 125),
        "base_replays": {f"p{p}_d{d}": v for (p, d), v in bases.items()},
        "wi_projection_chains_W3_to_W6": rows,
        "all_four_projections_nonzero_via_chain": all(
            r["base_projection_nonzero"]
            and r["lift_equals_Wi_exactly"]
            and r["s_p_j_is_permutation_of_j_times_s_p_1"]
            for r in rows),
        "status": (
            "independent arithmetic replay of Aoki Cor. 3-5 / "
            "Prop. 4-3 / Thm 2-1 formulas at the two base "
            "parameter pairs (5,7) and (7,5), generalized from "
            "the printed Sec. 3 notation (index [G0:GY] = d, "
            "which p = d = 5 cannot distinguish); underlying "
            "intersection theorems remain published inputs"),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    report = build_report()
    text = json.dumps(report, indent=2, default=str)
    if args.json_out:
        args.json_out.write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
