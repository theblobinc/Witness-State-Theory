# OMA Dec30f (rationalhodge) intake — 2026-12-30

Sixth rationalhodge intake: four commits from the Dec30e baseline
`314b33a8` to `2c1727cd`, adding five unique Lean bridge modules
(all duplicated byte-identically under `argon10_neural_manifold/lean/`).

## Provenance

- Bundle: `witnesses/oma-dec30f-rationalhodge-bundle.zip`
  (`92d90ab5…`), manifest `witnesses/oma-dec30f-manifest.json`,
  replay `witnesses/oma-dec30f-replay.json`; fetched by
  unauthenticated GitHub compare `314b33a8...2c1727cd` through
  `src/oma_upstream_adapter.py` conventions.

## Qualification result (Lean 4.35.0, `proj435`, no heartbeat override)

All five new bridges import only Mathlib and **all qualify**:

| Module | Theorems | Axioms |
|---|---|---|
| `ApuMemorylessGateGraftingAndRiceBypassBridge` | 5 | standard only |
| `CombinatorialRedundancySaturationAndArtinian729Bridge` | 5 | standard only |
| `ImplicitSignatureTransductionAndRationalLeverageBridge` | 9 | standard only |
| `NontrivialHaltingDecidabilityAndEffectiveDegreeBridge` | 8 | standard only |
| `SymbolicRationalPathfinderAndExactAdjointBridge` | 5 | standard only |

The 34-module closure recompile reproduces the Dec30e state
unchanged: `RamanujanMonadRegularityContinuationBridge` still fails
at line 105 on 4.35.0 and its seven downstream bridges remain
blocked; `CertifiedManifoldsKernel`/`TransfiniteGermBlackHoleSynthesis`
remain lab reconstructions.

Statement-level audit: finite combinatorics and effective bounds
under explicit bounded-mass hypotheses; no correspondence-pool or
detector-existence hypothesis. No frontier H-node is discharged and
no `OMA.solution` leaf is included. Passing bridges are
bundle-archived as research inputs per Dec30 precedent.
