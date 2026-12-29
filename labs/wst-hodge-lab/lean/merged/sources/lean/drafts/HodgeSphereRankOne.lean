import HodgeSphereCoverAugmentedHomology
import HodgeAugmentedSmallCover
import HodgeAugmentedCoverMiddle
import HodgeAugmentedContractibleSpace
import HodgeAugmentedSmallCoverComparison
import HodgeModuleCatConnecting

/-! Actual integral top reduced homology of every Euclidean sphere of
finite dimension. The recursion uses the actual two stereographic
charts, exact shifted augmented small-chain sequence, actual middle
acyclicity and small-to-full comparison, the actual connecting
isomorphism, and actual lower-sphere overlap homotopy equivalence.
This is rank one, not yet an identification of the higher-dimensional
orientation cycle as a generator. -/
namespace WST.Hodge.SphereRankOne
open CategoryTheory Limits
open WST.Hodge.SphereCoverHomology WST.Hodge.SphereCoverAugmentedHomology
open WST.Hodge.SphereOpenCover WST.Hodge.SphereZeroReduced
open WST.Hodge.AugmentedSingularComplex WST.Hodge.AugmentedSmallCover
open WST.Hodge.AugmentedCoverMiddle WST.Hodge.AugmentedSmallCoverComparison
open WST.Hodge.AugmentedContractibleSpace
open WST.Hodge.GeneralPrismHomotopy (actualSingularHomotopy)
open WST.Hodge.RelativeSingularCohomology (singularF)
open WST.Hodge.SphereCoverDeformation (upperContract lowerContract)
open WST.Hodge.ModuleCatConnecting
noncomputable section

abbrev sphereD (n : ℕ) := augmented (sphereTop n)
abbrev coverMiddle (n : ℕ) := middle (sphereTop (n+1)) (upper n) (lower n)
abbrev coverSmall (n : ℕ) := smallComplex (sphereTop (n+1)) (upper n) (lower n)

def upperChartContraction (n : ℕ) :
    Homotopy (𝟙 (augmented (upperTop n))) 0 :=
  augmentedContraction (upperTop n) ((upperHomeomorph n).symm 0) (by
    have h := actualSingularHomotopy (X := upperTop n) (Y := upperTop n) (upperContract n)
    rw [upper_top,upper_bottom] at h
    exact h.symm)

def lowerChartContraction (n : ℕ) :
    Homotopy (𝟙 (augmented (lowerTop n))) 0 :=
  augmentedContraction (lowerTop n) ((lowerHomeomorph n).symm 0) (by
    have h := actualSingularHomotopy (X := lowerTop n) (Y := lowerTop n) (lowerContract n)
    rw [lower_top,lower_bottom] at h
    exact h.symm)

theorem chart_middle_zero (n k : ℕ) : IsZero ((coverMiddle n).homology k) :=
  middleHomology_isZero (sphereTop (n+1)) (upper n) (lower n)
    (upperChartContraction n) (lowerChartContraction n) k

def sphereCoverConnecting (n : ℕ) :
    (coverSmall n).homology (n+2) ≃+ (augmented (overlapTop n)).homology (n+1) :=
  gradedConnectingIso (leftChains (sphereTop (n+1)) (upper n) (lower n))
    (rightChains (sphereTop (n+1)) (upper n) (lower n)) n
    (left_injective (sphereTop (n+1)) (upper n) (lower n))
    (right_surjective (sphereTop (n+1)) (upper n) (lower n))
    (exact_at (sphereTop (n+1)) (upper n) (lower n))
    (chart_middle_zero n (n+2)) (chart_middle_zero n (n+1))

def sphereSmallFullIso (n : ℕ) :
    (coverSmall n).homology (n+2) ≅ (sphereD (n+1)).homology (n+2) :=
  smallCoverHomologyIso (sphereTop (n+1)) (upper n) (lower n) (upper_open n) (lower_open n)
    (upper_lower_cover n) (n+2)

def sphereStep (n : ℕ) :
    (sphereD (n+1)).homology (n+2) ≃+ (sphereD n).homology (n+1) :=
  (isoAddEquiv (sphereSmallFullIso n).symm).trans
    ((sphereCoverConnecting n).trans (isoAddEquiv (overlapAugHomologyIso n (n+1))))

def sphereRankOne : (n : ℕ) → (sphereD n).homology (n+1) ≃+ ℤ
  | 0 => sphereReducedEquiv.toAddEquiv
  | n+1 => (sphereStep n).trans (sphereRankOne n)

def sphereIntegralRankOne (n : ℕ) : (sphereD n).homology (n+1) ≃ₗ[ℤ] ℤ where
  toFun := sphereRankOne n
  invFun := (sphereRankOne n).symm
  left_inv := (sphereRankOne n).left_inv
  right_inv := (sphereRankOne n).right_inv
  map_add' := (sphereRankOne n).map_add
  map_smul' z x := (sphereRankOne n).map_zsmul x z

#print axioms upperChartContraction
#print axioms lowerChartContraction
#print axioms chart_middle_zero
#print axioms sphereCoverConnecting
#print axioms sphereSmallFullIso
#print axioms sphereStep
#print axioms sphereRankOne
#print axioms sphereIntegralRankOne
end
end WST.Hodge.SphereRankOne
