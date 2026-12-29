import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Tactic.Abel

/-! Draft: rank of actual integral evaluations implies lifting modulo p.
The geometry must provide the free lattice A, its reduction V=A/pA,
the cycle subgroup L and the evaluation linear map. The finite matrix
rank is a hypothesis, not an axiom or a kernel-verified determinant.
No Mathlib compile receipt yet. -/
namespace WST.Hodge.EvaluationRankBridge

variable {K V W A : Type*}
  [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
  [AddCommGroup W] [Module K W] [AddCommGroup A]

theorem full_of_mapped_rank (S : Submodule K V) (e : V →ₗ[K] W)
    (h : Module.finrank K V ≤ Module.finrank K ↥(S.map e)) :
    S = ⊤ := by
  apply Submodule.eq_top_of_finrank_eq
  apply le_antisymm
  · exact LinearMap.finrank_le_finrank_of_injective S.subtype_injective
  · exact h.trans (Submodule.finrank_map_le e S)

theorem lift_of_full_rank (L : AddSubgroup A) (p : ℕ)
    (reduce : A →+ V) (S : Submodule K V) (e : V →ₗ[K] W)
    (realize : ∀ v ∈ S, ∃ l ∈ L, reduce l = v)
    (kernel : ∀ x : A, reduce x = 0 → ∃ y : A, x = p • y)
    (rank : Module.finrank K V ≤ Module.finrank K ↥(S.map e)) :
    ∀ x : A, ∃ y : A, x - p • y ∈ L := by
  intro x
  have hs : S = ⊤ := full_of_mapped_rank S e rank
  have hx : reduce x ∈ S := by rw [hs]; exact Submodule.mem_top
  obtain ⟨l,hl,hred⟩ := realize (reduce x) hx
  have hzero : reduce (x-l) = 0 := by rw [map_sub, hred, sub_self]
  obtain ⟨y,hy⟩ := kernel (x-l) hzero
  refine ⟨y, ?_⟩
  have heq : x - p • y = l := by rw [← hy]; abel
  rwa [heq]

#print axioms full_of_mapped_rank
#print axioms lift_of_full_rank
end WST.Hodge.EvaluationRankBridge
