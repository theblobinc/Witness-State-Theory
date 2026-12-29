#!/usr/bin/env python3
"""Tensor level-filtration counterexample (permanent regression model).

Kang 2015 ("Refined Motivic Dimension", Canad. Math. Bull. 58,
doi:10.4153/CMB-2015-018-4) defines the rational level filtration by
(p. 520): F^p H^i(X, Q) is the largest rational sub-Hodge structure of
H^i(X, Q) of level at most i - 2p, where the level of a pure Hodge
structure is max |p - q| over its nonzero (p, q) parts.

The proof of Kang 2015 Proposition 2.2(iv) (p. 522) applies "weight
and level filtration to the Kunneth formula" and asserts, in homology
notation,
    F_m(V (x) W) = direct sum over t + s = m of F_t V (x) F_s W.
In cohomological notation at p = 1 this would require
    F^1(V (x) W) = F^1 V (x) W + V (x) F^1 W   (with F^0 = whole).

That equality is FALSE in general.  Tensor types can cancel level:
(1,0) (x) (0,1) has type (1,1), of level 0, although each factor type
has level 1.  Explicitly, for an elliptic curve E and
V = W = H^1(E, Q) (weight 1, types (1,0) and (0,1)):
  * F^1 V = 0, because the level bound is 1 - 2 = -1 and V is an
    irreducible rational Hodge structure of level 1 (no nonzero
    rational vector is of pure type (1,0) or (0,1)).
  * V (x) V decomposes rationally as Sym^2 V (types (2,0), (1,1),
    (0,2); level 2) plus wedge^2 V = Q(-1) (pure type (1,1); level
    0).  The wedge^2 line is the mixed Kunneth component of the
    diagonal/polarization class on E x E.  Hence
    F^1(V (x) V) contains that line and is nonzero, while the
    factorwise formula gives F^1 V (x) V + V (x) F^1 V = 0.

This module is an exact finite model of that definition-level
computation: a rational Hodge structure is a list of atomic
(irreducible) rational blocks, each with its complex Hodge types and
rational dimension; F^p keeps exactly the blocks whose level is at
most weight - 2p (the largest sub-Hodge structure of bounded level,
for a structure that decomposes into the listed blocks).  It is a
regression test for the Witness Contract admission rules: factorwise
tensor-filtration reasoning that discards mixed components is
inadmissible.  It does NOT disprove the statements of Kang's
Proposition 2.2(iv) (an inequality for motivic-dimension invariants)
or of Kang 2016 Corollary 3.2; it shows the cited proof step needs a
replacement argument for the specific Fermat factors.
"""
import argparse
import json
from pathlib import Path


def block_level(types):
    return max(abs(p - q) for p, q in types)


def level_filtration_dim(blocks, weight, p):
    """dim F^p = sum of dims of atomic blocks with level <= weight-2p."""
    bound = weight - 2 * p
    return sum(b["dim_q"] for b in blocks if block_level(b["types"]) <= bound)


# V = H^1(E, Q): one irreducible rational block, types (1,0), (0,1).
ELLIPTIC_H1 = [{"name": "H^1(E)", "types": [(1, 0), (0, 1)], "dim_q": 2}]
# V (x) V = Sym^2 V (level 2) + wedge^2 V = Q(-1) (level 0).
ELLIPTIC_H1_TENSOR = [
    {"name": "Sym^2 H^1(E)", "types": [(2, 0), (1, 1), (0, 2)], "dim_q": 3},
    {"name": "wedge^2 H^1(E) = Q(-1)", "types": [(1, 1)], "dim_q": 1},
]


def factorwise_formula_dim(left, right, weight_left, weight_right, p):
    """dim of sum_{t+s=p} F^t(left) (x) F^s(right), t,s >= 0, F^0 = whole
    whenever the level bound weight - 2*0 >= level of every block."""
    total_left = sum(b["dim_q"] for b in left)
    total_right = sum(b["dim_q"] for b in right)
    dim = 0
    for t in range(p + 1):
        s = p - t
        dl = total_left if t == 0 else level_filtration_dim(
            left, weight_left, t)
        dr = total_right if s == 0 else level_filtration_dim(
            right, weight_right, s)
        dim += dl * dr if (t, s) != (0, 0) or p == 0 else 0
    return dim


def build_report():
    f1_v = level_filtration_dim(ELLIPTIC_H1, weight=1, p=1)
    f1_tensor = level_filtration_dim(ELLIPTIC_H1_TENSOR, weight=2, p=1)
    factorwise = factorwise_formula_dim(
        ELLIPTIC_H1, ELLIPTIC_H1, weight_left=1, weight_right=1, p=1)
    surviving = [b["name"] for b in ELLIPTIC_H1_TENSOR
                 if block_level(b["types"]) <= 0]
    return {
        "schema": "wst-tensor-level-filtration-counterexample/v1",
        "definition": ("F^p = largest rational sub-Hodge structure of "
                       "level <= weight - 2p (Kang 2015, p. 520)"),
        "V": "H^1(E, Q) for an elliptic curve E, weight 1",
        "F1_V_dim": f1_v,
        "F1_V_tensor_V_dim": f1_tensor,
        "F1_tensor_surviving_blocks": surviving,
        "factorwise_formula_dim": factorwise,
        "kunneth_level_equality_holds": f1_tensor == factorwise,
        "conclusion": (
            "The factorwise Kunneth equality for the rational level "
            "filtration asserted in the proof of Kang 2015 Prop. "
            "2.2(iv) (p. 522) is false in general: mixed tensor types "
            "cancel level. This invalidates that proof step as a "
            "certified input; it does not by itself disprove the "
            "proposition's inequality or Kang 2016 Cor. 3.2, whose "
            "use at arbitrary Fermat degree (2016 eq. (3.3)) needs a "
            "replacement argument for the specific factors "
            "X^1_m x X^{n-1}_m."),
        "admission_rule": (
            "Witness Contract: tensor/correspondence admissions must "
            "preserve mixed Hodge components; discarding them by "
            "factorwise filtration is inadmissible."),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    report = build_report()
    text = json.dumps(report, indent=2)
    if args.json_out:
        args.json_out.write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
