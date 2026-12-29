import HodgeSingularCapDifferential
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum
/-! Actual integral Alexander–Whitney cap differential in the three
remaining even-degree dimension pairs (2,6),(2,8),(4,8).
Uses the qualified actual singular boundary, coproduct cap maps and
finite simplex face equations. Full chain morphism equalities, not
merely face checks. No adjacent-degree descent, relative support,
Thom/Chern or geometric comparison asserted. -/
namespace WST.Hodge.SingularCapDifferentialEven
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial
open WST.Hodge.SingularAlexanderWhitney
open WST.Hodge.SingularCapDifferential (boundary boundary_generator cap_generator boundary_two boundary_three boundary_four coboundary_eval)
set_option maxRecDepth 12000
set_option maxHeartbeats 10000000

theorem boundary_five (T : TopCat) (s : SingularSimplex T 5) :
    boundary T 4 (generator T s) =
      generator T (restrict T (δ (0 : Fin 6)) s) - generator T (restrict T (δ (1 : Fin 6)) s) + generator T (restrict T (δ (2 : Fin 6)) s) - generator T (restrict T (δ (3 : Fin 6)) s) + generator T (restrict T (δ (4 : Fin 6)) s) - generator T (restrict T (δ (5 : Fin 6)) s) := by
  rw [boundary_generator]
  norm_num [Fin.sum_univ_succ] <;> abel

theorem boundary_six (T : TopCat) (s : SingularSimplex T 6) :
    boundary T 5 (generator T s) =
      generator T (restrict T (δ (0 : Fin 7)) s) - generator T (restrict T (δ (1 : Fin 7)) s) + generator T (restrict T (δ (2 : Fin 7)) s) - generator T (restrict T (δ (3 : Fin 7)) s) + generator T (restrict T (δ (4 : Fin 7)) s) - generator T (restrict T (δ (5 : Fin 7)) s) + generator T (restrict T (δ (6 : Fin 7)) s) := by
  rw [boundary_generator]
  norm_num [Fin.sum_univ_succ] <;> abel

theorem boundary_eight (T : TopCat) (s : SingularSimplex T 8) :
    boundary T 7 (generator T s) =
      generator T (restrict T (δ (0 : Fin 9)) s) - generator T (restrict T (δ (1 : Fin 9)) s) + generator T (restrict T (δ (2 : Fin 9)) s) - generator T (restrict T (δ (3 : Fin 9)) s) + generator T (restrict T (δ (4 : Fin 9)) s) - generator T (restrict T (δ (5 : Fin 9)) s) + generator T (restrict T (δ (6 : Fin 9)) s) - generator T (restrict T (δ (7 : Fin 9)) s) + generator T (restrict T (δ (8 : Fin 9)) s) := by
  rw [boundary_generator]
  norm_num [Fin.sum_univ_succ] <;> abel

theorem early_front_2_6 (T : TopCat) (s : SingularSimplex T 6) (i : Fin 3) :
    restrict T (front 2 3) (restrict T (δ (⟨i.val,by omega⟩ : Fin 7)) s) =
      restrict T (δ (⟨i.val,by omega⟩ : Fin 4)) (restrict T (front 3 3) s) := by
  rw [restrict_comp,restrict_comp,(aw_early_2_6 i).1]

theorem early_back_2_6 (T : TopCat) (s : SingularSimplex T 6) (i : Fin 3) :
    restrict T (back 2 3) (restrict T (δ (⟨i.val,by omega⟩ : Fin 7)) s) =
      restrict T (back 3 3) s := by
  rw [restrict_comp,(aw_early_2_6 i).2]

theorem late_front_2_6 (T : TopCat) (s : SingularSimplex T 6) (i : Fin 4) :
    restrict T (front 2 3) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 7)) s) =
      restrict T (front 2 4) s := by
  rw [restrict_comp,(aw_late_2_6 i).1]

theorem late_back_2_6 (T : TopCat) (s : SingularSimplex T 6) (i : Fin 4) :
    restrict T (back 2 3) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 7)) s) =
      restrict T (δ (⟨i.val+1,by omega⟩ : Fin 5)) (restrict T (back 2 4) s) := by
  rw [restrict_comp,restrict_comp,(aw_late_2_6 i).2]

theorem overlap_front_2_6 (T : TopCat) (s : SingularSimplex T 6) :
    restrict T (δ (3 : Fin 4)) (restrict T (front 3 3) s) =
      restrict T (front 2 4) s := by
  rw [restrict_comp,aw_overlap_2_6.1]

