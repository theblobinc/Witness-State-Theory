#!/usr/bin/env python3
"""Exact non-Fermat sextic / projective-plane / P^1-product bridge.

This is an example-level geometric certificate, not a proof of the universal
Hodge conjecture or of OMA's universal R2.H3.R3.H1 statement.

Requires: sympy. Optional diagram: matplotlib.
"""
from __future__ import annotations

import argparse
import json
from fractions import Fraction
from pathlib import Path

import sympy as sp

I = sp.I
T = sp.symbols("t")
U = sp.symbols("u0:3")
V = sp.symbols("v0:3")
LAMBDAS = (1, 2, 3)


def binary_block(u: sp.Expr, v: sp.Expr, lam: int) -> sp.Expr:
    """A homogeneous degree-six binary form vanishing at v = i*u."""
    return u**6 + v**6 + lam * (v - I * u) * u**5



def partial_trace_certificate() -> dict:
    """Exact Gaussian-rational test of the two OMA Segre factor maps."""
    z = [1 + I, 2 - I, 1 - 2 * I]
    w = [2 + I, 1 - I]
    nz = sp.expand(sum(a * sp.conjugate(a) for a in z))
    nw = sp.expand(sum(a * sp.conjugate(a) for a in w))
    assert nz != 0 and nw != 0
    q = [z[i] * w[a] for i in range(3) for a in range(2)]
    nq = sp.expand(sum(a * sp.conjugate(a) for a in q))
    assert sp.simplify(nq - nz * nw) == 0

    def rho(vec, denom):
        return [[sp.simplify(vec[i] * sp.conjugate(vec[j]) / denom)
                 for j in range(len(vec))] for i in range(len(vec))]

    rho_tensor = rho(q, nq)
    rho_z = rho(z, nz)
    rho_w = rho(w, nw)
    # Flatten the pair (i,a) as 2*i+a, matching any chosen OMA equivalence
    # up to a permutation of the basis.
    first = [[sp.simplify(sum(rho_tensor[2*i+a][2*j+a] for a in range(2)))
              for j in range(3)] for i in range(3)]
    second = [[sp.simplify(sum(rho_tensor[2*i+a][2*i+b] for i in range(3)))
               for b in range(2)] for a in range(2)]
    assert first == rho_z
    assert second == rho_w
    return {
        "sample_base_vector_norm_squared": str(nz),
        "sample_parameter_vector_norm_squared": str(nw),
        "tensor_vector_norm_squared": str(nq),
        "normalization_factorization_exact": True,
        "first_partial_trace_equals_base_projector": True,
        "second_partial_trace_equals_parameter_projector": True,
        "scope": "exact Gaussian-rational instance of the general finite-sum identities formalized in SegrePartialTraceBridge.lean",
    }

