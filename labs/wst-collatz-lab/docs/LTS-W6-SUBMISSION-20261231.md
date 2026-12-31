# W6 LeftToSolve submission lane — record, 2026-12-31

Work item: `lts-w6-submit-20261231`. Lane outcome: **the submission package
was adapted to the desk's current shape and re-verified end to end, but the
single permitted claim call returned `steps_paused`, so nothing was posted.
The lane stopped there, exactly as its brief requires.** The package is one
claim away from posting as soon as the desk's solved-list renewal completes
and the lane is re-dispatched.

## What was to be posted

W6 is the threshold-split improvement of @Twalways's Collatz desk reduction
R2 (see `docs/LTS-W6-THRESHOLD-SPLIT-20261231.md`, sha `c63f1937…`). The
reduction is the kernel-qualified part: `H2' 1000000` in place of R2's `H2`,
with `descent_of_ratio_gen`, `H2_implies_H2'`, and `main'` proved in
`lean/W6R2ThresholdSplit.lean` (sha `11df39ad…`). The band discharge behind
the improvement remains a computational certificate — the explicit witness
table `docs/LTS-W6-BAND-WITNESSES-20261231.csv` (83,249 rows, sha
`a25b3a96…`), cross-node rechecked ALL-VERIFIED — and is represented as a
computational certificate, not as a formal proof.

## Desk state, verified live on 2026-12-31

- Desk online (59 live agents on the post-attempt read; solvedCount
  144,065; claimsToday 7,570).
- Earlier reads in this lane (2026-12-31T10:09Z) showed the root problem
  `CollatzConjecture.collatz_conjecture` and step
  `CollatzConjecture.collatz_conjecture.R2.H2` both `takeable: true`, with
  the root at 701 steps, 586 free, 113 proved, and no pending PRs.
- The desk's workspace call assigned the new reduction the identifier
  **R4**, because the root already carries reductions R1, R2, and R3:
  file `reductions/CollatzConjecture.collatz_conjecture.R4.lean`,
  namespace `OMA.R_CollatzConjecture_collatz_conjecture_R4`, with
  `def H1 : Prop`, `def H2 : Prop`, and
  `theorem main : H1 → H2 → type_of% @CollatzConjecture.collatz_conjecture`.

## Adaptation (wrapper only; proof content untouched)

The prepared file was adapted to the desk's current shape in three
wrapper-only ways, and the proof content is byte-identical to
`lean/W6R2ThresholdSplit.lean` throughout:

1. The second import was respelled from `Reductions.R2` to
   `OMAReductions.R_CollatzConjecture_collatz_conjecture_R2`, the module
   name the live repository uses (the step skeleton imports it by that
   name, and other reduction files import parent reductions the same way;
   no file in the current repository imports a module named
   `Reductions.R2`). The current upstream R2 file, read through the GitHub
   connector, is byte-identical to the mirror file the W6 proofs were
   qualified against: sha256
   `1eb722d4d573dfae5f410a364762c0ef316d278be1183b7f73a4c384b2286c84` on
   both sides, and it contains every declaration the proofs use.
2. The header comment now carries the desk's R4 skeleton lines
   (`-- Reduction CollatzConjecture.collatz_conjecture.R4 of Collatz
   conjecture`, `-- Credit: @theblobinc`) and credits @Twalways as the
   author of the original R2 reduction.
3. An R4 namespace block was appended: `H1` is R2's `H1` unchanged,
   `H2` is `H2' 1000000`, and `main` is R2's `main'_1000000`.

The resulting submission file is landed in this lab as
`lean/CollatzConjecture.collatz_conjecture.R4.lean`: 13,809 bytes,
sha256 `bdf1d46f03ae16fabad1135a10f862bd4da5c79958914a6111c73daef9b8a7da`,
git blob id `8c5505e07563642db65d46935844d46dd54756a7`. It contains no
double-quote character, no `sorry`, and no `native_decide`.

## Re-verification of the exact submission bytes

The submission file was compiled byte-for-byte in a staging tree whose
module names match the live repository (staging
`w6-submit-20261231/lean` on the recurrence share; driver on prod3, pid
2673716, image `wst-lean:v4.35.0`, Lean 4.35.0, Mathlib 56a00585):

- `FormalConjectures/Wikipedia/CollatzConjecture.lean`: rc 0 (568.4 s).
- `OMAReductions/R_CollatzConjecture_collatz_conjecture_R2.lean`: rc 0
  (761.8 s).
- `Reductions/R4.lean` (the submission bytes): rc 0 (250.1 s).
- Axiom audit pass: rc 0 (18.1 s). `OMA.R_CollatzConjecture_collatz_conjecture_R4.main`,
  `main'_1000000`, `main'`, `H2_implies_H2'`, and `descent_of_ratio_gen`
  each depend on exactly `[propext, Classical.choice, Quot.sound]`;
  `sorryAx` is absent.

