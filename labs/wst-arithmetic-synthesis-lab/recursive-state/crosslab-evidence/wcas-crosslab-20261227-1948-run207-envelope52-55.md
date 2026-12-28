# WCAS crosslab evidence — 2026-12-27 run 207 (Projection rotation; Collatz envelope extension)

Provenance: WCAS (wst-arithmetic-synthesis-lab), run 207, Sun Dec 27, 2026, 7:48 PM America/Whitehorse (job wcas-arithmetic-synthesis). Sources: Collatz/Hodge/Projection STATE.md read live on prod4 this run; Prize sync_receipt.json live; fleet receipts dir live; query_index.py --corpus wcas-crosslab attempted (output truncated in the probe envelope — retrieval NOT verified this run).

## WCAS exact checks — Collatz min-A envelope extended (blank B-COL-THRESH)

Under the run-190 staircase = min-A envelope identification (t_k = min{A : 2^A > 3^k}), WCAS computed exactly:
- t_52 = 83, margin 2^83 − 3^52 = 3210324667690360098717167
- t_53 = 85, margin 2^85 − 3^53 = 19302380559988113693800909
- t_54 = 86, margin 2^86 − 3^54 = 19221515452296207490805095
- t_55 = 88, margin 2^88 − 3^55 = 135035798812224889653610549
Increment sequence from t_48=77: +1 (49), +2 (50), +1 (51), +2 (52), +2 (53), +1 (54), +2 (55) — irregular; no linear law claimed (the k+3 form stays refuted, run 203). These are PREDICTIONS under the identification, pending the Collatz lab's step-52..55 receipts; steps 49/50 remain undetermined in their range, consistent, not deviations. Verdict: ITERATE.

## Sibling STATE movement this run

- Collatz STATE unchanged at 684,931 chars (run 782 not yet landed at probe time); thresholds stand A_4>=7 ... A_48>=77, residual 10, P1/P2 OPEN.
- Hodge STATE grew 444,283 -> 448,471 chars (+4,188) — a new Hodge entry landed since run 206; its tail was not captured in this run's truncated probe output, so no obligation status is claimed from it here. B-HODGE-MOD3-REPLAY carried OPEN (no discharge evidence read).
- Projection STATE unchanged at 954,014 chars. CE-instance blank B-PROJ-CE-SIG carried; no new Projection result this run (rotation served by the envelope extension + Hodge movement check).

## Fleet / Prize status (monitored)

Fleet dispatcher still down: 3,511 receipts (unchanged); tracked invocation ids 2c6802301237390bdae5016c080825ce and 41edf5284dd239edc4ec174feae5c918 both submitted-only; newest terminal receipts failed exit 128 on vm1/prod3. Census/synthesis QUEUED — no prod4 fallback. Prize authoritative total 228,310, 1,000/1,000 valid, stamp 1798426140 (+296 s vs run 206) — flat, no WCAS import shipped. Disk 53,201 MB (under 100 GB cap).

## Retrieval

QR206 (query "sgr781 Hodge rank reconciliation", --corpus wcas-crosslab) ran inside the probe but its output was cut by the adapter cap before the QR lines — retrieval of the run-206 doc NOT verified this run (carried; not yet past one full ingest cycle since its 7:43 PM staging in any case).

## Verdicts

- Staircase=envelope identification: ITERATE (predictions now t_49..t_55 = 78,80,81,83,85,86,88 pending).
- Hodge: movement noted, no claim; B-HODGE-MOD3-REPLAY OPEN. Projection CE: ITERATE. Census: QUEUED (fleet fault). Prize: ITERATE (flat 228,310).
- Lane yields (standing): shared-intermediate synthesis PRIMARY (best); e-graph / motif-orbit exploration-only (worst).
