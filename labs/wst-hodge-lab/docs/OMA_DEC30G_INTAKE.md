# Upstream intake — rationalhodge Dec30g (Dec 30, 2026, run 0803)

Provenance: https://github.com/patrickkelava1994-bot/rationalhodge (UPSTREAM; read-only for us; their work is theirs, never copied into this tree as ours, no verification rests on their say-so).
Baseline HEAD (Dec30f intake): 2c1727cd7ccd7d247d30966a431c9a1e7ee8942a
New HEAD seen this run: 2e58979381740bb23913e62fa2cb110c4338db8e
formal-research HEAD unchanged: f754de19ebc834293e01751b6f713ae862372244

## New upstream commits (2)
1. 430114c98aa87c5e8f5d63323d710dad719235b0 — "Close OMA Wave-1 leaf R2.H3.R2.H1 + signed-cancellation liaison degree descent (Lean 4 110/110, 47/47 Argon-10, 4/4 cluster)"
2. 2e58979381740bb23913e62fa2cb110c4338db8e — "Sync all missing & updated Hodge Lean/Python files from local workspace/math (+174 new, ~11 updated)"
Diff vs baseline: 198 files changed, 82,879 insertions, 520 deletions (git diff --stat, Muse clone read).

## Claims extracted (ALL verdict: UNVERIFIED upstream claim — our recomputation/qualification pending)
- C1: OMA Wave-1 leaf R2.H3.R2.H1 closed (oma_proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean; regular images preserve SmallSupport via projective elimination / finite rational cover / Noether normalization / Vandermonde avoidance; upstream claims 0 warnings, zero sorryAx). Feeds HODGE-LEAN-UNCONDITIONAL. Deciding test: fleet lean qualification (clean build rc 0 + axiom audit + sorryAx 0) of an intaken copy — QUEUED.
- C2: SignedLiaisonCancellationAndDiscriminantDescentBridge.lean — 5 new theorems (upstream claims 110/110): unbounded even-liaison cancellation towers, exact Delta = 4<S,S> - d^2 invariance, greedy residual liaison strict monotonic descent, sqrt|Delta|/C degree lower bound, canonical quartic fourfold surface discriminant ladder. This is DIRECTLY the associate-frontier Item 1 hypothesis set (HODGE-SIGNED-CANCELLATION / HODGE-LIAISON-PEEL): upstream ASSERTS the monotonic descent the associate asked us to TEST. Verdict: hypothesis, NOT adopted; our deciding test is the cheapest exact-Q probe on signed composite cycles already in tree, plus fleet-lean qualification of the bridge — QUEUED. Typed-outcome rule stands: NEEDS_HIGHER_DEGREE_RUNG where a certificate needs a higher rung.
- C3: argon10 signed_liaison_descent.py (upstream claims 47/47 unit tests) and cluster campaign (upstream claims deg sum 168 -> 3, 12/12 verified). "Argon-10" is the associate's/upstream environment name, NOT our infrastructure (ours: k3s fleet prod3/vm1). Verdict: unverified; replay on our fleet python only if/when intaken as a claim, never by copying their code as ours.

## Disposition
Intake staged as claims only. No upstream code copied. Qualification/replay queued under HODGE-LEAN-UNCONDITIONAL + HODGE-SIGNED-CANCELLATION lanes. Millennium Hodge Conjecture remains OPEN; nothing here discharges a standing obligation (Lean purity, Chow-to-Betti, residue correspondence, rational descent, geometric spanning all remain OPEN).