theorem overlap_back_2_6 (T : TopCat) (s : SingularSimplex T 6) :
    restrict T (δ (0 : Fin 5)) (restrict T (back 2 4) s) =
      restrict T (back 3 3) s := by
  rw [restrict_comp,aw_overlap_2_6.2]

theorem integer_cancel_2_6 {M : Type} [AddCommGroup M]
    (c0 c1 c2 a0 : ℤ) (v0 v1 v2 v3 v4 : M) :
    c0 • v0 - c1 • v0 + c2 • v0 - a0 • v1 + a0 • v2 - a0 • v3 + a0 • v4 -
      (c0 - c1 + c2 - a0) • v0 =
      a0 • (v0 - v1 + v2 - v3 + v4) := by
  simp only [sub_smul,add_smul,smul_sub,smul_add]
  abel

theorem cap_differential_generator_2_6 (T : TopCat) (a : Cochain T 2)
    (s : SingularSimplex T 6) :
    cap T 2 3 a (boundary T 5 (generator T s)) -
      cap T 3 3 (boundary T 2 ≫ a) (generator T s) =
      boundary T 3 (cap T 2 4 a (generator T s)) := by
  rw [boundary_six]
  simp only [map_add,map_sub,cap_generator,map_zsmul]
  rw [coboundary_eval T 2 a (restrict T (front 3 3) s)]
  rw [boundary_three T (restrict T (front 3 3) s)]
  simp only [map_add,map_sub]
  rw [boundary_four T (restrict T (back 2 4) s)]
  have ef0 : restrict T (front 2 3) (restrict T (δ (0 : Fin 7)) s) =
      restrict T (δ (0 : Fin 4)) (restrict T (front 3 3) s) := early_front_2_6 T s (0 : Fin 3)
  have eb0 : restrict T (back 2 3) (restrict T (δ (0 : Fin 7)) s) =
      restrict T (back 3 3) s := early_back_2_6 T s (0 : Fin 3)
  have ef1 : restrict T (front 2 3) (restrict T (δ (1 : Fin 7)) s) =
      restrict T (δ (1 : Fin 4)) (restrict T (front 3 3) s) := early_front_2_6 T s (1 : Fin 3)
  have eb1 : restrict T (back 2 3) (restrict T (δ (1 : Fin 7)) s) =
      restrict T (back 3 3) s := early_back_2_6 T s (1 : Fin 3)
  have ef2 : restrict T (front 2 3) (restrict T (δ (2 : Fin 7)) s) =
      restrict T (δ (2 : Fin 4)) (restrict T (front 3 3) s) := early_front_2_6 T s (2 : Fin 3)
  have eb2 : restrict T (back 2 3) (restrict T (δ (2 : Fin 7)) s) =
      restrict T (back 3 3) s := early_back_2_6 T s (2 : Fin 3)
  have lf0 : restrict T (front 2 3) (restrict T (δ (3 : Fin 7)) s) =
      restrict T (front 2 4) s := late_front_2_6 T s (0 : Fin 4)
  have lb0 : restrict T (back 2 3) (restrict T (δ (3 : Fin 7)) s) =
      restrict T (δ (1 : Fin 5)) (restrict T (back 2 4) s) := late_back_2_6 T s (0 : Fin 4)
  have lf1 : restrict T (front 2 3) (restrict T (δ (4 : Fin 7)) s) =
      restrict T (front 2 4) s := late_front_2_6 T s (1 : Fin 4)
  have lb1 : restrict T (back 2 3) (restrict T (δ (4 : Fin 7)) s) =
      restrict T (δ (2 : Fin 5)) (restrict T (back 2 4) s) := late_back_2_6 T s (1 : Fin 4)
  have lf2 : restrict T (front 2 3) (restrict T (δ (5 : Fin 7)) s) =
      restrict T (front 2 4) s := late_front_2_6 T s (2 : Fin 4)
  have lb2 : restrict T (back 2 3) (restrict T (δ (5 : Fin 7)) s) =
      restrict T (δ (3 : Fin 5)) (restrict T (back 2 4) s) := late_back_2_6 T s (2 : Fin 4)
  have lf3 : restrict T (front 2 3) (restrict T (δ (6 : Fin 7)) s) =
      restrict T (front 2 4) s := late_front_2_6 T s (3 : Fin 4)
  have lb3 : restrict T (back 2 3) (restrict T (δ (6 : Fin 7)) s) =
      restrict T (δ (4 : Fin 5)) (restrict T (back 2 4) s) := late_back_2_6 T s (3 : Fin 4)
  rw [ef0,ef1,ef2,eb0,eb1,eb2,
    lf0,lf1,lf2,lf3,lb0,lb1,lb2,lb3,
    overlap_front_2_6 T s,overlap_back_2_6 T s]
  exact integer_cancel_2_6 _ _ _ _ _ _ _ _ _

