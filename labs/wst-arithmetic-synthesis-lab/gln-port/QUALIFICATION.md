# GLN port — QUALIFICATION LEDGER (batch 1, Dec 30, 2026)

Ladder: EXTRACTED (in census) / PORTED (copied into gln-port/, mechanical fixes only) / QUALIFIED (fleet compile rc 0 + axiom audit: only standard axioms {propext, Classical.choice, Quot.sound}, sorryAx absent) / SORRY-BOUND / LEAD.

## Summary

- Batch files: 142 (Compatibility chain 4 + 96 Mathlib-only leaves + 46 small chains, union).
- Compiled rc 0 on fleet toolchain (prod3, podman, wst-lean:v4.35.0): **142** (138 as of the Dec 31, 2026 glncont run + the four drift-set files in the Dec 31, 2026 gln-drift-ports run, see the gln-drift-ports section below) (129 in batch 1 + 7 in the Dec 30, 2026 decl225 run: the whole Compatibility chain — Declarations, Statements, ShortNames, Basic, Lemmas, MemLp, ReindexedBasis + the LatticeLemmas recompile rc 0 in WCAS run 244, Dec 30, 2026).
- Failed: **0** — the last four failures (the RelIndex and Padic/Place/Dense roots and the Duality and HerbrandQuotient/Basic cascades behind RelIndex) were discharged in the Dec 31, 2026 gln-drift-ports run (see the gln-drift-ports section below); every batch-1 file now compiles rc 0 on the fleet toolchain. Mangoldt/Defs left this class in the Dec 31, 2026 glncont run (rc 0 + full-environment audit PASS, QUALIFIED). LatticeLemmas left this class in WCAS run 244 (recompile rc 0) and is QUALIFIED after the Q6 audit below. Batch 1 had 13 failed (3 roots + 10 cascades); the Declarations root and 6 of its 8 cascades were discharged in the decl225 run.
- Axiom audit: sampled 57 passed modules (every chain head, every passed Compatibility-chain module, every 10th passed leaf; `#print axioms` on up to 6 parsed declarations per module, theorem/lemma first, def/instance/abbrev/structure as fallback). Audit PASS: 54; audit PENDING (declaration name-parse limitation): 3 (ForMathlib/Algebra/Kronecker/Defs.lean, ForMathlib/Algebra/DerivationExistence.lean, ForMathlib/LogDerivLemmas.lean). No audited module showed sorryAx or any non-standard axiom. The Q6 run (below) then audited the seven decl225 Compatibility modules plus LatticeLemmas with a stronger full-environment method (every constant defined in the module, not a sample): all eight PASS, sorryAx absent throughout.
- **QUALIFIED: 70** (rc 0 + audit PASS; 54 sampled + 8 full-environment Q6 audits + 4 full-environment glncont audits Dec 31, 2026: Mangoldt/Defs, BasicLemmas, Compatibility02/Tactics, WithTopLemmas + 4 full-environment gln-drift-ports audits Dec 31, 2026: RelIndex, Padic/Place/Dense, Duality, HerbrandQuotient/Basic). The other 72 rc-0 modules are COMPILED with audit outside the sample or pending — they advance to QUALIFIED when their audit lands.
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
| ForMathlib/Compatibility02/Tactics.lean | QUALIFIED | rc 0, 3.1s | PASS — full-environment axiom audit (glncont run, Dec 31, 2026): 5/5 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |  |
| ForMathlib/WithTopLemmas.lean | QUALIFIED | rc 0, 1.6s | PASS — full-environment axiom audit (glncont run, Dec 31, 2026): 1/1 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent |  |
| ForMathlib/BasicLemmas.lean | QUALIFIED | rc 0, 1.8s | PASS — full-environment axiom audit (glncont run, Dec 31, 2026): 1/1 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent | The source whose absence from the gln225-20261230 staging blocked the Mangoldt/Defs recompile in WCAS run 244; staged into gln225-20261230/src Dec 31, 2026 (sha256 6fddeac193677f55ca1eb9d762167c60de4884f680de56c0772cf1575d67d670, byte-identical to corpus/ext-tools/gln-main/ForMathlib/BasicLemmas.lean and to the gln-port copy; independently re-hashed on vm1). |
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
| ForMathlib/GroupTheory/RelIndex.lean | QUALIFIED | rc 0, 167.0s (glndrift wave8, prod3) | PASS (full-environment audit, 12/12 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent) | ROOT discharged Dec 31, 2026 (gln-drift-ports): the proof of fg_of_ker_fg_of_range_fg was adapted to fleet Mathlib's Subgroup.FG := IsMulFG ↥P through Subgroup.fg_iff / Group.fg_iff; the statement is unchanged. One style-linter warning (a haveI suggestion at 20:2) remains in the compile log; it is not an error. |
| ForMathlib/GroupTheory/FiniteAbelian/Duality.lean | QUALIFIED | rc 0, 94.2s (glndrift wave9, prod3) | PASS (full-environment audit, 2/2 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent) | cascade discharged Dec 31, 2026 (gln-drift-ports): the file is an unmodified verbatim copy and compiles against the ported RelIndex. |
| ForMathlib/GroupTheory/HerbrandQuotient/Basic.lean | QUALIFIED | rc 0, 191.6s (glndrift wave9, prod3) | PASS (full-environment audit, 28/28 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent) | cascade discharged Dec 31, 2026 (gln-drift-ports): the file is an unmodified verbatim copy and compiles against the ported RelIndex. |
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
| ForMathlib/NumberTheory/PrimeIdealTheorem/Mangoldt/Defs.lean | QUALIFIED | rc 0, 6.8s (glncont run, Dec 31, 2026, prod3 podman wst-lean:v4.35.0, staging glncont-20261231) | PASS — full-environment axiom audit (glncont run, Dec 31, 2026): 6/6 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent | Unblocked by staging ForMathlib/BasicLemmas.lean (plus Compatibility02/Tactics.lean and WithTopLemmas.lean) into the gln225-20261230 staging, where they were missing; compile deps taken from the qualified Compatibility chain oleans in gln225-20261230. Verbatim source, sha256 c28aa3b2758f22394fb8a38bd03f8864fbf7922ac63756a422ce1673dec66be4. |
| ForMathlib/NumberTheory/RayClassElements/Signs.lean | QUALIFIED | rc 0, 9.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 4) |  |
| ForMathlib/NumberTheory/SixExponentials/Arithmetic.lean | QUALIFIED | rc 0, 10.8s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/SixExponentials/Schwarz.lean | QUALIFIED | rc 0, 8.0s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/NumberTheory/SplitGroups/Roots/Defs.lean | QUALIFIED | rc 0, 2.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/NumberTheory/ZeroFreeRegion/Defs.lean | QUALIFIED | rc 0, 7.3s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 5) |  |
| ForMathlib/NumberTheory/ZeroFreeRegion/Zeta.lean | QUALIFIED | rc 0, 11.5s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 6) |  |
| ForMathlib/Operators/QuantumControl/HermiteFunction/Defs.lean | QUALIFIED | rc 0, 2.1s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 1) |  |
| ForMathlib/Operators/QuantumControl/VonNeumann.lean | QUALIFIED | rc 0, 2.9s | PASS (axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent; decls sampled: 2) |  |
| ForMathlib/Padic/Place/Dense.lean | QUALIFIED | rc 0, 543.5s (glndrift wave3, prod3) | PASS (full-environment audit, 1/1 constants, axioms subset of {propext, Classical.choice, Quot.sound}, sorryAx absent) | ROOT discharged Dec 31, 2026 (gln-drift-ports): the IsAlgClosed C step now names its target field explicitly, IsAlgClosed.of_denseRange (L := C) dense; the statement is unchanged. |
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

