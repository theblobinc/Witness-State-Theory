import HodgeSingularCapDifferentialEven
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum
/-! Actual integral Alexander–Whitney neighboring differential cases
(2,5) and (1,4), including the odd cochain-degree minus sign.
Together with (2,4), proves actual representative-level cap landing
on cycles and chain-boundary/cochain-coboundary inputs landing
on boundaries. Cochain subtraction as a morphism and the corresponding
cochain representative-difference corollary remain separate. This is not yet an assembled actual homology or
cohomology quotient map, relative support, Thom/Chern or geometry. -/
namespace WST.Hodge.SingularCapNeighbor
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial
open WST.Hodge.SingularAlexanderWhitney
open WST.Hodge.SingularCapDifferential (boundary boundary_generator cap_generator boundary_two boundary_three boundary_four coboundary_eval cap_differential_2_4)
open WST.Hodge.SingularCapDifferentialEven (boundary_five)
set_option maxRecDepth 12000
set_option maxHeartbeats 10000000

theorem aw_early_2_5 : ∀ i : Fin 3,
    (front 2 2 ≫ δ (⟨i.val,by omega⟩ : Fin 6) =
      δ (⟨i.val,by omega⟩ : Fin 4) ≫ front 3 2) ∧
    (back 2 2 ≫ δ (⟨i.val,by omega⟩ : Fin 6) =
      back 3 2) := by decide

theorem aw_late_2_5 : ∀ i : Fin 3,
    (front 2 2 ≫ δ (⟨i.val+3,by omega⟩ : Fin 6) =
      front 2 3) ∧
    (back 2 2 ≫ δ (⟨i.val+3,by omega⟩ : Fin 6) =
      δ (⟨i.val+1,by omega⟩ : Fin 4) ≫ back 2 3) := by decide

theorem aw_overlap_2_5 :
    (δ (3 : Fin 4) ≫ front 3 2 = front 2 3) ∧
    (δ (0 : Fin 4) ≫ back 2 3 = back 3 2) := by decide

theorem early_front_2_5 (T : TopCat) (s : SingularSimplex T 5) (i : Fin 3) :
    restrict T (front 2 2) (restrict T (δ (⟨i.val,by omega⟩ : Fin 6)) s) =
      restrict T (δ (⟨i.val,by omega⟩ : Fin 4)) (restrict T (front 3 2) s) := by
  rw [restrict_comp,restrict_comp,(aw_early_2_5 i).1]

theorem early_back_2_5 (T : TopCat) (s : SingularSimplex T 5) (i : Fin 3) :
    restrict T (back 2 2) (restrict T (δ (⟨i.val,by omega⟩ : Fin 6)) s) =
      restrict T (back 3 2) s := by
  rw [restrict_comp,(aw_early_2_5 i).2]

theorem late_front_2_5 (T : TopCat) (s : SingularSimplex T 5) (i : Fin 3) :
    restrict T (front 2 2) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 6)) s) =
      restrict T (front 2 3) s := by
  rw [restrict_comp,(aw_late_2_5 i).1]

theorem late_back_2_5 (T : TopCat) (s : SingularSimplex T 5) (i : Fin 3) :
    restrict T (back 2 2) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 6)) s) =
      restrict T (δ (⟨i.val+1,by omega⟩ : Fin 4)) (restrict T (back 2 3) s) := by
  rw [restrict_comp,restrict_comp,(aw_late_2_5 i).2]

theorem overlap_front_2_5 (T : TopCat) (s : SingularSimplex T 5) :
    restrict T (δ (3 : Fin 4)) (restrict T (front 3 2) s) =
      restrict T (front 2 3) s := by
  rw [restrict_comp,aw_overlap_2_5.1]

theorem overlap_back_2_5 (T : TopCat) (s : SingularSimplex T 5) :
    restrict T (δ (0 : Fin 4)) (restrict T (back 2 3) s) =
      restrict T (back 3 2) s := by
  rw [restrict_comp,aw_overlap_2_5.2]

