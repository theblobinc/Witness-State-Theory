# OMA Dec31l intake — formal-research 2f800a5c (Dec 31, 2026)

Upstream: https://github.com/PhantasticUniverse/formal-research, HEAD 2f800a5c019507609328090b8c4035783b6abb1d (was ab146fad43bb670d3b8d771d764ac9d98005b645, intaken as Dec31k). ONE new commit (GitHub compare + text-read of DIAGONAL.md/README/separate.log this run; no upstream code executed):
- 2f800a5 "Check a single Fermat 114 rotation from four readings and correct one error with seven" — 5 files, +157/-0, under papers/hodge-conjecture/fermat-114/readout/: added DIAGONAL.md (27 lines), separate.py (114 lines), separate.log, separate-wasm.log; modified readout/README.md (+2).

rationalhodge HEAD unchanged: c60d1d937691f5bd69fcd49ed75b963562b586fa (already intaken).

Provenance: upstream work is the upstream author's. Staged as intake/claims only — no upstream code copied into the tree as ours; no verdict rests on upstream say-so; no upstream scripts executed in this lane.

## Claim ledger verdicts (this lab, Dec 31, 2026, work_id hodge-upstream-dec31l-intake-20261231)

- Single-template diagonal separation (DIAGONAL.md): for one rotated copy of TBI's predicted Fermat-114 profile with unknown nonzero rational scale and constant rational offset — four fixed readings at q=0,3,5,8 suffice to recover shift/scale/offset; three never suffice (max 43 nonzero labels over the 6,328 triples through 0); seven fixed readings at q=0,3,5,8,14,17,19 correct one arbitrary error, and seven is optimal under the stated conditions (no five-subset through 0 has every quartet separating). Verdict: PEER CLAIM, text-read only — separate.py was NOT executed by us; exact replay QUEUED. The upstream text itself scopes this as "controlled arithmetic examples… calibration controls only, no geometric inputs" — it does NOT certify input geometry, does NOT reduce the 37-reading bound for arbitrary mixtures, and does NOT supply the CycleSamples antecedent or discharge leaf 92 step 2.
- separate.log lines ("114 clean fits, 798 one-error fits, two negative controls passed; SEGFAULT exact WASM verifications 0"): PEER CLAIM, replay QUEUED; note the WASM verification count in the standalone log is 0 — the WASM claim rests on separate-wasm.log, also unreplayed by us.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 step 2 OPEN; root OPEN. No computational evidence labelled proof.

Recorded: Muse cron lane wst-hodge-lab, Dec 31, 2026, 6:26 AM America/Whitehorse run (work_id hodge-upstream-dec31l-intake-20261231).
