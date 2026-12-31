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

/-- Shard A of the t = 19 tranche of @Twalways's 145-class mod-8192
    eliminated list: 30 residue classes. -/
def residuesT19A : List Nat := [231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787, 1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143, 3295, 3559, 3675, 3911, 4063]

set_option maxRecDepth 4096 in
set_option maxHeartbeats 8000000 in
private theorem certificateA : residuesT19A.Forall (fun r => ∃ t : Fin 22,
    ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 0)).card ≤ 13 ∧
    3 ^ ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 1)).card <
    2 ^ ((Finset.range t.val).filter (fun i => collatzStep^[i] r % 2 = 0)).card) := by
  decide +kernel

/-- Every class in shard A contracts within 21 steps in the exact
    sense of @Twalways's H1. -/
theorem sieve_step_8192_t19_shardA :
    ∀ r : Nat, r ∈ residuesT19A → ContractsWithin21 r := by
  intro r hr
  obtain ⟨t, ht⟩ := (List.forall_iff_forall_mem.mp certificateA) r hr
  show ∃ t : Nat, t ≤ 21 ∧ _
  exact ⟨t.val, by have := t.isLt; omega, ht⟩

#print axioms sieve_step_8192_t19_shardA

end CollatzSieve8192