## GLN port continuation — Dec 31, 2026 (work_id wcas-gln-port-continuation-20261231)

- **Blocker identified and repaired.** Mangoldt/Defs imports `ForMathlib.BasicLemmas`; that source (and its own two ForMathlib dependencies, Compatibility02/Tactics and WithTopLemmas) was missing from the gln225-20261230 staging where its recompile was attempted in WCAS run 244 — the WCAS STATE record for run 244 already noted "Mangoldt QUEUED (BasicLemmas unstaged)". All three sources were staged into gln225-20261230/src on Dec 31, 2026 from the port's copies, sha-verified (BasicLemmas sha256 6fddeac193677f55ca1eb9d762167c60de4884f680de56c0772cf1575d67d670 — byte-identical to the in-tree upstream copy at corpus/ext-tools/gln-main/ForMathlib/BasicLemmas.lean and to the gln-port copy; Tactics da30a3232a4d2dcebc4f332f28e6b3ec4eb3496dbd8c23377b5f418ca177a8ab; WithTopLemmas d72e2455b831831721efd04e0824545e421e7791908d61b2bdcf72f08858b798; all three independently re-hashed on vm1 with identical results). No statement was patched: every staged file is verbatim upstream (ported sha == source sha in the batch-1 manifest).
- **Mangoldt/Defs QUALIFIED.** Compiled rc 0 in 6.8s on prod3 (podman wst-lean:v4.35.0; staging glncont-20261231 on the recurrence share; its Compatibility/Lemmas dependency taken from the qualified gln225 chain oleans, Lemmas src sha256 0340b8c2e770f4fece70c671a5d9122ff4fd097b90ec894d6ddfd400d0121a8f). Full-environment axiom audit PASS: 6/6 constants defined in the module checked with collectAxioms, every axiom set a subset of {propext, Classical.choice, Quot.sound}, sorryAx absent (audit log audit/Audit_ForMathlib_NumberTheory_PrimeIdealTheorem_Mangoldt_Defs.log in glncont-20261231).
- **Three audit-pending modules QUALIFIED by the same run's full-environment audits** (all were already rc 0 in batch 1): BasicLemmas (1/1 constants), Compatibility02/Tactics (5/5), WithTopLemmas (1/1) — PASS, standard axioms only, sorryAx absent. QUALIFIED total 62 -> 66; compiled rc 0 total 137 -> 138; failed 5 -> 4.
- **Remaining blocked (named drift list, reproduced exactly this run, no statements patched):** (1) ForMathlib/GroupTheory/RelIndex.lean — ROOT, rc 1, 18:13 type mismatch (Subgroup.FG Finset ranges over the subgroup type in fleet Mathlib; proof of fg_of_ker_fg_of_range_fg needs adaptation beyond a mechanical rename); recompile this run rc 1 in 6.8s with the identical first error. (2) ForMathlib/Padic/Place/Dense.lean — ROOT, rc 1, 19:26 type mismatch (IsAlgClosed.of_denseRange elaborates against NontriviallyNormedField.toNormedField.toField instead of C.toField; field-instance drift); recompile this run rc 1 in 16.3s with the identical first error. (3) ForMathlib/GroupTheory/FiniteAbelian/Duality.lean and (4) ForMathlib/GroupTheory/HerbrandQuotient/Basic.lean — import cascades behind RelIndex; both retested this run and fail only on the missing RelIndex olean. These four are the port's remaining FAILED set; the RelIndex and Dense roots are toolchain-drift adaptations (upstream toolchain 4.34.1 vs fleet 4.35.0), recorded as drift, not silently patched.
- **Staging note (not a failure):** the glnport-20261230 share's copy of Compatibility/Declarations.lean (sha256 6c3378e0483e9e59...) is stale relative to the tree's qualified ported copy (sha256 5024238868b5628801b74e228624289814790501bb5a5ff6a828f77b7ee930af, the gln225 version); a phase-1 compile against the stale share copy reproduced the original 225:4 synthInstanceFailed error. Declarations remains QUALIFIED via the gln225/Q6 receipts; the glncont staging used the gln225 copies for the whole Compatibility chain.
- Receipts: glncont-20261231 staging on the recurrence share (driver.py sha256 5664588c839cbd263609ec418e60f3d410863aae82f13a7c91eab417cac3411b, driver2.py sha256 d643cae9b6e5c614218f3dedfad3e2496519e740fc1eeb5c66b78a00fafcb87c; staged.json, compile-results.json, mangoldt-compile.json, mangoldt-audit.json, audit-results.json, logs/). Compile/audit execution on prod3 only (podman); vm1 has no wst-lean image (Q6 finding, unchanged), so vm1's role this run was independent sha verification of the staged sources. Port discipline unchanged: this is a statements library with provenance — nothing here promotes a lead to a result beyond the stated compile+audit receipts.

