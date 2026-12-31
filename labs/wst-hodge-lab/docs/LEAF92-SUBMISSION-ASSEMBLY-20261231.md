# Leaf-92 submission assembly — Dec 31, 2026

- Work_id: `fermat114-leaf92-assembly-20261231`
- Lane: assemble the leaf-92 submission file in the desk's exact form and
  build its qualification pipeline, so that when the algebraic
  realization lands, qualification is a single run.
- **Nothing was submitted and nothing was claimed.** The desk is paused;
  this lane prepares only.

## 1. The step and its exact statement

Leaf 92 is step `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1` of the
LeftToSolve wp-hodge-conjecture tree: hypothesis H1 of reduction
`wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1` ("Detecting a rational Hodge
period by finite linear systems"; H1 is "Failure of exactness in a finite
linear system at arbitrary accuracy").

The desk statement lives in the imported mirror at
`upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.lean`
(13,645 bytes, sha256
`10645925cbe00c8bcfe0667c5627d7f208ffde6febab72e35edfe868c994f1fc`),
where it is the definition `H1` inside namespace
`OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1` — the fully qualified
statement constant is
`OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1`. The complete
statement block (the doc comment plus the `def H1 : Prop :=` body) was
extracted mechanically from that file: 2,361 bytes, sha256
`8334f6b1f94df8b26b3e7ff68da409bfbb0aa71c0abeb7c4e64535ebd62ec69b`,
archived on the recurrence share at
`leaf92-assembly-20261231/statement/H1-statement.txt` with the check
receipts in `leaf92-assembly-20261231/statement/statement-checks.json`.

The desk's submission shape for a leaf hypothesis, read from the desk's
own accepted proof files (for example the sibling proof of hypothesis H1
of reduction `...R1.H1.R1.H3.R1`, whose solution line is
`theorem OMA.solution : OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1_H3_R1.H1`),
is a single proof file importing the parent reduction module, carrying
the step comment and credit line, and proving
`theorem OMA.solution : <the hypothesis constant>`. The statement is
referenced by constant, never re-typed — so statement identity in a
correctly shaped file is by construction, and the checks below verify
that the reference is exact.

## 2. Mechanical statement verification

Performed by `tools/leaf92_stage_bundle.py` against the mirror source
and the draft (receipts in `statement-checks.json` on the share):

- The statement constant derived mechanically from the source file
  (namespace line plus `def H1` line) is
  `OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1`.
- The type ascription of `OMA.solution` in the draft, extracted from the
  comment-stripped code, is the same string. **The diff is empty.**
- The draft does not redefine `H1` (no `def H1` in its code).
- Elaboration-level identity was additionally proved by the
  qualification driver on prod3: a check file containing
  `example : OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1 := OMA.solution`
  compiled with return code 0, so the draft's theorem inhabits exactly
  the desk's statement constant.

## 3. The draft submission file

`lean/drafts/HodgeLeaf92SubmissionDraft.lean` — 3,726 bytes, sha256
`06072800e4506d8b4d41fcfa35fce14025bda0ecaa09b73b07fa30f66cb13514`.
Marked DRAFT in its header; not submittable. Its shape:

- One import, the parent reduction module
  `OMAReductions.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1`. No further
  imports: the statement needs nothing else, and the desk's own proof
  files lead with exactly this import. (The ancestor modules carry their
  own import shapes, including the root reduction's blanket
  `import Mathlib`; those are the desk's files, staged unchanged — see
  §5 — and are not part of the submission.)
- The step comment and the credit line `-- Credit: @theblobinc`.
- A header recording the proof structure: step 1 (the profile step)
  discharged at the content level by the Pham witness and the carrier
  family, with the tree records cited
  (`docs/FERMAT-114-PHAM-SEED-TEST-20261231.md`,
  `docs/FERMAT-114-CARRIER-SEED-TEST-20261231.md`,
  `lean/HodgeLeaf92Propagation.lean`); step 2 (the realization) named as
  the single open input, admitted only under acceptance checks A1–A4 of
  `docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md`.
- One named placeholder theorem, `leaf92_realization`, whose proof is
  the draft's single `sorry` (comment-stripped code contains exactly one
  `sorry` and no `native_decide`), and
  `theorem OMA.solution : OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1 := leaf92_realization`.

**The final file must contain no `sorry` at all.** The placeholder is a
draft device only.

## 4. The qualification driver

