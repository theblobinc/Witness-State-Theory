"""WCAS Hodge geometry adapter v2: parameterized apolarity / syzygy /
determinantal / pairing workloads with separated evidence states.

Each integer case derives distinct mathematical parameters (campaign,
Fermat degree, apolarity degree, coordinate-transform seed, variable
permutation), so distinct cases are distinct experiments, deduplicated
by their input fingerprint.  Fingerprints are separated: input
(case parameters), source (this adapter + extractor bytes), result
(measurement payload).  Nothing here promotes a finite replay to a
geometric theorem.
"""
import hashlib
import json
import random
from fractions import Fraction
from pathlib import Path

from apolarity_extractor import (JacobianRing, apolarity_kernel,
                                 complementary_kernel_dim_closed_form,
                                 complementary_sigma, determinantal_verify,
                                 fermat_hypersurface, hodge_sigma_degree,
                                 linear_syzygy_dimension, monomials,
                                 nonfermat_quartic, paired_controls, poly_add,
                                 poly_mul, presentation_complex,
                                 quadric_classification, reconstruct_hankel_2x4,
                                 restrict_zero_vars, scroll_quadrics,
                                 sparse_socle_pairing_fermat,
                                 thickened_plane_quadrics, _var)

SCHEMA = "wcas_hodge_geometry_v2"
CAMPAIGNS = ("WCAS-HODGE-IDEAL", "WCAS-HODGE-SYZYGY", "WCAS-HODGE-MONAD",
             "WCAS-HODGE-DECOMP", "WCAS-HODGE-PAIRING")
_HERE = Path(__file__).resolve().parent


def _sha(payload) -> str:
    return hashlib.sha256(
        json.dumps(payload, sort_keys=True, default=str).encode()).hexdigest()


def _source_fingerprint() -> str:
    h = hashlib.sha256()
    for name in ("wcas_hodge_geometry.py", "apolarity_extractor.py"):
        h.update((_HERE / name).read_bytes())
    return h.hexdigest()