theorem integer_cancel_2_5 {M : Type} [AddCommGroup M]
    (c0 c1 c2 a0 : ℤ) (v0 v1 v2 v3 : M) :
    c0 • v0 - c1 • v0 + c2 • v0 - a0 • v1 + a0 • v2 - a0 • v3 -
      (c0 - c1 + c2 - a0) • v0 =
      a0 • (v0 - v1 + v2 - v3) := by
  simp only [sub_smul,add_smul,smul_sub,smul_add]
  abel

theorem cap_differential_generator_2_5 (T : TopCat) (a : Cochain T 2)
    (s : SingularSimplex T 5) :
    cap T 2 2 a (boundary T 4 (generator T s)) -
      cap T 3 2 (boundary T 2 ≫ a) (generator T s) =
      boundary T 2 (cap T 2 3 a (generator T s)) := by
  rw [boundary_five]
  simp only [map_add,map_sub,cap_generator,map_zsmul]
  rw [coboundary_eval T 2 a (restrict T (front 3 2) s)]
  rw [boundary_three T (restrict T (front 3 2) s)]
  simp only [map_add,map_sub]
  rw [boundary_three T (restrict T (back 2 3) s)]
  have ef0 : restrict T (front 2 2) (restrict T (δ (0 : Fin 6)) s) =
      restrict T (δ (0 : Fin 4)) (restrict T (front 3 2) s) := early_front_2_5 T s (0 : Fin 3)
  have eb0 : restrict T (back 2 2) (restrict T (δ (0 : Fin 6)) s) =
      restrict T (back 3 2) s := early_back_2_5 T s (0 : Fin 3)
  have ef1 : restrict T (front 2 2) (restrict T (δ (1 : Fin 6)) s) =
      restrict T (δ (1 : Fin 4)) (restrict T (front 3 2) s) := early_front_2_5 T s (1 : Fin 3)
  have eb1 : restrict T (back 2 2) (restrict T (δ (1 : Fin 6)) s) =
      restrict T (back 3 2) s := early_back_2_5 T s (1 : Fin 3)
  have ef2 : restrict T (front 2 2) (restrict T (δ (2 : Fin 6)) s) =
      restrict T (δ (2 : Fin 4)) (restrict T (front 3 2) s) := early_front_2_5 T s (2 : Fin 3)
  have eb2 : restrict T (back 2 2) (restrict T (δ (2 : Fin 6)) s) =
      restrict T (back 3 2) s := early_back_2_5 T s (2 : Fin 3)
  have lf0 : restrict T (front 2 2) (restrict T (δ (3 : Fin 6)) s) =
      restrict T (front 2 3) s := late_front_2_5 T s (0 : Fin 3)
  have lb0 : restrict T (back 2 2) (restrict T (δ (3 : Fin 6)) s) =
      restrict T (δ (1 : Fin 4)) (restrict T (back 2 3) s) := late_back_2_5 T s (0 : Fin 3)
  have lf1 : restrict T (front 2 2) (restrict T (δ (4 : Fin 6)) s) =
      restrict T (front 2 3) s := late_front_2_5 T s (1 : Fin 3)
  have lb1 : restrict T (back 2 2) (restrict T (δ (4 : Fin 6)) s) =
      restrict T (δ (2 : Fin 4)) (restrict T (back 2 3) s) := late_back_2_5 T s (1 : Fin 3)
  have lf2 : restrict T (front 2 2) (restrict T (δ (5 : Fin 6)) s) =
      restrict T (front 2 3) s := late_front_2_5 T s (2 : Fin 3)
  have lb2 : restrict T (back 2 2) (restrict T (δ (5 : Fin 6)) s) =
      restrict T (δ (3 : Fin 4)) (restrict T (back 2 3) s) := late_back_2_5 T s (2 : Fin 3)
  rw [ef0,ef1,ef2,eb0,eb1,eb2,
    lf0,lf1,lf2,lb0,lb1,lb2,
    overlap_front_2_5 T s,overlap_back_2_5 T s]
  exact integer_cancel_2_5 _ _ _ _ _ _ _ _

