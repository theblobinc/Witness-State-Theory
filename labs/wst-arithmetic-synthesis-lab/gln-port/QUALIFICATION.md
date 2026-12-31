# GLN port — QUALIFICATION LEDGER (batch 1, Dec 30, 2026)

Ladder: EXTRACTED (in census) / PORTED (copied into gln-port/, mechanical fixes only) / QUALIFIED (fleet compile rc 0 + axiom audit: only standard axioms {propext, Classical.choice, Quot.sound}, sorryAx absent) / SORRY-BOUND / LEAD.

## Summary

- Batch files: 142 (Compatibility chain 4 + 96 Mathlib-only leaves + 46 small chains, union).
- Compiled rc 0 on fleet toolchain (prod3, podman, wst-lean:v4.35.0): **137** (129 in batch 1 + 7 in the Dec 30, 2026 decl225 run: the whole Compatibility chain — Declarations, Statements, ShortNames, Basic, Lemmas, MemLp, ReindexedBasis + the LatticeLemmas recompile rc 0 in WCAS run 244, Dec 30, 2026).
- Failed: **5** — 2 root failures (GroupTheory/RelIndex, Padic/Place/Dense) + 3 import cascades (Duality and HerbrandQuotient/Basic behind RelIndex; Mangoldt/Defs — its Compatibility blockers are now compiled, but its own recompile is QUEUED, see the decl225 section below). LatticeLemmas left this class in WCAS run 244 (recompile rc 0) and is QUALIFIED after the Q6 audit below. Batch 1 had 13 failed (3 roots + 10 cascades); the Declarations root and 6 of its 8 cascades were discharged in the decl225 run.
- Axiom audit: sampled 57 passed modules (every chain head, every passed Compatibility-chain module, every 10th passed leaf; `#print axioms` on up to 6 parsed declarations per module, theorem/lemma first, def/instance/abbrev/structure as fallback). Audit PASS: 54; audit PENDING (declaration name-parse limitation): 3 (ForMathlib/Algebra/Kronecker/Defs.lean, ForMathlib/Algebra/DerivationExistence.lean, ForMathlib/LogDerivLemmas.lean). No audited module showed sorryAx or any non-standard axiom. The Q6 run (below) then audited the seven decl225 Compatibility modules plus LatticeLemmas with a stronger full-environment method (every constant defined in the module, not a sample): all eight PASS, sorryAx absent throughout.
- **QUALIFIED: 62** (rc 0 + audit PASS; 54 sampled + 8 full-environment Q6 audits). The other 75 rc-0 modules are COMPILED with audit outside the sample or pending — they advance to QUALIFIED when their audit lands.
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
| ForMathlib/Compatibility/Declarations.lean | QUALIFIED | rc 0 | PASS — full-environment axiom audit (Q6 run, Dec 30, 2026): 510/510 constants defined in the module, every axiom set subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-Declarations.log, auditq6/summary.json | ROOT DISCHARGED — 225:4 synthInstanceFailed fixed by the section-level instance module_objY_restrictScalars (see PROVENANCE.md and the decl225 section below); statement and proof of tensorObj_map_tmul untouched. Carrier compile on prod3 via podman (wst-lean:v4.35.0), staging gln225-20261230, log logs/final.log. |
| ForMathlib/Compatibility/Statements.lean | QUALIFIED | rc 0 | PASS — full-environment axiom audit (Q6 run, Dec 30, 2026): 170/170 constants defined in the module, every axiom set subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-Statements.log, auditq6/summary.json | Was cascade behind Declarations; two own masked errors fixed in the same run (line 165 rename to eLpNorm_eq_lintegral_rpow_enorm_toReal; line 210 proof repair via hnew0.nullMeasurableSet — see PROVENANCE.md). Log logs/casc-statements3.log in gln225-20261230. |
| ForMathlib/Compatibility/ShortNames.lean | QUALIFIED | rc 0 | PASS — full-environment axiom audit (Q6 run, Dec 30, 2026): 874/874 constants defined in the module, every axiom set subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-ShortNames.log, auditq6/summary.json | Was cascade behind Statements; one own masked error fixed in the same run (line 1967 rename Relation.isTrans_map -> IsTrans.map — see PROVENANCE.md). Log logs/casc-shortnames3.log in gln225-20261230. |
| ForMathlib/Compatibility/Basic.lean | QUALIFIED | rc 0 | PASS — full-environment axiom audit (Q6 run, Dec 30, 2026): 3/3 constants defined in the module, every axiom set subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-Basic.log, auditq6/summary.json | Was cascade behind ShortNames; verbatim file, compiled unchanged once the chain compiled. Log logs/casc-basic2.log in gln225-20261230. |
| ForMathlib/Compatibility/Lemmas.lean | QUALIFIED | rc 0 | PASS — full-environment axiom audit (Q6 run, Dec 30, 2026): 114/114 constants defined in the module, every axiom set subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-Lemmas.log, auditq6/summary.json | Was cascade behind ShortNames; verbatim file, compiled unchanged. Log logs/casc-lemmas.log in gln225-20261230. |
| ForMathlib/Compatibility/MemLp.lean | QUALIFIED | rc 0 | PASS — full-environment axiom audit (Q6 run, Dec 30, 2026): 17/17 constants defined in the module, every axiom set subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-MemLp.log, auditq6/summary.json | Was cascade behind Lemmas; verbatim file, compiled unchanged. Log logs/casc-memlp.log in gln225-20261230. |
| ForMathlib/Compatibility/ReindexedBasis.lean | QUALIFIED | rc 0 | PASS (vacuous) — full-environment axiom audit (Q6 run, Dec 30, 2026): the module defines 0 constants of its own (attribute-only shim: simp/instance attribute commands on Mathlib constants), so the audit is exhaustive over the empty set; nothing in the module can carry an axiom; sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-ReindexedBasis.log, auditq6/summary.json | Was cascade behind MemLp; verbatim file, compiled unchanged. Log logs/casc-reindexed.log in gln225-20261230. |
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
| ForMathlib/Lattices/LatticeLemmas.lean | QUALIFIED | rc 0 (recompile, WCAS run 244, Dec 30, 2026, prod3 podman; staging log logs/wcas2258-ForMathlib_Lattices_LatticeLemmas.lean.log ends rc=0) — the batch-1 rc 1 was an import cascade behind the then-uncompiled Compatibility chain, discharged in decl225 | PASS — full-environment axiom audit (Q6 run, Dec 30, 2026): 6/6 constants defined in the module, every axiom set subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; prod3 podman wst-lean:v4.35.0, staging gln225-20261230/logs/auditq6-LatticeLemmas.log, auditq6/summary.json (audited with a plain-import driver — the source is not a Lean module-system file, so the module-style driver is rejected by Lean; driver src/AuditQ6/AuditLatticeLemmasPlain.lean) | Was cascade behind Compatibility/MemLp, which now compiles rc 0 (decl225 run). Verbatim file, staged ready in gln225-20261230; recompile QUEUED for the same remote-lane reason as Mangoldt/Defs (see its row). |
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
| ForMathlib/NumberTheory/PrimeIdealTheorem/Mangoldt/Defs.lean | PORTED — FAILED (blocker discharged; recompile QUEUED) | rc 1 in batch 1 (cascade) | — | Was cascade behind Compatibility/Lemmas, which now compiles rc 0 (decl225 run). This file is verbatim and staged ready in gln225-20261230, but its recompile could not be executed: the remote host_command lane to prod3/vm1 stopped executing on Dec 30, 2026 after the ReindexedBasis compile (submissions returned empty envelopes and produced no artifacts — verified by effect: no log, no olean). Held QUEUED under the decl225 run ids; do not re-mint. |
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

