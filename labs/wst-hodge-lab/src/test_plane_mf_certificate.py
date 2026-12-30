#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from plane_mf_certificate import sign_calibration


def test_plane_mf_sign_calibration_exact():
    out = sign_calibration()
    assert out["decomposition_verified"] is True
    assert out["mf_identities_verified_exactly"] is True
    assert out["supertrace_equals_pz_exactly"] is True
    assert out["supertrace_equals_minus_pz"] is False
    assert out["ratio_P_over_Pz"] == "1/1"
