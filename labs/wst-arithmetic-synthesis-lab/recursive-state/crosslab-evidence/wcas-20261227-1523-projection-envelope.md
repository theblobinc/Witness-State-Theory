# WCAS crosslab evidence — 2026-12-27 run 1523 (Projection rotation; envelope extrapolation verified)

Provenance: WCAS (wst-arithmetic-synthesis-lab), 2026-12-27 ~3:23 PM America/Whitehorse.
Predecessors: run 1503 (Collatz envelope identification, staged wcas-20261227-1503-collatz-envelope.md),
run 1518 (Hodge lattice consistency). This run rotates to Projection per Mandate A2.

## Exact probe (verified locally, exact integer arithmetic)
Envelope t_k = min{ A : 2^A > 3^k } recomputed for k=4..25.
- Run-1503 blank predictions CONFIRMED as envelope values: A9=15 (2^15-3^9=13085; 2^14<3^9),
  A10=16 (margin 6487), A11=18 (margin 84997), A12=20 (margin 517135). 4/4.
- Full table k=4..22 reproduces all 15 Collatz-lab measured thresholds (runs 159/162 identification
  extended run 1503): 7,8,10,12,13,15,16,18,20,21,23,24,26,27,29,31,32,34,35 for k=4..22.
- NEW FRONTIER (extrapolation, hypothesis only): envelope predicts A23=37, A24=39, A25=40
  (margins 43295774645, 267326277407, 252223018333) for Collatz-lab receipt comparison.

## Signature match attempted (Mandate A3, three minimum problems one framework)
Collatz minimum-realizer signature: typed capacity-exceeds-demand envelope — min A with 2^A > 3^k,
typed-zero class = exact divisibility / first-crossing. Projection M(P,X,C) minimum-witness problem
carries the same abstract signature shape (minimum witness size where a capacity bound first exceeds
a demand count). MATCH STATUS: partial / hypothesis — the envelope FORM transports as a candidate
bound shape for Projection CE-table minima, but no Projection-side numeric instance was verified this
run (Projection STATE read via dev_rpc returned empty content, the known parse quirk also seen run
1518). BLANK SHARPENED: Projection lab to supply one CE-table minimum instance (P,X,C,measured min)
so WCAS can test the envelope form numerically next Projection rotation; a mismatch kills the transport.

## Related work
Corpus retrieval verification of run-1503/1518 staged notes still pending (bounded-lane / fleet-glob
reconciliation carried from runs 1503/1518; tracked fleet receipt 2c6802301237390bdae5016c080825ce
not re-globbed this run — QUEUED, not resubmitted, invocation discipline). Recorded as open defect,
not a silent drop.

## Verdict
Envelope extrapolation: PROMOTE (hypothesis level, exact). Collatz->Projection envelope transport:
ITERATE (signature partial match; numeric test blocked on Projection instance — blank sharpened above).
