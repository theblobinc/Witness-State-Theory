# OMA Dec30K Intake — rationalhodge sync commit 9769f367 (Dec 30, 2026)

Provenance: upstream repo https://github.com/patrickkelava1994-bot/rationalhodge, HEAD moved
8f539e8be631e3efec4c155e83aa3b012a666fcb -> 9769f36749789a59e97f905df02332ceaaadc3e3
(1 commit, 2026-12-30T15:35:20Z, "Sync all missing & updated Hodge Lean/Python files from local workspace/math (+6 new, ~1 updated)").
PhantasticUniverse/formal-research HEAD unchanged: f754de19ebc834293e01751b6f713ae862372244.
Upstream material is theirs, read-only for us; nothing copied into the tree as ours; no verdict below rests on upstream say-so.

## New files (7 changed: 6 added, 1 modified)
- OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1_H2_R1.lean (6366 B, sha256 51478b5ca8af966596d3ca945c390c9a90309e813afd94b3aca468e4073c1eb1) — reduction leaf defining H1/H2/H3 for the two-chart geometric loop criterion (credit @drdedge in file).
- OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1_H2_R1_H1_R1.lean (5166 B, sha256 c3dbeee7a8012fefbdbc6f5520b53c60e7079e6a789b5475ccbaa2ce9d303bc8) — reduction leaf: finite moment tests for a pair of fillings; main: H1 -> H2 -> H3 -> parent H1.
- wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean and oma_proofs/ copy (identical, 10682 B, sha256 644019db536f7a7f337e566872292afd23c5da2dfd1be0ac03d5c8a383e9e5ff) — claimed unconditional proof of H2 (Segre product X x P1, partial-trace projections).
- wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean and oma_proofs/ copy (identical, 8269 B, sha256 552883e74dff00fefc3ec61a2270bc38d5f9b089320e88c55d6c2757173ad916) — claimed unconditional proof of H3 (moment-test extraction of a SmallSupport algebraic carrier).
- submit_oma_batch_no_clone.py modified (+6 lines; sha256 86b65c11f44407bf5d66576d46cb40c626456a985332bc866379890aefdf2b53) — upstream tooling, not intaken.

## Our checks this run (text-level only, NOT a compile)
- All six Lean files: sorry count 0, admit count 0 (raw text scan by Muse, Dec 30, 2026).
- Three of the proof/reduction files use blanket `import Mathlib` — under our standing Lean discipline (narrow imports, one Lake project, clean build rc 0 + axiom audit + sorryAx 0) that alone bars adoption as-is; qualification must use our toolchain (Lean 4.35.0, pinned Mathlib).

## Verdicts (ours, Dec 30, 2026)
- H2 / H3 claimed unconditional proofs: UNFORMALIZED upstream claims. They feed HODGE-LEAN-UNCONDITIONAL only after fleet-lean qualification of an intaken copy — QUEUED (wst_fleet_dispatch not in this client allowlist; standing gap, noted not a block).
- Reduction leaves: UNFORMALIZED intake, DRAFT status.
- No geometric obligation discharged: formal Lean purity, Chow-to-Betti, residue correspondence, formal rational descent, formal geometric spanning all OPEN. Millennium Hodge Conjecture OPEN.