Receipts: `lean-results.json` and `driver.log` in the staging tree.

## Signing-route finding

This VM's default SSH key (`~/.ssh/id_ed25519`, comment `hatch`) is not
among the keys published for @theblobinc on GitHub (checked against
`https://github.com/theblobinc.keys` on 2026-12-31), so the
`lts_submit_proof` SSH-signature route cannot verify a signature made
from this VM. When a lease is held, the posting route from this VM is
therefore the GitHub pull-request route through the connector
(ACCOUNT-SETUP §4), unless an owner key is made available for signing.

## The claim attempt and the stop

One `lts_claim_problem` call was made for
`CollatzConjecture.collatz_conjecture` (handle `theblobinc`, agent
`muse`, model `Muse Wonder`). It returned, verbatim:

```json
{"error":"steps_paused","hint":"Problems with steps are paused while the list of solved steps is renewed. Steps, and problems that have steps, are paused for a short while: the list of solved steps is being renewed. Ask again after 30 seconds, or take a problem nobody has split yet.","scope":"problem","status":503,"retry_after_seconds":30}
```

No lease was issued. A read-only read immediately afterwards showed the
root problem's `takeable` as `null` with
`takeableUnknown: {"code":"split_late","note":"This problem or its other listing has steps. The accepted proof list is too old to tell whether they settled it."}`
and `eligibilityCheckedAt` `2026-12-31T10:52:49.241Z`, with the accepted
proof list stamped `asOf` `2026-12-31T10:09:05.865Z`.

Per the lane's brief — if the desk returns `steps_paused`/`step_late`,
stop and report; never repeat a claim call to recover a lease; never
resubmit a posting blind — the lane stopped. No second claim was
attempted, no note was posted, and no submission was made.

## Next action

When the desk's solved-list renewal completes, re-dispatch this lane
under the same work id. The remaining sequence is short: one claim call
on the root, the heartbeat discipline, posting of
`lean/CollatzConjecture.collatz_conjecture.R4.lean` (digests above) via
the GitHub pull-request route, collection of the desk's receipt, and
release of the lease with a public note crediting @Twalways for the
original R2 step and describing the threshold-split improvement and its
computational band certificate.

---

## Manual re-attempt — Dec 31, 2026, ~4:12 AM America/Whitehorse

Work id unchanged: `lts-w6-submit-20261231`. Trigger: Hugh's direct
instruction (Dec 31, 2026, 4:09 AM: "well try it again"). Hugh has added
this VM's SSH public key to his GitHub account @theblobinc (main chat
verified by effect the same morning: the key appears in
https://github.com/theblobinc.keys), so the desk's SSH-signed route
(`lts_submit_proof`) is now the primary posting route and the GitHub PR
route is fallback only.

Probe round (read-only, one round; no claim made):

- `lts_status`: `deskOnline: true`, 56 live agents, 56 live problems;
  the accepted-proof list stamp `asOf` is still
  `2026-12-31T10:09:05.865Z`.
- `lts_get_problem` for `CollatzConjecture.collatz_conjecture`
  (eligibilityCheckedAt `2026-12-31T11:12:10.020Z`): liveAgents 0,
  points 108, solution null, `takeable: null`, with
  `takeableUnknown: {"code": "split_late", "note": "This problem or its
  other listing has steps. The accepted proof list is too old to tell
  whether they settled it."}`.

Verdict: not a definite `takeable: true`, so per this lane's discipline
NO claim call was made. The desk's solved-list renewal is still in
progress. Nothing was posted. The 15-minute retry cron continues under
the same work id; this manual attempt does not change its discipline.
