import HodgeSphereCoverDeformation
import HodgeGeneralPrismHomotopy

/-! Actual ordinary singular homology transport through the qualified
sphere-cover deformation: the overlap is homotopy equivalent to the
lower dimensional sphere, and each open chart identity is homotopic
to its actual constant map. The augmented point acyclicity needed for
rank-one induction is intentionally separate. -/

namespace WST.Hodge.SphereCoverHomology
open CategoryTheory Convexity
open WST.Hodge.AffineSimplex WST.Hodge.IntervalPrism
open WST.Hodge.CubeEuclideanSphere WST.Hodge.SphereOpenCover WST.Hodge.SphereCoverDeformation
open WST.Hodge.RelativeSingularCohomology WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismHomotopy
noncomputable section

abbrev overlapTop (n : ℕ) : TopCat.{0} := TopCat.of (overlap n)
abbrev sphereTop (n : ℕ) : TopCat.{0} := TopCat.of (euclideanSphere n)
abbrev upperTop (n : ℕ) : TopCat.{0} := TopCat.of (upper n)
abbrev lowerTop (n : ℕ) : TopCat.{0} := TopCat.of (lower n)

def overlapToSphereTop (n : ℕ) : overlapTop n ⟶ sphereTop n :=
  TopCat.ofHom (overlapToSphere n)
def sphereToOverlapTop (n : ℕ) : sphereTop n ⟶ overlapTop n :=
  TopCat.ofHom (sphereToOverlap n)

theorem sphere_overlap_retract (n : ℕ) :
    sphereToOverlapTop n ≫ overlapToSphereTop n = 𝟙 _ := by
  ext x : 1
  exact overlapSphere_retract n x

theorem overlap_endpoint_bottom (n : ℕ) :
    endpoint (X := overlapTop n) (Y := overlapTop n) (overlapStraight n) time0 = 𝟙 _ := by
  ext x : 1
  exact overlapStraight_bottom n x

theorem overlap_endpoint_top (n : ℕ) :
    endpoint (X := overlapTop n) (Y := overlapTop n) (overlapStraight n) time1 =
      overlapToSphereTop n ≫ sphereToOverlapTop n := by
  ext x : 1
  exact overlapStraight_top n x

theorem overlap_homology_comp (n k : ℕ) :
    HomologicalComplex.homologyMap (singularF.map (overlapToSphereTop n)) k ≫
      HomologicalComplex.homologyMap (singularF.map (sphereToOverlapTop n)) k = 𝟙 _ := by
  have h := (actualSingularHomotopy (X := overlapTop n) (Y := overlapTop n)
    (overlapStraight n)).homologyMap_eq k
  rw [overlap_endpoint_top,overlap_endpoint_bottom,singularF.map_comp,singularF.map_id,
    HomologicalComplex.homologyMap_comp,HomologicalComplex.homologyMap_id] at h
  exact h

theorem sphere_homology_comp (n k : ℕ) :
    HomologicalComplex.homologyMap (singularF.map (sphereToOverlapTop n)) k ≫
      HomologicalComplex.homologyMap (singularF.map (overlapToSphereTop n)) k = 𝟙 _ := by
  rw [← HomologicalComplex.homologyMap_comp,← singularF.map_comp,sphere_overlap_retract,
    singularF.map_id,HomologicalComplex.homologyMap_id]

def overlapHomologyIso (n k : ℕ) :
    (absC (overlapTop n)).homology k ≅ (absC (sphereTop n)).homology k where
  hom := HomologicalComplex.homologyMap (singularF.map (overlapToSphereTop n)) k
  inv := HomologicalComplex.homologyMap (singularF.map (sphereToOverlapTop n)) k
  hom_inv_id := overlap_homology_comp n k
  inv_hom_id := sphere_homology_comp n k

def upperConstant (n : ℕ) : upperTop n ⟶ upperTop n :=
  TopCat.ofHom (ContinuousMap.const _ ((upperHomeomorph n).symm 0))
def lowerConstant (n : ℕ) : lowerTop n ⟶ lowerTop n :=
  TopCat.ofHom (ContinuousMap.const _ ((lowerHomeomorph n).symm 0))

theorem upper_bottom (n : ℕ) :
    endpoint (X := upperTop n) (Y := upperTop n) (upperContract n) time0 = 𝟙 _ := by
  ext x : 1
  exact upperContract_bottom n x
theorem upper_top (n : ℕ) :
    endpoint (X := upperTop n) (Y := upperTop n) (upperContract n) time1 = upperConstant n := by
  ext x : 1
  exact upperContract_top n x

theorem lower_bottom (n : ℕ) :
    endpoint (X := lowerTop n) (Y := lowerTop n) (lowerContract n) time0 = 𝟙 _ := by
  ext x : 1
  exact lowerContract_bottom n x
theorem lower_top (n : ℕ) :
    endpoint (X := lowerTop n) (Y := lowerTop n) (lowerContract n) time1 = lowerConstant n := by
  ext x : 1
  exact lowerContract_top n x

theorem upper_homology_constant (n k : ℕ) :
    HomologicalComplex.homologyMap (singularF.map (upperConstant n)) k = 𝟙 _ := by
  have h := (actualSingularHomotopy (X := upperTop n) (Y := upperTop n)
    (upperContract n)).homologyMap_eq k
  rw [upper_top,upper_bottom,singularF.map_id,HomologicalComplex.homologyMap_id] at h
  exact h

theorem lower_homology_constant (n k : ℕ) :
    HomologicalComplex.homologyMap (singularF.map (lowerConstant n)) k = 𝟙 _ := by
  have h := (actualSingularHomotopy (X := lowerTop n) (Y := lowerTop n)
    (lowerContract n)).homologyMap_eq k
  rw [lower_top,lower_bottom,singularF.map_id,HomologicalComplex.homologyMap_id] at h
  exact h

#print axioms sphere_overlap_retract
#print axioms overlap_endpoint_bottom
#print axioms overlap_endpoint_top
#print axioms overlap_homology_comp
#print axioms sphere_homology_comp
#print axioms overlapHomologyIso
#print axioms upper_bottom
#print axioms upper_top
#print axioms lower_bottom
#print axioms lower_top
#print axioms upper_homology_constant
#print axioms lower_homology_constant
end
end WST.Hodge.SphereCoverHomology
