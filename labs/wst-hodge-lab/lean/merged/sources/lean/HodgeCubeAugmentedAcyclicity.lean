import HodgeAugmentedContractibleSpace
import HodgeCubeAmbientContraction
import HodgeGeneralPrismHomotopy
/-! Actual positive-dimensional closed cube has zero integral
shifted augmented singular homology in all degrees. The literal
geometric cube contraction endpoints instantiate the genuine
ordinary singular prism; this shifts to the actual augmented
complex and composes with the explicit point contraction.
This is the ambient acyclicity premise for the actual relative
pair connecting isomorphism, not by itself a local rank theorem. -/
namespace WST.Hodge.CubeAugmentedAcyclicity
open CategoryTheory Limits AlgebraicTopology Convexity
open WST.Hodge.RelativeSingularCohomology (singularF)
open WST.Hodge.AugmentedSingularComplex (augmented)
open WST.Hodge.AugmentedContractibleSpace (constantAt augmentedContraction augmentedHomology_isZero)
open WST.Hodge.CubeSimplexGeometry (Cube cubeTop)
open WST.Hodge.CubeRadialHomotopy (centerCube)
open WST.Hodge.CubeAmbientContraction
open WST.Hodge.GeneralPrismFaces (endpoint time0 time1)
open WST.Hodge.GeneralPrismHomotopy (actualSingularHomotopy)
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000

theorem cubeEndpoint_zero (n : ℕ) :
    endpoint (X := cubeTop (n+1)) (Y := cubeTop (n+1)) (cubeContract n) time0 =
      𝟙 (cubeTop (n+1)) := by
  ext x : 1
  exact cubeContract_bottom n x

theorem cubeEndpoint_one (n : ℕ) :
    endpoint (X := cubeTop (n+1)) (Y := cubeTop (n+1)) (cubeContract n) time1 =
      constantAt (cubeTop (n+1)) (centerCube n) := by
  ext x : 1
  exact cubeContract_top n x

def cubeOrdinaryContraction (n : ℕ) :
    Homotopy (singularF.map (𝟙 (cubeTop (n+1)))) (singularF.map
      (constantAt (cubeTop (n+1)) (centerCube n))) := by
  have h := (actualSingularHomotopy (X := cubeTop (n+1)) (Y := cubeTop (n+1)) (cubeContract n)).symm
  rw [cubeEndpoint_zero,cubeEndpoint_one] at h
  exact h

def cubeAugmentedContraction (n : ℕ) :
    Homotopy (𝟙 (augmented (cubeTop (n+1)))) 0 :=
  augmentedContraction (cubeTop (n+1)) (centerCube n) (cubeOrdinaryContraction n)

theorem cubeAugmentedHomology_isZero (n k : ℕ) :
    IsZero ((augmented (cubeTop (n+1))).homology k) :=
  augmentedHomology_isZero (cubeTop (n+1)) (centerCube n) (cubeOrdinaryContraction n) k

#print axioms cubeEndpoint_zero
#print axioms cubeEndpoint_one
#print axioms cubeOrdinaryContraction
#print axioms cubeAugmentedContraction
#print axioms cubeAugmentedHomology_isZero
end
end WST.Hodge.CubeAugmentedAcyclicity
