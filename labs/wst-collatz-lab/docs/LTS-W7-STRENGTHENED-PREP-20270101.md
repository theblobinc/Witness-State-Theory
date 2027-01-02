# W7 strengthened reduction — desk-form file assembled and QUALIFIED on prod3 and vm1 (H1 discharged in-file; RemainingCycles alone remains)

work_id: `lts-w7-strengthened-prep-20270101`
Date: Jan 1, 2027 (America/Whitehorse). Lab: WST Collatz lab
(`labs/wst-collatz-lab/`). MIT, (c) Us / TBI.
Directed by Hugh in the main chat, Jan 1, 2027, 11:27 AM.
**PREP ONLY: nothing was claimed and nothing was submitted in this
run.** The claim is a separate step, after a live desk check (see §5).

## 1. What this package is

The filed W7 desk reduction for step
`CollatzConjecture.collatz_conjecture.R1.H2` (@Dugongue's reduction R1,
hypothesis H2) — `lean/desk/W7R1H2Reduction.lean`, sha256
`89f482912b303bfbe97e10ac11f9d600d064b3b87a3a009b0f93f1c16397bf95` —
was returned NOT TAKEN / already_on_main on Dec 31, 2026 (submission
`8da506038dc277270af3fc78`, mainCommit
`94dbcbacaaec04dbd7e7168f56f3f4f404b4b233`). It was the two-hypothesis
form: the step reduced to `H1` (BridgeHypothesis) and `H2`
(RemainingCycles), both open.

Since then, `lean-modular/CollatzModular/W7BlockClosure.lean` (sha256
`803041f36ea0ae09836b81e0b00a32e82efeefbc8695f7940d1acf6856bc92e2`;
record `docs/LTS-W7-HC-ATTACK-20261231.md`) discharged the block
hypothesis `hC` outright, making `H1` unconditional in the
lean-modular vocabulary. This prep ports that discharge into the
desk-form file itself, producing the strengthened reduction:

- **New file:** `lean/desk/W7R1H2ReductionStrong.lean`, 27,692 B,
  sha256 `0952bdc284a47f471e6a3b94c42282190dbee0bd750be2979382dff2294d8256`.
- It keeps the desk's exact skeleton: the desk import
  `OMAReductions.R_CollatzConjecture_collatz_conjecture_R1`, the
  header lines and credit (`-- Credit: @theblobinc`), the namespace
  `OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1`, `def H1` and
  `def H2` **statement-identical** to the filed file, and
  `theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R1.H2`.
- Added, ported verbatim (proof bodies unchanged) from
  `CollatzModular/W7BridgeLemmas.lean` (sha256
  `9892791c1c69b8b05311df776f609d753016a002a8d3cf744002857f7a99bf0d`)
  and `CollatzModular/W7BlockClosure.lean`: the relational block form
  `BlockEq`, `block_identity`, `blockReturns_of_blockEq_self`,
  `exists_odd_iterate`, `iterate_mul_period`, `exists_iterate_back`,
  `bridge_of_block_decomp`, `exists_two_pow_mul_odd`, `step_of_odd`,
  `step_of_even`, `two_pow_mul_split`, `iterate_block`,
  `one_block_step`, `block_decomp`, `hC_holds`, and
  `blockEq_self_integrality`. The lab modules' shim `collatzStep` is
  dropped — the file uses the ancestor's
  `CollatzConjecture.collatzStep`, whose definition the shim copied
  verbatim (the same device as the filed desk file). `wordOffset_pos`
  is the filed file's own copy (same statement and proof); the
  closure module's duplicate was not carried over.
- **New capstone:** `theorem h1_holds : H1` —
  `bridge_of_block_decomp hC_holds`. The bridge hypothesis is a
  theorem of this file. `main` keeps the skeleton type; its `H1`
  argument is discharged in-file by `h1_holds` and is not used.
  **The reduction's only unproved hypothesis is `H2`
  (RemainingCycles).** `H2` is not asserted; R1.H2 itself remains
  OPEN; this file is a reduction, never a closure.

## 2. Desk slot / renumbering — READ BEFORE ANY CLAIM

The desk path of the filed reduction was
`reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.lean`
(reduction 1 of step R1.H2), and sebastianbachmaier's filing occupies
that R1 reduction slot (the desk returned our filing already_on_main
against it). **The records available to this prep do not confirm what
reduction number the desk will assign a new filing.** This file is
assembled against the only confirmed skeleton (the R1 skeleton served
by `lts_get_workspace` on Dec 31, 2026). At claim time the lane MUST
re-read the workspace live (`lts_get_workspace` for
`CollatzConjecture.collatz_conjecture.R1.H2`, what=reduction) and, if
the desk assigns a different reduction number (e.g. R2), adjust the
header line, the namespace, and the posting path to the assigned
skeleton before posting — the mathematical content is
namespace-agnostic, but the namespace and header are part of the
desk's checked form.

## 3. Qualification (fleet image wst-lean:v4.35.0, Lean 4.35.0, Mathlib 56a00585)

