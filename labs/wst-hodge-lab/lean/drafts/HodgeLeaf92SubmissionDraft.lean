/-
  DRAFT — NOT SUBMITTABLE. DO NOT SUBMIT. DO NOT CLAIM.

  HodgeLeaf92SubmissionDraft.lean — submission-shaped draft for
  LeftToSolve step `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`
  (leaf 92 of the wp-hodge-conjecture tree): hypothesis H1 of reduction
  `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1`, "Failure of exactness in a
  finite linear system at arbitrary accuracy".

  The desk statement is NOT re-typed in this file. It is the constant
  `OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1`, defined in the
  desk's own reduction module, imported below — the same shape the
  desk's accepted proof files use (e.g. the sibling proof of hypothesis
  H1 of reduction `...R1.H1.R1.H3.R1`, whose solution line reads
  `theorem OMA.solution : OMA.R_..._R1.H3.R1.H1`). Statement identity is
  therefore by construction, and is additionally verified mechanically
  in the assembly record
  `docs/LEAF92-SUBMISSION-ASSEMBLY-20261231.md`.

  Proof structure, as it will stand in the final file:

  * Step 1 — the profile step — is discharged at the content level.
    The seed class with the required nonzero z_lambda-component exists,
    by two independent families: the Pham witness c_O, with
    profile(c_O) = -(81*gamma/5) * z_lambda - gamma * q_O and pairing
    -72*gamma against z_lambda on all three exceptional orbits
    (`docs/FERMAT-114-PHAM-SEED-TEST-20261231.md`), and the carrier
    family s_19(a), pairing nonzero on all 72 exceptional characters
    (`docs/FERMAT-114-CARRIER-SEED-TEST-20261231.md`). The shell-side
    finite propagation core is formalized and kernel-qualified in
    `lean/HodgeLeaf92Propagation.lean` (see
    `docs/R3-LEAF92-HOMOLOGICAL-PROPAGATION-20261230.md`). These are
    content-level inputs in our own formalism; the shell proof below
    still has to be built from them, which is what the placeholder
    marks.

  * Step 2 — the realization — is the single open input, carried by
    the one named placeholder theorem `leaf92_realization` below: an
    algebraic cycle on the Fermat fourfold X^4_114 whose signed profile
    equals profile(c_O) (or a named nonzero multiple / Galois conjugate
    with the stated z_lambda-component), admitted only under acceptance
    checks A1–A4 of `docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md`
    (exact profile equality reproduced on both compute nodes; the
    construction's own receipts; algebraicity by construction, not by
    citation; the stated component value). The obligation is recorded
    in `docs/R3-LEAF92-GEOMETRIC-OBLIGATION-20261230.md`.

  THIS DRAFT CONTAINS ONE `sorry`, in the placeholder. The final file
  must contain none: no `sorry`, no `sorryAx` in the axiom audit of
  `OMA.solution`, no axioms beyond `propext`, `Classical.choice`,
  `Quot.sound`, and no `native_decide`. Qualification is by
  `tools/leaf92_qualify.py`; see the assembly record.
-/

import OMAReductions.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1

-- Step wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1: hypothesis H1 of reduction wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1
-- Credit: @theblobinc

/-- THE SINGLE OPEN INPUT — PLACEHOLDER, NOT A PROOF.

The realization step for leaf 92: the shell statement H1, to be proved
from an algebraic cycle realizing the step-1 seed profile, under
acceptance checks A1–A4 of
`docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md`. When the realization
lands, this placeholder's proof is replaced by the real construction
and the `sorry` disappears; nothing else in this file changes. -/
theorem leaf92_realization :
    OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1 := by
  sorry

theorem OMA.solution : OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1 :=
  leaf92_realization