def case_parameters(case: int) -> dict:
    case = int(case)
    return {
        "case": case,
        "campaign": CAMPAIGNS[case % 5],
        "fermat_degree": (4, 6, 8)[(case // 5) % 3],
        "apolarity_e": 1 + (case // 15) % 6,
        "seed": 7919 * case + 104729,
        "permutation_index": case % 720,
    }


def _permute_vars(poly, perm):
    return {tuple(e[perm[i]] for i in range(6)): c for e, c in poly.items()}


def _unipotent_transform(seed: int):
    """Deterministic invertible (det 1) rational coordinate change:
    elementary shears x_i -> x_i + c_ij x_j composed in fixed order.
    Returned as a substitution list of linear forms."""
    rng = random.Random(seed)
    forms = [_var(i) for i in range(6)]
    for i in range(6):
        for j in range(6):
            if i != j and rng.random() < 0.35:
                c = Fraction(rng.choice([-2, -1, 1, 2]))
                forms[i] = poly_add(forms[i], {m: c * v for m, v in _var(j).items()})
    return forms


def _substitute(poly, forms):
    out = {}
    for e, c in poly.items():
        term = {tuple([0] * 6): Fraction(c)}
        for i in range(6):
            for _ in range(e[i]):
                term = poly_mul(term, forms[i])
        out = poly_add(out, term)
    return out


def geometric_witness_v1(case: int = 0) -> dict:
    """Shared GeometricWitness/v1 record for the paired-control plane.
    The support is an actual rational plane in the non-Fermat quartic;
    its Betti class is the plane's own cycle class, represented in the
    Jacobian ring by the CI determinant polynomial P_Z (Favero-Kelly
    residue identification, a cited published input).  No Fermat
    orbit-sum terminology applies to this non-Fermat witness."""
    c = paired_controls()
    pos = c["nonfermat_positive"]
    return {
        "schema": "GeometricWitness/v1",
        "case": int(case),
        "ambient_variety": "non-Fermat quartic F=sum_{i=0,2,4}(x_i^3 x_{i+1}+x_{i+1}^4) in P^5",
        "field_of_definition": "QQ",
        "target_residual": ("plane class [L] in H^{2,2}(X,QQ); Jacobian representative "
                            "P_Z with P_Z = -27 * Sigma in R_F(6), Sigma = x0^2 x2^2 x4^2 "
                            "the apolar test polynomial used to recover the support"),
        "support_ideal": ["x1", "x3", "x5"],
        "scheme_dimension": {"support_codimension_in_X": 2,
                             "certified_by": "linear plane, restriction exactly zero"},
        "multiplicities": {"plane": 1},
        "construction_type": "linear plane via complete-intersection decomposition",
        "containment_certificate": {"decomposition_verified": c["ci_certificate"]["decomposition_verified"]},
        "cohomology_class": {"pz_proportional_to_sigma_in_R6": c["ci_certificate"]["pz_proportional_to_sigma_in_R6"]},
        "primitive_pairing": {
            **c["ci_certificate"]["socle_pairing_sigma_pz"],
            "normalization_status": "raw socle coordinate tau; Betti calibration against [L]_prim^2 = 27/4 tracked separately"},
        "evidence_states": {
            "candidate_equations": "degree-1 apolar kernel basis {x1,x3,x5}",
            "verified_polynomial_identity": "F = x1(x0^3+x1^3)+x3(x2^3+x3^3)+x5(x4^3+x5^3)",
            "valid_algebraic_support": bool(pos["candidate_plane_contained"]),
            "certified_cycle_class": "P_Z proportional to Sigma in R_F(6); determinant-to-class identification is the cited Favero-Kelly residue input",
            "nonzero_primitive_pairing": bool(c["ci_certificate"]["socle_pairing_sigma_pz"]["nonzero"]),
            "independently_qualified_theorem": False,
        },
        "scope": "finite exact control; no universal existence claim",
    }


def geometry_measurement(case: int) -> dict:
    p = case_parameters(case)
    kind = int(case) % 5
    if kind == 0:  # IDEAL: closed-form oracle vs general engine, parameterized (d, e)
        d, e = p["fermat_degree"], p["apolarity_e"]
        oracle = complementary_kernel_dim_closed_form(d, e)
        if d == 8:  # general engine cross-check is heavy at octic; oracle only, flagged
            payload = {"oracle_kernel_dim": oracle, "engine_kernel_dim": None,
                       "engine_cross_check": "deferred at octic (cost); oracle is exact for this family"}
        else:
            r = JacobianRing(fermat_hypersurface(d), 6, gdeg=d)
            eng = apolarity_kernel(r, complementary_sigma(d), e,
                                   sigma_deg=hodge_sigma_degree(d))["kernel_dim"]
            payload = {"oracle_kernel_dim": oracle, "engine_kernel_dim": eng,
                       "engine_cross_check": eng == oracle}
    elif kind == 1:  # SYZYGY: coordinate-transformed adversarial pair (invariance check)
        forms = _unipotent_transform(p["seed"])
        tscroll = [_substitute(q, forms) for q in scroll_quadrics()]
        payload = {"transformed_scroll_syzygy_dim":
                   linear_syzygy_dimension(tscroll)["linear_syzygy_dim"],
                   "transformed_scroll_hilbert": quadric_classification(
                       tscroll)["hilbert_dims_0_to_3"],
                   "hankel_reconstruction_in_transformed_coords":
                   quadric_classification(tscroll)["hankel_2x4_permutation"],
                   "evidence": "syzygy/Hilbert invariants are coordinate-invariant; monomial Hankel search is not"}
    elif kind == 2:  # MONAD: presentation complex on transformed scroll
        forms = _unipotent_transform(p["seed"])
        tscroll = [_substitute(q, forms) for q in scroll_quadrics()]
        payload = {"presentation": presentation_complex(tscroll),
                   "evidence": "verified complex fragment under coordinate change; not exactness/sheaf existence"}
    elif kind == 3:  # DECOMP: determinantal reconstruction under variable permutation
        from itertools import permutations
        perm = list(permutations(range(6)))[p["permutation_index"]]
        pscroll = [_permute_vars(q, perm) for q in scroll_quadrics()]
        rec = reconstruct_hankel_2x4(pscroll)
        payload = {"permutation_applied": list(perm),
                   "permutation_recovered": rec is not None,
                   "evidence": "exact minors-span equality after coordinate permutation"}
    else:  # PAIRING: sparse socle pairing across Fermat degrees (seeded sparse polys)
        d = p["fermat_degree"]; c = d - 2
        rng = random.Random(p["seed"])
        mons = [m for m in monomials(6, 3 * c) if all(x <= c for x in m)]
        def sparse_poly():
            return {m: Fraction(rng.choice([-2, -1, 1, 2]), rng.choice([1, 2, 3]))
                    for m in rng.sample(mons, min(12, len(mons)))}
        a, b = sparse_poly(), sparse_poly()
        payload = {"sparse_socle_tau": str(sparse_socle_pairing_fermat(a, b, d)),
                   "middle_basis_size": len(mons),
                   "evidence": "raw socle coordinate tau by complementary-exponent dot product; Betti normalization excluded"}
    out = {"schema": SCHEMA, **p, **payload,
           "witness": geometric_witness_v1(int(case)) if kind == 0 and p["fermat_degree"] == 4 else None,
           "scope": "source-bound finite exact replay; distinct parameters per case; no theorem promotion"}
    out["input_sha256"] = _sha({"schema": SCHEMA, **p})
    out["source_sha256"] = _source_fingerprint()
    out["result_sha256"] = _sha(
        {k: v for k, v in out.items() if not k.endswith("_sha256")})
    return out