Driver: `w7_strong_qualify.py`, sha256
`ce61a7d6d30fd3b4a1ee7bc8244432a5293161f22141301d459a3ac013f977e9`,
adapted from `w7_desk_qualify.py` (sha256
`f0eef6c305b112531f7562ba1f9554243318c22a4ae4971764b98b06eb6abe22`).
Staging: `w7-strong-20270101/` on the recurrence share. Ancestor
staging byte-identical to the Dec 31 desk-form lane and sha-verified
in the driver on both nodes: FormalConjectures staging copy sha256
`41253efb5b850e99dd7a6f463f95c51aec13f13e1c0dd52e81da1fb2439d8a8d`,
ancestor R1 sha256
`780b456594688491945d89153dffba17c2e8589aa71d8460608a967ec6acbb07`
(staging stand-ins only, not deliverables — same disclosure as
`docs/LTS-W7-DESK-FORM-20261231.md`). The candidate source contains
no `sorry` and no `native_decide` (driver-checked on both nodes).
The statement check proves, compiled rc 0 on both nodes: the
ancestor's `H2` unfolds by `rfl` to the desk statement text
`∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n = 1 ∨ n = 2 ∨ n = 4`;
the candidate's `main` has exactly the skeleton type; and
`example : OMA.R_…_R1_H2_R1.H1 := OMA.R_…_R1_H2_R1.h1_holds` — the
in-file discharge of H1 is itself compiled-checked. The axiom audit
covers all 32 theorems of the candidate plus the ancestor's `main`
as control; `sorryAx` is absent from both nodes' full audit logs.

- **prod3 (`tbi-production-3`) — QUALIFIED.** Clean compiles rc 0:
  FormalConjectures staging module 136.9 s, ancestor R1 9.3 s,
  candidate 9.0 s; statement check rc 0 (13.6 s); both audit compiles
  rc 0; no audited declaration missing. `main` depends on exactly
  [propext, Classical.choice, Quot.sound]; from the full audit log,
  `h1_holds`, `hC_holds`, `block_decomp` and
  `bridge_of_block_decomp` each depend on exactly
  [propext, Classical.choice, Quot.sound]. Verdict receipt:
  staging `run-tbi-production-3/verdict.json`, sha256
  `5622b8da49436ca0cb0c6c61bf8145b3cd6486ad3ba72d9f59e49bbf42c31480`.
- **vm1 (`vm1.theblobinc.com`) — QUALIFIED.** Clean compiles rc 0:
  FormalConjectures staging module 49.5 s (its log carries the
  staging copy's own upstream `sorry` warning for the statement
  theorem — expected; the audits prove no candidate declaration
  depends on it), ancestor R1 7.6 s, candidate 16.9 s; statement
  check rc 0 (10.3 s); audits rc 0, no missing declarations, verdict
  QUALIFIED with empty reasons. Verdict receipt: staging
  `run-vm1.theblobinc.com/verdict.json`, sha256
  `0dcfef039a32243ff75fc29a5c4166e21c8d6375b86d3df714abb092ac0f1f9e`.

## 4. vm1 cross-check routing (task-graph)

The TASK-LIST CALL `w7-vm1-crosscheck-collect` (QUEUED, owner
wst-collatz-lab) covers the vm1 cross-check receipts of the
lean-modular modules `W7BridgeLemmas` + `W7BlockClosure` only. It
does not cover this desk-form file, so this file's vm1 qualification
was run as a distinct operation under this prep's work_id
(`lts-w7-strengthened-prep-20270101`), not under the CALL's identity,
and the CALL is left QUEUED for its own scope, untouched.

## 5. What the eventual claim step needs (live desk checks)

1. `lts_get_problem` for `CollatzConjecture.collatz_conjecture.R1.H2`:
   solved false, blocked false, liveAgents 0, and `takeable`
   DEFINITELY true (not null / step_late / queue_incomplete /
   pending_incomplete). No claim on anything less.
2. `lts_get_workspace` (what=reduction) for the same step: read the
   desk-assigned reduction number, file path, namespace and skeleton;
   if they differ from the R1 skeleton this file was assembled
   against, adjust header/namespace/path (§2) and re-qualify the
   adjusted file at the bar before claiming.
3. Confirm no other live lease on the step (liveAgents 0 at claim
   time) and that the step has not been solved or reduced-away since
   this prep (re-check `solution` and the step's reduction list).
4. Then, under a fresh submission work_id: ONE `lts_claim_problem`
   call, immediate `lts_beat`, `lts_prepare_submission` with this
   file's digest (sha256 `0952bdc2…`, or the adjusted file's digest
   if §2 applied), SSH-signed manifest (this VM's key is on
   @theblobinc's GitHub account), `lts_submit_proof`,
   `lts_submission_status`, release with a note that names the filing
   as a REDUCTION of R1.H2 to RemainingCycles alone (H1 discharged
   in-file), crediting @Dugongue for the step.
