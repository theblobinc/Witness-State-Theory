import HodgeCubeBoundaryAugmented
import HodgeAugmentedRelativePair
import HodgeCubePunctureRelative

/-! Actual reduction of local cubical point-support homology to the
augmented Euclidean sphere. The two ambient acyclicity premises are
stated explicitly; they are discharged by an actual cube contraction
and the augmented prism construction in the next layer. -/
namespace WST.Hodge.CubeLocalSphereReduction
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.AugmentedSingularComplex WST.Hodge.AugmentedRelativePair
open WST.Hodge.ModuleCatConnecting
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubePuncturePairSupport WST.Hodge.CubePunctureRelative
open WST.Hodge.CubeEuclideanSphere WST.Hodge.CubeBoundaryAugmented
noncomputable section

def cubeBoundarySphereEquiv (n : ℕ)
    (h1 : IsZero ((augmented (X n)).homology (n+2)))
    (h0 : IsZero ((augmented (X n)).homology (n+1))) :
    (relativeComplex (X n) (cubeBoundary (n+1))).homology (n+1) ≃+
      (augmented (TopCat.of (euclideanSphere n))).homology (n+1) :=
  (relativeAugmentedConnecting (X n) (cubeBoundary (n+1)) n h1 h0).trans
    (cubeBoundaryReducedEquiv n (n+1)).toAddEquiv

def cubeLocalSphereEquiv (n : ℕ)
    (h1 : IsZero ((augmented (X n)).homology (n+2)))
    (h0 : IsZero ((augmented (X n)).homology (n+1))) :
    (relativeComplex (X n) (puncturedSet n)).homology (n+1) ≃+
      (augmented (TopCat.of (euclideanSphere n))).homology (n+1) :=
  (isoAddEquiv (boundaryPunctureHomologyIso n (n+1)).symm).trans
    (cubeBoundarySphereEquiv n h1 h0)

def cubeLocalRankOneOfSphere (n : ℕ)
    (h1 : IsZero ((augmented (X n)).homology (n+2)))
    (h0 : IsZero ((augmented (X n)).homology (n+1)))
    (hS : (augmented (TopCat.of (euclideanSphere n))).homology (n+1) ≃+ ℤ) :
    (relativeComplex (X n) (puncturedSet n)).homology (n+1) ≃+ ℤ :=
  (cubeLocalSphereEquiv n h1 h0).trans hS

#print axioms cubeBoundarySphereEquiv
#print axioms cubeLocalSphereEquiv
#print axioms cubeLocalRankOneOfSphere
end
end WST.Hodge.CubeLocalSphereReduction