theorem cap_differential_2_6 (T : TopCat) (a : Cochain T 2) :
    boundary T 5 ≫ cap T 2 3 a - cap T 3 3 (boundary T 2 ≫ a) =
      cap T 2 4 a ≫ boundary T 3 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T 2 3 a (boundary T 5 (generator T s)) -
    cap T 3 3 (boundary T 2 ≫ a) (generator T s) =
      boundary T 3 (cap T 2 4 a (generator T s))
  exact cap_differential_generator_2_6 T a s

theorem early_front_2_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 3) :
    restrict T (front 2 5) (restrict T (δ (⟨i.val,by omega⟩ : Fin 9)) s) =
      restrict T (δ (⟨i.val,by omega⟩ : Fin 4)) (restrict T (front 3 5) s) := by
  rw [restrict_comp,restrict_comp,(aw_early_2_8 i).1]

theorem early_back_2_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 3) :
    restrict T (back 2 5) (restrict T (δ (⟨i.val,by omega⟩ : Fin 9)) s) =
      restrict T (back 3 5) s := by
  rw [restrict_comp,(aw_early_2_8 i).2]

theorem late_front_2_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 6) :
    restrict T (front 2 5) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 9)) s) =
      restrict T (front 2 6) s := by
  rw [restrict_comp,(aw_late_2_8 i).1]

theorem late_back_2_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 6) :
    restrict T (back 2 5) (restrict T (δ (⟨i.val+3,by omega⟩ : Fin 9)) s) =
      restrict T (δ (⟨i.val+1,by omega⟩ : Fin 7)) (restrict T (back 2 6) s) := by
  rw [restrict_comp,restrict_comp,(aw_late_2_8 i).2]

theorem overlap_front_2_8 (T : TopCat) (s : SingularSimplex T 8) :
    restrict T (δ (3 : Fin 4)) (restrict T (front 3 5) s) =
      restrict T (front 2 6) s := by
  rw [restrict_comp,aw_overlap_2_8.1]

theorem overlap_back_2_8 (T : TopCat) (s : SingularSimplex T 8) :
    restrict T (δ (0 : Fin 7)) (restrict T (back 2 6) s) =
      restrict T (back 3 5) s := by
  rw [restrict_comp,aw_overlap_2_8.2]

theorem integer_cancel_2_8 {M : Type} [AddCommGroup M]
    (c0 c1 c2 a0 : ℤ) (v0 v1 v2 v3 v4 v5 v6 : M) :
    c0 • v0 - c1 • v0 + c2 • v0 - a0 • v1 + a0 • v2 - a0 • v3 + a0 • v4 - a0 • v5 + a0 • v6 -
      (c0 - c1 + c2 - a0) • v0 =
      a0 • (v0 - v1 + v2 - v3 + v4 - v5 + v6) := by
  simp only [sub_smul,add_smul,smul_sub,smul_add]
  abel