theorem cap_differential_2_5 (T : TopCat) (a : Cochain T 2) :
    boundary T 4 ≫ cap T 2 2 a - cap T 3 2 (boundary T 2 ≫ a) =
      cap T 2 3 a ≫ boundary T 2 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T 2 2 a (boundary T 4 (generator T s)) -
    cap T 3 2 (boundary T 2 ≫ a) (generator T s) =
      boundary T 2 (cap T 2 3 a (generator T s))
  exact cap_differential_generator_2_5 T a s

theorem aw_early_1_4 : ∀ i : Fin 2,
    (front 1 2 ≫ δ (⟨i.val,by omega⟩ : Fin 5) =
      δ (⟨i.val,by omega⟩ : Fin 3) ≫ front 2 2) ∧
    (back 1 2 ≫ δ (⟨i.val,by omega⟩ : Fin 5) =
      back 2 2) := by decide

theorem aw_late_1_4 : ∀ i : Fin 3,
    (front 1 2 ≫ δ (⟨i.val+2,by omega⟩ : Fin 5) =
      front 1 3) ∧
    (back 1 2 ≫ δ (⟨i.val+2,by omega⟩ : Fin 5) =
      δ (⟨i.val+1,by omega⟩ : Fin 4) ≫ back 1 3) := by decide

theorem aw_overlap_1_4 :
    (δ (2 : Fin 3) ≫ front 2 2 = front 1 3) ∧
    (δ (0 : Fin 4) ≫ back 1 3 = back 2 2) := by decide

theorem early_front_1_4 (T : TopCat) (s : SingularSimplex T 4) (i : Fin 2) :
    restrict T (front 1 2) (restrict T (δ (⟨i.val,by omega⟩ : Fin 5)) s) =
      restrict T (δ (⟨i.val,by omega⟩ : Fin 3)) (restrict T (front 2 2) s) := by
  rw [restrict_comp,restrict_comp,(aw_early_1_4 i).1]

theorem early_back_1_4 (T : TopCat) (s : SingularSimplex T 4) (i : Fin 2) :
    restrict T (back 1 2) (restrict T (δ (⟨i.val,by omega⟩ : Fin 5)) s) =
      restrict T (back 2 2) s := by
  rw [restrict_comp,(aw_early_1_4 i).2]

theorem late_front_1_4 (T : TopCat) (s : SingularSimplex T 4) (i : Fin 3) :
    restrict T (front 1 2) (restrict T (δ (⟨i.val+2,by omega⟩ : Fin 5)) s) =
      restrict T (front 1 3) s := by
  rw [restrict_comp,(aw_late_1_4 i).1]

theorem late_back_1_4 (T : TopCat) (s : SingularSimplex T 4) (i : Fin 3) :
    restrict T (back 1 2) (restrict T (δ (⟨i.val+2,by omega⟩ : Fin 5)) s) =
      restrict T (δ (⟨i.val+1,by omega⟩ : Fin 4)) (restrict T (back 1 3) s) := by
  rw [restrict_comp,restrict_comp,(aw_late_1_4 i).2]

theorem overlap_front_1_4 (T : TopCat) (s : SingularSimplex T 4) :
    restrict T (δ (2 : Fin 3)) (restrict T (front 2 2) s) =
      restrict T (front 1 3) s := by
  rw [restrict_comp,aw_overlap_1_4.1]

theorem overlap_back_1_4 (T : TopCat) (s : SingularSimplex T 4) :
    restrict T (δ (0 : Fin 4)) (restrict T (back 1 3) s) =
      restrict T (back 2 2) s := by
  rw [restrict_comp,aw_overlap_1_4.2]

