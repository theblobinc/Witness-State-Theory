import HodgeSphereCoverAugmentedHomology
import HodgeAugmentedSmallCover
import HodgeAugmentedMiddleAcyclic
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
open WST.Hodge.AugmentedMiddleAcyclic WST.Hodge.AugmentedSmallCoverComparison
open WST.Hodge.ModuleCatConnecting
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 10000

abbrev sphereD (n : ℕ) := augmented (sphereTop n)
abbrev coverMiddle (n : ℕ) := middle (sphereTop (n+1)) (upper n) (lower n)
abbrev coverSmall (n : ℕ) := smallComplex (sphereTop (n+1)) (upper n) (lower n)

theorem chart_middle_zero (n k : ℕ) : IsZero ((coverMiddle n).homology (k+1)) :=
  middle_isZero (sphereTop (n+1)) (upper n) (lower n) k
    (upper_aug_homology_zero n (k+1)) (lower_aug_homology_zero n (k+1))

def sphereCoverConnecting (n : ℕ) :
    (coverSmall n).homology (n+2) ≃+ (augmented (overlapTop n)).homology (n+1) :=
  gradedConnectingIso (leftChains (sphereTop (n+1)) (upper n) (lower n))
    (rightChains (sphereTop (n+1)) (upper n) (lower n)) n
    (left_injective (sphereTop (n+1)) (upper n) (lower n))
    (right_surjective (sphereTop (n+1)) (upper n) (lower n))
    (exact_at (sphereTop (n+1)) (upper n) (lower n))
    (chart_middle_zero n (n+1)) (chart_middle_zero n n)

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

def sphereIntegralRankOne (n : ℕ) : (sphereD n).homology (n+1) ≃ₗ[ℤ] ℤ :=
  (sphereRankOne n).toIntLinearEquiv

#print axioms chart_middle_zero
#print axioms sphereCoverConnecting
#print axioms sphereSmallFullIso
#print axioms sphereStep
#print axioms sphereRankOne
#print axioms sphereIntegralRankOne
end
end WST.Hodge.SphereRankOne
