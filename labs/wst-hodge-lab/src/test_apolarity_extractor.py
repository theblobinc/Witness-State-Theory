#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from apolarity_extractor import (JacobianRing, apolarity_kernel,
                                 fermat_hypersurface, fermat_quartic,
                                 fermat_rational_qualification,
                                 hodge_sigma_degree, linear_syzygy_dimension,
                                 monomials, nonfermat_quartic, paired_controls,
                                 poly_mul, restrict_zero_vars, scroll_quadrics)


def ring():
    return JacobianRing(fermat_quartic(6), 6)


def test_jacobian_dims_match_hilbert_series():
    r = ring()
    # coefficients of (1 + t + t^2)^6, socle degree 12
    assert [r.dim(d) for d in range(13)] == [1, 6, 21, 50, 90, 126, 141,
                                             126, 90, 50, 21, 6, 1]


def test_special_monomial_kernel_dims_combinatorial():
    r = ring()
    sigma = {(2, 2, 2, 0, 0, 0): Fraction(1)}
    # In R_G for the Fermat quartic x_i^3 = 0; a monomial annihilates
    # sigma iff it meets supp(sigma) = {0,1,2}.  Disjoint quotient
    # monomials use only vars {3,4,5} with exponents <= 2:
    # e=1: 3 disjoint of 6; e=2: 6 of 21; e=3: 7 of 50.
    assert apolarity_kernel(r, sigma, 1)["kernel_dim"] == 3
    assert apolarity_kernel(r, sigma, 2)["kernel_dim"] == 15
    assert apolarity_kernel(r, sigma, 3)["kernel_dim"] == 43


def test_kernel_basis_really_annihilates_and_nonmember_does_not():
    r = ring()
    sigma = {(2, 2, 2, 0, 0, 0): Fraction(1)}
    k = apolarity_kernel(r, sigma, 2)
    assert all(r.is_zero(poly_mul(p, sigma), 8) for p in k["kernel_polys"])
    outside = {(0, 0, 0, 2, 0, 0): Fraction(1)}  # x_3^2, disjoint support
    assert not r.is_zero(poly_mul(outside, sigma), 8)


def test_generic_class_injective_in_degrees_1_and_2():
    r = ring()
    basis6 = r.piece(6)["basis_mons"]
    sigma = {m: Fraction(i + 1, 7) for i, m in enumerate(basis6)}
    assert apolarity_kernel(r, sigma, 1)["kernel_dim"] == 0
    assert apolarity_kernel(r, sigma, 2)["kernel_dim"] == 0
    # degree 3: this fixed combination has a 1-dimensional parasitic
    # kernel -- a reminder that apolarity is necessary, not sufficient.
    k3 = apolarity_kernel(r, sigma, 3)
    assert k3["kernel_dim"] == 1
    assert all(r.is_zero(poly_mul(p, sigma), 9) for p in k3["kernel_polys"])


def test_paired_positive_negative_controls():
    c = paired_controls()
    pos, neg = c["nonfermat_positive"], c["fermat_negative"]
    for case in (pos, neg):
        assert (case["e1_kernel_dim"], case["e2_kernel_dim"],
                case["e3_kernel_dim"]) == (3, 15, 43)
    # degree-1 kernel recovers exactly the candidate plane equations
    assert sorted(tuple(b[0]) for b in pos["e1_kernel_basis"]) == [
        (0, 0, 0, 0, 0, 1), (0, 0, 0, 1, 0, 0), (0, 1, 0, 0, 0, 0)]
    assert pos["candidate_plane_contained"] is True
    assert neg["candidate_plane_contained"] is False
    assert neg["restriction_remainder_terms"] == 3
    # direct substitution oracles, independent of the report builder
    assert restrict_zero_vars(nonfermat_quartic(), (1, 3, 5)) == {}
    assert restrict_zero_vars(fermat_quartic(6), (0, 2, 4)) != {}


