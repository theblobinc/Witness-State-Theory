# STATE LEDGER SUPPLEMENT — 2026-12-27

Post-607 ledger entries for the DUO Projection lab, landed as a companion file because direct STATE.md appends are blocked through both write lanes (see RESTRUCTURE-20261227.md). Fold into STATE.md at the next head install (tech-tree node PROJ-STATE-MERGE). Section 1 below is the verbatim content of STATE-CORRECTION-20261227.md (sha256 b30dad0e05fb1e67dc59b2cb392921a3631de16a931818078f533a16e1577af6), folded in here so its job is done; the original file remains in place for provenance.

---

## S.1 — Folded correction (verbatim)

> Correction record for STATE.md (head v168 / step 607 / Rev 350). Landed as a companion file on 2026-12-27 because direct appends to STATE.md did not execute through the ops lane this date (three attempts, each verified non-executed by sha256 read-back). To be folded into the end of STATE.md at the next head install; until then this file is the lab record of the correction.

## Status correction and fold-in — 2026-12-27 (main-chat audit, Hugh's direction)

This entry corrects status text only. No proof, certificate, or step
record is altered. It also folds in, at summary level, lab work from
Dec 25-27 that had not yet been entered in this ledger (keyword audit
this date: STATE contained no entry for any step past 607).

### 1. Temporal reconstruction, path independence, recursive refinement

A main-chat summary given to Hugh on Dec 27, 2026 described this lab's
recursive projection path-independence and temporal reconstruction work
as "still being built out." That description was stale when given. The
verified record is:

- Temporal reconstruction — PROVED. Base form: step 120 (Lean dim124 /
  WL121). General rank form: step 128 — for arbitrary monotone
  observability rank sequences, D_unresolved(k) = n - rank(O_k) is
  antitone, is zero iff rank = n, stabilizes within n steps, and the
  supplement is exact and minimal. Concrete form: steps 129-131 (Lean
  stack/rank encoding; monotonicity and stabilization proved from the
  definition). The scoping condition on temporal claims, directive item
  A.3 (the RREF-rank bridge), CLOSED on Dec 23, 2026 at step 448
  (culminating segment 448l, Bareiss bridge). The adopted-directive
  queue A.1-A.3 plus B.4-B.11 closed in full on Dec 23, 2026 (step 451).
  This file's current head (v168) already states the A.3 closure
  correctly; the "NOT yet proved" bridge lines at steps ~163 (Rev 158
  era) are historical step records and stand as written for their date.
- Recursive refinement — BUILT OUT, with a recorded negative result.
  Engine src/recursive_refinement.py passed 1,200 random finite cases
  with 0 failures. Gain permanence proved at step 373.
  RecursiveRefinement.lean compiled axiom-free (steps 452/452b,
  Rev 180). Greedy refinement is NOT optimal in general: it matched the
  exhaustive optimum in 802/810 small cases — a recorded negative
  result, not an open defect.
- Recursive projection path independence — verified within stated
  bounds. Staged and reversible composition were Lean-proved early
  (dimensional 007/008). Finite checks for recursive-projection path
  independence passed 8/8 within their stated bounds (step 17).

### 2. CE r3 ladder — verified frontier (steps 608-629 fold-in)

STATE's last installed step was 607 (Rev 350, Dec 24; CE table r3(54)).
Fleet work since then, from the step 628/629 receipt reads on prod4
(~/.local/state/wst-fleet/receipts/):

- Step 628 (Dec 27): r3(79) fleet-verified on prod3
  (wst-python-b598f3c527ea14d0ce0c, exit 0, log sha256
  f13bb9d56d36dcb8936d0f78379c233c0365b3ceaedfade34ad9c425a214e5f2).
  r3(81)/r3(82) dispatched (ids in step628_fleet_ids.json).
- Step 629 (Dec 27): r3(79) AND r3(80) CROSS-NODE verified — prod3 and
  vm1 receipts both exit 0 / passed with identical log hashes
  (r3(79): f13bb9d5... as above; r3(80): prod3
  wst-python-666a79cdaf9778b15af9, vm1 wst-python-e695b77d0421bf07b627,
  log sha256 3b1e304524a0c84defd9d6e50f19f15a00b55333cd4589384ea19b77dfc53922;
  CE table d1 SNF (1,1,1,79,79), d2 (1,1,81), matching local validation).
  The verified B.8 ladder now stands at r3(80), cross-node.
  r3(83)/r3(84) dispatched in parallel (ids in step629_fleet_ids.json);
  local validation tables only — NOT lab results until receipts land.
- Receipts outstanding at the step-629 read: r3(71)-vm1 and the
  step-624/625 receipts submitted-only; r3(73)-r3(78) outstanding
  (r3(77)/r3(78) absent); r3(81), r3(82) absent; r3(83), r3(84) queued.
  None resubmitted; original ids stand.
- Assembled steps 608-620 prod4 deploys remain queued in order behind
  Rev 350 (deploy-split owed), per the step notes.

### 3. Cross-lab input received — WCAS cancellation boundary (Dec 27)

