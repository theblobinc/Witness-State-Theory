#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from apolarity_extractor import (JacobianRing, fermat_quartic, socle_pairing,
                                 sparse_socle_pairing_fermat)
from wcas_hodge_geometry import geometric_witness_v1, geometry_measurement


def test_sparse_socle_pairing_matches_general():
    r = JacobianRing(fermat_quartic(6), 6)
    basis6 = r.piece(6)["basis_mons"]
    a = {m: Fraction(i % 5 - 2, 3) for i, m in enumerate(basis6) if i % 3}
    b = {m: Fraction((i * 7) % 4 - 1, 2) for i, m in enumerate(basis6) if i % 2}
    general = socle_pairing(r, a, b)
    sparse = sparse_socle_pairing_fermat(a, b, 4)
    assert general["coords"] == {"0": f"{sparse.numerator}/{sparse.denominator}"}


def test_geometry_campaigns_dispatch():
    seen = {}
    for case in range(5):
        out = geometry_measurement(case)
        assert out["schema"] == "wcas_hodge_geometry_v2"
        assert out["input_sha256"]
        seen[out["campaign"]] = out
    assert seen["WCAS-HODGE-IDEAL"]["positive_contained"] is True
    assert seen["WCAS-HODGE-IDEAL"]["negative_contained"] is False
    assert seen["WCAS-HODGE-DECOMP"]["hankel_minors_span_scroll"] is True
    assert seen["WCAS-HODGE-DECOMP"]["hankel_minors_span_thickened"] is False
    assert seen["WCAS-HODGE-PAIRING"]["orbit_sum_e2_kernel_dim"] == 9


def test_geometric_witness_schema_states_separated():
    w = geometric_witness_v1(0)
    assert w["schema"] == "GeometricWitness/v1"
    ev = w["evidence_states"]
    assert ev["valid_algebraic_support"] is True
    assert ev["nonzero_primitive_pairing"] is True
    assert ev["independently_qualified_theorem"] is False
