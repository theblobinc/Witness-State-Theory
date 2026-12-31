# W7 — desk-form reduction file assembled and qualified in the desk's exact skeleton form

work_id: lts-w7-submit-20261231 (preparation lane; same identity as the
submission lane, whose attempt record is
`docs/LTS-W7-SUBMIT-ATTEMPT-20261231.md`, sha `2cd23808…`)
Date: Dec 31, 2026. Lab: WST Collatz lab (`labs/wst-collatz-lab/`).
MIT, (c) Us / TBI.

## What this lane did

The submission lane stopped correctly at the takeability check (the
desk's step `CollatzConjecture.collatz_conjecture.R1.H2` still showed
`takeable: null` / `step_late`; the accepted-proof list is stale). This
preparation lane closed the one gap that lane identified — the qualified
W7 package existed only as two standalone lab modules staging
`collatzStep` as a shim — so that the moment takeability resolves,
claiming and posting is a single step. **Nothing was claimed or posted
by this lane.**

## The desk-form file

`lean/desk/W7R1H2Reduction.lean`, sha256
`89f482912b303bfbe97e10ac11f9d600d064b3b87a3a009b0f93f1c16397bf95`,
is the exact content for the desk path
`reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.lean`, in the
desk's skeleton form verbatim:

```
import OMAReductions.R_CollatzConjecture_collatz_conjecture_R1

-- Reduction CollatzConjecture.collatz_conjecture.R1.H2.R1 of step CollatzConjecture.collatz_conjecture.R1.H2
-- Credit: @theblobinc

namespace OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1
...
end OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1
```

Assembly mapping (statement-preserving throughout; every proof body is
carried over verbatim from the qualified modules
`lean/CollatzCycleAllOnes.lean`, sha `2ccfb6b1…`, and
`lean/CollatzCycleBlockReduction.lean`, sha `13cbdad2…`):

- `H1` := the body of `BridgeHypothesis`; `H2` := the body of
  `RemainingCycles`; `main` := `h2_of_bridge_and_remaining`, its target
  restated against the desk's own constant
  `OMA.R_CollatzConjecture_collatz_conjecture_R1.H2`.
- The supporting definitions and theorems of both modules are carried
  over in full (`wordOffset`, `BlockReturns`, `accStep` and the
  all-ones obstruction chain, `wordOffset_pos`,
  `blockReturns_fixed_point`, `allOnes_not_blockReturns`, the three
  concrete step values, the trivial-cycle iterate lemmas,
  `replicate_of_all_eq_one`), inside the desk namespace, with
  `open CollatzConjecture` exactly as the ancestor reduction itself
  does.
- Dropped, by construction: the lab modules' own `collatzStep` shim
  (the desk file uses the ancestor's `CollatzConjecture.collatzStep`,
  whose definition the shim copied verbatim) and the lab's local `H2`
  definition (the desk target is the ancestor's `H2` constant itself).
  The all-ones branch is discharged inside the proof of `main` by
  `allOnes_not_blockReturns`, not assumed.
- The candidate source contains no `sorry` and no `native_decide`
  (driver-checked).

## Staging disclosures (compile environment only; the submitted file is untouched)

Following the leaf-92 staging precedent, the desk import was made to
resolve in our compile environment by staging the desk's own ancestor
modules; the candidate file itself contains no shim and no patch.

- `OMAReductions/R_CollatzConjecture_collatz_conjecture_R1.lean`:
  byte-identical copy of the tree mirror file
  `labs/wst-arithmetic-synthesis-lab/l2s-corpus/oma-collatz/reductions/CollatzConjecture.collatz_conjecture.R1.lean`,
  sha256 `780b456594688491945d89153dffba17c2e8589aa71d8460608a967ec6acbb07`.
- `FormalConjectures/Wikipedia/CollatzConjecture.lean` (the ancestor's
  import): the W6 lane's staging copy of the statement module, sha256
  `41253efb5b850e99dd7a6f463f95c51aec13f13e1c0dd52e81da1fb2439d8a8d`,
  reused byte-identical. It is a staging stand-in, not a deliverable:
  the fleet image carries Mathlib only, and the copy's `import Mathlib`
  stands in for the FormalConjectures project's own import environment
  — the same device under which @Twalways's R2 compiled verbatim in
  work item W6. Its one `sorry` is the upstream statement theorem's own;
  the audits below prove no audited declaration depends on it (the
  ancestor's `main`, audited as a control, depends only on the standard
  axioms).

Staging area: `w7-desk-20261231/` on the recurrence share (ancestors,
candidate, driver `w7_desk_qualify.py` sha `f0eef6c3…`, per-node run
folders with logs and verdicts).

## Qualification receipts — QUALIFIED on two nodes

Fleet image `wst-lean:v4.35.0` (Lean 4.35.0, Mathlib 56a00585).

**vm1** (`run-vm1.theblobinc.com/verdict.json`, single clean run):
FormalConjectures staging module rc 0; ancestor R1 rc 0; candidate rc 0;
statement check rc 0; ancestor audit rc 0; candidate audit rc 0;
verdict QUALIFIED.

**prod3** (`run-tbi-production-3/verdict.json`): verdict QUALIFIED.
The genuine rc 0 compiles were spread over the driver's runs against
byte-identical staged sources — the staging module and the ancestor in
the first run, the candidate in the third — with the final run
re-verifying the staged shas, compiling the statement check (123 s,
rc 0) and both audits (rc 0) against the cached oleans. Two candidate
compiles were lost to the node's condition, not to the file: one podman
run was orphaned when its driver was killed under prod3 memory pressure
(the stale container was removed), and one was OOM-killed (rc 137);
the same file then compiled rc 0 on prod3 and, independently and in a
single run, on vm1.

**Statement check** (compiled, rc 0 on both nodes): the ancestor's `H2`
constant unfolds by `rfl` to the desk statement text
`∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n = 1 ∨ n = 2 ∨ n = 4`,
and the candidate's `main` has exactly the skeleton type
`H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R1.H2`.

**Axiom audit** (candidate, all sixteen theorems; identical on both
nodes, and identical per-declaration to the lab modules' own audit):
`accStep_eq`, `onesIter_identity`, `ones_prefix_dvd` depend on
{propext, Quot.sound}; `replicate_of_all_eq_one` depends on no axioms;
`no_allOnes_periodic`, `no_allOnes_realizer`, `wordOffset_pos`,
`blockReturns_fixed_point`, `allOnes_not_blockReturns`, `step_one`,
`step_four`, `step_two`, `iterate_one_mem`, `iterate_four_mem`,
`iterate_two_mem`, and `main` depend on exactly
{propext, Classical.choice, Quot.sound}. `sorryAx` is absent
throughout. Control: the ancestor's
`OMA.R_CollatzConjecture_collatz_conjecture_R1.main` depends on exactly
{propext, Classical.choice, Quot.sound}.

## Status

**The W7 reduction is now SUBMISSION-READY in desk form.** The single
remaining step is the submission lane's, under this same work_id, when
the step's `takeable` resolves to a definite true: claim the step with
one call, keep the heartbeat discipline, and post
`lean/desk/W7R1H2Reduction.lean` at the desk path
`reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.lean` with the
credit line `-- Credit: @theblobinc`, described as what it is — a
reduction of R1.H2 to the two named hypotheses `H1` (bridge) and `H2`
(remaining cycles), both still open. R1.H2 itself remains OPEN; this
file does not close it. Credit for the step and its reduction tree
stays with @Dugongue.