theorem cap_differential_generator_2_8 (T : TopCat) (a : Cochain T 2)
    (s : SingularSimplex T 8) :
    cap T 2 5 a (boundary T 7 (generator T s)) -
      cap T 3 5 (boundary T 2 ≫ a) (generator T s) =
      boundary T 5 (cap T 2 6 a (generator T s)) := by
  rw [boundary_eight]
  simp only [map_add,map_sub,cap_generator,map_zsmul]
  rw [coboundary_eval T 2 a (restrict T (front 3 5) s)]
  rw [boundary_three T (restrict T (front 3 5) s)]
  simp only [map_add,map_sub]
  rw [boundary_six T (restrict T (back 2 6) s)]
  have ef0 : restrict T (front 2 5) (restrict T (δ (0 : Fin 9)) s) =
      restrict T (δ (0 : Fin 4)) (restrict T (front 3 5) s) := early_front_2_8 T s (0 : Fin 3)
  have eb0 : restrict T (back 2 5) (restrict T (δ (0 : Fin 9)) s) =
      restrict T (back 3 5) s := early_back_2_8 T s (0 : Fin 3)
  have ef1 : restrict T (front 2 5) (restrict T (δ (1 : Fin 9)) s) =
      restrict T (δ (1 : Fin 4)) (restrict T (front 3 5) s) := early_front_2_8 T s (1 : Fin 3)
  have eb1 : restrict T (back 2 5) (restrict T (δ (1 : Fin 9)) s) =
      restrict T (back 3 5) s := early_back_2_8 T s (1 : Fin 3)
  have ef2 : restrict T (front 2 5) (restrict T (δ (2 : Fin 9)) s) =
      restrict T (δ (2 : Fin 4)) (restrict T (front 3 5) s) := early_front_2_8 T s (2 : Fin 3)
  have eb2 : restrict T (back 2 5) (restrict T (δ (2 : Fin 9)) s) =
      restrict T (back 3 5) s := early_back_2_8 T s (2 : Fin 3)
  have lf0 : restrict T (front 2 5) (restrict T (δ (3 : Fin 9)) s) =
      restrict T (front 2 6) s := late_front_2_8 T s (0 : Fin 6)
  have lb0 : restrict T (back 2 5) (restrict T (δ (3 : Fin 9)) s) =
      restrict T (δ (1 : Fin 7)) (restrict T (back 2 6) s) := late_back_2_8 T s (0 : Fin 6)
  have lf1 : restrict T (front 2 5) (restrict T (δ (4 : Fin 9)) s) =
      restrict T (front 2 6) s := late_front_2_8 T s (1 : Fin 6)
  have lb1 : restrict T (back 2 5) (restrict T (δ (4 : Fin 9)) s) =
      restrict T (δ (2 : Fin 7)) (restrict T (back 2 6) s) := late_back_2_8 T s (1 : Fin 6)
  have lf2 : restrict T (front 2 5) (restrict T (δ (5 : Fin 9)) s) =
      restrict T (front 2 6) s := late_front_2_8 T s (2 : Fin 6)
  have lb2 : restrict T (back 2 5) (restrict T (δ (5 : Fin 9)) s) =
      restrict T (δ (3 : Fin 7)) (restrict T (back 2 6) s) := late_back_2_8 T s (2 : Fin 6)
  have lf3 : restrict T (front 2 5) (restrict T (δ (6 : Fin 9)) s) =
      restrict T (front 2 6) s := late_front_2_8 T s (3 : Fin 6)
  have lb3 : restrict T (back 2 5) (restrict T (δ (6 : Fin 9)) s) =
      restrict T (δ (4 : Fin 7)) (restrict T (back 2 6) s) := late_back_2_8 T s (3 : Fin 6)
  have lf4 : restrict T (front 2 5) (restrict T (δ (7 : Fin 9)) s) =
      restrict T (front 2 6) s := late_front_2_8 T s (4 : Fin 6)
  have lb4 : restrict T (back 2 5) (restrict T (δ (7 : Fin 9)) s) =
      restrict T (δ (5 : Fin 7)) (restrict T (back 2 6) s) := late_back_2_8 T s (4 : Fin 6)
  have lf5 : restrict T (front 2 5) (restrict T (δ (8 : Fin 9)) s) =
      restrict T (front 2 6) s := late_front_2_8 T s (5 : Fin 6)
  have lb5 : restrict T (back 2 5) (restrict T (δ (8 : Fin 9)) s) =
      restrict T (δ (6 : Fin 7)) (restrict T (back 2 6) s) := late_back_2_8 T s (5 : Fin 6)
  rw [ef0,ef1,ef2,eb0,eb1,eb2,
    lf0,lf1,lf2,lf3,lf4,lf5,lb0,lb1,lb2,lb3,lb4,lb5,
    overlap_front_2_8 T s,overlap_back_2_8 T s]
  exact integer_cancel_2_8 _ _ _ _ _ _ _ _ _ _ _

theorem cap_differential_2_8 (T : TopCat) (a : Cochain T 2) :
    boundary T 7 ≫ cap T 2 5 a - cap T 3 5 (boundary T 2 ≫ a) =
      cap T 2 6 a ≫ boundary T 5 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T 2 5 a (boundary T 7 (generator T s)) -
    cap T 3 5 (boundary T 2 ≫ a) (generator T s) =
      boundary T 5 (cap T 2 6 a (generator T s))
  exact cap_differential_generator_2_8 T a s

