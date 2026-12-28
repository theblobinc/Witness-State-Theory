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

## Second isolated compile: narrower source blocker (failed)

The corrected source was published at [3ab3e6fb](https://github.com/theblobinc/Witness-State-Theory/commit/3ab3e6fbcfde67f0ffb5bc562941f70cd7f99af2) and read back exactly. It specializes the concrete topology and module universe to zero (appropriate to the actual Fermat complex topology) and selects the canonical quotient module action explicitly.

- Source blob `b7fe925421102e78fa6d8017fad98d024f88170f`, source SHA-256 `01cccd9c1282bba9d711443fc5b552a06923d1d661639e530a38da3897a5d232`.
- The same Lean executable, Mathlib commit and four direct import SHA-256 hashes above were reverified before compiling.
- **Terminal exit code 1**, elapsed 3.869 seconds, no olean. Compile transcript SHA-256 `0f0499d6c522fd2ed2aaaf3ad0cffe90b2a4ce6996bcaef5ea8f9097f54bccc3`.

The prior universe mismatch, quotient-module diamond, and differential compatibility errors are absent. Only two source errors remain, in the inverse laws of the relative-cochain/ambient-annihilator comparison:

- Line 180: the `Submodule.liftQ_apply` rewrite cannot see the quotient representative after unfolding the inverse map.
- Line 187: the same rewrite fails in the other inverse direction.

Lean reports that the target is not type-correct at implicit transparency: the argument has the type `ambientAnnihilator T A n` while its unfolded subtype is expected. This points to the semireducible `ambientAnnihilator` alias. Make the alias reducible (for example, an `abbrev`) or expose a dedicated quotient beta theorem before using it in the inverse laws. This is a repair suggestion, not a verified fix.

The remaining relative chain, differential, projection, and degree-two/four cohomology audit reports list only the standard Lean axioms. However, the **entire module failed** and the cochain equivalence audit contains `sorryAx` from elaboration failure. **No declarations qualify**, and no dependent draft was compiled. This pass stopped after the one permitted corrected attempt.

## Final corrected compile: qualified

The final explicitly authorized correction made `ambientAnnihilator` an abbreviation and introduced the direct typed `ambientToRelative_mkQ` beta theorem. A new isolated compile of those exact source bytes succeeded at exit code **0**, 3.676 seconds, with all 14 expected axiom audits reporting only `propext`, `Classical.choice`, and `Quot.sound`. Source, olean, receipt, and transcript hashes were independently read back.

- Qualified source: [lean/HodgeRelativeSingularCohomology.lean](../lean/HodgeRelativeSingularCohomology.lean), blob `90c1b0e70790973647776de515f2657db1d14409`, publication commit `bc22aa8522b74dc6d506b13881075d9110a380a2`.
- Qualification receipt: [lean-relative-singular-cohomology-qualification.json](../witnesses/lean-relative-singular-cohomology-qualification.json), blob `445cb3aa7a21177d3266bf4ae377291379061dbc`, publication commit `17e43bf1c5881cc0f0cac5bb74fbaf45f9df4de7`.
- The preceding two failures are retained above as history, not as qualifications. The published draft is a historical pre-qualification revision; the qualified source is the top-level Lean module linked here.

The qualified module is the actual integral relative singular chain/cochain construction for universe-zero topology, including positive-degree H²/H⁴ quotients and the ambient-annihilator comparison. It does not discharge the subsequent relative-pair or small-chain draft dependencies, exact cohomology sequence, excision, Thom, cap product, duality, geometric comparison or full theorem. No downstream compilation was started.