def make_certificate() -> dict:
    blocks = [binary_block(U[j], V[j], LAMBDAS[j]) for j in range(3)]
    F = sp.expand(sum(blocks))

    # The candidate projective plane is parameterized by
    # [u0:u1:u2] |-> [u0:i*u0:u1:i*u1:u2:i*u2].
    restriction = sp.expand(F.subs({V[j]: I * U[j] for j in range(3)}))
    assert restriction == 0

    all_vars = (*U, *V)
    poly_F = sp.Poly(F, *all_vars, extension=I)
    assert poly_F.total_degree() == 6
    # The mixed terms certify that this is not the diagonal Fermat polynomial.
    non_fermat_coeffs = [int(sp.expand(blocks[j]).coeff(V[j] * U[j]**5)) for j in range(3)]
    assert non_fermat_coeffs == [1, 2, 3]

    smoothness_rows = []
    for lam in LAMBDAS:
        p = T**6 + lam * T + 1 - lam * I
        dp = sp.diff(p, T)
        res = sp.expand(sp.resultant(p, dp, T))
        gcd = sp.gcd(
            sp.Poly(p, T, extension=I),
            sp.Poly(dp, T, extension=I),
        )
        assert gcd.as_expr() == 1
        assert res != 0
        smoothness_rows.append({
            "lambda": lam,
            "dehomogenized_binary_form": str(p),
            "derivative": str(dp),
            "resultant_over_Qi": str(res),
            "gcd_over_Qi": "1",
            "conclusion": "the binary block has no nonzero common zero of its two partial derivatives",
        })

    # For each binary block, if u=0 then d/ dv = 6*v^5; if u != 0,
    # simultaneous vanishing of the two partials would force p(t)=p'(t)=0.
    # Hence each pair (u_j,v_j) must be zero at a singular point of F.
    assert all(row["gcd_over_Qi"] == "1" for row in smoothness_rows)

    # The plane is cut out by three independent linear equations.
    # Its affine cone has vector dimension 3, hence projective dimension 2.
    plane_linear_forms = [str(V[j] - I * U[j]) for j in range(3)]
    plane_matrix = sp.Matrix([
        [-I, 1, 0, 0, 0, 0],
        [0, 0, -I, 1, 0, 0],
        [0, 0, 0, 0, -I, 1],
    ])
    plane_codimension = int(plane_matrix.rank())
    plane_vector_rank = len(all_vars) - plane_codimension
    assert plane_codimension == 3 and plane_vector_rank == 3
    plane_projective_dimension = plane_vector_rank - 1

    # Hodge/intersection numbers for a smooth degree-6 fourfold X in P^5
    # containing a linearly embedded P^2.
    degree_X = 6                  # integral_X H^4
    plane_hyperplane_square = 1   # integral_P2 (H|_P)^2
    plane_self_intersection = 21  # integral_P2 c_2(N_{P2/X})
    primitive_square = (
        Fraction(plane_self_intersection, 1)
        - Fraction(2 * plane_hyperplane_square, degree_X)
        + Fraction(degree_X, degree_X**2)
    )
    assert primitive_square == Fraction(125, 6)

    # OMA product support for k=2, j=3:
    # P^2 x P^1 has complex dimension 3, and its Segre image lies in P^11.
    k, j = 2, 3
    product_support_dimension = plane_projective_dimension + 1
    support_ceiling = j + 1
    chain_degree = 2 * k + 2
    assert product_support_dimension == 3
    assert product_support_dimension <= support_ceiling == 4
    assert chain_degree == 6

    return {
        "schema": "nonfermat-sextic-plane-bridge/v1",
        "field": "Q(i) embedded in C",
        "ambient": "P^5_C",
        "hypersurface": "smooth non-Fermat sextic fourfold",
        "polynomial": str(F),
        "homogeneous_degree": 6,
        "plane_parameterization": "[u0:u1:u2] -> [u0:i*u0:u1:i*u1:u2:i*u2]",
        "plane_equations": plane_linear_forms,
        "plane_restriction": str(restriction),
        "plane_projective_dimension": plane_projective_dimension,
        "plane_affine_cone_vector_dimension": plane_vector_rank,
        "plane_linear_equation_matrix_rank": plane_codimension,
        "non_fermat_mixed_term_coefficients": non_fermat_coeffs,
        "smoothness_certificate": {
            "method": "blockwise binary-form squarefreeness via exact resultants over Q(i)",
            "blocks": smoothness_rows,
            "global_argument": (
                "If all six partial derivatives of F vanished, both partials of each binary block would vanish. "
                "Each block has no nonzero common critical point, so all six coordinates would be zero, "
                "which is not a projective point."
            ),
            "conclusion": "X_F is smooth over C",
        },
        "intersection_data": {
            "integral_X_H4": degree_X,
            "integral_P2_H2": plane_hyperplane_square,
            "integral_P2_c2_normal": plane_self_intersection,
            "normal_bundle_sequence": "0 -> N_(P2/X) -> O_P2(1)^3 -> O_P2(6) -> 0",
            "normal_bundle_chern_class_mod_h3": "(1+h)^3/(1+6h) = 1 - 3h + 21h^2",
            "primitive_class": "p = [P^2] - H^2/6",
            "primitive_hyperplane_pairing": 0,
            "primitive_self_pairing": str(primitive_square),
        },
        "partial_trace_certificate": partial_trace_certificate(),
        "oma_product_model": {
            "k": k,
            "j": j,
            "X": "the non-Fermat sextic fourfold X_F subset P^5",
            "source_cycle": "c = [P^2] in H_4(X,Q)",
            "support": "Y = Segre(P^2 x P^1) subset P^11",
            "support_complex_dimension": product_support_dimension,
        "ambient_segre_projective_dimension": 11,
            "support_ceiling_j_plus_1": support_ceiling,
            "chain_degree_r_plus_2": chain_degree,
            "factor_pairing_normalization": "L([P^2]) = 1 and alpha([P^1]) = 1",
            "product_pairing": "<alpha tensor L, [P^2 x P^1]> = 1",
            "factor_maps": {
                "first_factor": "F(A)_{ij} = sum_a A_{(i,a),(j,a)}",
                "second_factor": "P(A)_{ab} = sum_i A_{(i,a),(i,b)}",
                "construction": "partial traces; both are linear continuous maps on the full ambient matrix space",
                "pure_tensor_identity": "Tr_2(A tensor B) = A when trace(B)=1; Tr_1(A tensor B) = B when trace(A)=1",
            },
            "status": (
                "the OMA global F and P maps are explicitly supplied by partial traces; "
                "on a Segre rank-one projector they recover the two projective factor projectors. "
                "The remaining H1 obligations are the supported chain, cycle, and nonzero pairing witnesses."
            ),
        },
        "scope": (
            "Exact polynomial containment, exact blockwise smoothness resultants, and standard intersection-theory deductions. "
            "This gives a non-Fermat geometric test case; it does not identify the Kalmár K3 candidates with this fourfold "
            "or prove the outstanding universal OMA branch."
        ),
    }


