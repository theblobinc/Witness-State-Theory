# Dec31i Path.lean drift repair — Path and Witness QUALIFIED under the fleet toolchain (Dec 31, 2026)

Work_id: `hodge-dec31i-path-repair-20261231`. Subject: the two remaining
unqualified modules of the Dec31i leaf-92 CycleSamples package
(upstream PhantasticUniverse/formal-research @ `6f3578b1`, PEER CLAIM
source; upstream's theorems remain upstream's — this record covers our
toolchain port of their code, in the D1-port discipline: pristine staged
copies untouched, repairs in a separated ported area with per-file
provenance, mechanical/proof-body fixes only).

## Starting point

The Dec31i–m replays lane (`docs/REPLAYS-DEC31I-M-20261231.md`) qualified
Transport.lean and Variation.lean on the fleet image `wst-lean:v4.35.0`
(Lean 4.35.0 / Mathlib 56a00585) but Path.lean failed with exactly two
type-mismatch errors — Path.lean:47:8 (`contDiff_apply`) and
Path.lean:48:36 (`ContDiff.smul`) — and Witness.lean, which imports Path,
was blocked behind it. This lane reproduced both errors exactly (same
positions, same messages) from the pristine staged sources on prod3
before repairing anything (receipt: share staging
`dec31i-path-repair-20261231/path-pristine-output.txt`; the nine preceding
modules of the chain all rebuilt rc 0).

## Diagnosis

Both errors sit in one proof block: the `hp` have-block of `move_smooth`
(Path.lean lines 44–48), which proves `∀ m : ℕ, ContDiff ℝ m p` for the
affine interpolation `p (u : Param j) = (1 - ∑ i, u i) • y 0 + ∑ i, u i • y i.succ`,
where `Param j` is the abbreviation `Fin j → ℝ`.

Signature probe against the CURRENT Mathlib at the fleet pin (receipt:
`dec31i-path-repair-20261231/probe-output.txt`):

```
contDiff_apply : ∀ (𝕜 : Type u_1) [NontriviallyNormedField 𝕜]
  {n : WithTop ℕ∞} {ι : Type u_2} [Fintype ι] (F' : ι → Type u_3)
  [(i : ι) → NormedAddCommGroup (F' i)] [(i : ι) → NormedSpace 𝕜 (F' i)]
  (i : ι), ContDiff 𝕜 n fun f => f i
```

At this pin, `contDiff_apply`'s second explicit argument is the **Pi
family** `F' : ι → Type*`, and the lemma is stated for the dependent
evaluation map on `(i : ι) → F' i`. The upstream code, written against
its pinned Lean 4.33.1, calls `contDiff_apply ℝ ℝ i` — passing the plain
codomain type `ℝ` in the family position. Elaboration therefore left the
family a metavariable and produced the dependent evaluation function,
which cannot unify with the goal's non-dependent evaluation
`fun u : Param j => u i` over `Fin j → ℝ`. That is error 1 (47:8).

Error 2 (48:36) is the same root cause one step downstream: in
`(contDiff_apply ℝ ℝ i).smul contDiff_const`, the first factor's type was
the broken dependent-Pi one, so `ContDiff.smul` (current form:
`ContDiff 𝕜 n f → ContDiff 𝕜 n g → ContDiff 𝕜 n (f • g)` for a
scalar-valued `f` and a vector-valued `g`) could not unify against the
goal `ContDiff ℝ ↑m fun x => x i • y i.succ`. Error class for both:
**Mathlib API drift (explicit-argument change in `contDiff_apply`)** —
not a statement defect, not a missing lemma.

## Fix

Mechanical, proof-body only, in the separated ported area
(share staging `dec31i-path-repair-20261231/ported/`, with
`ported/PROVENANCE.md` carrying per-file provenance):

- `Path.lean`: both occurrences of `contDiff_apply ℝ ℝ i` (lines 47 and
  48, the only occurrences in the file) replaced by
  `contDiff_apply ℝ (fun _ => ℝ) i` — supplying the constant Pi family
  that the current signature requires, which makes the lemma's function
  exactly the intended evaluation on `Fin j → ℝ`. A line-level diff
  against the pristine file is confined to lines 47 and 48, both inside
  the `hp` proof term; every statement in the file is byte-identical.
  Original sha256 `c1b13056787762b81cd70571820e4e6ee8fde7c53a3ab5bf9a8e4a4afe394df0`;
  ported sha256 `d79d9a911bfc054f4699200b7406de1adf9eb94d2c483cdb659d7d17e90f1424`.
- `Witness.lean`: copied into the ported area **byte-identical**
  (sha256 `0afcc87109b91c381f42fa36577b73af10e608ecff0faa334cc7ce53f89b0beb`
  on both sides) — it needed no repair; it was blocked only behind Path.

No DRIFT-STOPs: nothing repaired or contemplated changes any statement's
meaning. No missing-lemma obstruction arose.

## Qualification (fleet image `wst-lean:v4.35.0`, prod3, carrier route)

- Repaired `Path.lean` compiles **rc 0** (4.5 s; only the stdSimplex
  deprecation warnings already present in the pristine modules).
- `Witness.lean` against the repaired Path compiles **rc 0** (6.1 s).
- Axiom audit (rc 0) of every theorem declared in the two files — all
  ten depend on **exactly {propext, Classical.choice, Quot.sound}**,
  sorryAx absent: Path — `move_faces`, `move_smooth`, `move_inside`,
  `period_move`; Witness — `unit_lift`, `closed_even`, `in_verts`,
  `vertex_source`, `samples_of_fine`, `finite_obstruction_of_fine`.
  (In particular `period_move`, whose in-file `#print axioms` showed
  sorryAx under the failed pristine elaboration, is clean: that was an
  artefact of the failed compile, as the replays record established.)
- Source scan of both ported files: zero `sorry` / `admit` /
  `native_decide`.

Receipts (recurrence-share staging `dec31i-path-repair-20261231/`):
`probe-results.json` (pristine chain rebuild + reproduction),
`path-pristine-output.txt`, `probe-output.txt` (signature probe),
`qual-results.json` (fix + compile + audit), `path-ported-output.txt`,
`witness-output.txt`, `audit-output.txt`, `ported/Path.lean`,
`ported/Witness.lean`, `ported/PROVENANCE.md`, drivers
`probe_driver.py` (sha256 `d1abeedcc41c3469b2149a3964c3e481f2c05462e69bb24e8537b71fe8b1c3cd`)
and `fix_driver.py` (sha256 `308d80c8e0c62014f956891021bf942d830f24d1e6794aed2f3bbfd698ced37e`).

## Effect

The Dec31i leaf-92 package is now qualified end to end under our fleet
toolchain: the seven Dec31h base modules and Transport/Variation
(qualified by the replays lane) plus Path and Witness (this lane). This
qualifies the package's *conditional* implication machinery at compile
level only — the CycleSamples antecedent remains unsupplied (see
`docs/LEAF92-EXPLICIT-TERMS-20261231.md`), and leaf 92, R3.H2, and the
root remain OPEN. Nothing here is presented as a proof of any geometric
claim, and no upstream theorem is claimed as ours.
