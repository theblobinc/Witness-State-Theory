# Relative singular cohomology: first kernel compile (failed)

2026-12-27 Pacific. This is a **failed source-bound compile**, not a qualification receipt.

The isolated compilation of [HodgeRelativeSingularCohomology.lean](../lean/drafts/HodgeRelativeSingularCohomology.lean) used exactly Git blob `358a623266268e6c85bda064b09c43b14c337493`, SHA-256 `25d4193725d3f97e533f5759d5a03b90af41ed0b18632264a17a7b62141b6247`.

- Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`; executable SHA-256 `bf8d54e4714cc4b03d3f6bb34c83b7202b87e49c8bfcbff6895c085bb90ceb38`.
- Mathlib checkout `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- All four direct import artifacts were present; their SHA-256 values were verified again immediately before compilation.

| Import | SHA-256 |
|---|---|
| Mathlib.AlgebraicTopology.SingularHomology.Basic | `820e80455489e545f3b30b3a34dfd1caf0352def263c1690b5a19ac736ec1f90` |
| Mathlib.Algebra.Category.ModuleCat.Abelian | `1ac25e9e8d969104f70ac38194eecbb4231ed581bd963b36a1b5b8e233213f7e` |
| Mathlib.Algebra.Category.ModuleCat.Colimits | `e3d7cc63a09b4a06181e58b65c90420abee2eddc311752689b62a8593e8f8c11` |
| Mathlib.LinearAlgebra.Quotient.Basic | `0b7ca7d9a0ddceb00f9891bb8a763b379c175a123c506e9237bcb32a12e024ff` |

**Result:** terminal exit code **1**, elapsed 4.160 seconds, no olean produced. Compile transcript SHA-256 `f5e5b9335e4125f9b2088c723ce1192a7e4af0f090c0a2e388ad0aa0b7a8c226`.

## First errors and repair target

1. Line 23: coefficient universe mismatch: the concrete integer coefficient is in `Type`, while the draft asks for `ModuleCat.{u}`. Either make the concrete topology lane universe-zero (sufficient for this fourfold) or explicitly lift the coefficient carrier and propagate that choice.
2. Line 100: the generic integer-module instance on a quotient is not definitionally the canonical quotient module action.
3. Lines 151, 153: the same module-instance mismatch prevents composition with the canonical quotient map and reduction of the ambient annihilator definition.
4. Lines 174, 179 and 186: quotient-map reduction failures in the comparison identities; repair the module-instance choice first and then use explicit quotient beta lemmas instead of relying entirely on definitional reduction.

The failed elaboration caused some dependent axiom reports to include `sorryAx`. No declarations in this failed module enter the qualified inventory. No downstream relative-pair, triple, or small-chain draft was compiled during this pass. The current source remains unqualified.