theorem early_front_4_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 5) :
    restrict T (front 4 3) (restrict T (δ (⟨i.val,by omega⟩ : Fin 9)) s) =
      restrict T (δ (⟨i.val,by omega⟩ : Fin 6)) (restrict T (front 5 3) s) := by
  rw [restrict_comp,restrict_comp,(aw_early_4_8 i).1]

theorem early_back_4_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 5) :
    restrict T (back 4 3) (restrict T (δ (⟨i.val,by omega⟩ : Fin 9)) s) =
      restrict T (back 5 3) s := by
  rw [restrict_comp,(aw_early_4_8 i).2]

theorem late_front_4_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 4) :
    restrict T (front 4 3) (restrict T (δ (⟨i.val+5,by omega⟩ : Fin 9)) s) =
      restrict T (front 4 4) s := by
  rw [restrict_comp,(aw_late_4_8 i).1]

theorem late_back_4_8 (T : TopCat) (s : SingularSimplex T 8) (i : Fin 4) :
    restrict T (back 4 3) (restrict T (δ (⟨i.val+5,by omega⟩ : Fin 9)) s) =
      restrict T (δ (⟨i.val+1,by omega⟩ : Fin 5)) (restrict T (back 4 4) s) := by
  rw [restrict_comp,restrict_comp,(aw_late_4_8 i).2]

theorem overlap_front_4_8 (T : TopCat) (s : SingularSimplex T 8) :
    restrict T (δ (5 : Fin 6)) (restrict T (front 5 3) s) =
      restrict T (front 4 4) s := by
  rw [restrict_comp,aw_overlap_4_8.1]

theorem overlap_back_4_8 (T : TopCat) (s : SingularSimplex T 8) :
    restrict T (δ (0 : Fin 5)) (restrict T (back 4 4) s) =
      restrict T (back 5 3) s := by
  rw [restrict_comp,aw_overlap_4_8.2]

theorem integer_cancel_4_8 {M : Type} [AddCommGroup M]
    (c0 c1 c2 c3 c4 a0 : ℤ) (v0 v1 v2 v3 v4 : M) :
    c0 • v0 - c1 • v0 + c2 • v0 - c3 • v0 + c4 • v0 - a0 • v1 + a0 • v2 - a0 • v3 + a0 • v4 -
      (c0 - c1 + c2 - c3 + c4 - a0) • v0 =
      a0 • (v0 - v1 + v2 - v3 + v4) := by
  simp only [sub_smul,add_smul,smul_sub,smul_add]
  abel