## Declarations 225:4 resolution (Dec 30, 2026, decl225 run)

Diagnosis. The single remaining error in ForMathlib/Compatibility/Declarations.lean was at 225:4
(the `M₁.map f m₁ ⊗ₜ[R.obj Y] M₂.map f m₂` in the statement of
PresheafOfModules.Monoidal.tensorObj_map_tmul): lean.synthInstanceFailed for
`Module ↑(R.obj Y) ↑((ModuleCat.restrictScalars (RingCat.Hom.hom ((R ⋙ forget₂ CommRingCat RingCat).map f))).obj (M₁.obj Y))`
(the M₂ factor needs the same instance; the elaborator reports one factor).
The elements M.map f m live in the restrictScalars object, whose carrier is definitionally the
carrier of M.obj Y (ModuleCat.RestrictScalars.obj' is ModuleCat.of over the same carrier, with a
Module.compHom structure for the restricted ring R.obj X). The ⊗ₜ[R.obj Y] needs the ORIGINAL
R.obj Y-module structure of M.obj Y on that carrier, and Mathlib 4.35.0 registers no instance for
that shape — the only instances on the restricted carrier give the restricted (R.obj X) action.

Fix (instance-level only; no statement or proof changed). A standalone noncomputable instance in
the same section, immediately before the lemma:

    noncomputable instance module_objY_restrictScalars {X Y : Cᵒᵖ} (f : X ⟶ Y)
        (M : PresheafOfModules.{u} (R ⋙ forget₂ _ _)) :
        Module (R.obj Y)
          ((ModuleCat.restrictScalars
            (RingCat.Hom.hom ((R ⋙ forget₂ CommRingCat RingCat).map f))).obj (M.obj Y)) :=
      inferInstanceAs (Module (R.obj Y) (M.obj Y))