def test_ci_certificate_and_socle_pairing():
    ci = paired_controls()["ci_certificate"]
    assert ci["decomposition_verified"] is True
    assert ci["pz_proportional_to_sigma_in_R6"] == "-27/1"
    assert ci["socle_pairing_sigma_pz"]["nonzero"] is True
    assert ci["socle_pairing_sigma_pz"]["socle_dim"] == 1


def test_rational_qualification_orbit():
    q = fermat_rational_qualification((2, 0, 2, 0, 2, 0))
    assert q["is_hodge_character"] is True
    assert q["orbit_size"] == 2
    assert q["single_monomial_is_rational"] is False


def test_sextic_generalization():
    assert hodge_sigma_degree(4) == 6
    assert hodge_sigma_degree(6) == 12
    r = JacobianRing(fermat_hypersurface(6), 6, gdeg=6)
    # coefficients of (1+t+t^2+t^3+t^4)^6 in low degrees
    assert [r.dim(d) for d in range(5)] == [1, 6, 21, 56, 126]
    sigma = {(4, 4, 4, 0, 0, 0): Fraction(1)}
    k = apolarity_kernel(r, sigma, 1, sigma_deg=12)
    assert k["kernel_dim"] == 3
    assert all(r.is_zero(poly_mul(p, sigma), 13) for p in k["kernel_polys"])


def test_adversarial_thickened_plane_pair():
    from apolarity_extractor import (linear_syzygy_vectors,
                                     quadric_classification,
                                     thickened_plane_quadrics,
                                     verify_syzygy_vector)
    scroll = quadric_classification(scroll_quadrics())
    thick = quadric_classification(thickened_plane_quadrics())
    # identical numerical signatures
    assert scroll["linear_syzygy_dim"] == thick["linear_syzygy_dim"] == 8
    assert scroll["rank"] == thick["rank"] == 28
    assert scroll["hilbert_dims_0_to_3"] == thick["hilbert_dims_0_to_3"] == {
        0: 1, 1: 6, 2: 15, 3: 28}
    # geometric discriminators separate them
    assert scroll["hankel_2x4_permutation"] == (0, 1, 2, 3, 4, 5)
    assert thick["hankel_2x4_permutation"] is None
    assert scroll["variable_squares_in_span"] == []
    assert thick["variable_squares_in_span"] == [0, 1, 2]
    for quads in (scroll_quadrics(), thickened_plane_quadrics()):
        vecs = linear_syzygy_vectors(quads)
        assert len(vecs) == 8
        assert all(verify_syzygy_vector(quads, v) for v in vecs)


def test_presentation_complex_and_graded_betti():
    from apolarity_extractor import (graded_second_betti, presentation_complex,
                                     thickened_plane_quadrics)
    for quads in (scroll_quadrics(), thickened_plane_quadrics()):
        pc = presentation_complex(quads)
        assert pc == {"phi_columns": 8, "psi_columns": 3,
                      "phi_F_zero": True, "psi_phi_zero": True}
        gb = graded_second_betti(quads)
        assert gb[0]["betti"] == 0
        assert gb[1]["betti"] == 8
        assert gb[2] == {"syzygy_dim": 45, "generated_rank": 45, "betti": 0}


def test_normalized_plane_pairing_27_over_4():
    from apolarity_extractor import (jacobian_determinant,
                                     normalized_primitive_pairing, poly_add, _var)
    F = nonfermat_quartic()
    ring = JacobianRing(F, 6)
    polys = []
    for i in (0, 2, 4):
        polys += [_var(i + 1), poly_add(_var(i, e=3), _var(i + 1, e=3))]
    pz = jacobian_determinant(polys, 6)
    out = normalized_primitive_pairing(ring, F, pz, pz)
    assert out["tau_ab"] == "729"
    assert out["tau_hess"] == "-19683"
    assert out["mu"] == 729
    assert out["normalized"] == "27/4"


