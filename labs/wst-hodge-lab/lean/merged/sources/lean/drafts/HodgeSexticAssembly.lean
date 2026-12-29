import HodgeCycleClassBridge
import HodgeEvaluationRankBridge

/-! Single explicit arithmetic endpoint with the improved annihilator.
The supplied V₂,V₃ must actually be A/2A,A/3A. The two modular ranks must
come from the geometric integral evaluation matrix, not arbitrary spaces.
A is the integral Hodge lattice and C the group of genuine cycles only
after geometry has supplied those identifications. -/
namespace WST.Hodge.SexticAssembly
open WST.Hodge.CycleClassBridge WST.Hodge.EvaluationRankBridge

variable {C A V₂ V₃ W₂ W₃ : Type*}
 [AddCommGroup C] [AddCommGroup A]
 [AddCommGroup V₂] [Module (ZMod 2) V₂] [FiniteDimensional (ZMod 2) V₂]
 [AddCommGroup V₃] [Module (ZMod 3) V₃] [FiniteDimensional (ZMod 3) V₃]
 [AddCommGroup W₂] [Module (ZMod 2) W₂]
 [AddCommGroup W₃] [Module (ZMod 3) W₃]

theorem numeric_annihilator : (2^10*3^9 : ℕ) = 20155392 := by decide

theorem sextic_chow_spanning
    (R : AddSubgroup C) (cl : C →+ A) (relations : trivialOnRelations R cl)
    (r₂ : A →+ V₂) (r₃ : A →+ V₃)
    (S₂ : Submodule (ZMod 2) V₂) (S₃ : Submodule (ZMod 3) V₃)
    (e₂ : V₂ →ₗ[ZMod 2] W₂) (e₃ : V₃ →ₗ[ZMod 3] W₃)
    (dim₂ : Module.finrank (ZMod 2) V₂ = 1752)
    (dim₃ : Module.finrank (ZMod 3) V₃ = 1752)
    (rank₂ : 1752 ≤ Module.finrank (ZMod 2) ↥(S₂.map e₂))
    (rank₃ : 1752 ≤ Module.finrank (ZMod 3) ↥(S₃.map e₃))
    (represent₂ : ∀ v ∈ S₂, ∃ c : C, r₂ (cl c) = v)
    (represent₃ : ∀ v ∈ S₃, ∃ c : C, r₃ (cl c) = v)
    (kernel₂ : ∀ x : A, r₂ x = 0 → ∃ y : A, x = (2:ℕ) • y)
    (kernel₃ : ∀ x : A, r₃ x = 0 → ∃ y : A, x = (3:ℕ) • y)
    (annihilator : ∀ x : A, ∃ c : C, cl c = (20155392:ℕ) • x) :
    Function.Surjective (descend R cl relations) := by
  have top₂ : S₂ = ⊤ := full_of_mapped_rank S₂ e₂ (by rwa [dim₂])
  have top₃ : S₃ = ⊤ := full_of_mapped_rank S₃ e₃ (by rwa [dim₃])
  apply final_chow_surjection R cl relations 10 9
  · simpa only [numeric_annihilator] using annihilator
  · intro x
    obtain ⟨c,hc⟩ := represent₂ (r₂ x) (by rw [top₂]; exact Submodule.mem_top)
    have hk : r₂ (x - cl c) = 0 := by rw [map_sub,hc,sub_self]
    obtain ⟨y,hy⟩ := kernel₂ _ hk
    exact ⟨c,y,by rw [← hy]; abel⟩
  · intro x
    obtain ⟨c,hc⟩ := represent₃ (r₃ x) (by rw [top₃]; exact Submodule.mem_top)
    have hk : r₃ (x - cl c) = 0 := by rw [map_sub,hc,sub_self]
    obtain ⟨y,hy⟩ := kernel₃ _ hk
    exact ⟨c,y,by rw [← hy]; abel⟩

#print axioms numeric_annihilator
#print axioms sextic_chow_spanning
end WST.Hodge.SexticAssembly
