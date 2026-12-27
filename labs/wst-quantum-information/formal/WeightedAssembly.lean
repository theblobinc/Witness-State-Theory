import Lean

namespace WeightedAssembly

-- Abstract equivalence-class map; decoded arithmetic for the counts.
theorem transitive_identification {A B : Type} (q : A → B)
    (u v w : A) (h : q u = q v) (k : q v = q w) : q u = q w :=
  h.trans k

theorem local_injection_prevents_collapse {A B : Type}
    (q : A → B) (injective : ∀ u v : A, q u = q v → u = v)
    (u v : A) (distinct : u ≠ v) : q u ≠ q v := by
  intro h
  exact distinct (injective u v h)

theorem three_tetrahedra_counts :
    (12 : Nat) - 6 = 6 ∧ (18 : Nat) - 6 = 12 ∧
    (12 : Nat) - 2 = 10 ∧ (12 : Nat) - 4 = 8 := by decide

end WeightedAssembly
