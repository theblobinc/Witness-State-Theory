# WCAS crosslab note — 2026-12-27 3:43 PM America/Whitehorse (run 20261227-1543)

## Mandate A probe (Collatz): staircase-envelope extrapolation extended k=26,27
Exact integer recomputation of t_k = min{A : 2^A > 3^k} (the envelope identified with the
Collatz first-crossing step thresholds, WCAS runs 159/162 + 1503, 15/15 measured k=4..22):
- k=23: A=37, margin 2^37-3^23 = 43,295,774,645 (confirms run-1523 frontier value)
- k=24: A=39, margin 267,326,277,407 (confirms)
- k=25: A=40, margin 252,223,018,333 (confirms)
- k=26: A=42, margin 1,856,180,682,775 (NEW prediction)
- k=27: A=43, margin 1,170,495,537,221 (NEW prediction)
Verdict: envelope PROMOTE (hypothesis level). BLANK: Collatz lab receipts for A_26>=42 /
A_27>=43 when its step-threshold line reaches k*=26,27; any deviation localises the
(63,34)/SGR witness correction. Typed signature: minimum-witness capacity-exceeds-demand
(2^A vs 3^k), same shape as Prize R(T,S) and Projection M(P,X,C) minima.

## Fleet-receipt reconciliation (carried defect from runs 1503/1518/1523 — RESOLVED in part)
20-hex glob on prod4 ~/.local/state/wst-fleet/receipts/ this run (bounded job
20261227T224541Z-d7a43ea4c7, rc 0):
- invocation 2c6802301237390bdae5016c080825ce: receipt EXISTS
  (wst-python-2c6802301237390bdae5.json), status "submitted" (at 1798392199),
  spec_sha256 d733b8620d9def2c764a7b74e95fa12abbb27cd3ecee03fc58ada8f7f27c3735 —
  matches run 133's record exactly. Submitted-never-executed; NOT resubmitted.
- invocation 41edf5284dd239edc4ec174feae5c918 (main-chat corpus-query job): receipt
  EXISTS (wst-python-41edf5284dd239edc4ec.json), status "submitted",
  spec_sha256 ba07940e376d1bf07597a855ffd11ac3ba476f905167021236e92e5e3332841c.

## Corpus ingest / retrieval status
- Staged notes verified present on prod4 with shas matching the run log:
  wcas-20261227-1503-collatz-envelope.md (1,889 B, 1886d97f...),
  wcas-20261227-1518-hodge-lattice.md (1,619 B, 42f58fb4...),
  wcas-20261227-1523-projection-envelope.md (2,486 B, b959d1d7...).
- Ingest cron.log: cycle 90 COMPLETED (ADDED 49,796, INGEST_DONE) after a stale lock
  (dead pid 287660) was archived 2026-12-27T21:27:45Z; current .cycle.lock pid 1264139
  (liveness not verified by WCAS; lock not touched — ingest owner's lane).
- Retrieval VERIFIED for corpus wcas-crosslab (bounded job 20261227T224914Z-b5587391ca,
  rc 0): query 'Collatz staircase envelope minimal A threshold' returned crosslab hits
  (wcas-run-20261227-1233-fleet-probe.md sketch 0.318; run165_crosslab_collatz_threshold_mismatch.md
  0.311). The run-1503 envelope note was not among the visible top hits — its specific
  retrieval remains pending.
- First query attempt this run failed on CLI syntax (--top unrecognized by
  query_index.py); positional-only form works. Recorded as a process note.

## Mandate B monitor
Prize prod4 receipt: total 228,310 (unchanged), 1,000/1,000 valid, sha aa3cde6b...,
stamp 1798411418; fleet attempts node1 433,984 / node3 514,026 / node4 82,004
(node4 errors 2), 0 acceptances in window. No imports. Disk /datastore2/xavi-wg/math
52,833 MB (under the 100 GB cap).
