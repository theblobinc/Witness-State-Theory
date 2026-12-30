#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from apolarity_extractor import (JacobianRing, apolarity_kernel,
                                 fermat_quartic, fermat_rational_qualification,
                                 nonfermat_quartic, paired_controls, poly_mul,
                                 restrict_zero_vars)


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
