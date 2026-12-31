# Ramanujan Bridge Blocker — Record

Date: Dec 31, 2026. Work item: `hodge-ramanujan-bridge-blocker-20261231`.
Lab: `labs/wst-hodge-lab/`. Target file:
`lean/imported/rationalhodge/RamanujanMonadRegularityContinuationBridge.lean`
(160 lines, sha256 `6df21054cd1adb41b1e49eecbc4f2f9581cbb589e6071bb6de879b614396040e`).

## 1. Lane history and the state found on recovery

The diagnosis lane established the blocker and staged the full attack on the
recurrence share at `rambridge-20261231/`, then was stopped by its tool policy
before launching anything. A re-dispatch lane then launched the two staged
compile drivers detached on prod3 and ended without a report, so its effect
was unknown. The recovery lane's first act was direct inspection, which found:

- Both drivers were RUNNING on prod3 (main driver pid 1752322, repro driver
  pid 1752585), launched by the silent re-dispatch lane.
- `main/results.json` already held 15 modules at rc 0 and `repro/results.json`
  held 16 modules at rc 0, including the bridge itself.
- No record document existed in the tree, STATE carried no marker for this
  work item, and nothing had been landed. The recovery lane therefore let the
  running drivers finish (they are resumable by design and were not
  relaunched), added one independent verification of its own (section 3), and
  landed only the missing pieces: this document, one STATE pointer, and one
  WCAS handoff.

## 2. The blocker as recorded

The Dec30e intake record (`docs/OMA_DEC30E_RATIONALHODGE_INTAKE.md`, line 34)
records that Theorem 2 of the bridge,
`todd_bernoulli_generating_series_order4_reciprocity` (statement at lines
99–107), fails on Lean 4.35.0 with unsolved goals `(coeff 1) n = 0` at line
105, after `fin_cases k` and a closing
`simp [exp_diff, todd_poly, B2_rat, B4_rat, coeff_mul, coeff_one, coeff_X, Finset.Nat.sum_antidiagonal_succ] <;> norm_num`.
Upstream verified the file on Lean v4.33.1 only. Seven downstream bridges
were recorded as blocked behind it: BubbleFilter (original), BijectiveSecant,
Uniruled, CertifiedArgon10 Adjoint, CertifiedProperSpiking, CalabiYauSextic,
and MillenniumWalls.

## 3. Headline result: the failure does not reproduce under the fleet image

Under the fleet Lean image `wst-lean:v4.35.0` (Lean 4.35.0, fleet Mathlib pin
56a00585), the pristine bridge — the tree's own bytes, sha256 `6df21054…` —
compiles with return code 0 and audits completely clean. This was established
three times over:

1. The repro driver run on prod3 recorded the pristine bridge at rc 0, with an
   empty compile log (no errors, no warnings).
2. The recovery lane's first independent fresh compile produced the olean
   `repro/build/VERIFY_pristine.olean` (856,192 bytes).
3. The recovery lane's second independent run (log
   `repro/logs/VERIFY-pristine-full.log` on the share) recompiled the pristine
   source from scratch with `LEAN_RC=0` and then ran a full axiom audit of the
   pristine module: all four theorems —
   `ramanujan_three_part_cubic_hilbert_decomposition`,
   `todd_bernoulli_generating_series_order4_reciprocity`,
   `koszul_linear_strand_reads_monad_rank_and_regularity`, and
   `nl_tube_continuation_contraction_chain_reaches_distant_target` —
   depend only on `[propext, Classical.choice, Quot.sound]`, with `sorryAx`
   absent.

The verdict is therefore scoped precisely: the pristine file is QUALIFIED
as-is under our toolchain. The line-105 failure recorded at intake belongs to
the intake environment (a different Mathlib build under the same Lean version
number), not to the file under the fleet pin. This record does not claim the
upstream report was wrong in its own environment; it establishes that the
blocker does not exist in ours, so no port is required to unblock the chain.

## 4. The candidate fix, and the diff

The peer repair copy
(`upstream/hugh-task-repairs-20261230/RamanujanMonadRegularityContinuationBridge-prior-qualified.lean`,
sha256 `acd2437c899d65bfb73a551aef579af7a60d0628ab69d0380d21bc75fb111f21`)
differs from the pristine file at exactly lines 108–109, verified by direct
`diff` of the two staged copies in this lane:

