#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from apolarity_extractor import (JacobianRing, complementary_kernel_dim_closed_form,
                                 fermat_quartic, socle_pairing,
                                 sparse_socle_pairing_fermat)
from wcas_hodge_geometry import (case_parameters, geometric_witness_v1,
                                 geometry_measurement)


def test_sparse_socle_pairing_matches_general():
    r = JacobianRing(fermat_quartic(6), 6)
    basis6 = r.piece(6)["basis_mons"]
    a = {m: Fraction(i % 5 - 2, 3) for i, m in enumerate(basis6) if i % 3}
    b = {m: Fraction((i * 7) % 4 - 1, 2) for i, m in enumerate(basis6) if i % 2}
    general = socle_pairing(r, a, b)
    sparse = sparse_socle_pairing_fermat(a, b, 4)
    assert general["coords"] == {"0": f"{sparse.numerator}/{sparse.denominator}"}


def test_closed_form_oracle_table():
    assert [complementary_kernel_dim_closed_form(4, e) for e in range(1, 7)] == \
        [0, 9, 36, 78, 120, 140]
    assert [complementary_kernel_dim_closed_form(6, e) for e in range(1, 7)] == \
        [0, 9, 36, 96, 210, 388]
    assert [complementary_kernel_dim_closed_form(8, e) for e in range(1, 7)] == \
        [0, 9, 36, 96, 210, 406]


def test_parameterized_dispatch_distinct_inputs():
    outs = [geometry_measurement(c) for c in (0, 1, 2, 3, 4, 5, 15)]
    inputs = {o["input_sha256"] for o in outs}
    assert len(inputs) == len(outs)
    assert all(o["source_sha256"] for o in outs)
    assert all(o["result_sha256"] for o in outs)
    by_case = {o["case"]: o for o in outs}
    assert by_case[0]["engine_cross_check"] is True
    assert by_case[1]["transformed_scroll_syzygy_dim"] == 8
    assert by_case[2]["presentation"]["psi_phi_zero"] is True
    assert by_case[3]["permutation_recovered"] is True
    assert case_parameters(0) != case_parameters(5)


def test_geometric_witness_schema_states_separated():
    w = geometric_witness_v1(0)
    assert w["schema"] == "GeometricWitness/v1"
    assert "cyclotomic" not in w["target_residual"]
    ev = w["evidence_states"]
    assert ev["valid_algebraic_support"] is True
    assert ev["nonzero_primitive_pairing"] is True
    assert ev["independently_qualified_theorem"] is False
