# GLN port — QUALIFICATION LEDGER (batch 1, Dec 30, 2026)

Ladder: EXTRACTED (in census) / PORTED (copied into gln-port/, mechanical fixes only) / QUALIFIED (fleet compile rc 0 + axiom audit: only standard axioms {propext, Classical.choice, Quot.sound}, sorryAx absent) / SORRY-BOUND / LEAD.

## Summary

- Batch files: 142 (Compatibility chain 4 + 96 Mathlib-only leaves + 46 small chains, union).
- Compiled rc 0 on fleet toolchain (prod3, podman, wst-lean:v4.35.0): **129**.
- Failed: **13** — 3 root failures + 10 import cascades (per-file reasons below).
- Axiom audit: sampled 57 passed modules (every chain head, every passed Compatibility-chain module, every 10th passed leaf; `#print axioms` on up to 6 parsed declarations per module, theorem/lemma first, def/instance/abbrev/structure as fallback). Audit PASS: 54; audit PENDING (declaration name-parse limitation): 3 (ForMathlib/Algebra/Kronecker/Defs.lean, ForMathlib/Algebra/DerivationExistence.lean, ForMathlib/LogDerivLemmas.lean). No audited module showed sorryAx or any non-standard axiom.
- **QUALIFIED: 54** (rc 0 + audit PASS). The other 75 rc-0 modules are COMPILED with audit outside the sample or pending — they advance to QUALIFIED when their audit lands.
- SORRY-BOUND in batch: 0 (the batch contains no sorry-bearing source; tree-wide the only sorry file is Challenge.lean, 516 sorry lines, not in this batch).

## Per-module ledger

