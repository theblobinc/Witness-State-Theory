#!/usr/bin/env python3
"""Join/deletion repair audit: zero denominator and RJ = -m id.

Finding (ninth checkpoint), verified against the MMRV preprint
(arXiv:2609.27301, fetched PDF sha256 f59119cf...): the proof of
Proposition 3.5 writes c_alpha * omega_alpha = [Z] for a
pure-character cycle Z and then divides by deg(Z cap Z).  The
intersection pairing Q on primitive middle cohomology is
invariant under the Fermat diagonal group, so equivariance gives
Q(V_alpha, V_beta) = 0 unless alpha*beta = 1 in the character
group; in particular Q(Z, Z) = 0 unless alpha^2 = 1, i.e. unless
the doubled entries 2*a_i are all congruent modulo d.  For the
degree-35 certificate the deleted D-tuple and 15 of its 16 pairs
are non-self-dual, so the printed proof divides by zero on this
lab's exact application.  The STATEMENT is not disproved.

Repairs audited here at the calculation level:
  (i) Dual denominator: replace Z cap Z by pairing against a
      dual algebraic cycle Z^vee in V_{-alpha} (Galois conjugate
      by the unit -1; algebraicity preserved, MMRV Remark 3.2).
      Poincare duality plus orthogonality plus dim V_alpha = 1
      makes Q(Z, Z^vee) != 0 available (Shioda, cited).
  (ii) Blowup reconstruction: with T = X^{r+s+2}_m split into
      coordinate groups, the join of the two coordinate Fermat
      factors is the divisor D = T cap {F_r(z) = 0}, D ~ mH.
      On T, F_r(z) = -F_s(w), so D vanishes to order exactly m
      along each center (every monomial of F_s has w-degree m).
      For the blowup b of T along both centers and a joining
      line l, deg N_{strict transform} = (b^*D - mE1 - mE2).l
      = m - m - m = -m, since D.l = m (H.l = 1) and E_i.l = 1.
      Hence RJ = -m * id for J = i_* p^*, R = p_* i^* by the
      self-intersection and projection formulas, and
      u = -(1/m) RJ(u); at m = 70 the scalar is -1/70.
      The exponent/order inputs of this computation are checked
      exactly and symbolically (representative m = 3 mechanism)
      below.

NOT verified here (itemized open substeps in the output): local
chart identification of the strict transform with the incidence
P1-fibration over X^r x X^s, compatibility of the strict
transform class with the DFVL geometric-join class including its
nonzero constant, the blowup-formula eigenspace identification
(character exclusion argument recorded, blowup formula cited),
and the rewriting of the original Prop. 3.5 paragraph under the
dual denominator.  WST-JOIN-DEL-1 is therefore
REPAIR_PROPOSED_NOT_FULLY_AUDITED, not admitted as fully audited.
"""
import argparse
import json
from pathlib import Path

import sympy as sp

from degree35_length_reduction import (
    A_LIFT, B_REDUCED, D_FLAT, PAIRS, WORDS,
    cancellation_denominator_audit, dual_word, is_self_dual_word,
    validate_cancellation_method)
from fermat_stickelberger_certificates import is_hodge_word

M = 70


def representative_mechanism_check(m_small=3):
    """Symbolic mechanism check at m=3, r=s=0 (coordinates z0,z1 | w0,w1):
    on T: F_r + F_s = 0, F_r = -F_s has w-order m; same at any m."""
    z0, z1, w0, w1 = sp.symbols("z0 z1 w0 w1")
    f_r = z0 ** m_small + z1 ** m_small
    f_s = w0 ** m_small + w1 ** m_small
    t_eq = f_r + f_s
    identity = sp.expand(f_r + f_s - t_eq) == 0
    w_degrees = []
    for term in sp.Poly(f_s, w0, w1).terms():
        w_degrees.append(sum(term[0]))
    return {"m_representative": m_small,
            "F_r_plus_F_s_equals_T_equation": bool(identity),
            "F_s_monomial_w_degrees": w_degrees,
            "vanishing_order_along_opposite_center": min(w_degrees)}


