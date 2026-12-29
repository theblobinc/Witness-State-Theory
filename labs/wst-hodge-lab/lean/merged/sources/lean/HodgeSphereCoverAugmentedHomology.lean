import HodgeSphereCoverHomology
import HodgeSphereZeroReduced
import HodgeAugmentedSingularHomotopy
import HodgeAugmentedPointContraction

/-! Actual augmented singular homology transport for the actual sphere
open cover: overlap rank transports to the lower sphere in every
shifted degree; the actual two contractible charts have zero augmented
homology. No exact cover sequence or induction yet. -/

namespace WST.Hodge.SphereCoverAugmentedHomology
open CategoryTheory Limits
open WST.Hodge.SphereCoverHomology WST.Hodge.SphereCoverDeformation WST.Hodge.SphereOpenCover
open WST.Hodge.AugmentedSingularComplex WST.Hodge.SphereZeroReduced
open WST.Hodge.AugmentedSingularHomotopy
open WST.Hodge.AugmentedPointBasis (point)
open WST.Hodge.AugmentedPointContraction (pointHomology_isZero)
open WST.Hodge.GeneralPrismHomotopy (actualSingularHomotopy)
noncomputable section

theorem overlap_aug_homology_comp (n k : ℕ) :
    HomologicalComplex.homologyMap (augMap (overlapToSphereTop n)) k ≫
      HomologicalComplex.homologyMap (augMap (sphereToOverlapTop n)) k = 𝟙 _ := by
  have h := (augHomotopy (actualSingularHomotopy (X := overlapTop n) (Y := overlapTop n)
    (overlapStraight n))).homologyMap_eq k
  rw [overlap_endpoint_top,overlap_endpoint_bottom,actual_aug_comp,actual_aug_id,
    HomologicalComplex.homologyMap_comp,HomologicalComplex.homologyMap_id] at h
  exact h

theorem sphere_aug_homology_comp (n k : ℕ) :
    HomologicalComplex.homologyMap (augMap (sphereToOverlapTop n)) k ≫
      HomologicalComplex.homologyMap (augMap (overlapToSphereTop n)) k = 𝟙 _ := by
  rw [← HomologicalComplex.homologyMap_comp,← actual_aug_comp,sphere_overlap_retract,
    actual_aug_id,HomologicalComplex.homologyMap_id]

def overlapAugHomologyIso (n k : ℕ) :
    (augmented (overlapTop n)).homology k ≅ (augmented (sphereTop n)).homology k where
  hom := HomologicalComplex.homologyMap (augMap (overlapToSphereTop n)) k
  inv := HomologicalComplex.homologyMap (augMap (sphereToOverlapTop n)) k
  hom_inv_id := overlap_aug_homology_comp n k
  inv_hom_id := sphere_aug_homology_comp n k

theorem upper_aug_homology_constant (n k : ℕ) :
    HomologicalComplex.homologyMap (augMap (upperConstant n)) k = 𝟙 _ := by
  have h := (augHomotopy (actualSingularHomotopy (X := upperTop n) (Y := upperTop n)
    (upperContract n))).homologyMap_eq k
  rw [upper_top,upper_bottom,actual_aug_id,HomologicalComplex.homologyMap_id] at h
  exact h

theorem lower_aug_homology_constant (n k : ℕ) :
    HomologicalComplex.homologyMap (augMap (lowerConstant n)) k = 𝟙 _ := by
  have h := (augHomotopy (actualSingularHomotopy (X := lowerTop n) (Y := lowerTop n)
    (lowerContract n))).homologyMap_eq k
  rw [lower_top,lower_bottom,actual_aug_id,HomologicalComplex.homologyMap_id] at h
  exact h

def mapToPoint (X : TopCat.{0}) : X ⟶ point :=
  TopCat.ofHom (ContinuousMap.const _ PUnit.unit)

def mapFromPoint (X : TopCat.{0}) (x : X) : point ⟶ X :=
  TopCat.ofHom (ContinuousMap.const _ x)

theorem upper_const_factor (n : ℕ) :
    upperConstant n = mapToPoint (upperTop n) ≫
      mapFromPoint (upperTop n) ((upperHomeomorph n).symm 0) := by
  ext x : 1
  rfl

theorem lower_const_factor (n : ℕ) :
    lowerConstant n = mapToPoint (lowerTop n) ≫
      mapFromPoint (lowerTop n) ((lowerHomeomorph n).symm 0) := by
  ext x : 1
  rfl

theorem upper_aug_homology_zero (n k : ℕ) :
    IsZero ((augmented (upperTop n)).homology k) := by
  apply (IsZero.iff_id_eq_zero _).mpr
  rw [← upper_aug_homology_constant,upper_const_factor,actual_aug_comp,
    HomologicalComplex.homologyMap_comp]
  have hz : HomologicalComplex.homologyMap (augMap (mapToPoint (upperTop n))) k = 0 :=
    (pointHomology_isZero k).eq_of_tgt _ _
  rw [hz,zero_comp]

theorem lower_aug_homology_zero (n k : ℕ) :
    IsZero ((augmented (lowerTop n)).homology k) := by
  apply (IsZero.iff_id_eq_zero _).mpr
  rw [← lower_aug_homology_constant,lower_const_factor,actual_aug_comp,
    HomologicalComplex.homologyMap_comp]
  have hz : HomologicalComplex.homologyMap (augMap (mapToPoint (lowerTop n))) k = 0 :=
    (pointHomology_isZero k).eq_of_tgt _ _
  rw [hz,zero_comp]

#print axioms overlap_aug_homology_comp
#print axioms sphere_aug_homology_comp
#print axioms overlapAugHomologyIso
#print axioms upper_aug_homology_constant
#print axioms lower_aug_homology_constant
#print axioms upper_const_factor
#print axioms lower_const_factor
#print axioms upper_aug_homology_zero
#print axioms lower_aug_homology_zero
end
end WST.Hodge.SphereCoverAugmentedHomology
