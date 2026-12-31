# Qualification verdict — claimed proof of OMA leaf R2.H3.R2.H1 — Dec 30, 2026

Run by the main-chat lane under Hugh's directive of Dec 30, 2026, 6:31 PM
("work on the open gaps and solve that"). Toolchain: fleet Lean image
`wst-lean:v4.35.0` (Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679),
compiled on prod3 via podman; no compile ran on prod4. Qualification bar:
clean build rc 0, axiom audit showing only the standard axioms
(propext, Classical.choice, Quot.sound), sorryAx absent from the audited
declaration. Staged copies and full logs live on the recurrence share at
`rhqual-20261230/` (prod3: `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/rhqual-20261230/`,
prod4: `/srv/xavi-recurrence-vm1-prepare/rhqual-20261230/`); the run's
receipts are also in this lab's `results/` folder as
`rhq-20261230-results.json`, `rhq-20261230-axaudits.json`,
`rhq-20261230-deltaproof.log`, and `rhq-20261230-omaproof-axaudit.log`.
Upstream code was staged as text and compiled for verification only; it is
Patrick Kelava's and the Open Math Agents contributors' work, never ours.

## The claim

The rationalhodge delta intake of Dec 30, 2026 (upstream commit `430114c`,
"Close OMA Wave-1 leaf R2.H3.R2.H1 + signed-cancellation liaison degree
descent") added the file `oma_proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean`
(81,012 bytes, 1,551 lines, sha256
`5ecf56f8ea8d72e280e12b0d785f1a6eb55100594436c3fb3a524d3fda714b4b`),
staged in this tree at
`upstream/rationalhodge-delta-20261230/oma_proofs__wp-hodge-conjecture.R2.H3.R2.H1.lean`
and byte-identical in the Drive zip intake. The file contains, at line 1353,
`theorem OMA.solution : OMA.R_wp_hodge_conjecture_R2_H3_R2.H1 := by`
and zero occurrences of `sorry` (grep-verified again on the staged copy in
this run). Upstream's commit message claims the leaf closed with full
cluster verification. That claim is what this run adjudicated.

## What the file actually proves — the ledger mapping

The statement proved is hypothesis H1 of the reduction node
`wp-hodge-conjecture.R2.H3.R2`, defined in
`OMAReductions/R_wp_hodge_conjecture_R2_H3_R2.lean` (line 35). In words,
H1 says that regular images of projective algebraic sets preserve the
small-support dimension bound: for any `SmallSupport m j A` and any
continuous map between the projective chart spaces that is locally
represented around every point of `A` by homogeneous polynomial tuples of
some common degree, the image `F '' A` again has `SmallSupport n j`.
The reduction's own main theorem (line 451 of the same module) is
`main : H1 → H2 → H3 → OMA.R_wp_hodge_conjecture_R2.H3`, so H1 is one of
the three hypotheses that together discharge hypothesis H3 of the parent
reduction R2. The statement is a genuine node hypothesis of the reduction
tree, not an auxiliary result.

The node name `R2.H3.R2.H1` does not occur in our 92-leaf frontier ledger
(`labs/wst-lefttosolve-lab/challenges/hodge/REMAINING-20261230.md`) for a
specific reason that this run established: at our imported Open Math
Agents HEAD `5a5887fc`, the node was already closed. The import holds an
earlier proof of the identical statement,
`proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean` (34,080 bytes, sha256
`6bc35270bc7a57bc19e91036f8f3903ab860ab6f74083e8d5194386d85bb5a81`,
credit @William7743, `theorem OMA.solution` at its line 730, zero sorry).
The reduction module itself is byte-identical in the two repositories
(sha256 `a97afe2d409eaaac4046e061462811ca7cdc559e4b85b602b167fb3d2cd62db8`
in both the Open Math Agents import and the rationalhodge import), so
both proof files target exactly the same proposition. The frontier
leaves under this reduction node in our ledger are the descendants of
its other two hypotheses (the entries under `R2.H3.R2.H2.R1…` and
`R2.H3.R2.H3.R1…`, ledger lines 1877–2066 and following), which neither
proof touches.

Consequently the delta file is a second, independent, and much larger
proof of a node that was already closed in our holdings. Qualifying it
cannot discharge any of the 92 frontier leaves, because the node is not
among them. Its value is cross-verification of an already-closed node
and a test of whether upstream's newer proof survives our toolchain.

## Qualification runs

The dependency closure of the claimed proof is small: exactly three
local modules plus the proof file itself. In topological order, with
the older import proof compiled afterwards as a control against the
same closure:

1. `OMAStatements/S_wp_hodge_conjecture.lean` — build rc 0 (21.4 s).
   Its sole theorem `main` is proved by an explicit `sorry` in the
   upstream source (the compiler warning at line 162 records this), and
   its axiom audit (27 declarations) shows
   `OMA.S_wp_hodge_conjecture.main :: [propext, sorryAx, Classical.choice, Quot.sound]`.
   This is the by-design sorry that states the conjecture itself; it is
   recorded here because the audit below must show that the proof of H1
   does not depend on it.
2. `OMAReductions/R_wp_hodge_conjecture_R2.lean` — build rc 0 (9.9 s).
   Axiom audit: 39 declarations, none depending on sorryAx.
3. `OMAReductions/R_wp_hodge_conjecture_R2_H3_R2.lean` — build rc 0
   (7.2 s). Axiom audit: 28 declarations, none depending on sorryAx.
4. The claimed delta proof (`OMAProofs/DeltaProof.lean` as staged) —
   build rc 1 (11.5 s), 30 error lines. The first genuine error is at
   line 145: `Unknown identifier coeff_zero`, and the error census is
   dominated by one family: `Unknown identifier coeff` (11 occurrences),
   `coeff_projY` (4), `coeff_zero` (1), `coeff_add` (1),
   `coeff_projY_aux` (1), with the remaining lines being downstream
   "unsolved goals" and "Function expected" cascades from those
   failures. A probe compiled against our Mathlib in the same image
   settles the cause: `MvPolynomial.coeff` is an unknown constant in
   Mathlib 56a00585, and `MvPolynomial.coeff_zero` is deprecated there
   in favour of `AddMonoidAlgebra.coeff_zero`, whose type differs —
   the MvPolynomial coefficient API this proof is written against was
   refactored onto AddMonoidAlgebra between the Mathlib commit the
   upstream files cite (`0df444a3`, per the Dec 30, 2026 usability
   verdict) and ours. The failure is therefore toolchain skew at one
   API family, not a demonstrated logical defect in the proof: every
   error traces to the removed coefficient API, and the proof's own
   second section builds its `projY` coefficient machinery directly on
   that API, so a port is a systematic translation of the coefficient
   layer rather than an import-line fix. No port was attempted in this
   run; it is recorded below as the named remaining work.
5. Control — the older import proof (`OMAProofs/OmaProof.lean` as
   staged) — build rc 0 (5.2 s) against the identical closure. Axiom
   audit: 39 declarations audited (the `ImageSupport` namespace and
   `OMA.solution`), none depending on sorryAx, and specifically
   `OMA.solution :: [propext, Classical.choice, Quot.sound]`. In
   particular the proof does not route through the statement module's
   sorry-carried `main`.

## Verdict

PARTIAL, in the following precise sense.

- The proposition `OMA.R_wp_hodge_conjecture_R2_H3_R2.H1` is
  **QUALIFIED as proved** on our fleet toolchain: the older proof
  already held in our Open Math Agents import compiles cleanly and its
  `OMA.solution` depends only on the three standard axioms, with
  sorryAx absent from every audited declaration in its closure. The
  upstream claim that this node is closed is therefore confirmed by our
  own qualification, through the import proof.
- The new delta proof file itself is **FAILED on our toolchain**
  (toolchain skew: the MvPolynomial coefficient API it uses was
  removed and refactored in Mathlib 56a00585). It is not qualified, and
  as a proof artifact it remains a lead. Nothing in its failure
  reflects on the truth of the statement, which the control proof
  establishes; the failure class is the same Mathlib-commit skew the
  Dec 30, 2026 usability verdict recorded for this corpus generally.
- No frontier leaf is discharged by this adjudication. The node was
  never one of the 92 leaves; the leaves beneath this reduction node
  belong to the H2 and H3 subtrees and remain exactly as the ledger
  records them.

Remaining work, named: a statement-preserving port of the delta proof's
coefficient layer to the AddMonoidAlgebra-based API (translating
`coeff`, `coeff_zero`, `coeff_add`, and the file's own `coeff_projY`
machinery), after which the file can be re-run through this same
closure and audit. Until that port lands, the delta proof stays
unqualified and the import proof is the qualified proof of record for
this node.
