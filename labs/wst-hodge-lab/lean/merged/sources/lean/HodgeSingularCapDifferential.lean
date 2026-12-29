import HodgeSingularAlexanderWhitney
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum
/-! Actual integral Alexander–Whitney cap differential, first concrete
dimension (p,n)=(2,4). This module uses the actual singular chain
coproduct differential, genuine singular simplex restrictions and
qualified finite face equations. No relative support comparison,
cohomological descent, or geometric Thom/Chern claim. -/
namespace WST.Hodge.SingularCapDifferential
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial
open WST.Hodge.SingularAlexanderWhitney
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000

noncomputable def boundary (T : TopCat) (n : ℕ) : Chains T (n+1) ⟶ Chains T n :=
  ((singularSet T).chainComplex Coeff).d (n+1) n

theorem boundary_generator (T : TopCat) (n : ℕ) (s : SingularSimplex T (n+1)) :
    boundary T n (generator T s) =
      ∑ i : Fin (n+2), (-1 : ℤ)^i.val • generator T (restrict T (δ i) s) := by
  change (((singularSet T).ιChainComplex (R := Coeff) s) ≫ boundary T n).hom (1 : ℤ) = _
  unfold boundary
  rw [SSet.ιChainComplex_d]
  simp only [ModuleCat.hom_sum,ModuleCat.hom_zsmul,LinearMap.sum_apply,LinearMap.smul_apply]
  rfl

theorem cap_generator (T : TopCat) (p q : ℕ) (a : Cochain T p)
    (s : SingularSimplex T (p+q)) :
    cap T p q a (generator T s) =
      a (generator T (restrict T (front p q) s)) •
        generator T (restrict T (back p q) s) := by
  have h := congrArg (fun f : Coeff ⟶ Chains T q => f (1 : ℤ))
    (cap_on_summand T p q a s)
  simpa [capSummand,generator] using h

theorem early_front (T : TopCat) (s : SingularSimplex T 4) (i : Fin 3) :
    restrict T (front 2 1) (restrict T (δ (⟨i.val,by omega⟩ : Fin 5)) s) =
      restrict T (δ (⟨i.val,by omega⟩ : Fin 4)) (restrict T (front 3 1) s) := by
  rw [restrict_comp,restrict_comp,(aw_early_2_4 i).1]

theorem early_back (T : TopCat) (s : SingularSimplex T 4) (i : Fin 3) :
    restrict T (back 2 1) (restrict T (δ (⟨i.val,by omega⟩ : Fin 5)) s) =
      restrict T (back 3 1) s := by
  rw [restrict_comp,(aw_early_2_4 i).2]

theorem late_front (T : TopCat) (s : SingularSimplex T 4) (i : Fin 2) :
    restrict T (front 2 1) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 5)) s) =
      restrict T (front 2 2) s := by
  rw [restrict_comp,(aw_late_2_4 i).1]

theorem late_back (T : TopCat) (s : SingularSimplex T 4) (i : Fin 2) :
    restrict T (back 2 1) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 5)) s) =
      restrict T (δ (⟨i.val+1,by omega⟩ : Fin 3)) (restrict T (back 2 2) s) := by
  rw [restrict_comp,restrict_comp,(aw_late_2_4 i).2]

theorem overlap_front (T : TopCat) (s : SingularSimplex T 4) :
    restrict T (δ (3 : Fin 4)) (restrict T (front 3 1) s) =
      restrict T (front 2 2) s := by
  rw [restrict_comp,aw_overlap_2_4.1]

theorem overlap_back (T : TopCat) (s : SingularSimplex T 4) :
    restrict T (δ (0 : Fin 3)) (restrict T (back 2 2) s) =
      restrict T (back 3 1) s := by
  rw [restrict_comp,aw_overlap_2_4.2]


theorem boundary_two (T : TopCat) (s : SingularSimplex T 2) :
    boundary T 1 (generator T s) =
      generator T (restrict T (δ (0 : Fin 3)) s) -
      generator T (restrict T (δ (1 : Fin 3)) s) +
      generator T (restrict T (δ (2 : Fin 3)) s) := by
  rw [boundary_generator]
  norm_num [Fin.sum_univ_succ] <;> abel

theorem boundary_three (T : TopCat) (s : SingularSimplex T 3) :
    boundary T 2 (generator T s) =
      generator T (restrict T (δ (0 : Fin 4)) s) -
      generator T (restrict T (δ (1 : Fin 4)) s) +
      generator T (restrict T (δ (2 : Fin 4)) s) -
      generator T (restrict T (δ (3 : Fin 4)) s) := by
  rw [boundary_generator]
  norm_num [Fin.sum_univ_succ] <;> abel

theorem boundary_four (T : TopCat) (s : SingularSimplex T 4) :
    boundary T 3 (generator T s) =
      generator T (restrict T (δ (0 : Fin 5)) s) -
      generator T (restrict T (δ (1 : Fin 5)) s) +
      generator T (restrict T (δ (2 : Fin 5)) s) -
      generator T (restrict T (δ (3 : Fin 5)) s) +
      generator T (restrict T (δ (4 : Fin 5)) s) := by
  rw [boundary_generator]
  norm_num [Fin.sum_univ_succ] <;> abel