Two negative results from the same run, recorded so they are not retried: (1) the same instance
with the ring hom written (R.map f).hom compiles as a declaration but is NOT matched by typeclass
resolution against the goal — the elaborated forget₂ form is required; (2) batch 1's two
instance-binder forms on the lemma itself also failed (see PROVENANCE.md) — the fix had to be a
section-level instance, not a binder. The instance is noncomputable because the inferInstanceAs
path depends on the noncomputable ModuleCat.instModuleCarrierObjRestrictScalars.

Results (carrier compiles on prod3 via podman, docker.io/library/wst-lean:v4.35.0, Lean 4.35.0 /
Mathlib 56a00585; staging /srv/xavi-recurrence-vm1-prepare/gln225-20261230, prod3 path
/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/gln225-20261230; per-module logs under logs/;
machine-readable results in compile-results-20261230-decl225.json): Declarations rc 0
(logs/final.log; baseline reproduction of the failure in logs/baseline.log; the (R.map f).hom
variant failing in logs/v1b.log; the working forget₂ variant in logs/v2.log). Cascade, all rc 0:
Statements (after its two masked fixes), ShortNames (after its masked rename), Basic, Lemmas,
MemLp, ReindexedBasis — all verbatim except as recorded in PROVENANCE.md. The remaining two
Declarations cascades, Mangoldt/Defs and LatticeLemmas, are unblocked but their recompiles are
QUEUED (remote-lane stoppage, see their rows). Axiom audit for the seven newly compiled modules
has NOT been run — they are COMPILED, not QUALIFIED, until the audit lands. Remaining batch-1
roots: GroupTheory/RelIndex (18:13 type mismatch) and Padic/Place/Dense (19:26 type mismatch),
with Duality and HerbrandQuotient/Basic cascaded behind RelIndex.

## Q6 axiom-audit run (Dec 30, 2026, work_id hodge-q6-gln-audits-20261230)

The owed audits for the seven decl225 Compatibility shims plus LatticeLemmas, executed for the Hodge backend queue item Q6 (WCAS lane). Method: full-environment audit — for each module, a driver file imports the compiled module and runs `collectAxioms` on EVERY constant whose home module is the target (stronger than the batch-1 sampled `#print axioms` audits). Toolchain: podman `wst-lean:v4.35.0`, LEAN_PATH as in the decl225 staging `run.sh`; staging `/srv/xavi-recurrence-vm1-prepare/gln225-20261230/` (prod3 mount `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/gln225-20261230/`); per-module logs `logs/auditq6-<Module>.log`; machine summary `auditq6/summary.json`. All runs lean rc 0. Execution node: prod3 (the item permits prod3/vm1, never prod4; the vm1 shard was attempted three ways — host podman has no wst-lean image, the k3s API was unavailable from vm1, and `k3s ctr` needs a root-owned socket — so the shard consolidated on prod3 and is recorded here rather than silently dropped).

| Module | Constants audited | Verdict |
|---|---|---|
| ForMathlib/Compatibility/Declarations.lean | 510 | PASS — axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |
| ForMathlib/Compatibility/Statements.lean | 170 | PASS — axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |
| ForMathlib/Compatibility/ShortNames.lean | 874 | PASS — axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |
| ForMathlib/Compatibility/Basic.lean | 3 | PASS — axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |
| ForMathlib/Compatibility/Lemmas.lean | 114 | PASS — axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |
| ForMathlib/Compatibility/MemLp.lean | 17 | PASS — axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |
| ForMathlib/Compatibility/ReindexedBasis.lean | 0 | PASS (vacuous) — attribute-only shim, defines no constants; audit exhaustive over the empty set |
| ForMathlib/Lattices/LatticeLemmas.lean | 6 | PASS — axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |

All eight modules are QUALIFIED as of this run; the ledger rows and the Summary counts above were updated in the same run. LatticeLemmas' ledger row previously read FAILED on the strength of its batch-1 cascade rc 1; its recompile landed rc 0 in WCAS run 244 (Dec 30, 2026, 10:58 PM) and this audit completes its qualification.
