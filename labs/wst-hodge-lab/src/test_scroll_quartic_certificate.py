#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from scroll_quartic_certificate import (SMOOTH_DIMS, jacobian_dim_gf,
                                        restricted_dual_functional,
                                        scroll_quartic, verify_decomposition)


def test_scroll_quartic_decomposition():
    F, pairs = scroll_quartic()
    assert verify_decomposition(F, pairs)
    assert len(pairs) == 6


def test_restricted_dual_functional_exact_qq():
    out = restricted_dual_functional()
    assert out["matrix_shape"] == [168, 91]
    assert out["qq_rank"] == 90
    assert out["right_kernel_dim"] == 1
    assert out["w_annihilates_all_rows_exactly"] is True
    assert len(out["functional_w"]) == 91


def test_scroll_quartic_smoothness_key_degrees():
    F, _ = scroll_quartic()
    assert jacobian_dim_gf(F, 6) == SMOOTH_DIMS[6] == 141
    assert jacobian_dim_gf(F, 13) == SMOOTH_DIMS[13] == 0