theorem coboundary_eval (T : TopCat) (p : ℕ) (a : Cochain T p) (s : SingularSimplex T (p+1)) :
    (boundary T p ≫ a) (generator T s) = a (boundary T p (generator T s)) := rfl

theorem integer_cancel {M : Type} [AddCommGroup M]
    (c0 c1 c2 a0 : ℤ) (v0 v1 v2 : M) :
    c0 • v0-c1 • v0+c2 • v0-a0 • v1+a0 • v2-
      (c0-c1+c2-a0) • v0 = a0 • (v0-v1+v2) := by
  simp only [sub_smul,add_smul,smul_sub,smul_add]
  abel

-- The p=2 sign is +1; the overlap terms cancel exactly.
theorem cap_differential_generator_2_4 (T : TopCat) (a : Cochain T 2)
    (s : SingularSimplex T 4) :
    cap T 2 1 a (boundary T 3 (generator T s)) -
      cap T 3 1 (boundary T 2 ≫ a) (generator T s) =
      boundary T 1 (cap T 2 2 a (generator T s)) := by
  rw [boundary_four]
  simp only [map_add,map_sub,cap_generator,map_zsmul]
  rw [coboundary_eval T 2 a (restrict T (front 3 1) s)]
  rw [boundary_three T (restrict T (front 3 1) s)]
  simp only [map_add,map_sub]
  rw [boundary_two T (restrict T (back 2 2) s)]
  have ef0 : restrict T (front 2 1) (restrict T (δ (0 : Fin 5)) s) =
      restrict T (δ (0 : Fin 4)) (restrict T (front 3 1) s) := early_front T s (0 : Fin 3)
  have eb0 : restrict T (back 2 1) (restrict T (δ (0 : Fin 5)) s) =
      restrict T (back 3 1) s := early_back T s (0 : Fin 3)
  have ef1 : restrict T (front 2 1) (restrict T (δ (1 : Fin 5)) s) =
      restrict T (δ (1 : Fin 4)) (restrict T (front 3 1) s) := early_front T s (1 : Fin 3)
  have eb1 : restrict T (back 2 1) (restrict T (δ (1 : Fin 5)) s) =
      restrict T (back 3 1) s := early_back T s (1 : Fin 3)
  have ef2 : restrict T (front 2 1) (restrict T (δ (2 : Fin 5)) s) =
      restrict T (δ (2 : Fin 4)) (restrict T (front 3 1) s) := early_front T s (2 : Fin 3)
  have eb2 : restrict T (back 2 1) (restrict T (δ (2 : Fin 5)) s) =
      restrict T (back 3 1) s := early_back T s (2 : Fin 3)
  have lf0 : restrict T (front 2 1) (restrict T (δ (3 : Fin 5)) s) =
      restrict T (front 2 2) s := late_front T s (0 : Fin 2)
  have lb0 : restrict T (back 2 1) (restrict T (δ (3 : Fin 5)) s) =
      restrict T (δ (1 : Fin 3)) (restrict T (back 2 2) s) := late_back T s (0 : Fin 2)
  have lf1 : restrict T (front 2 1) (restrict T (δ (4 : Fin 5)) s) =
      restrict T (front 2 2) s := late_front T s (1 : Fin 2)
  have lb1 : restrict T (back 2 1) (restrict T (δ (4 : Fin 5)) s) =
      restrict T (δ (2 : Fin 3)) (restrict T (back 2 2) s) := late_back T s (1 : Fin 2)
  rw [ef0,ef1,ef2,eb0,eb1,eb2,lf0,lf1,lb0,lb1,
    overlap_front T s,overlap_back T s]
  exact integer_cancel _ _ _ _ _ _ _

-- Extending over the actual coproduct chain group.
theorem cap_differential_2_4 (T : TopCat) (a : Cochain T 2) :
    boundary T 3 ≫ cap T 2 1 a - cap T 3 1 (boundary T 2 ≫ a) =
      cap T 2 2 a ≫ boundary T 1 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T 2 1 a (boundary T 3 (generator T s)) -
    cap T 3 1 (boundary T 2 ≫ a) (generator T s) =
      boundary T 1 (cap T 2 2 a (generator T s))
  exact cap_differential_generator_2_4 T a s

#print axioms boundary_generator
#print axioms cap_generator
#print axioms early_front
#print axioms early_back
#print axioms late_front
#print axioms late_back
#print axioms overlap_front
#print axioms overlap_back
#print axioms boundary_two
#print axioms boundary_three
#print axioms boundary_four
#print axioms coboundary_eval
#print axioms integer_cancel
#print axioms cap_differential_generator_2_4
#print axioms cap_differential_2_4
end WST.Hodge.SingularCapDifferential