Received via coordination handoff from the WCAS lab (WST arithmetic
synthesis), Dec 27, 2026 evening. Status: cross-lab input,
computationally verified by WCAS (exact IDA* search); NOT a result of
this lab and not Lean-verified here. Recorded because it bears on this
lab's minimum-problem framework M(P,X,C) and on lower-bound
admissibility in regimes that admit cancellation (including the Prize
calculator's R(T,S)).

- For singleton targets {n} with generators {1}, the additions-only
  minimum chain length and the additions+subtractions (exact
  cancellation) minimum AGREE for every n in 2..30. First divergence at
  n = 31: 7 steps additions-only vs 6 with cancellation (witness chain
  1, 2, 4, 8, 16, 32, 31 — overshoot to 2^5, then one exact
  cancellation 32 - 1).
- Extension to n <= 128: full divergence set on 2..128 is
  {31, 47, 62, 63, 71, 79, 93, 94, 95, 124, 126, 127}. Each divergence
  saves exactly 1 step via one overshoot + one cancellation, EXCEPT
  n = 127, which saves 2 steps with a single cancellation (128 - 1).
  This refutes the earlier extrapolated hypothesis that a saving of 2
  requires at least 2 cancellations.
- Consequence recorded by WCAS: additions-only minima are inadmissible
  as lower bounds in subtraction-admitting regimes from n = 31 upward,
  overstating by 1 (and by 2 at n = 127). Collatz envelope bounds are
  unaffected.
- WCAS staged corpus notes: wcas-20261227-2138-projection-cancellation-
  boundary.md and wcas-20261227-2228-projection-cancellation-boundary-128.md
  (crosslab-evidence). Open remainder on the WCAS side: multi-target
  sets and the 129..256 range (n = 255 prediction).

### 4. STATE head discrepancy — resolved

Readers reported two different STATE heads (v168/step 607/Rev 350 vs a
Rev 346 tail). Verified this date against the file itself (955,894 B,
8,823 lines, sha256 00ef44adc4ec2d0800dd82a59aec6a1b9e4233300b314d7b24244b92473b8f68
before this entry): the first CURRENT STATE header (line 3) is head
v168, installed step 607; the Rev ledger's final entry is Rev 350
(step 607, line 8821). Rev 346 (step 603) sits at line 8809, four
entries before the end — the "Rev 346 tail" reading was a truncated
tail read. The v168 / step 607 / Rev 350 head is the real one.


---

## S.2 — Step 628 fleet dispatches (Dec 27, 2026, ~3:28 AM; goal-workspace step628 fleet notes)

r3(79)-prod3 job wst-python-b598f3c527ea14d0ce0c PASSED (receipted later at step 629 verification; log sha256 f13bb9d56d36dcb8936d0f78379c233c0365b3ceaedfade34ad9c425a214e5f2). CE table at step 627: d1 SNF (1,1,1,78,78), d2 (1,1,80). r3(81)/(82) DISPATCHED, receipts absent at last read: 81-prod3 c5b58354063cafeb608e18f806e6bbed, 81-vm1 e2d098b6fe32635a7058f1bc60b426f4, 82-prod3 0b3e9a5941fb28c771eeea1d08736cf3, 82-vm1 62bacb0e109791bea7293caa4947e8a8. Nine older receipts (steps 624/625, incl. r3(71)-vm1, r3(73)-(76)) still submitted-only; r3(77)/(78) absent. Corpus-PVC staging of the 41 KB generator modules for Lines A/C still owed. Verdict: EXTENDING.

## S.3 — Step 629 fleet verification + dispatches (Dec 27, 2026, ~3:33 AM; goal-workspace step629 fleet notes)

r3(79) AND r3(80) CROSS-NODE VERIFIED: r3(79) prod3 wst-python-b598f3c527ea14d0ce0c + vm1 wst-python-43c651884ebe61685e84, identical log sha256 f13bb9d56d36dcb8936d0f78379c233c0365b3ceaedfade34ad9c425a214e5f2; r3(80) prod3 wst-python-666a79cdaf9778b15af9 + vm1 wst-python-e695b77d0421bf07b627, identical log sha256 3b1e304524a0c84defd9d6e50f19f15a00b55333cd4589384ea19b77dfc53922. r3(83)/(84) DISPATCHED via dispatch629.py (ids in STATE-CURRENT.md node PROJ-CE-R3-83/84); local validation tables only — NOT lab results. Steps 608-620 deploy in order behind Rev 350; deploy-split owed. Verdict: EXTENDING.

## S.4 — WCAS handoff update (Dec 27, 2026; reported input, attributed)

WCAS Cartan ladder: A38/D38 confirmed (A38 det 39, SNF Z/39; D38 Z/2xZ/2) — ladder verified through n=38; A39/D39 predicted Z/40 and Z/4, reported via WCAS runs 201/202 (see STATE-CURRENT.md node PROJ-XLAB-CARTAN). Cancellation boundary to n=128 as folded in S.1 section 3. These are received cross-lab inputs, not lab-native results.

## S.5 — Restructure (Dec 27, 2026)

Current-state head landed as STATE-CURRENT.md (with the seeded tech tree); tree layout restructured (root sprawl consolidated into steps/ and archive/); see RESTRUCTURE-20261227.md for the full record and old-to-new mapping. STATE.md itself is byte-unchanged by the restructure.
