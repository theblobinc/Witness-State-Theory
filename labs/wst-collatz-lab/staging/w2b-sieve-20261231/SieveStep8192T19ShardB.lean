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
import SieveStep8192Base

namespace CollatzSieve8192

/-- Shard B of the t = 19 tranche of @Twalways's 145-class mod-8192
    eliminated list: 30 residue classes. -/
def residuesT19B : List Nat := [4327, 4479, 4559, 4711, 4975, 5031, 5115, 5183, 5327, 5531, 5743, 5799, 5883, 5919, 5951, 6127, 6299, 6335, 6447, 6683, 6687, 7003, 7071, 7215, 7239, 7391, 7655, 7771, 8007, 8159]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 8000000 in
private theorem certificateB : residuesT19B.Forall (fun r => ∃ t : Fin 22,
    ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 0)).card ≤ 13 ∧
    3 ^ ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 1)).card <
    2 ^ ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 0)).card) := by
  decide +kernel

/-- Every class in shard B contracts within 21 steps in the exact
    sense of @Twalways's H1. -/
theorem sieve_step_8192_t19_shardB :
    ∀ r : Nat, r ∈ residuesT19B → ContractsWithin21 r := by
  intro r hr
  obtain ⟨t, ht⟩ := (List.forall_iff_forall_mem.mp certificateB) r hr
  show ∃ t : Nat, t ≤ 21 ∧ _
  exact ⟨t.val, by have := t.isLt; omega, ht⟩

#print axioms sieve_step_8192_t19_shardB

end CollatzSieve8192