theorem integer_cancel_1_4 {M : Type} [AddCommGroup M]
    (c0 c1 a0 : ℤ) (v0 v1 v2 v3 : M) :
    c0 • v0 - c1 • v0 + a0 • v1 - a0 • v2 + a0 • v3 -
      (c0 - c1 + a0) • v0 =
      -(a0 • (v0 - v1 + v2 - v3)) := by
  simp only [sub_smul,add_smul,smul_sub,smul_add]
  abel

theorem cap_differential_generator_1_4 (T : TopCat) (a : Cochain T 1)
    (s : SingularSimplex T 4) :
    cap T 1 2 a (boundary T 3 (generator T s)) -
      cap T 2 2 (boundary T 1 ≫ a) (generator T s) =
      -(boundary T 2 (cap T 1 3 a (generator T s))) := by
  rw [boundary_four]
  simp only [map_add,map_sub,cap_generator,map_zsmul]
  rw [coboundary_eval T 1 a (restrict T (front 2 2) s)]
  rw [boundary_two T (restrict T (front 2 2) s)]
  simp only [map_add,map_sub]
  rw [boundary_three T (restrict T (back 1 3) s)]
  have ef0 : restrict T (front 1 2) (restrict T (δ (0 : Fin 5)) s) =
      restrict T (δ (0 : Fin 3)) (restrict T (front 2 2) s) := early_front_1_4 T s (0 : Fin 2)
  have eb0 : restrict T (back 1 2) (restrict T (δ (0 : Fin 5)) s) =
      restrict T (back 2 2) s := early_back_1_4 T s (0 : Fin 2)
  have ef1 : restrict T (front 1 2) (restrict T (δ (1 : Fin 5)) s) =
      restrict T (δ (1 : Fin 3)) (restrict T (front 2 2) s) := early_front_1_4 T s (1 : Fin 2)
  have eb1 : restrict T (back 1 2) (restrict T (δ (1 : Fin 5)) s) =
      restrict T (back 2 2) s := early_back_1_4 T s (1 : Fin 2)
  have lf0 : restrict T (front 1 2) (restrict T (δ (2 : Fin 5)) s) =
      restrict T (front 1 3) s := late_front_1_4 T s (0 : Fin 3)
  have lb0 : restrict T (back 1 2) (restrict T (δ (2 : Fin 5)) s) =
      restrict T (δ (1 : Fin 4)) (restrict T (back 1 3) s) := late_back_1_4 T s (0 : Fin 3)
  have lf1 : restrict T (front 1 2) (restrict T (δ (3 : Fin 5)) s) =
      restrict T (front 1 3) s := late_front_1_4 T s (1 : Fin 3)
  have lb1 : restrict T (back 1 2) (restrict T (δ (3 : Fin 5)) s) =
      restrict T (δ (2 : Fin 4)) (restrict T (back 1 3) s) := late_back_1_4 T s (1 : Fin 3)
  have lf2 : restrict T (front 1 2) (restrict T (δ (4 : Fin 5)) s) =
      restrict T (front 1 3) s := late_front_1_4 T s (2 : Fin 3)
  have lb2 : restrict T (back 1 2) (restrict T (δ (4 : Fin 5)) s) =
      restrict T (δ (3 : Fin 4)) (restrict T (back 1 3) s) := late_back_1_4 T s (2 : Fin 3)
  rw [ef0,ef1,eb0,eb1,
    lf0,lf1,lf2,lb0,lb1,lb2,
    overlap_front_1_4 T s,overlap_back_1_4 T s]
  exact integer_cancel_1_4 _ _ _ _ _ _ _

theorem cap_differential_1_4 (T : TopCat) (a : Cochain T 1) :
    boundary T 3 ≫ cap T 1 2 a - cap T 2 2 (boundary T 1 ≫ a) =
      -(cap T 1 3 a ≫ boundary T 2) := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T 1 2 a (boundary T 3 (generator T s)) -
    cap T 2 2 (boundary T 1 ≫ a) (generator T s) =
      -(boundary T 2 (cap T 1 3 a (generator T s)))
  exact cap_differential_generator_1_4 T a s

