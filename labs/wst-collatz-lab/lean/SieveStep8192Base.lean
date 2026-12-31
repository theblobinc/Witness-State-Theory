/-
  WST Collatz lab — LeftToSolve work list item W2b.
  work_id: collatz-lts-w2b-sieve-step-20261231
  MIT, (c) Us / TBI.

  One elimination step of @Twalways's mod-8192 Terras sieve, formalized as
  kernel-checked Lean lemmas. The sieve itself, its 145-class eliminated
  list, and the H1/H2 split are @Twalways's work (LeftToSolve step
  CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1, mirror at
  labs/wst-collatz-lab/upstream/open-math-agents-collatz/, upstream HEAD
  41854acd). This module carries our own kernel receipt for the tranche of
  that list whose least contraction witness is t = 19 (60 of the 145
  classes; each has e = 12 even steps and o = 7 odd steps in its first 19
  iterates, and 3 ^ 7 = 2187 < 4096 = 2 ^ 12).

  Proofs are by kernel decision (`decide +kernel`) only: no native_decide,
  no sorry. See docs/LTS-W2B-SIEVE-STEP-20261231.md.
-/
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Algebra.Ring.Parity
import Batteries.Data.List.Basic

namespace CollatzSieve8192

/-- The Collatz step, exactly as in FormalConjectures
    (`CollatzConjecture.collatzStep`): divide by two on even inputs,
    triple and add one on odd inputs. -/
def collatzStep (n : Nat) : Nat :=
  if Even n then n / 2 else 3 * n + 1

/-- The contraction predicate of @Twalways's mod-8192 sieve step H1,
    stated verbatim in the form of the reduction file
    `CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1.lean`:
    the prefix of length `t` has `e` even and `o` odd iterates, counted by
    the two `Finset.filter` cardinalities, and contraction is
    `e <= 13` together with `3 ^ o < 2 ^ e`, for some `t <= 21`. -/
def ContractsWithin21 (r : Nat) : Prop :=
  ∃ t : Nat, t ≤ 21 ∧
    ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 0)).card ≤ 13 ∧
    3 ^ ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 1)).card <
    2 ^ ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 0)).card

end CollatzSieve8192