def build_report():
    denom = cancellation_denominator_audit()
    factors = {"B": B_REDUCED, "A": A_LIFT, "D": D_FLAT}
    factors.update({w["name"]: w["word"] for w in WORDS})
    self_dual = {name: is_self_dual_word(word, M)
                 for name, word in factors.items()}
    dual_hodge = {name: bool(is_hodge_word(M, dual_word(word, M)))
                  for name, word in factors.items()}
    scalar_m = M - M - M
    return {
        "schema": "wst-join-deletion-repair-audit/v1",
        "flaw": {
            "location": "MMRV arXiv:2609.27301 Prop. 3.5 proof: "
                        "c_alpha omega_alpha = [Z], then division "
                        "by deg(Z cap Z) with no nonvanishing "
                        "argument",
            "orthogonality": (
                "Q(gu, gv) = Q(u, v) and equivariance give "
                "Q(V_alpha, V_beta) = 0 unless alpha*beta = 1; "
                "self-pairing needs alpha^2 = 1, i.e. all 2*a_i "
                "congruent mod d"),
            "example_pair_1_69_self_dual": is_self_dual_word([1, 69], M),
            "example_pair_35_35_self_dual": is_self_dual_word([35, 35], M),
            "factor_self_dual": self_dual,
            "denominator_audit": denom,
            "statement_disproved": False,
        },
        "dual_repair": {
            "dual_words_are_hodge_characters": dual_hodge,
            "denominator": "Q(Z, Z^vee) != 0 for Z^vee in "
                           "V_{-alpha} (Poincare + orthogonality "
                           "+ dim V_alpha = 1, cited Shioda)",
            "dual_algebraicity": "Galois unit -1 (MMRV Remark 3.2)",
            "status": ("minimal repair of the printed paragraph; "
                       "the rewritten intersection identities "
                       "with J(Z^vee, X) still need line-by-line "
                       "verification"),
        },
        "blowup_reconstruction": {
            "divisor_class_degree_m": M,
            "center_multiplicities": [M, M],
            "exceptional_intersections_with_joining_line": [1, 1],
            "fibre_normal_degree": scalar_m,
            "RJ_scalar": scalar_m,
            "reconstruction": "u = -(1/70) * R J (u) at degree 70",
            "representative_mechanism": representative_mechanism_check(),
            "exceptional_character_exclusion": (
                "joined factors have all entries nonzero mod 70 "
                "in both coordinate blocks; blowup exceptional "
                "summands come from the centers, whose characters "
                "have a zero block (machine-checked entry "
                "nonvanishing; blowup formula cited)"),
            "all_factor_entries_nonzero": all(
                a % M for word in factors.values() for a in word),
        },
        "open_substeps_before_admission": [
            "local-chart identification of the strict transform "
            "with the incidence P1-fibration over X^r x X^s "
            "(smoothness of the strict transform at the centers)",
            "compatibility of the strict-transform class with "
            "the DFVL geometric-join class, including the "
            "explicit nonzero join constant",
            "blowup-formula identification of the full-support "
            "eigenspace on the blowup with that on T, assembled "
            "with the finite-group character projectors as "
            "algebraic correspondences",
            "dual-denominator rewrite of the original Prop. 3.5 "
            "intersection identities",
            "contraction (pi_2)_*(pi_1^* u^vee cup (u (x) v)) "
            "= Q(u^vee, u) v assembled with the projectors at "
            "the level of rational Chow groups",
        ],
        "verifier_guard": (
            "degree35 verify_certificate rejects "
            "cancellation_method='self_intersection' whenever a "
            "deleted factor is non-self-dual, even if the "
            "multiset arithmetic is exact (see "
            "validate_cancellation_method)"),
        "rule_status": "WST-JOIN-DEL-1: REPAIR_PROPOSED_"
                       "NOT_FULLY_AUDITED",
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    report = build_report()
    text = json.dumps(report, indent=2)
    if args.json_out:
        args.json_out.write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
