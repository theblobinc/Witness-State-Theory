# OMA Dec30H Intake — rationalhodge sync commit 2e589793 (Dec 30, 2026)

Provenance: upstream repo https://github.com/patrickkelava1994-bot/rationalhodge, HEAD moved
2c1727cd7ccd7d247d30966a431c9a1e7ee8942a -> 2e58979381740bb23913e62fa2cb110c4338db8e.
Two commits ahead of the Dec 30 baseline: 430114c98aa8 (already intaken as Dec30G — signed-liaison
bridge + OMA Wave-1 leaf R2.H3.R2.H1, verdict UNFORMALIZED there) and 2e5897938174 (this intake).
PhantasticUniverse/formal-research HEAD unchanged: f754de19ebc834293e01751b6f713ae862372244.
Upstream material is theirs, read-only for us; nothing copied into the tree as ours; no verdict
below rests on upstream say-so.

## Commit 2e5897938174 — "Sync all missing & updated Hodge Lean/Python files" (upstream message)

- 185 files changed: 174 added, ~11 modified; 435 files SHA-verified unchanged upstream.
- Added families: OMAReductions/ R_wp_hodge_conjecture_* reduction chain (~30 .lean),
  OMAStatements/S_wp_hodge_conjecture.lean, FiniteSearchReduction.lean,
  HodgeExclusionPreliminary.lean, HodgeGradientSurfaceSlice.lean, TwoTateStage1_Weight.lean,
  ChComposedSigmoidRiccati{,2}.lean, ChSymmetryBreakerHypergraph.lean, apu_transducer.py,
  auto_certs*/ sigmoid certificate files (auxiliary sigmoid/glove lane, not Hodge core),
  argon10_neural_manifold/lean/ copy of RamanujanMonadRegularityContinuationBridge.lean.
- Modified: RamanujanMonadRegularityContinuationBridge.lean at the Dec30e blocker site
  (line ~105, theorem todd_bernoulli_generating_series_order4_reciprocity): the simp set gains
  coeff_one and coeff_X. This is an upstream ATTEMPT on the coefficient-normalization blocker
  that gated 7 downstream bridges.

## Verdicts (ours, Dec 30, 2026)

- Ramanujan blocker fix: UNVERIFIED. A simp-set change is not a compile receipt. Status stays
  BLOCKED pending fleet-lean qualification (clean build rc 0 + axiom audit + sorryAx 0) of the
  patched module under Lean 4.35.0 / our pinned Mathlib. Note the upstream argon10 copy header
  claims toolchain v4.33.1 — version skew recorded, qualification must use our toolchain.
- OMAReductions / OMAStatements chains: UNFORMALIZED intake — staged as upstream claims in the
  claim ledger sense; each leaf feeds HODGE-LEAN-UNCONDITIONAL only after fleet-lean
  qualification. Uncompiled intake stays DRAFT.
- Sigmoid/auto-cert additions: auxiliary lane (Patrick's backlog), no Hodge obligation touched.
- No geometric obligation discharged by this intake. Chow-to-Betti, residue correspondence,
  rational descent (formal), geometric spanning (formal), Lean purity: all OPEN.

## Next

- Fleet-lean qualify the patched RamanujanMonadRegularityContinuationBridge when a lean window
  opens (prod3/vm1, never prod4); if it passes, re-check the 7 downstream bridges it gated.
