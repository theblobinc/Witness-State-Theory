"""WCAS Hodge geometry adapter v2: apolarity / syzygy / determinantal
reconstruction workloads with separated evidence states.

Every result is a source-bound finite replay over exact rational
arithmetic.  Evidence states are kept distinct: candidate equations,
verified polynomial identities, certified algebraic supports, and
nonzero primitive pairings are never conflated, and nothing here
promotes a result to a geometric theorem.
"""
import hashlib
import json
from fractions import Fraction
from pathlib import Path

from apolarity_extractor import (JacobianRing, apolarity_kernel,
                                 determinantal_verify, fermat_quartic,
                                 graded_second_betti, linear_syzygy_dimension,
                                 nonfermat_quartic, paired_controls,
                                 presentation_complex, quadric_classification,
                                 scroll_quadrics, sparse_socle_pairing_fermat,
                                 thickened_plane_quadrics, _var, poly_add,
                                 poly_mul)

SCHEMA = "wcas_hodge_geometry_v2"
CAMPAIGNS = ("WCAS-HODGE-IDEAL", "WCAS-HODGE-SYZYGY", "WCAS-HODGE-MONAD",
             "WCAS-HODGE-DECOMP", "WCAS-HODGE-PAIRING")


def _fingerprint(payload) -> str:
    return hashlib.sha256(
        json.dumps(payload, sort_keys=True, default=str).encode()).hexdigest()


def geometric_witness_v1(case: int) -> dict:
    """Shared GeometricWitness/v1 record for the paired-control plane,
    with evidence states separated by construction."""
    from apolarity_extractor import paired_controls as _pc
    c = _pc()
    pos = c["nonfermat_positive"]
    return {
        "schema": "GeometricWitness/v1",
        "case": int(case),
        "ambient_variety": "non-Fermat quartic F=sum_{i=0,2,4}(x_i^3 x_{i+1}+x_{i+1}^4) in P^5",
        "field_of_definition": "QQ",
        "target_residual": "Sigma = x0^2 x2^2 x4^2 in R_F(6) (cyclotomic eigenspace; rational class is the unit-orbit sum)",
        "support_ideal": ["x1", "x3", "x5"],
        "scheme_dimension": {"support_codimension_in_X": 2, "certified_by": "linear plane, restriction exactly zero"},
        "multiplicities": {"plane": 1},
        "construction_type": "linear plane via complete-intersection decomposition",
        "containment_certificate": {"decomposition_verified": c["ci_certificate"]["decomposition_verified"]},
        "cohomology_class": {"pz_proportional_to_sigma_in_R6": c["ci_certificate"]["pz_proportional_to_sigma_in_R6"]},
        "primitive_pairing": c["ci_certificate"]["socle_pairing_sigma_pz"],
        "evidence_states": {
            "candidate_equations": "degree-1 apolar kernel basis {x1,x3,x5}",
            "verified_polynomial_identity": "F = x1(x0^3+x1^3)+x3(x2^3+x3^3)+x5(x4^3+x5^3)",
            "valid_algebraic_support": bool(pos["candidate_plane_contained"]),
            "certified_cycle_class": "P_Z = -27 Sigma in R_F(6) (Jacobian determinant representative)",
            "nonzero_primitive_pairing": bool(c["ci_certificate"]["socle_pairing_sigma_pz"]["nonzero"]),
            "independently_qualified_theorem": False,
        },
        "scope": "finite exact control; FK determinant-to-cycle-class identification is a cited published input, not reproved here",
    }


def geometry_measurement(case: int) -> dict:
    case = int(case)
    kind = case % 5
    if kind == 0:  # WCAS-HODGE-IDEAL: apolarity paired controls
        c = paired_controls()
        payload = {"campaign": CAMPAIGNS[0],
                   "positive_contained": c["nonfermat_positive"]["candidate_plane_contained"],
                   "negative_contained": c["fermat_negative"]["candidate_plane_contained"],
                   "kernel_dims": [c["nonfermat_positive"][f"e{e}_kernel_dim"] for e in (1, 2, 3)],
                   "evidence": "verified polynomial identity + containment check"}
    elif kind == 1:  # WCAS-HODGE-SYZYGY: adversarial classification
        payload = {"campaign": CAMPAIGNS[1],
                   "scroll": quadric_classification(scroll_quadrics()),
                   "thickened": quadric_classification(thickened_plane_quadrics()),
                   "evidence": "exact syzygy/Hilbert signature; discriminators are Hankel reconstruction and variable squares"}
    elif kind == 2:  # WCAS-HODGE-MONAD: presentation complex fragment
        payload = {"campaign": CAMPAIGNS[2],
                   "scroll_complex": presentation_complex(scroll_quadrics()),
                   "scroll_betti": {str(k): v for k, v in
                                    graded_second_betti(scroll_quadrics()).items()},
                   "evidence": "verified complex fragment Phi*F=0, Phi*Psi=0; not a full resolution or monad"}
    elif kind == 3:  # WCAS-HODGE-DECOMP: determinantal verify
        v = [_var(i) for i in range(6)]
        mat = [[v[0], v[1], v[3], v[4]], [v[1], v[2], v[4], v[5]]]
        payload = {"campaign": CAMPAIGNS[3],
                   "hankel_minors_span_scroll": determinantal_verify(mat, scroll_quadrics()),
                   "hankel_minors_span_thickened": determinantal_verify(mat, thickened_plane_quadrics()),
                   "evidence": "exact minors-span equality over QQ"}
    else:  # WCAS-HODGE-PAIRING: sparse socle pairing vs orbit-sum kernel
        r = JacobianRing(fermat_quartic(6), 6)
        s1 = {(2, 0, 2, 0, 2, 0): Fraction(1)}
        s2 = {(0, 2, 0, 2, 0, 2): Fraction(1)}
        ssum = poly_add(s1, s2)
        payload = {"campaign": CAMPAIGNS[4],
                   "sparse_pairing_sigma_sigma": str(sparse_socle_pairing_fermat(s1, s1, 4)),
                   "sparse_pairing_sigma_orbitsum": str(sparse_socle_pairing_fermat(s1, ssum, 4)),
                   "orbit_sum_e2_kernel_dim": apolarity_kernel(r, ssum, 2)["kernel_dim"],
                   "evidence": "sparse complementary-exponent socle coordinate tau; Betti normalization not included"}
    out = {"schema": SCHEMA, "case": case, "kind": kind, **payload,
           "witness": geometric_witness_v1(case) if kind == 0 else None,
           "scope": "source-bound finite exact replay; no theorem promotion"}
    out["input_sha256"] = _fingerprint(
        {k: v for k, v in out.items() if k != "input_sha256"})
    return out
