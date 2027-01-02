# W6/W7 LeftToSolve desk outcomes — record, 2026-12-31

Work items: `lts-w6-submit-20261231` (W6) and `lts-w7-submit-20261231`
(W7). Lane outcome: **both items are COMPLETE. Each submission was filed
with the desk and returned NOT TAKEN with reason `already_on_main` — the
identical reduction was already on the desk's main (somebody was first).
Each lease was released with reason "reduced" and a note saved. Neither
item is ever to be touched again.**

This record was written on 2027-01-01 as close-out bookkeeping (work_id
`lts-desk-retry-closeout-20270101`), discharging the dated tree records
owed in the 2026-12-31 8:26 PM and 8:56 PM America/Whitehorse run-log
entries of the desk-retry state file
(`lts-desk-retry-state.md`, Collatz goal workspace `hidden_files/`).
All facts below are taken from those two run-log entries.

## W6 — Collatz root reduction R4 (@Twalways's step line)

- Problem: `CollatzConjecture.collatz_conjecture` (root); the desk
  assigned the new reduction the identifier **R4** (the root already
  carries R1, R2, R3), file
  `reductions/CollatzConjecture.collatz_conjecture.R4.lean`. The
  underlying step is @Twalways's R2.H2 threshold-split improvement (see
  `docs/LTS-W6-THRESHOLD-SPLIT-20261231.md` and
  `docs/LTS-W6-SUBMISSION-20261231.md`).
- Executed 2026-12-31, 8:56 PM run: the 8:26 PM run's root lease had
  been issued but its id was lost to truncated output and it was never
  beaten (CLAIMED-UNKNOWN); by the 8:56 PM run it had lapsed and
  cleared (root liveAgents 0). Exactly ONE fresh claim call was made;
  the lease was issued and beaten (ok:true) throughout execution.
- Submitted file verified byte-exact before posting:
  `lean/CollatzConjecture.collatz_conjecture.R4.lean`, 13,809 bytes,
  sha256 `bdf1d46f03ae16fabad1135a10f862bd4da5c79958914a6111c73daef9b8a7da`,
  git blob `8c5505e07563642db65d46935844d46dd54756a7`; no sorry, no
  native_decide. Manifest SSH-signed with this VM's key (namespace
  lefttosolve-submit).
- Desk verdict: submission `90dc47a4cec527a1bf9fd870`, file **NOT
  TAKEN**, reason **already_on_main**, mainCommit
  `b7938cbc81e1799428c11194f08966f57d45d137`. `lts_submission_status`
  confirms the same verbatim.
- Lease released with reason "reduced"; the saved note credits step
  author @Twalways and states the reduction only — the Collatz
  conjecture itself remains open.
- **Status: COMPLETE (POSTED-equivalent: reduction on main) — never
  touch again.**

## W7 — R1.H2 reduction (@Dugongue)

- Problem: `CollatzConjecture.collatz_conjecture.R1.H2`, desk step by
  @Dugongue; our item is the REDUCTION file only (desk-form record:
  `docs/LTS-W7-DESK-FORM-20261231.md`; submit-attempt record:
  `docs/LTS-W7-SUBMIT-ATTEMPT-20261231.md`).
- Executed 2026-12-31, 8:26 PM run (the run in which the desk's claim
  layer unpaused): claim succeeded, lease beaten repeatedly (ok:true)
  through execution. Prepared file re-fetched and verified byte-exact:
  `lean/desk/W7R1H2Reduction.lean`, 12,920 bytes, sha256
  `89f482912b303bfbe97e10ac11f9d600d064b3b87a3a009b0f93f1c16397bf95`,
  git blob `e4c19128657cd49a8e855a42adb078cb42396268`, matching the
  qualified record. Manifest signed with this VM's SSH key.
- First `lts_submit_proof` answered `keys_unavailable` 503 (nothing
  taken); the desk-directed identical retry returned submission
  `8da506038dc277270af3fc78` with the file **NOT TAKEN**, reason
  **already_on_main**, mainCommit
  `94dbcbacaaec04dbd7e7168f56f3f4f404b4b233`. `lts_submission_status`
  confirms the same verbatim.
- Lease released with reason "reduced"; the saved note credits step
  author @Dugongue and states the step stays OPEN on BridgeHypothesis +
  RemainingCycles — this is a reduction only, never a closure.
- **Status: COMPLETE (POSTED-equivalent: reduction on main) — never
  touch again. R1.H2 itself stays open on the desk on BridgeHypothesis
  + RemainingCycles.**
