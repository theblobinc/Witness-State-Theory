import Lean

namespace WeightedSparseDesign

-- Abstract finite-cardinality certificate: exhaustive exclusion below m.
theorem minimum_from_exclusion (feasible : Nat → Prop) (m : Nat)
    (witness : feasible m) (exclude : ∀ k, k < m → ¬ feasible k) :
    feasible m ∧ ∀ k, feasible k → m ≤ k := by
  refine ⟨witness, ?_⟩
  intro k h
  exact Nat.le_of_not_gt (fun hn => exclude k hn h)

theorem two_channels_required (a b : Int)
    (forward : a=1) (reverse : b=1) : a ≠ 0 ∧ b ≠ 0 := by omega

theorem support_extension (f : Nat → Prop)
    (monotone : ∀ a b, a ≤ b → f a → f b)
    (n : Nat) (noFull : ¬ f n) (k : Nat) (bound : k ≤ n) : ¬ f k := by
  intro h
  exact noFull (monotone k n bound h)

end WeightedSparseDesign
