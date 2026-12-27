import Lean

namespace WeightedGeometricSynthesis

theorem joint_minimum (functional geometric : Nat → Prop) (m : Nat)
    (f : functional m) (g : geometric m)
    (excluded : ∀ k, k < m → ¬ (functional k ∧ geometric k)) :
    (functional m ∧ geometric m) ∧
      ∀ k, (functional k ∧ geometric k) → m ≤ k := by
  refine ⟨⟨f,g⟩, ?_⟩
  intro k h
  exact Nat.le_of_not_gt (fun hn => excluded k hn h)

theorem geometry_can_exclude_functional
    (f g : Prop) (_hf : f) (ng : ¬ g) : ¬ (f ∧ g) :=
  fun h => ng h.2

theorem shared_gain_compatible (g : Int) (h : 2*g=1+1) :
    g=1 := by omega

end WeightedGeometricSynthesis