## GLN drift ports — Dec 31, 2026 (work_id gln-drift-ports-20261231)

The four files that formed the port's remaining FAILED set are discharged, and the FAILED set is now empty. Method and receipts: staging `glndrift-20261231/` on the recurrence share (closure sources and prebuilt object files inherited from the glncont-20261231 staging; the four target sources were re-verified byte-identical to the gln-port copies before any patch); compiles by podman `wst-lean:v4.35.0` on prod3 with the same LEAN_PATH as the earlier runs; audits by the full-environment method (a driver file imports the compiled module and runs `collectAxioms` on every constant whose home module is the target). The vm1 shard was attempted by effect twice — a `podman images` listing and a `podman run` of the Lean image for `lean --version` — and both attempts timed out (return code 124) because vm1's podman was unresponsive, so the shard consolidated on prod3, as recorded here rather than silently dropped. Machine receipts: `gln-port/compile-results-20261231-glndrift.json`; narrative summary: `docs/GLN-DRIFT-PORTS-20261231.md` in the WCAS lab tree.

Baseline reproduction came first: from the unmodified staging copies, RelIndex failed with return code 1 (247.6s) at 18:13 with the recorded type mismatch and Dense failed with return code 1 (252.6s) at 19:26 with the recorded type mismatch, matching this ledger's earlier entries exactly.