| Module | State | Compile | Axiom audit | Notes |
|---|---|---|---|---|
| ForMathlib/AbsolutelyContinuousLemmas.lean | QUALIFIED | rc 0, 5.2s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 3) |  |
| ForMathlib/Algebra/CampbellHausdorff/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.5s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Proof/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.5s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Blocks.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.7s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/RightBracket.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.9s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Algebraic.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.7s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/FirstTerms.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 8.0s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Series.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 13.3s | not sampled |  |
| ForMathlib/Analysis/NormPowMul.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.4s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Log.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.9s | not sampled |  |
| ForMathlib/Calculus/ExpConjugation.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 11.9s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/DExp.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.6s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Core.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.6s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Transfer.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.6s | not sampled |  |
| ForMathlib/Algebra/CampbellHausdorff/Bounds.lean | QUALIFIED | rc 0, 3.6s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/Algebra/ClassicalGroups/LittlewoodRichardson/Proof/Rows.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.3s | not sampled |  |
| ForMathlib/Algebra/DerivationExtension.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 7.2s | not sampled |  |
| ForMathlib/Algebra/DerivationExistence.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 7.8s | PENDING (sampled declaration names did not resolve in the audit environment) |  |
| ForMathlib/Algebra/Kronecker/Family/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.3s | not sampled |  |
| ForMathlib/Algebra/Kronecker/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.9s | PENDING (audit name-parse found no declarations — parser limitation, not a compile issue) |  |
| ForMathlib/Algebra/Matrix/Compound/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.1s | not sampled |  |
| ForMathlib/Algebra/Matrix/Compound/Basic.lean | QUALIFIED | rc 0, 4.1s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/Algebra/ProdZpow.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.3s | not sampled |  |
| ForMathlib/Algebra/RealProducts.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 85.0s | not sampled |  |
| ForMathlib/Algebra/SquareZeroUnits/Defs.lean | QUALIFIED | rc 0, 44.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/Combinatorics/Relabelling.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.6s | not sampled |  |
| ForMathlib/LinearAlgebra/UnitaryFactors/Gram.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 19.2s | not sampled |  |
| ForMathlib/Algebra/StarAlgebras/Matrices.lean | QUALIFIED | rc 0, 8.2s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/Compatibility02/Tactics.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.1s | not sampled |  |
| ForMathlib/WithTopLemmas.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 1.6s | not sampled |  |
| ForMathlib/BasicLemmas.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 1.8s | not sampled |  |
| ForMathlib/Preliminaries.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 1.3s | not sampled |  |
| ForMathlib/CircleGroupPreliminaries.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.2s | not sampled |  |
| ForMathlib/CircleLemmas.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.9s | not sampled |  |
| ForMathlib/DiracLemmas.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.3s | not sampled |  |
| ForMathlib/Complements.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 6.1s | not sampled |  |
| ForMathlib/AlgebraicGeometry/FlagVarieties/LeadingMinors/Defs.lean | QUALIFIED | rc 0, 9.3s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/AlgebraicTopology/SimpleHomotopy/Vertices/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.0s | not sampled |  |
| ForMathlib/AlgebraicTopology/SimpleHomotopy/Isomorphism/Defs.lean | QUALIFIED | rc 0, 2.2s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/Analysis/Complex/ExpLowerBound.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 82.8s | not sampled |  |
| ForMathlib/Analysis/Complex/VerticalStrips.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 82.7s | not sampled |  |
| ForMathlib/Analysis/Digamma/Proof/Defs.lean | QUALIFIED | rc 0, 8.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/Analysis/Fourier/CubeUnfolding.lean | QUALIFIED | rc 0, 82.2s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/Analysis/Fourier/MellinExp.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 76.5s | not sampled |  |
| ForMathlib/Analysis/GammaNorm.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 41.5s | not sampled |  |
| ForMathlib/Analysis/GaussHermite/Polynomial/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.9s | not sampled |  |
| ForMathlib/Analysis/HomogeneousLatticeSum.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 19.6s | not sampled |  |
| ForMathlib/Analysis/PowMulExp.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.4s | not sampled |  |
| ForMathlib/Analysis/SmoothTent/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.2s | not sampled |  |
| ForMathlib/Analysis/SmoothTent/Basic.lean | QUALIFIED | rc 0, 2.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/Analysis/SpecialFunctions/ExpTwoPiI.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 11.7s | not sampled |  |
| ForMathlib/Analysis/SpecialFunctions/GaussianMoments.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 17.5s | not sampled |  |
| ForMathlib/Analysis/TentFunction.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 16.4s | not sampled |  |
| ForMathlib/Analysis/WeylIntegration/DiagonalTorus/Defs.lean | QUALIFIED | rc 0, 4.2s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 3) |  |
| ForMathlib/Analysis/WeylIntegration/DiagonalTorus.lean | QUALIFIED | rc 0, 2.3s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/Calculus/ExpProducts/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 10.4s | not sampled |  |
| ForMathlib/Calculus/Fourier/Defs.lean | QUALIFIED | rc 0, 7.7s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 5) |  |
| ForMathlib/Calculus/HolomorphicLog.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 6.1s | not sampled |  |
| ForMathlib/Calculus/MatrixExpContinuous.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.7s | not sampled |  |
| ForMathlib/Calculus/Zeta.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.3s | not sampled |  |
| ForMathlib/Combinatorics/LabelPair/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.8s | not sampled |  |
| ForMathlib/Compatibility/Declarations.lean | PORTED — FAILED | rc 1, 14.2s | — | ROOT — one remaining site: 225:4 lean.synthInstanceFailed, Module (R.obj Y) over (ModuleCat.restrictScalars ...).obj (M1.obj Y) in tensorObj_map_tmul (proof `rfl`); two instance-binder forms attempted and reverted. Needs instance-level work beyond mechanical fixes. |
| ForMathlib/Compatibility/Statements.lean | PORTED — FAILED | rc 1, 2.6s | — | cascade — imports Declarations (olean absent) |
| ForMathlib/Compatibility/ShortNames.lean | PORTED — FAILED | rc 1, 2.0s | — | cascade — imports Statements |
| ForMathlib/Compatibility/Basic.lean | PORTED — FAILED | rc 1, 0.6s | — | cascade — imports ShortNames |
| ForMathlib/Compatibility/Lemmas.lean | PORTED — FAILED | rc 1, 2.0s | — | cascade — imports ShortNames |
| ForMathlib/Compatibility/MemLp.lean | PORTED — FAILED | rc 1, 2.1s | — | cascade — imports Lemmas |
| ForMathlib/Compatibility/ReindexedBasis.lean | PORTED — FAILED | rc 1, 2.1s | — | cascade — imports MemLp |
| ForMathlib/Compatibility02/Aliases.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 11.6s | not sampled | removed 10 alias lines (source lines 3, 10, 13, 16, 20, 21, 22, 26, 27, 31) whose alias names (AlgHom.toRingHom_injective, HasEnoughRootsOfUnity.exists_isPrimitiveRoot, IsAlgClosed.isSquare, IsIntegral.mem_range_ratCast_iff, LSeries.abscissaOfAbsConv_logPowMul, Matrix.linearIndependent_col_iff_isUnit, Matrix.linearIndependent_row_iff_isUnit, NumberField.InfinitePlace.unramifiedPlacesOver_ncard_add_eq_finrank, PadicInt.norm_coe, RingHom.toMonoidHom_injective) are now declared in fleet Mathlib itself — every one errored 'has already been declared'; the names now resolve to Mathlib's own declarations. |
| ForMathlib/Compatibility02/QExpansion.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 11.4s | not sampled |  |
| ForMathlib/Compatibility02/LevelOne.lean | QUALIFIED | rc 0, 6.4s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/Compatibility02/ScopedAutomation.lean | QUALIFIED | rc 0, 7.6s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/Computability/PrimitiveRecursiveCubes.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 17.9s | not sampled |  |
| ForMathlib/Computability/ComputablePredicates.lean | QUALIFIED | rc 0, 24.2s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/FieldTheory/FiniteNormTrace.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 17.0s | not sampled |  |
| ForMathlib/GroupTheory/CharacterExtension.lean | QUALIFIED | rc 0, 18.5s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/GroupTheory/FiniteAbelian/Characters.lean | QUALIFIED | rc 0, 14.6s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 3) |  |
| ForMathlib/GroupTheory/RelIndex.lean | PORTED — FAILED | rc 1, 5.7s | — | ROOT — 18:13 type mismatch: Subgroup.FG's Finset now ranges over the subgroup type (Finset ↥f.range) in fleet Mathlib, not over B; the proof of fg_of_ker_fg_of_range_fg needs adaptation, not a mechanical rename. |
| ForMathlib/GroupTheory/FiniteAbelian/Duality.lean | PORTED — FAILED | rc 1, 1.2s | — | cascade — imports RelIndex |
| ForMathlib/GroupTheory/HerbrandQuotient/Basic.lean | PORTED — FAILED | rc 1, 1.1s | — | cascade — imports RelIndex |
| ForMathlib/GroupTheory/PowerIndex.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.5s | not sampled |  |
| ForMathlib/Lattices/LatticeLemmas.lean | PORTED — FAILED | rc 1, 2.6s | — | cascade — imports Compatibility/MemLp |
| ForMathlib/Lie/CompactGroups/Proof/Averaging.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 6.3s | not sampled |  |
| ForMathlib/Lie/CompactGroups/Proof/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.6s | not sampled |  |
| ForMathlib/Lie/CompactGroups/Structure/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.2s | not sampled |  |
| ForMathlib/Operators/QuantumControl/LieAlgebra/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.7s | not sampled |  |
| ForMathlib/Lie/CompactGroups/Structure/Proof/Defs.lean | QUALIFIED | rc 0, 3.1s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/Lie/MatrixGroups/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.0s | not sampled |  |
| ForMathlib/Lie/Recoupling/Whitehead.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 4.8s | not sampled |  |
| ForMathlib/Lie/RootSystem/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.7s | not sampled |  |
| ForMathlib/LinearAlgebra/CayleyTransform/Defs.lean | QUALIFIED | rc 0, 2.4s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/LogDerivLemmas.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.1s | PENDING (audit name-parse found no declarations — parser limitation, not a compile issue) |  |
| ForMathlib/MatrixLemmas.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 1.9s | not sampled |  |
| ForMathlib/NumberTheory/ArtinLemma.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 7.1s | not sampled |  |
| ForMathlib/NumberTheory/Buildings/Uniformizer/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 2.1s | not sampled |  |
| ForMathlib/NumberTheory/NumberField/Primes.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 5.9s | not sampled |  |
| ForMathlib/NumberTheory/ClassFieldTheory/Density/Defs.lean | QUALIFIED | rc 0, 5.7s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/ClassFieldTheory/NormIndex/NormalBasisGroup.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 11.0s | not sampled |  |
| ForMathlib/NumberTheory/ExplicitFormula/Xi/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.1s | not sampled |  |
| ForMathlib/NumberTheory/ExplicitFormula/Proof/Defs.lean | QUALIFIED | rc 0, 7.3s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/NumberTheory/HeckeCharacters/TotallyPositive/Defs.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 1.6s | not sampled |  |
| ForMathlib/NumberTheory/FrobeniusPrimes/NormCongruence.lean | QUALIFIED | rc 0, 2.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/NumberField/Ideals.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 7.8s | not sampled |  |
| ForMathlib/NumberTheory/HeckeCharacter/Defs.lean | QUALIFIED | rc 0, 5.7s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/HeckeCharacters/Defs.lean | QUALIFIED | rc 0, 3.5s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/HeckeCharacters/UnitCubes.lean | QUALIFIED | rc 0, 4.0s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/NumberTheory/HeckeCharacters/Poisson.lean | QUALIFIED | rc 0, 3.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 5) |  |
| ForMathlib/NumberTheory/HeckeCharacters/TotallyPositive/Residues.lean | QUALIFIED | rc 0, 2.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/NumberTheory/HeckeL/Weight.lean | QUALIFIED | rc 0, 12.4s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/HeckeL/Continuation.lean | QUALIFIED | rc 0, 4.1s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/HeckeLFunction/Theta/UnitLog.lean | QUALIFIED | rc 0, 6.0s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/LSeries/DirichletCharacter.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 8.7s | not sampled |  |
| ForMathlib/NumberTheory/LSeries/EulerProductMonomials.lean | QUALIFIED | rc 0, 5.6s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/LargeSieve/Quadratic/Proof/Defs.lean | QUALIFIED | rc 0, 6.4s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/Nagell/Roots.lean | QUALIFIED | rc 0, 7.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/NumberTheory/NumberField/ClassRepresentatives.lean | QUALIFIED | rc 0, 9.0s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) | added file-level `set_option synthInstance.maxHeartbeats 80000` after the imports — MulHomClass synthesis at line 72 timed out at the 20000-heartbeat default in fleet Mathlib; no statement or proof term changed. |
| ForMathlib/NumberTheory/NumberField/EuclideanEmbedding.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 13.7s | not sampled |  |
| ForMathlib/NumberTheory/NumberField/GaloisExtensions.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 14.7s | not sampled |  |
| ForMathlib/NumberTheory/NumberField/IdealCosets.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 9.2s | not sampled |  |
| ForMathlib/NumberTheory/NumberField/IdealCount.lean | QUALIFIED | rc 0, 6.1s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 5) |  |
| ForMathlib/NumberTheory/NumberField/IdealFactorization.lean | QUALIFIED | rc 0, 5.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/NumberField/InfinitePlaces.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 10.3s | not sampled |  |
| ForMathlib/NumberTheory/NumberField/InverseDifferent.lean | QUALIFIED | rc 0, 5.6s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/NumberField/NormCongruence.lean | QUALIFIED | rc 0, 5.5s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/NumberTheory/NumberField/PrimesAbove.lean | QUALIFIED | rc 0, 7.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) | valuation_algebraMap_eq_under_pow proof: dropped the second rewrite step Ideal.ramificationIdx'_eq_ramificationIdx from the rw list — in fleet Mathlib, HeightOneSpectrum.valuation_liesOver already yields ramificationIdx (not ramificationIdx'), so the step's pattern no longer occurs and the goal closes by rfl after the first rewrite (error at 81:4). |
| ForMathlib/NumberTheory/Perron/Growth.lean | QUALIFIED | rc 0, 9.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 5) |  |
| ForMathlib/NumberTheory/Perron/Kernel.lean | QUALIFIED | rc 0, 10.5s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/Perron/Proof/Defs.lean | QUALIFIED | rc 0, 9.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/NumberTheory/PrimeIdealTheorem/Landau.lean | QUALIFIED | rc 0, 10.2s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 5) |  |
| ForMathlib/NumberTheory/PrimeIdealTheorem/Mangoldt/Defs.lean | PORTED — FAILED | rc 1, 1.0s | — | cascade — imports Compatibility/Lemmas |
| ForMathlib/NumberTheory/RayClassElements/Signs.lean | QUALIFIED | rc 0, 9.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/NumberTheory/SixExponentials/Arithmetic.lean | QUALIFIED | rc 0, 10.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/SixExponentials/Schwarz.lean | QUALIFIED | rc 0, 8.0s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/NumberTheory/SplitGroups/Roots/Defs.lean | QUALIFIED | rc 0, 2.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/ZeroFreeRegion/Defs.lean | QUALIFIED | rc 0, 7.3s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 5) |  |
| ForMathlib/NumberTheory/ZeroFreeRegion/Zeta.lean | QUALIFIED | rc 0, 11.5s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/Operators/QuantumControl/HermiteFunction/Defs.lean | QUALIFIED | rc 0, 2.1s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/Operators/QuantumControl/VonNeumann.lean | QUALIFIED | rc 0, 2.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/Padic/Place/Dense.lean | PORTED — FAILED | rc 1, 13.1s | — | ROOT — 19:26 type mismatch: IsAlgClosed.of_denseRange elaborates against NontriviallyNormedField.toNormedField.toField instead of C.toField (field-instance drift); needs instance-level work beyond mechanical fixes. |
| ForMathlib/Probability/Edgeworth/Defs.lean | QUALIFIED | rc 0, 7.5s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/SumInjOnLemmas.lean | PORTED — compiled, audit pending/sampled-out | rc 0, 3.0s | not sampled |  |
| ForMathlib/Topology/SolomonTits/Defs.lean | QUALIFIED | rc 0, 7.6s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
