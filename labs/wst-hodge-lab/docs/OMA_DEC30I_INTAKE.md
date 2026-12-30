# OMA Dec30I Intake — rationalhodge sync commit 8d5f4491 (Dec 30, 2026)

Provenance: upstream repo https://github.com/patrickkelava1994-bot/rationalhodge, HEAD moved
2e58979381740bb23913e62fa2cb110c4338db8e -> 8d5f4491ceafaa9b4ebee69b76adf99e6e6ec2de.
One commit ahead of the Dec30H intake: 8d5f4491ceaf "Sync all missing & updated Hodge
Lean/Python files from local workspace/math (+14 new, ~7 updated)" (upstream message,
author patrickkelava1994-bot, 2026-12-30 16:05:52 +0100).
PhantasticUniverse/formal-research HEAD unchanged: f754de19ebc834293e01751b6f713ae862372244.
Upstream material is theirs, read-only for us; nothing copied into the tree as ours; no verdict
below rests on upstream say-so. Diff verified by us via a blobless partial clone
(git log + git diff --name-status 2e589793..8d5f4491): 21 files changed, 4,850 insertions,
473 deletions (deletions concentrated in the regenerated distributed-cluster report JSON).

## New / changed material

- GorensteinBiliaisonAndHodgeLatticeLLLBridge.lean (NEW, root + argon10_neural_manifold/lean/
  copy; 14,582 B, sha256 prefix 50eaee3a397908c5): 8 theorems — Gorenstein (non-CI) link exact
  discriminant shift law; link strict discriminant drop criterion; two-dimensional delta/degree
  lexicographic descent termination; unimodular GL(2,Z) Gram congruence preserves determinant;
  Gauss/LLL step strictly reduces lattice discriminant norm; quartic-fourfold Gorenstein +
  lattice witness chain; non-overlap union discriminant law + CI excess obstruction;
  non-overlap peeling strict delta drop iff degree below cutoff. Header asserts zero sorry /
  sorryAx / native_decide / custom axioms, with #print axioms lines for all 8 theorems.
  NOTE: the file opens with a blanket `import Mathlib` — upstream style; any tree-side
  qualification copy must be reworked to narrowed imports under our Lean discipline.
- gorenstein_lll_descent.py (NEW, root + argon10_neural_manifold copy; 33,974 B, sha256 prefix
  2e7146b3cf9b680d) + gorenstein_lll_delta_descent_cluster_lab.py + report JSON + atlas PNG:
  an LLL-style delta-descent engine over Hodge lattices (upstream Argon-10 lane).
- wp-hodge-conjecture draft chain extended by 2 modules (each in root, oma_proofs/ and
  oma_reductions/ copies): R3.H2.R1.H3.R2.H3.R1.H3.R1 (8,087 B, sha256 prefix cf77329ed72abd2c)
  and its .H1 successor (6,656 B, sha256 prefix 8bd5b26b96e516eb); plus matching OMAReductions/
  R_ modules.
- Modified: argon10_distributed_cluster (protocol.py, worker.py, tests, verification report),
  argon10_neural_manifold package init/tests, submit_oma_batch_no_clone.py — auxiliary
  cluster/neural lanes, no Hodge-core obligation.

## Verdicts (ours, Dec 30, 2026)

- C1 Gorenstein biliaison discriminant-shift / strict-drop laws: UNVERIFIED upstream claims.
  Directly on the associate frontier Item 1 avenues HODGE-SIGNED-CANCELLATION /
  HODGE-LIAISON-PEEL: a Gorenstein-link discriminant drop criterion is exactly the shape of
  the hypothesized monotonic (deg Z+, deg Z-) descent, but the signed-cancellation degree law
  remains a HYPOTHESIS to test on our own signed cycles; upstream theorem statements about
  their own discriminant formalism do not discharge it. Deciding tests unchanged and QUEUED:
  fleet-lean qualification of the bridge (narrowed-import copy, clean build rc 0 + axiom
  audit + sorryAx 0) and the exact-Q probe on tree signed composite cycles.
- C2 LLL delta-descent engine + report: UNVERIFIED; candidate-generation machinery only —
  any descent chain it proposes is admitted only by exact rational checking in our lane.
- C3 wp-hodge R3-chain drafts: UNFORMALIZED intake / DRAFTS, no compile receipt.
- Relevance cross-check (constant frontier scanning): the quartic-fourfold witness-chain
  theorem touches work-order item (c)'s validation case (Fermat quartic fourfold) at the
  statement level only; the quartic's literature status is unchanged and no census number
  is altered by this intake.