RelIndex (root). Fleet Mathlib defines `Subgroup.FG P` as the typeclass `IsMulFG ↥P`, whose witness is a Finset of the subgroup type whose subsemigroup closure in the subtype is top; the 4.34-era proof of `fg_of_ker_fg_of_range_fg` destructured the hypotheses into Finset witnesses over the ambient groups and no longer typechecks. The ported proof converts the two hypotheses through `Subgroup.fg_iff` and the conclusion through `Group.fg_iff`, obtaining Set-level generating sets with finiteness proofs, and then runs the original argument — the subtype choice of preimages and the original rewrite chain — unchanged in shape. The theorem statement is character-for-character the original. Compile return code 0 (167.0s); the log carries one style-linter warning (a `haveI` suggestion at 20:2) which is not an error. Full-environment audit PASS: 12 of 12 constants, axioms a subset of {propext, Classical.choice, Quot.sound}, sorryAx absent. Ported sha256 d7f2a3db20441370220d239558c6052d05714ff9ea8a10b12b9db18671c6bdf3 (source sha256 7e772e2f715853ea9fe8dfdcb2f9b2430f35392eb57ca24b913bad0298bbc590).

Padic/Place/Dense (root). Fleet Mathlib's `IsAlgClosed.of_denseRange` is the normed-field form, whose conclusion carries the target field's normed-field instance path; the original's anonymous-dot application left the target to elaboration and produced the term at the ambient field's instance path instead of `C.toField`. The ported line names the target explicitly, `IsAlgClosed.of_denseRange (L := C) dense`; a probe first verified that every instance the lemma needs on the intermediate field (nontrivially normed field, ultrametric distance, characteristic zero, completeness) synthesizes in the proof's own context. The theorem statement is character-for-character the original. Compile return code 0 (543.5s). Full-environment audit PASS: 1 of 1 constants, axioms a subset of {propext, Classical.choice, Quot.sound}, sorryAx absent. Ported sha256 5966b32ca03dbc34744b0512a829f5c54f9a56f0678dcee2ed4ba4b18fcf5be2 (source sha256 ecf9344f63ed114019ea875cd68befb5d2531acc351c646f3098c6123d0da4af).

Duality and HerbrandQuotient/Basic (cascades). Both files import only RelIndex from the port; with the ported RelIndex object file present, both compiled with return code 0 (94.2s and 191.6s) from their unmodified verbatim copies and passed the full-environment audit (2 of 2 and 28 of 28 constants, standard axioms only, sorryAx absent). Their ported sha256 values are unchanged from their source sha256 values.

Totals after this run: compiled rc 0 = 142 of 142, FAILED = 0, QUALIFIED = 70. Challenge.lean and the files under attack by the parallel Class A sorry lane were not touched by this run.


## Challenge.lean Class A closures (Dec 31, 2026, work_id `gln-classa-sorry-attack-20261231`)

Separate ledger from the module ladder above: the module count
QUALIFIED = 70 is unchanged by this section. Challenge.lean (the
tree's only sorry-bearing file: 516 sorry lines in 510 declarations)
is tracked here at declaration level.

- Triage landed: `GLN-CLASSA-TRIAGE-20261231.md`. Class A
  (self-contained under the precise token rule) = 447 declarations /
  451 sorry lines; the earlier standing count of 349 is not
  reproduced under any of the three stated rules and is retired.
  The two cross-node triage outputs differ in exactly one field
  (each node's own mount path of the shared source); the analytical
  content is byte-identical (reconciled in the triage record).
- Tranche 1 landed: `GLN-CLASSA-TRANCHE1-20261231.md`, receipts in
  `challenge-closures-receipts-20261231.json`. Method: full
  cumulative prefix files (byte-identical to the source up to the
  target, mechanically verified) with only the target's whole-proof
  sorry replaced; a closure requires fleet compile rc 0 plus an
  axiom audit of exactly the standard set with sorryAx absent —
  the same bar as the module ladder, applied per declaration.
- **Challenge closures QUALIFIED: 9** —
  SymmetricPowerDeduction.instNumberFieldSubtypeOmMemIntermediateFieldRatK,
  SymmetricPowerDeduction.instFactPrimeL,
  AutomorphicRepresentationsGL.ext_ev,
  AutomorphicRepresentationsGL.ev_update_self,
  AutomorphicRepresentationsGL.ev_update_ne,
  AutomorphicRepresentationsGL.instNonemptyRp,
  WeilDeligneTheory.WeilDeligneRep₂.instNonempty,
  WeilDeligneTheory.Pt.instNumberFieldSubtypeQbMemFldK,
  PadicHodge.p_ne_zero. Closing files in `challenge-closures/`,
  named by target, sha-verified against the compiled test files.
- Goal-closed but NOT qualified (2): PadicHodge.ainfExtension_algebraMap
  and PadicHodge.instAwayAinfCastAinfP — their axiom cones run
  through sorry-proved foundational instances of the PadicHodge
  block (kernel-level entanglement the textual Class A test cannot
  see; mechanisms and repair path in the tranche record).
- Remaining Class A: 438 declarations / 442 sorry lines.