def test_closed_form_oracle_vs_engine_quartic():
    from apolarity_extractor import (complementary_kernel_dim_closed_form,
                                     complementary_sigma, hodge_sigma_degree)
    r = ring()
    s = complementary_sigma(4)
    for e in range(1, 7):
        assert apolarity_kernel(r, s, e, sigma_deg=hodge_sigma_degree(4))["kernel_dim"] \
            == complementary_kernel_dim_closed_form(4, e)


def test_rationality_gate_quintic_negative_sextic_positive():
    from apolarity_extractor import (fermat_hypersurface,
                                     fermat_monomial_rational_hodge,
                                     poly_passes_hodge_orbit_support_gate,
                                     strong_lefschetz_sigma)
    # Review's quintic counterexample monomial: alpha=(1,2,2,2,4,4)
    assert not fermat_monomial_rational_hodge((0, 1, 1, 1, 3, 3), 5)
    r5 = JacobianRing(fermat_hypersurface(5), 6, gdeg=5)
    red5 = r5.reduce(strong_lefschetz_sigma(5), 9)
    basis5 = r5.piece(9)["basis_mons"]
    poly5 = {basis5[i]: v for i, v in red5.items()}
    assert (0, 1, 1, 1, 3, 3) in poly5
    assert not poly_passes_hodge_orbit_support_gate(poly5, 5)
    from apolarity_extractor import (fermat_character_orbit,
                                     rational_betti_gate_level,
                                     single_monomial_is_rational)
    assert rational_betti_gate_level(poly5, 5) == "FAILS_ORBIT_SUPPORT"
    # Review false-positive regression: quartic monomial x0^2 x2^2 x4^2
    # passes orbit support but its orbit has size 2, so it is NOT a
    # rational single monomial.
    mono = {(2, 0, 2, 0, 2, 0): __import__("fractions").Fraction(1)}
    assert poly_passes_hodge_orbit_support_gate(mono, 4)
    assert len(fermat_character_orbit((2, 0, 2, 0, 2, 0), 4)) == 2
    assert not single_monomial_is_rational((2, 0, 2, 0, 2, 0), 4)
    assert rational_betti_gate_level(mono, 4) == "PARTIAL_ORBIT"
    orbit_sum = {(2, 0, 2, 0, 2, 0): mono[(2, 0, 2, 0, 2, 0)],
                 (0, 2, 0, 2, 0, 2): mono[(2, 0, 2, 0, 2, 0)]}
    assert rational_betti_gate_level(orbit_sum, 4) == "ORBIT_CONSTANT_CANDIDATE"
    # Sextic: units are {1,5} and every middle monomial passes.
    r6 = JacobianRing(fermat_hypersurface(6), 6, gdeg=6)
    red6 = r6.reduce(strong_lefschetz_sigma(6), 12)
    basis6 = r6.piece(12)["basis_mons"]
    poly6 = {basis6[i]: v for i, v in red6.items()}
    assert poly_passes_hodge_orbit_support_gate(poly6, 6)


def test_rational_orbit_sum_apolarity():
    from apolarity_extractor import poly_add
    r = ring()
    s1 = {(2, 0, 2, 0, 2, 0): Fraction(1)}
    s2 = {(0, 2, 0, 2, 0, 2): Fraction(1)}
    ssum = poly_add(s1, s2)
    assert apolarity_kernel(r, ssum, 1)["kernel_dim"] == 0
    # monomials meeting both supports: 21 - 6 - 6 = 9
    assert apolarity_kernel(r, ssum, 2)["kernel_dim"] == 9


def test_linear_syzygy_filter_separates_scroll():
    scroll = linear_syzygy_dimension(scroll_quadrics())
    assert scroll["linear_syzygy_dim"] == 8
    mons = monomials(6, 2)
    generic = [{mons[(i * 3) % 21]: Fraction(1),
                mons[(i * 3 + 7) % 21]: Fraction(2),
                mons[(i * 5 + 11) % 21]: Fraction(-1)} for i in range(6)]
    assert linear_syzygy_dimension(generic)["linear_syzygy_dim"] == 0