theorem cap_differential_generator_4_8 (T : TopCat) (a : Cochain T 4)
    (s : SingularSimplex T 8) :
    cap T 4 3 a (boundary T 7 (generator T s)) -
      cap T 5 3 (boundary T 4 ≫ a) (generator T s) =
      boundary T 3 (cap T 4 4 a (generator T s)) := by
  rw [boundary_eight]
  simp only [map_add,map_sub,cap_generator,map_zsmul]
  rw [coboundary_eval T 4 a (restrict T (front 5 3) s)]
  rw [boundary_five T (restrict T (front 5 3) s)]
  simp only [map_add,map_sub]
  rw [boundary_four T (restrict T (back 4 4) s)]
  have ef0 : restrict T (front 4 3) (restrict T (δ (0 : Fin 9)) s) =
      restrict T (δ (0 : Fin 6)) (restrict T (front 5 3) s) := early_front_4_8 T s (0 : Fin 5)
  have eb0 : restrict T (back 4 3) (restrict T (δ (0 : Fin 9)) s) =
      restrict T (back 5 3) s := early_back_4_8 T s (0 : Fin 5)
  have ef1 : restrict T (front 4 3) (restrict T (δ (1 : Fin 9)) s) =
      restrict T (δ (1 : Fin 6)) (restrict T (front 5 3) s) := early_front_4_8 T s (1 : Fin 5)
  have eb1 : restrict T (back 4 3) (restrict T (δ (1 : Fin 9)) s) =
      restrict T (back 5 3) s := early_back_4_8 T s (1 : Fin 5)
  have ef2 : restrict T (front 4 3) (restrict T (δ (2 : Fin 9)) s) =
      restrict T (δ (2 : Fin 6)) (restrict T (front 5 3) s) := early_front_4_8 T s (2 : Fin 5)
  have eb2 : restrict T (back 4 3) (restrict T (δ (2 : Fin 9)) s) =
      restrict T (back 5 3) s := early_back_4_8 T s (2 : Fin 5)
  have ef3 : restrict T (front 4 3) (restrict T (δ (3 : Fin 9)) s) =
      restrict T (δ (3 : Fin 6)) (restrict T (front 5 3) s) := early_front_4_8 T s (3 : Fin 5)
  have eb3 : restrict T (back 4 3) (restrict T (δ (3 : Fin 9)) s) =
      restrict T (back 5 3) s := early_back_4_8 T s (3 : Fin 5)
  have ef4 : restrict T (front 4 3) (restrict T (δ (4 : Fin 9)) s) =
      restrict T (δ (4 : Fin 6)) (restrict T (front 5 3) s) := early_front_4_8 T s (4 : Fin 5)
  have eb4 : restrict T (back 4 3) (restrict T (δ (4 : Fin 9)) s) =
      restrict T (back 5 3) s := early_back_4_8 T s (4 : Fin 5)
  have lf0 : restrict T (front 4 3) (restrict T (δ (5 : Fin 9)) s) =
      restrict T (front 4 4) s := late_front_4_8 T s (0 : Fin 4)
  have lb0 : restrict T (back 4 3) (restrict T (δ (5 : Fin 9)) s) =
      restrict T (δ (1 : Fin 5)) (restrict T (back 4 4) s) := late_back_4_8 T s (0 : Fin 4)
  have lf1 : restrict T (front 4 3) (restrict T (δ (6 : Fin 9)) s) =
      restrict T (front 4 4) s := late_front_4_8 T s (1 : Fin 4)
  have lb1 : restrict T (back 4 3) (restrict T (δ (6 : Fin 9)) s) =
      restrict T (δ (2 : Fin 5)) (restrict T (back 4 4) s) := late_back_4_8 T s (1 : Fin 4)
  have lf2 : restrict T (front 4 3) (restrict T (δ (7 : Fin 9)) s) =
      restrict T (front 4 4) s := late_front_4_8 T s (2 : Fin 4)
  have lb2 : restrict T (back 4 3) (restrict T (δ (7 : Fin 9)) s) =
      restrict T (δ (3 : Fin 5)) (restrict T (back 4 4) s) := late_back_4_8 T s (2 : Fin 4)
  have lf3 : restrict T (front 4 3) (restrict T (δ (8 : Fin 9)) s) =
      restrict T (front 4 4) s := late_front_4_8 T s (3 : Fin 4)
  have lb3 : restrict T (back 4 3) (restrict T (δ (8 : Fin 9)) s) =
      restrict T (δ (4 : Fin 5)) (restrict T (back 4 4) s) := late_back_4_8 T s (3 : Fin 4)
  rw [ef0,ef1,ef2,ef3,ef4,eb0,eb1,eb2,eb3,eb4,
    lf0,lf1,lf2,lf3,lb0,lb1,lb2,lb3,
    overlap_front_4_8 T s,overlap_back_4_8 T s]
  exact integer_cancel_4_8 _ _ _ _ _ _ _ _ _ _ _

theorem cap_differential_4_8 (T : TopCat) (a : Cochain T 4) :
    boundary T 7 ≫ cap T 4 3 a - cap T 5 3 (boundary T 4 ≫ a) =
      cap T 4 4 a ≫ boundary T 3 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change cap T 4 3 a (boundary T 7 (generator T s)) -
    cap T 5 3 (boundary T 4 ≫ a) (generator T s) =
      boundary T 3 (cap T 4 4 a (generator T s))
  exact cap_differential_generator_4_8 T a s

#print axioms boundary_five
#print axioms boundary_six
#print axioms boundary_eight
#print axioms early_front_2_6
#print axioms early_back_2_6
#print axioms late_front_2_6
#print axioms late_back_2_6
#print axioms overlap_front_2_6
#print axioms overlap_back_2_6
#print axioms integer_cancel_2_6
#print axioms cap_differential_generator_2_6
#print axioms cap_differential_2_6
#print axioms early_front_2_8
#print axioms early_back_2_8
#print axioms late_front_2_8
#print axioms late_back_2_8
#print axioms overlap_front_2_8
#print axioms overlap_back_2_8
#print axioms integer_cancel_2_8
#print axioms cap_differential_generator_2_8
#print axioms cap_differential_2_8
#print axioms early_front_4_8
#print axioms early_back_4_8
#print axioms late_front_4_8
#print axioms late_back_4_8
#print axioms overlap_front_4_8
#print axioms overlap_back_4_8
#print axioms integer_cancel_4_8
#print axioms cap_differential_generator_4_8
#print axioms cap_differential_4_8
end WST.Hodge.SingularCapDifferentialEven