theorem cap_zero (T : TopCat) (p q : ℕ) :
    cap T p q (0 : Cochain T p)=0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T p q (0 : Cochain T p) (generator T s)=0
  rw [cap_generator]
  simp

theorem cap_cycle (T : TopCat) (a : Cochain T 2) (ha : boundary T 2 ≫ a=0)
    (z : Chains T 4) (hz : boundary T 3 z=0) :
    boundary T 1 (cap T 2 2 a z)=0 := by
  have h := congrArg (fun f : Chains T 4 ⟶ Chains T 1 => f z) (cap_differential_2_4 T a)
  change cap T 2 1 a (boundary T 3 z)-cap T 3 1 (boundary T 2 ≫ a) z=
    boundary T 1 (cap T 2 2 a z) at h
  rw [hz,map_zero,ha,cap_zero] at h
  simpa using h.symm

theorem cap_chain_boundary (T : TopCat) (a : Cochain T 2) (ha : boundary T 2 ≫ a=0)
    (w : Chains T 5) :
    cap T 2 2 a (boundary T 4 w)=boundary T 2 (cap T 2 3 a w) := by
  have h := congrArg (fun f : Chains T 5 ⟶ Chains T 2 => f w) (cap_differential_2_5 T a)
  change cap T 2 2 a (boundary T 4 w)-cap T 3 2 (boundary T 2 ≫ a) w=
    boundary T 2 (cap T 2 3 a w) at h
  rw [ha,cap_zero] at h
  simpa using h

theorem cap_coboundary_on_cycle (T : TopCat) (b : Cochain T 1)
    (z : Chains T 4) (hz : boundary T 3 z=0) :
    cap T 2 2 (boundary T 1 ≫ b) z=boundary T 2 (cap T 1 3 b z) := by
  have h := congrArg (fun f : Chains T 4 ⟶ Chains T 2 => f z) (cap_differential_1_4 T b)
  change cap T 1 2 b (boundary T 3 z)-cap T 2 2 (boundary T 1 ≫ b) z=
    -(boundary T 2 (cap T 1 3 b z)) at h
  rw [hz,map_zero,zero_sub] at h
  exact neg_injective h

theorem chain_representative_difference (T : TopCat) (a : Cochain T 2)
    (ha : boundary T 2 ≫ a=0) (z z' : Chains T 4) (w : Chains T 5)
    (h : z'-z=boundary T 4 w) :
    cap T 2 2 a z'-cap T 2 2 a z=boundary T 2 (cap T 2 3 a w) := by
  rw [← map_sub,h]
  exact cap_chain_boundary T a ha w

#print axioms aw_early_2_5
#print axioms aw_late_2_5
#print axioms aw_overlap_2_5
#print axioms early_front_2_5
#print axioms early_back_2_5
#print axioms late_front_2_5
#print axioms late_back_2_5
#print axioms overlap_front_2_5
#print axioms overlap_back_2_5
#print axioms integer_cancel_2_5
#print axioms cap_differential_generator_2_5
#print axioms cap_differential_2_5
#print axioms aw_early_1_4
#print axioms aw_late_1_4
#print axioms aw_overlap_1_4
#print axioms early_front_1_4
#print axioms early_back_1_4
#print axioms late_front_1_4
#print axioms late_back_1_4
#print axioms overlap_front_1_4
#print axioms overlap_back_1_4
#print axioms integer_cancel_1_4
#print axioms cap_differential_generator_1_4
#print axioms cap_differential_1_4
#print axioms cap_zero
#print axioms cap_cycle
#print axioms cap_chain_boundary
#print axioms cap_coboundary_on_cycle
#print axioms chain_representative_difference
end WST.Hodge.SingularCapNeighbor
