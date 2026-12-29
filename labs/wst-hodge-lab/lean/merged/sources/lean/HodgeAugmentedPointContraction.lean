import HodgeAugmentedPointBasis
import Mathlib.Algebra.Homology.Homotopy
/-! The actual shifted augmented integral singular chain complex of
a point is contractible. The explicit contraction uses the same
alternating 0/1 coefficient as the genuine adjacent differential
and the actual inverse singleton-basis maps. Packages the contraction
as a Mathlib categorical Homotopy and proves every homology object
is zero; arbitrary contractible space shift remains separate. -/
namespace WST.Hodge.AugmentedPointContraction
open CategoryTheory Limits
open WST.Hodge.AugmentedSingularComplex (augmented)
open WST.Hodge.AugmentedPointBasis
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

abbrev D := augmented point

theorem pointBoundary_factor (n : ℕ) :
    D.d (n+1) n = altCount (n+1) • (pointAugOut (n+1) ≫ pointAugIn n) := by
  calc
    D.d (n+1) n = (pointAugOut (n+1) ≫ pointAugIn (n+1)) ≫ D.d (n+1) n := by
      rw [pointAugOut_in,Category.id_comp]
    _ = pointAugOut (n+1) ≫ (pointAugIn (n+1) ≫ D.d (n+1) n) := Category.assoc _ _ _
    _ = _ := by rw [pointAugIn_boundary,Preadditive.comp_zsmul]

def contractionAt (n : ℕ) : D.X n ⟶ D.X (n+1) :=
  altCount (n+1) • (pointAugOut n ≫ pointAugIn (n+1))

theorem point_d_h (n : ℕ) :
    D.d (n+1) n ≫ contractionAt n =
      (altCount (n+1)*altCount (n+1)) • 𝟙 (D.X (n+1)) := by
  rw [pointBoundary_factor,contractionAt,Preadditive.zsmul_comp,Preadditive.comp_zsmul,smul_smul]
  simp only [Category.assoc]
  have hmid : pointAugIn n ≫ pointAugOut n ≫ pointAugIn (n+1)=pointAugIn (n+1) := by
    rw [←Category.assoc,pointAugIn_out,Category.id_comp]
  rw [hmid,pointAugOut_in]

theorem point_h_d (n : ℕ) :
    contractionAt n ≫ D.d (n+1) n =
      (altCount (n+1)*altCount (n+1)) • 𝟙 (D.X n) := by
  rw [contractionAt,Preadditive.zsmul_comp,Category.assoc,pointAugIn_boundary,
    Preadditive.comp_zsmul,pointAugOut_in,smul_smul]

theorem altCount_square_pair (n : ℕ) :
    altCount (n+1)*altCount (n+1)+altCount (n+2)*altCount (n+2)=1 := by
  have h := altCount_pair (n+1)
  change altCount (n+2)+altCount (n+1)=1 at h
  rcases altCount_binary (n+1) with h0|h1
  · have h2 : altCount (n+2)=1 := by rw [h0,add_zero] at h; exact h
    rw [h0,h2]
    norm_num
  · have h2 : altCount (n+2)=0 := by rw [h1] at h; omega
    rw [h1,h2]
    norm_num

theorem contractionAt_bottom :
    contractionAt 0 ≫ D.d 1 0=𝟙 (D.X 0) := by
  rw [point_h_d]
  simp [altCount]

theorem contractionAt_positive (n : ℕ) :
    D.d (n+1) n ≫ contractionAt n +
      contractionAt (n+1) ≫ D.d (n+2) (n+1) = 𝟙 (D.X (n+1)) := by
  rw [point_d_h,point_h_d,←add_smul,altCount_square_pair,one_zsmul]

def contractionFamily (i j : ℕ) : D.X i ⟶ D.X j :=
  if h : j=i+1 then by subst j; exact contractionAt i else 0

theorem contractionFamily_adjacent (n : ℕ) :
    contractionFamily n (n+1)=contractionAt n := by simp [contractionFamily]

def pointContraction : Homotopy (𝟙 D) 0 where
  hom := contractionFamily
  zero i j h := by
    have hh : j ≠ i+1 := by
      intro hj
      apply h
      simp [ComplexShape.down_Rel,hj]
    simp [contractionFamily,hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,contractionFamily_adjacent]
      change 𝟙 (D.X 0)=0+contractionAt 0 ≫ D.d 1 0+0
      rw [zero_add,add_zero,contractionAt_bottom]
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,
        contractionFamily_adjacent,contractionFamily_adjacent]
      change 𝟙 (D.X (n+1)) = D.d (n+1) n ≫ contractionAt n +
        contractionAt (n+1) ≫ D.d (n+2) (n+1)+0
      rw [add_zero,contractionAt_positive]

theorem pointHomology_id_zero (n : ℕ) : 𝟙 (D.homology n)=0 := by
  simpa using pointContraction.homologyMap_eq n

theorem pointHomology_isZero (n : ℕ) : IsZero (D.homology n) :=
  (IsZero.iff_id_eq_zero _).mpr (pointHomology_id_zero n)

#print axioms pointBoundary_factor
#print axioms point_d_h
#print axioms point_h_d
#print axioms altCount_square_pair
#print axioms contractionAt_bottom
#print axioms contractionAt_positive
#print axioms pointContraction
#print axioms pointHomology_id_zero
#print axioms pointHomology_isZero
end
end WST.Hodge.AugmentedPointContraction
