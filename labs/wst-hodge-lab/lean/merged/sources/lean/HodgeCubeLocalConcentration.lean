import HodgeSphereLowerVanishing
import HodgeCubeLocalSphereReduction
import HodgeCubeAugmentedAcyclicity

/-! Actual cubical point-relative homology is concentrated
in its dimension. The arbitrary-degree relative connecting map and
boundary-to-sphere comparison are instantiated by actual cubical
ambient acyclicity. No additional rank or sphere homology hypotheses. -/
namespace WST.Hodge.CubeLocalConcentration
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeRealCoordinates
open WST.Hodge.SphereCoverHomology
open WST.Hodge.AugmentedSingularComplex WST.Hodge.AugmentedRelativePair
open WST.Hodge.ModuleCatConnecting
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubePuncturePairSupport WST.Hodge.CubePunctureRelative
open WST.Hodge.CubeEuclideanSphere WST.Hodge.CubeBoundaryAugmented
open WST.Hodge.CubeAugmentedAcyclicity WST.Hodge.SphereRankOne
open WST.Hodge.SphereUpperVanishing WST.Hodge.SphereLowerVanishing
noncomputable section

def cubeBoundarySphereEquivAny (n k : ℕ) :
    (relativeComplex (X n) (cubeBoundary (n+1))).homology (k+1) ≃+
      (sphereD n).homology (k+1) :=
  (relativeAugmentedConnecting (X n) (cubeBoundary (n+1)) k
    (cubeAugmentedHomology_isZero n (k+2)) (cubeAugmentedHomology_isZero n (k+1))).trans
      (cubeBoundaryReducedEquiv n (k+1)).toAddEquiv

def cubeLocalSphereEquivAny (n k : ℕ) :
    (relativeComplex (X n) (puncturedSet n)).homology (k+1) ≃+
      (sphereD n).homology (k+1) :=
  (isoAddEquiv (boundaryPunctureHomologyIso n (k+1)).symm).trans
    (cubeBoundarySphereEquivAny n k)

theorem cubeLocal_positive_off_top (n k : ℕ) (h : k ≠ n) :
    IsZero ((relativeComplex (X n) (puncturedSet n)).homology (k+1)) := by
  have hz := sphere_off_top_zero n (k+1) (by omega)
  let e := cubeLocalSphereEquivAny n k
  apply (IsZero.iff_id_eq_zero _).mpr
  ext x
  apply e.injective
  have hh := congrArg (fun g : (sphereD n).homology (k+1) ⟶
      (sphereD n).homology (k+1) => g (e x)) ((IsZero.iff_id_eq_zero _).mp hz)
  change e x = 0 at hh
  change e x = e 0
  rw [map_zero]
  exact hh

theorem cubeLocal_upper_zero (n k : ℕ) :
    IsZero ((relativeComplex (X n) (puncturedSet n)).homology (n+k+2)) := by
  have hh := cubeLocal_positive_off_top n (n+k+1) (by omega)
  exact hh

theorem cubeLocal_bottom_zero (n : ℕ) :
    IsZero ((relativeComplex (X n) (puncturedSet n)).homology 0) := by
  let T := X n
  let A := puncturedSet n
  let b : cubeBoundary (n+1) := (cubeBoundaryEuclideanHomeomorph n).symm (nonemptySphere n)
  let p : A := ⟨b.val,boundary_subset_puncture n b.property⟩
  have hI : Function.Surjective ((augmented (TopCat.of A)).d 1 0) :=
    aug_surj_of_point (TopCat.of A) p
  have hs : IsZero ((shiftedRelative T A).homology 1) :=
    exact_bottom_degree_one (augInclusion T A) (augProjection T A) hI
      (cubeAugmentedHomology_isZero n 1) (augProjection_surjective T A 1)
      (augPair_exact T A)
  apply bottom_zero_of_surj
  intro x
  have hx : (shiftedRelative T A).d 1 0 x = 0 := by
    change (0 : PUnit) = 0
    rfl
  exact middleExact_of_isZero (shiftedRelative T A) 0 hs x hx

theorem cubeLocal_off_top (n k : ℕ) (h : k ≠ n+1) :
    IsZero ((relativeComplex (X n) (puncturedSet n)).homology k) := by
  cases k with
  | zero => exact cubeLocal_bottom_zero n
  | succ k => exact cubeLocal_positive_off_top n k (by omega)

#print axioms cubeLocal_bottom_zero
#print axioms cubeLocal_off_top
#print axioms cubeBoundarySphereEquivAny
#print axioms cubeLocalSphereEquivAny
#print axioms cubeLocal_positive_off_top
#print axioms cubeLocal_upper_zero
end
end WST.Hodge.CubeLocalConcentration
