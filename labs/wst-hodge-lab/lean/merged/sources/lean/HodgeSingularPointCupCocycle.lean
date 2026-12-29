import HodgeSingularPointCup
import HodgeOrderedPointCupTelescope
/-! The finite alternating deletion identity binds directly to
the qualified actual vertex restriction and ordered point cup
generator evaluation. Thus the actual integral iterated ordered
cup of point differences is closed in all positive degrees.
No general cup Leibniz theorem or collar quotient is asserted. -/
namespace WST.Hodge.SingularPointCupCocycle
open CategoryTheory CategoryTheory.Limits AlgebraicTopology SimplexCategory
open scoped Simplicial BigOperators
open WST.Hodge.SingularAlexanderWhitney
open WST.Hodge.SingularCapDifferential (boundary boundary_generator)
open WST.Hodge.SingularPointCup (pointVertex pointVertex_restrict orderedPointCup orderedPointCup_eval)
open WST.Hodge.OrderedPointCupTelescope (deleteIndex faceProd alternating_deletion)
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

theorem delta_val {n : ℕ} (j : Fin (n+2)) (k : Fin (n+1)) :
    ((δ j).toOrderHom k).val=deleteIndex j.val k.val := by
  change (j.succAbove k).val=deleteIndex j.val k.val
  by_cases h : k.val<j.val
  · have hh : k.castSucc<j := h
    simp [Fin.succAbove,deleteIndex,h,hh]
  · have hh : ¬ k.castSucc<j := h
    simp [Fin.succAbove,deleteIndex,h,hh]

def pointValues (T : TopCat.{0}) (n : ℕ) (f : Fin (n+1) → T → ℤ)
    (s : SingularSimplex T (n+2)) (i k : ℕ) : ℤ :=
  if hi : i<n+1 then
    if hk : k<n+3 then f ⟨i,hi⟩ (pointVertex T s ⟨k,hk⟩) else 0
  else 0

theorem pointValues_at (T : TopCat.{0}) (n : ℕ) (f : Fin (n+1) → T → ℤ)
    (s : SingularSimplex T (n+2)) (i : Fin (n+1)) (k : Fin (n+3)) :
    pointValues T n f s i.val k.val=f i (pointVertex T s k) := by
  simp [pointValues,i.isLt,k.isLt]

theorem orderedPointCup_face_eval (T : TopCat.{0}) (n : ℕ) (f : Fin (n+1) → T → ℤ)
    (s : SingularSimplex T (n+2)) (j : Fin (n+3)) :
    (orderedPointCup T n f (generator T (restrict T (δ j) s)) : ℤ)=
      faceProd (n+1) (pointValues T n f s) j.val := by
  rw [orderedPointCup_eval]
  unfold faceProd
  rw [←Fin.prod_univ_eq_prod_range]
  apply Finset.prod_congr rfl
  intro i hi
  rw [pointVertex_restrict,pointVertex_restrict]
  have h1 := delta_val j i.succ
  have h0 := delta_val j i.castSucc
  change ((δ j).toOrderHom i.succ).val=deleteIndex j.val (i.val+1) at h1
  change ((δ j).toOrderHom i.castSucc).val=deleteIndex j.val i.val at h0
  rw [←h1,←h0,pointValues_at,pointValues_at]

theorem orderedPointCup_cocycle (T : TopCat.{0}) (n : ℕ) (f : Fin (n+1) → T → ℤ) :
    boundary T (n+1) ≫ orderedPointCup T n f=0 := by
  apply SSet.chainComplex_hom_ext
  intro s
  ext z
  change orderedPointCup T n f (boundary T (n+1) (generator T s))=0
  rw [boundary_generator,map_sum]
  simp only [map_zsmul]
  have hsum : (∑ j : Fin (n+3), (-1 : ℤ)^j.val •
      (orderedPointCup T n f (generator T (restrict T (δ j) s)) : ℤ)) =
      ∑ j : Fin (n+3), (-1 : ℤ)^j.val * faceProd (n+1) (pointValues T n f s) j.val := by
    apply Finset.sum_congr rfl
    intro j hj
    have h := orderedPointCup_face_eval T n f s j
    change (-1 : ℤ)^j.val • (orderedPointCup T n f (generator T (restrict T (δ j) s)) : ℤ) = _
    exact (congrArg (fun k : ℤ => (-1 : ℤ)^j.val • k) h).trans (by simp [zsmul_eq_mul])
  have hz : (∑ j : Fin (n+3), (-1 : ℤ)^j.val *
      faceProd (n+1) (pointValues T n f s) j.val)=0 := by
    exact (Fin.sum_univ_eq_sum_range
      (fun j : ℕ => (-1 : ℤ)^j * faceProd (n+1) (pointValues T n f s) j) (n+3)).trans
      (alternating_deletion (n+1) (pointValues T n f s))
  exact hsum.trans hz

#print axioms delta_val
#print axioms pointValues_at
#print axioms orderedPointCup_face_eval
#print axioms orderedPointCup_cocycle
end
end WST.Hodge.SingularPointCupCocycle
