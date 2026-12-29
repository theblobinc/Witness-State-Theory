import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex

/-! Direct categorical converse to positive-degree chain exactness:
every actual cycle is a boundary, hence the actual homology quotient
map vanishes and its target is zero. No explicit quotient re-elaboration. -/
namespace WST.Hodge.AugmentedMiddleAcyclic
open CategoryTheory Limits
noncomputable section
universe u

theorem isZero_of_middleExact (C : ChainComplex (ModuleCat.{u} ℤ) ℕ) (k : ℕ)
    (h : ∀ x : C.X (k+1), C.d (k+1) k x = 0 →
      ∃ y : C.X (k+2), C.d (k+2) (k+1) y = x) :
    IsZero (C.homology (k+1)) := by
  have hpi : C.homologyπ (k+1) = 0 := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    change C.homologyπ (k+1) z = 0
    have hcycle : C.d (k+1) k (C.iCycles (k+1) z) = 0 :=
      congrArg (fun g : C.cycles (k+1) ⟶ C.X k => g z) (C.iCycles_d (k+1) k)
    obtain ⟨y,hy⟩ := h _ hcycle
    have hcyc : C.toCycles (k+2) (k+1) y = z := by
      apply (ModuleCat.mono_iff_injective (C.iCycles (k+1))).mp inferInstance
      have hh := congrArg (fun g : C.X (k+2) ⟶ C.X (k+1) => g y)
        (C.toCycles_i (k+2) (k+1))
      exact hh.trans hy
    rw [← hcyc]
    exact congrArg (fun g : C.X (k+2) ⟶ C.homology (k+1) => g y)
      (C.toCycles_comp_homologyπ (k+2) (k+1))
  apply (IsZero.iff_id_eq_zero _).mpr
  apply (cancel_epi (C.homologyπ (k+1))).mp
  rw [hpi]
  simp

#print axioms isZero_of_middleExact
end
end WST.Hodge.AugmentedMiddleAcyclic
