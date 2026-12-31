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
import SieveStep8192T19ShardA
import SieveStep8192T19ShardB

namespace CollatzSieve8192

/-- The full t = 19 tranche: the 60 classes of @Twalways's 145-class
    mod-8192 eliminated list whose least contraction witness is t = 19
    (e = 12, o = 7). Assembled from shards A and B. -/
def residuesT19 : List Nat := residuesT19A ++ residuesT19B

/-- W2b headline lemma: every residue class in the t = 19 tranche of the
    mod-8192 sieve contracts within 21 steps (`e <= 13` and `3 ^ o < 2 ^ e`)
    in the exact sense of @Twalways's H1. Proved by kernel decision,
    factored into the two shard certificates. -/
theorem sieve_step_8192_t19 :
    ∀ r : Nat, r ∈ residuesT19 → ContractsWithin21 r := by
  intro r hr
  have hr' : r ∈ residuesT19A ∨ r ∈ residuesT19B :=
    List.mem_append.mp hr
  cases hr' with
  | inl h => exact sieve_step_8192_t19_shardA r h
  | inr h => exact sieve_step_8192_t19_shardB r h

#print axioms sieve_step_8192_t19

end CollatzSieve8192