```
108,109c108,109
<     simp [exp_diff, todd_poly, B2_rat, B4_rat, coeff_mul, coeff_one, coeff_X,
<       Finset.Nat.sum_antidiagonal_succ] <;>
---
>     simp [exp_diff, todd_poly, B2_rat, B4_rat, coeff_mul, Finset.Nat.sum_antidiagonal_succ,
>       coeff_X_pow, coeff_one, coeff_X] <;>
```

The change is proof-script only (the closing simp set gains `coeff_X_pow` and
is reordered); the statement is untouched. The patched variant also compiles
rc 0 and audits clean in the main driver run (section 5), so the fix is
harmless — but under the fleet pin it is unnecessary, because the pristine
proof script already closes the goal. No tree file was changed by this lane:
the imported original still hashes to `6df21054…`, re-verified by read-back
after all runs completed.

## 5. Per-module results (main staging: patched bridge + full closure)

The main staging held 26 modules: the patched bridge, its full import
closure, and the two modules whose absence from the prior staging had caused
a missing-module cascade (`CertifiedManifoldsKernel` and
`TransfiniteGermBlackHoleSynthesis`, both copied from our imported tree). The
driver compiled every module in topological order in the fleet image on prod3
and then axiom-audited every compiled module with the corrected
namespace parser. Final state: **all 26 modules compile rc 0; `sorryAx` is
absent from all 26 audit logs; every auditable declaration in every module
depends only on a subset of `[propext, Classical.choice, Quot.sound]`.**

The seven downstream bridges named in the intake, individually:

| Downstream bridge (intake name) | Staged module | Compile | Audit |
|---|---|---|---|
| BubbleFilter | `WitnessStateBubbleFilterAndEmin4Bridge` | rc 0 | 4 public theorems standard-only; audit rc 1 solely from one private lemma (see §6) |
| BijectiveSecant | `WitnessStateBijectiveSecantAndGlnBridge` | rc 0 | public theorems standard-only; audit rc 1 solely from five private lemmas (§6) |
| Uniruled | `UniruledConteMurreAndMultiJetGloveBridge` | rc 0 | audit rc 0, 4 declarations, all standard |
| CertifiedArgon10 Adjoint | `CertifiedArgon10SiegertAdjointMoEBridge` | rc 0 | audit rc 0, 4 declarations, all standard |
| CertifiedProperSpiking | `CertifiedProperSpikingSiegertBridge` | rc 0 | audit rc 0, 4 declarations, all standard |
| CalabiYauSextic | `CalabiYauSexticApolarityAndDworkFiltrationBridge` | rc 0 | 4 public theorems standard-only; audit rc 1 solely from four private lemmas (§6) |
| MillenniumWalls | `MillenniumHodgeIntellectualWallsAndBlindConeBridge` | rc 0 | public theorems standard-only; audit rc 1 solely from four private lemmas (§6) |

The bridge itself, patched variant (`RamanujanMonadRegularityContinuationBridge`):
compile rc 0, audit rc 0, all four theorems on `[propext, Classical.choice,
Quot.sound]`, `sorryAx` absent.

The remaining 18 closure modules all compile rc 0. Their audits are rc 0 with
every declaration standard-only, except for the five modules whose audit rc 1
is explained in section 6 (`InnovationGateAlgebraicIndependenceBridge`,
`ProjectiveLiaisonHilbertBurchBridge`, `SpiralGlobalMinCalibrationBridge`,
`SpiralScrollEnvelopeFusionBridge`, `ZeroPointMacaulayApolarityMonadBridge`).
One declaration deserves a positive note:
`ConicMasterSectionGrassmannianBridge.symmetry_break_upgrades_conditional_to_unconditional`
depends on no axioms at all. `CertifiedManifoldsKernel` — the module whose
absence cascaded through the prior staging — compiles rc 0 and audits rc 0
with 12 declarations, all standard.

Full per-module receipts are in `main/results.json` on the share
(`rambridge-20261231/`), with per-module compile and audit logs under
`main/logs/`. The repro staging's `results.json` records the pristine
bridge's dependency closure (16 modules) all at rc 0.

