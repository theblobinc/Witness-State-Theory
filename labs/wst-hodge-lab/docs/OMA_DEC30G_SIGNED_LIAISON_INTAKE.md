# OMA Dec30g intake — rationalhodge 430114c9: signed-liaison descent + OMA leaf R2.H3.R2.H1 — 2026-12-30

## Provenance (upstream, theirs — not copied, not ours)

- Upstream repo: https://github.com/patrickkelava1994-bot/rationalhodge, HEAD moved
  2c1727cd7ccd7d247d30966a431c9a1e7ee8942a -> 430114c98aa87c5e8f5d63323d710dad719235b0
  (one commit, 2026-12-30T14:21:59Z, "Close OMA Wave-1 leaf R2.H3.R2.H1 +
  signed-cancellation liaison degree descent"). Detected by this cron's UPSTREAM
  WATCH (git ls-remote). formal-research HEAD unchanged:
  f754de19ebc834293e01751b6f713ae862372244.
- New upstream files of Hodge relevance: SignedLiaisonCancellationAndDiscriminantDescentBridge.lean
  (198 lines, sha256 0ef42c89c2c69351c5c5949543c1bf9b328e975477c87da495e65442c3fcfd7a as fetched),
  argon10_neural_manifold/argon10_manifold/signed_liaison_descent.py (510 lines,
  sha256 f6deec86ff424089a2b5e594089728b936d22af71745599a332bdf1d9ab33057),
  oma_proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean (1,551 lines added),
  argon10_wasm_dual_sandbox/signed_liaison_discriminant_cluster_report.json.
- No upstream code or Lean is copied into this tree. This doc records claims and
  OUR verdicts from reading the upstream Lean source directly. Manifest:
  witnesses/oma-dec30g-manifest.json.

## Claim ledger — verdicts (ours, from source inspection; no fleet-lean replay yet)

1. OMA Wave-1 leaf R2.H3.R2.H1 closed unconditionally (regular images of projective
   algebraic sets preserve SmallSupport; upstream reports 110/110 Lean, zero sorryAx):
   UNFORMALIZED-BY-US / UNVERIFIED. The proof depends on the upstream OMA chain
   modules (OMA.R_wp_hodge_conjecture_R2_H3_R2.*), which are not in our tree, and no
   fleet lean qualification has run (wst_fleet_dispatch is not in this client's
   allowlist — standing gap). Intake as DRAFT under HODGE-LEAN-UNCONDITIONAL;
   qualification owed before any reliance.
2. Bridge Thm 1 (even liaison tower preserves signed difference d+ - d- while both
   component degrees grow unboundedly): HOLDS as elementary arithmetic — read in
   full; constructive witness t = B+1, closed by ring/omega/nlinarith. Scope note:
   it is a statement about adding the same CI class to both sides; its mathematical
   content is that the signed difference alone cannot bound component degrees.
3. Bridge Thm 2 (liaison discriminant invariance, 4*<S',S'> - (d')^2 = 4*<S,S> - d^2):
   HOLDS as a ring identity in the DEFINED liaisonDeg/liaisonSelfInt functions
   (closed by ring). The geometric content — that an actual complete-intersection
   link realizes those residual degree/self-intersection formulas — is assumed in
   the definitions, not proved in the file.
4. Bridge Thm 3 (greedy residual liaison strictly descends to the Rao floor
   d <= 2*kCI within d+0 + d-0 + 1 steps): HOLDS WITH CORRECTION. The Lean proof is
   for an ABSTRACT step function satisfying two hypotheses (h_drop: every step
   strictly lowers d+ + d-; h_halted_floor: every halting state is at the floor).
   Existence of a geometric greedy liaison step with those properties for actual
   signed cycles is NOT proved. So: monotonic descent to a bounded floor for real
   liaison peeling remains a HYPOTHESIS (associate Item 1), now with a correct
   conditional skeleton. Typed outcome for any certificate needing the geometric
   step: NEEDS_HIGHER_DEGREE_RUNG is not triggered; the gap is NEEDS_GEOMETRIC_STEP.
5. Bridge Thm 4 (quadratic envelope forces sqrt|Delta| degree lower bound):
   HOLDS as a conditional inequality, given the invariance and envelope hypotheses
   as stated. Consequence adopted: NO Delta-independent universal degree floor
   exists across minimal liaison classes — a correction to the naive reading of
   the associate's degree law (Delta(Sigma_c) -> max(deg Z+, deg Z-)): any floor
   must grow at least like sqrt|Delta|/C.
6. Bridge Thm 5 (canonical quartic-fourfold surface discriminant ladder: CI K3
   Delta=0, P2 Delta=27, linked cubic Delta=27, Q2 Delta=36, S(1,2) Delta=51,
   S(2,2) Delta=64): arithmetic HOLDS (decide over the stated Chern inputs
   d, H.K, K^2, e). The Chern inputs themselves are upstream-supplied and were NOT
   re-derived by us. Note: this ladder is on the smooth QUARTIC fourfold X4, not
   our sextic; S(2,2) Delta=64 is the quartic analogue of our sextic scroll line.
7. Python exact-Q colon/liaison engine + cluster campaign (upstream reports 47/47
   tests, campaign_ok, all_delta_invariant, deg sum 168 -> 3 min): PEER CLAIM,
   not replayed by us. The report's own trajectories show end deg sums 8 in the
   sampled CI_vs_S22 runs; the 168 -> 3 figure is the campaign aggregate min.

## Relevance

- Directly on associate Item 1 (HODGE-SIGNED-CANCELLATION / HODGE-LIAISON-PEEL):
  the cheapest-probe numbers now exist upstream; our cheapest deciding test is a
  fleet-python replay of signed_liaison_descent.py's peeler on OUR in-tree signed
  composite cycles (scroll/sextic data) — QUEUED (fleet allowlist gap).
- Feeds HODGE-LEAN-UNCONDITIONAL: R2.H3.R2.H1 intake stays DRAFT until fleet-lean
  qualification (clean build rc 0 + axiom audit + sorryAx 0). Upstream file uses
  blanket `import Mathlib`; any port must narrow imports per our discipline.
- The Millennium Hodge Conjecture remains OPEN; nothing here discharges a
  geometric obligation of this lab.
