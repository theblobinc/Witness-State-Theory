#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from scroll_monad import (ambient_chern_through_h2, first_homotopy,
                          folded_matrix_factorization,
                          generic_ranks, scroll_resolution, second_homotopy)


def test_scroll_resolution_exact():
    res = scroll_resolution()
    assert res["betti"] == [1, 6, 8, 3]
    assert res["phi_psi_zero"] is True
    assert res["psi_theta_zero"] is True
    assert res["hilbert_exactness_degrees_0_to_9"] is True


def test_generic_ranks_and_ambient_chern_obstruction():
    res = scroll_resolution()
    ranks = generic_ranks(res)
    assert ranks["rank_psi_at_point"] == 5
    assert ranks["rank_theta_at_point"] == 3
    assert ranks["phi_nonzero_at_point"] is True
    ch = ambient_chern_through_h2(res)
    assert ch["ch2_coeff"] == "0"


def test_first_mf_homotopy_exact():
    res = scroll_resolution()
    out = first_homotopy(res)
    assert out["homotopy_solvable"] is True
    assert out["homotopy_verified_exactly"] is True


def test_second_mf_homotopy_exact():
    res = scroll_resolution()
    out = second_homotopy(res)
    assert out["solvable"] is True
    assert out["verified_exactly"] is True


def test_folded_matrix_factorization_exact():
    from scroll_monad import folded_matrix_factorization
    res = scroll_resolution()
    out = folded_matrix_factorization(res)
    assert out["solvable"] is True
    assert out["mf_identities_verified_exactly"] is True
    assert out["mf_size"] == 9