def make_diagram(path: Path) -> None:
    """Draw a schematic of the concrete projective support/product bridge."""
    import matplotlib.pyplot as plt
    from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

    fig, ax = plt.subplots(figsize=(12, 5.2))
    ax.set_xlim(0, 12)
    ax.set_ylim(0, 5.2)
    ax.axis("off")

    boxes = [
        (0.35, 1.45, 3.1, 2.45,
         "Non-Fermat sextic fourfold",
         r"$X_F\subset\mathbb{P}^{5}$,  $\dim_\mathbb{C}X_F=4$"),
        (4.45, 1.45, 3.1, 2.45,
         "Contained algebraic plane",
         r"$P^2\hookrightarrow X_F$,  $\dim_\mathbb{C}=2$"),
        (8.55, 1.45, 3.1, 2.45,
         "OMA product support",
         r"$Y=\mathrm{Segre}(P^2\times P^1)\subset P^{11}$"),
    ]
    for x, y, w, h, title, body in boxes:
        patch = FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.12", fill=False, linewidth=1.6)
        ax.add_patch(patch)
        ax.text(x + w/2, y + h*0.68, title, ha="center", va="center", fontsize=12, weight="bold")
        ax.text(x + w/2, y + h*0.36, body, ha="center", va="center", fontsize=11)
    for x1, x2 in [(3.5, 4.4), (7.6, 8.5)]:
        ax.add_patch(FancyArrowPatch((x1, 2.65), (x2, 2.65), arrowstyle="->", mutation_scale=16, linewidth=1.4))
    ax.text(6, 4.55, r"$F|_{P^2}=0$ and exact Jacobian certificate $\Rightarrow$ smooth $X_F$",
            ha="center", va="center", fontsize=12)
    ax.text(6, 0.9,
            r"$\dim_\mathbb{C}Y=3\leq j+1=4$   |   $u$ has chain degree $2k+2=6$   |   product evaluation $=1$",
            ha="center", va="center", fontsize=11)
    fig.tight_layout()
    fig.savefig(path, dpi=180, bbox_inches="tight")
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--json-out", type=Path, default=Path("nonfermat-sextic-plane-bridge.json"))
    parser.add_argument("--plot", type=Path, default=None)
    args = parser.parse_args()

    certificate = make_certificate()
    args.json_out.write_text(json.dumps(certificate, indent=2, sort_keys=True) + "\n")
    print("Non-Fermat sextic: exact plane restriction = 0")
    print("Smoothness resultants:")
    for row in certificate["smoothness_certificate"]["blocks"]:
        print(f"  lambda={row['lambda']}: Res(p,p') = {row['resultant_over_Qi']}")
    print("Projective plane dimension:", certificate["plane_projective_dimension"])
    print("Segre support dimension:", certificate["oma_product_model"]["support_complex_dimension"])
    print("OMA support ceiling:", certificate["oma_product_model"]["support_ceiling_j_plus_1"])
    print("Primitive self-pairing:", certificate["intersection_data"]["primitive_self_pairing"])
    print("Wrote", args.json_out)
    if args.plot:
        make_diagram(args.plot)
        print("Wrote", args.plot)


if __name__ == "__main__":
    main()