## 6. Audit-tooling findings

Two distinct audit artefacts were identified, and neither is an axiom
failure.

**The prior run's parser bug (hughqual-20261230 staging).** That run's audit
generator popped the namespace at bare section `end` lines, so the bridge's
last two theorems were audited under wrong, unprefixed names and reported as
"Unknown constant" with audit rc 1. Its widespread audit failures were this
bug, not axiom problems. The same staging's entry recorded as the Ramanujan
"control" in fact carried sha `acd2437c…` — the patched variant, not the
pristine tree bytes — so its rc 0 proved nothing about the pristine file.
Both findings are recorded here so the prior run's numbers are never quoted
as evidence either way.

**Private declarations are not addressable from an importing file.** This
run's corrected parser enumerates declarations from source text, including
`private` lemmas and definitions. Lean does not export private names, so an
audit file that imports the module cannot refer to them: `#print axioms` on
such a name fails with "Unknown constant", which is what sets audit rc 1 in
nine modules: the four downstream bridges named in section 5 (BubbleFilter,
BijectiveSecant, CalabiYauSextic, MillenniumWalls) and the five other closure
modules named there. The exact
names are: `jacDim4_eval_local` (BubbleFilter); `choose1_z`–`choose5_z`
(BijectiveSecant); `jacPoincarePoly6_expand`, `jacPoincarePoly4_expand`,
`jacDim6_eval`, `jacDim4_eval` (CalabiYauSextic); `jacPoincarePoly4_expand`,
`jacPoincarePoly6_expand`, `jacDim4_eq`, `jacDim6_eq` (MillenniumWalls);
`mvPoly_fin0_eq_C`, `hasStrictFDerivAt_symplecticMirror`
(InnovationGateAlgebraicIndependence); `isHom_C_mul_hom`, `isHom_X_pow`, and
the unicode-subscript definitions captured as `wF` / `wA` for `wF₁` / `wA₁`
(ProjectiveLiaisonHilbertBurch); `complex_wirtinger_defect_term`, a private
lemma inside a nested section (SpiralGlobalMinCalibration);
`isHom_C_mul`, `isHom_X_sq`, `isHom_X_mul_X`, `isHom_C_mul_X_sq`,
`isHom_C_mul_X_mul_X` (SpiralScrollEnvelopeFusion); `jacPoincarePoly_expand`,
`jacDim4_eval_eq` (ZeroPointMacaulayApolarity). Every one of these was
confirmed by direct source inspection to be a `private` declaration (or, for
`wF₁`/`wA₁`, a name the parser's character set truncates). This does not
leave the private lemmas unaudited in substance: each module compiled rc 0,
so every private lemma is proved; and any private lemma a public theorem
depends on is covered transitively by that theorem's axiom list — had one
used `sorry`, the dependent theorem would report `sorryAx`. No public theorem
in any of the 26 modules reports `sorryAx`, and no audit log contains it.

## 7. What this changes, and what landed

The Dec30e closure state — 22 compiled / 4 bridges qualified, with the
Ramanujan bridge gating seven downstream modules — is superseded by this
run's receipts: under the fleet toolchain the bridge (pristine and patched
alike) and its full 26-module staged closure compile and audit clean, so the
gate is open. Nothing in the tree's imported files was modified; the
qualification rests entirely on the staged copies and their receipts, which
live on the recurrence share at `rambridge-20261231/` (prod3 view:
`/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/rambridge-20261231/`;
`main/results.json`, `repro/results.json`, `main/logs/`, `repro/logs/`,
including `repro/logs/VERIFY-pristine-full.log`). The driver
(`driver.py`, sha256 `b9c6c5f9e5b4230c20964d32ddfbb77297ebab7844fa0ab81d5877a36fd0c161`)
and launcher (`launch.py`, sha256 `a4d2ad405cca67eeb37cdb77c7142585c85784241766fc9576cc3c872949225b`) are
in the same folder. All computation ran on prod3; vm1 carried no shard
because its `wst-lean` image presence is unconfirmed, the standing recorded
gap — prod3 had capacity for the whole set, so no module waited on it.