`tools/leaf92_qualify.py` — sha256
`e3adff09fdd8b0bbcb6877f36f22ddb2a94b86c3b8b7c015d49e9b35c1fafe60`
(the draft run below used the immediately prior build,
sha256 `b14dc65fb8c4bae0a170f9b551b21121ed2a726ea2f3995adde0d631bf94f1eb`,
which differs only in one cosmetic log-flag string match; no verdict
logic changed). Given a candidate file, the driver:

1. stages the five ancestor modules (the root statements module and the
   four reductions of leaf 92's chain) from the pristine mirror files,
   verifying each sha256 against the values recorded in the driver —
   a moved mirror fails the run loudly;
2. compiles the chain and then the candidate, in topological order, in
   the podman image `wst-lean:v4.35.0` (Lean 4.35.0, Mathlib 56a00585)
   on the node it runs on;
3. audits every theorem in the candidate with `#print axioms`, requiring
   exactly the standard set {propext, Classical.choice, Quot.sound} and
   no `sorryAx`;
4. checks the candidate's comment-stripped code for `sorry`,
   `native_decide`, and `#`-commands (all forbidden in a submitted
   file), checks that it imports the parent reduction module, and
   checks that the `OMA.solution` ascription is exactly the desk
   statement constant;
5. proves the elaboration-level statement identity (the `example`
   check of §2);
6. writes `verdict.json` and prints QUALIFIED or NOT-QUALIFIED with
   every reason. A node without the Lean image is reported NOT-RUN with
   the reason stated — never silently skipped; if a shared image tar is
   supplied, the driver loads it and records the outcome.

Source greps run on comment-stripped code (the driver strips Lean line
and nested block comments first): a header that *discusses* `sorry` is
not a use of it. The first build of the driver grepped raw text and
would have failed a correct final file on its own header wording; that
defect was found by the draft run's staging checks and fixed before the
pipeline proof run.

## 5. Staging disclosure (the one device)

Four of the five ancestor modules are staged byte-identical to the
imported mirror (sha256: statements `6954a057…`, R3 `eb6b93f6…`,
R3.H2.R3.H1.R1 `28f736eb…`, R3.H2.R3.H1.R1.H1.R1 `10645925…` — the last
is the statement source of §1). The fifth,
`R_wp_hodge_conjecture_R3_H2_R3`, does not compile on fleet Mathlib
56a00585 as written; the driver applies the R3-chain qualification
lane's mechanical, statement-preserving patch — exactly two
`contDiff_apply` call sites (`contDiff_apply ℂ ℂ i` →
`contDiff_apply ℂ (fun _ => ℂ) i`, and `contDiff_apply ℝ ℂ (i,t)` →
`contDiff_apply ℝ (fun _ => ℂ) (i,t)`; verified by direct diff of the
mirror original against the qualification staging: two lines, both
inside proof bodies, no declaration or statement touched) — and
verifies the patched file's sha256
(`d173d7f248f67d842055b64b542c2bf1e7739e61cd1158e45ba64684d5a18e7b`)
before compiling it. The patch lives only in our local compile
environment for an ancestor module; the submission file itself contains
no patch, and the desk compiles submissions against its own repository.
This is the same class of disclosed staging device as the W1 lane's
statement shim. Removing even this device is the r3chainfix lane's port
work, already in flight.

A first driver run also exposed and fixed a driver defect of its own:
`lean -o` does not create parent directories for module-path oleans, so
the statements module's olean write failed (return code 1, no olean);
the driver now creates the build subdirectories first. The failed run's
receipts are preserved at `leaf92-assembly-20261231/run-prod3/`.

## 6. The draft run — pipeline proof (prod3)

Executed on prod3 (`tbi-production-3`) against the draft of §3, bundle
at `leaf92-assembly-20261231/run-prod3b/` (verdict.json, per-module
logs). Results:

- All five ancestors and the candidate compiled with return code 0.
- The candidate's compile log contains exactly one warning and no
  errors: `declaration uses 'sorry'` at the placeholder.
- The axiom audit compiled with return code 0. Both theorems audit to
  {propext, Classical.choice, Quot.sound, sorryAx} — `sorryAx` enters
  only through the placeholder, exactly as designed.
- The statement-identity check compiled with return code 0.
- **Verdict: NOT-QUALIFIED, with exactly three reasons, all of them the
  placeholder:** the source `sorry`, and `sorryAx` on
  `leaf92_realization` and on `OMA.solution`. No other reason appeared.
  The pipeline is therefore proven end to end: when the placeholder is
  replaced by a real proof, the same run returns QUALIFIED if and only
  if the file is clean at the desk bar.

## 7. The vm1 leg — launched, in flight behind the node's podman queue

The same driver run was launched on vm1 (workdir
`leaf92-assembly-20261231/run-vm1c/`). The Lean image is present on vm1:
a direct `podman image exists docker.io/library/wst-lean:v4.35.0` check
returned return code 0 during this lane (the image reached vm1 from the
shared tar `/srv/xavi-recurrence-vm1-prepare/wst-lean-v4.35.0.tar`).
The run itself is nevertheless still in flight at the time of this
record: vm1's podman storage is serialized behind a queue of concurrent
`podman load` processes from several lanes (loads from the Dec 30
r2qual/r1qual/r3qual-wave1 stagings are still holding the queue), and
the driver's own load call is waiting behind them; no module compile
has started on vm1 yet, so there is no vm1 verdict to record. Two
earlier vm1 attempts by this lane (workdirs `run-vm1/`, `run-vm1b/`)
stalled at the same queue and were stopped by the lane; their orphaned
load children were killed by the lane. The vm1c process (driver pid
403400 at last check) remains launched and will write
`run-vm1c/verdict.json` when the queue drains; collecting that verdict
is the one outstanding receipt of this lane, and it changes nothing
about §6: the prod3 run already proves the pipeline end to end, and the
final qualification of §8 requires a fresh driver run against the final
file on both nodes in any case.

## 8. The remaining step, stated once

When the realization lane lands an algebraic cycle meeting acceptance
checks A1–A4, replace the proof of `leaf92_realization` in
`lean/drafts/HodgeLeaf92SubmissionDraft.lean` with the real
construction (the `sorry` disappears and nothing else in the file
changes), copy the file to the desk's proof path
`proofs/wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1.lean`, and run
`tools/leaf92_qualify.py` against it on prod3 and on vm1: a QUALIFIED
verdict from the driver is the submission-ready receipt, after which
the ordinary desk discipline (lease under the held work identity when
the desk reopens, one claim, heartbeat, one pull request) is a separate
lane's work — this lane submits nothing.

## 9. Scope correction — the placeholder is the universal proposition (Dec 31, 2026)

This section corrects the framing of §8 of this record, and of the
parallel wording in this lab's STATE.md pointer for this assembly,
following the peer session's scope correction delivered to
Muse by coordination handoff 228479 on Dec 31, 2026 and relayed by
Hugh. The correction was verified against the landed draft itself:
lines 68–73 of `lean/drafts/HodgeLeaf92SubmissionDraft.lean` read
`theorem leaf92_realization : OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1 := by sorry`,
with `OMA.solution` defined as that same constant.

The placeholder's type is the entire universal leaf-92 proposition.
The constant `OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1` is
hypothesis H1 of the reduction
`wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1` itself, a statement
quantified over every smooth projective variety in the reduction's
scope; it is not a statement about the Fermat fourfold alone. It
follows that realizing the Fermat-114 seed does not, by itself,
establish the placeholder: the algebraic join seed on the Fermat
fourfold X^4_114, admitted under acceptance checks A1–A4 of
`docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md`, is one input toward
the placeholder's content, not the whole of it.

The open obligations standing between the present draft and a proof
of `leaf92_realization` are therefore three, and they are recorded
here as the named remaining content of leaf 92: first, the Fermat-114
algebraic join seed realization, an algebraic cycle on the Fermat
fourfold whose signed profile meets the step-1 seed data under
acceptance checks A1–A4; second, a universal proper-support theorem,
carrying the seed-level construction to the arbitrary smooth
projective varieties that the universal proposition ranges over; and
third, the formalized implication from the first two obligations to
the universal statement H1, assembled inside the desk's reduction
framework. Section 8's instruction — replace the placeholder's proof
when the realization lands — understates the remaining step and is
superseded by this section: replacing the proof requires all three
obligations, not the first alone, and the final file reaches the desk
bar only when the placeholder's proof discharges the universal
proposition with no `sorry` remaining.

Nothing about the machinery changes under this correction. The
qualification driver's verdict on the draft stands exactly as
recorded in §6: NOT-QUALIFIED, with the placeholder as the sole
reason. What has changed is the recorded understanding of the
placeholder's content, and with it the honest distance between the
completed submission infrastructure and the completed mathematics:
the infrastructure is finished, and the universal proposition it
carries remains open on the three obligations named above. The draft
Lean file itself is not edited by this correction; its single marked
placeholder is correct as machinery, and only the records' framing of
what that placeholder contains has changed.
