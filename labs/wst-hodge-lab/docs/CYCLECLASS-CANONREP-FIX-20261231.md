# HodgeCycleClass canonRep_sum correction and re-qualification — Dec 31, 2026

work_id: `hodge-cycleclass-canonrep-fix-20261231`

## Authority

Hugh Armstrong, Dec 31, 2026, 12:29 AM (options widget in the main
chat): "Adopt the corrected statement — add the census hypothesis to
canonRep_sum and re-qualify the module."

## Background

`lean/HodgeCycleClass.lean` failed qualification solely because
`canonRep_sum` was FALSE as stated (counterexample:
`canonRep [4,1,1,1,1,1] = [2,5,5,5,5,5]`, sum 27 ≠ 9). The
obligation-drafts lane (docs/OBLIGATION-DRAFTS-QUALIFICATION-20261231.md)
had already repaired every other proof defect statement-preservingly on
its staging copy v3 (share `oblig-qual-20261231/src/HodgeCycleClassStaging.lean`,
sha256 `cf2c2c97a371157e2a0c906c3df3ba16e5a0b63bc43ff73bffd1b6a92f0cb8a6`),
which compiled every theorem except `canonRep_sum`. This lane started
from that staging copy, not from the tree file.

## The statement change (the ONLY statement changed)

Old statement, verbatim:

```lean
theorem canonRep_sum (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) (hl : t.length = 6) :
    (canonRep t).sum = t.sum := by
```

New statement, verbatim:

```lean
theorem canonRep_sum (t : List Nat)
    (h : ∀ a ∈ t, 1 ≤ a ∧ a ≤ 5) (hl : t.length = 6) (hs : t.sum = 18) :
    (canonRep t).sum = t.sum := by
```

Proof adjustment: one added `omega` step after `rw [hsum, hl]` in the
neg case, discharging the goal `6 * 6 - t.sum = t.sum` from `hs`. No
other statement was edited. The stale staging comment under the theorem
was rewritten as a counterexample record (comment-only change); the
three `#eval` lines are kept as regression evidence.

## Qualification (prod3, podman, docker.io/library/wst-lean:v4.35.0, Lean 4.35.0 / Mathlib 56a00585)

Corrected source: share `oblig-qual-20261231/src/HodgeCycleClassCorrected.lean`,
sha256 `beb57432bcc93362914bd55710eae7a914f5337c89cdb622116389f1fd80b9df`
(7,168 B). Compile rc 0 in 3.5 s; log
`oblig-qual-20261231/logs/HodgeCycleClassCorrected.log`, sha256
`d1c56b46319252bee4a4384fcc4fde9bc920347a55fcd77dd70a2563687688b7`
(2,481 B; warnings only — pre-existing deprecation/linter warnings from
the staging repairs). The in-file `#eval` lines print `[2, 5, 5, 5, 5, 5]`,
`27`, `9` — the counterexample record is intact.

Axiom audit (in-file `#print axioms`, plus a supplementary audit driver
for the two staging helper lemmas; `oblig-qual-20261231/logs/AuditHelpers.log`):

| Declaration | Axioms |
|---|---|
| negTuple_involutive | [propext, Quot.sound] |
| lexLe_total | [propext, Quot.sound] |
| canonRep_neg | [propext, Quot.sound] |
| canonRep_idempotent | [propext, Quot.sound] |
| canonRep_sum (corrected) | [propext, Quot.sound] |
| lexLe_antisymm (helper) | [propext, Quot.sound] |
| negTuple_sum_add (helper) | [propext, Quot.sound] |

Every declaration's axioms are within {propext, Classical.choice,
Quot.sound}; sorryAx absent everywhere; no `native_decide` occurs in the
module (grep-verified). Verdict: **HodgeCycleClass QUALIFIED** (finite
layer). The geometric Chow-to-Betti obligation remains OPEN — a compiled
finite-layer module does not discharge it.

## Landing

Tree file `lean/HodgeCycleClass.lean`:
- Pre-fix: sha256 `8da3652e23a8f09dd4a4997e1fd1ac6401ab141d45a626c45331b252387ee872` (4,174 B).
- Post-fix: sha256 `beb57432bcc93362914bd55710eae7a914f5337c89cdb622116389f1fd80b9df` (7,168 B), sha-verified on read-back.

Landing note: the first chunked write hit a transport non-completion at
chunk 6; read-back showed exactly the first 4,500 bytes landed (prefix
sha verified against the local file), and the write was resumed at
chunk 6 under the original chunk invocation ids — no chunk was
re-appended, and the final sha matches the corrected source exactly.
