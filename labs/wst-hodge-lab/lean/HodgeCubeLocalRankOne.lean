import HodgeCubeLocalSphereReduction
import HodgeCubeAugmentedAcyclicity
import HodgeSphereRankOne
import HodgeCubePunctureOrientedRankOne

/-! Actual positive-dimensional cubical point-support integral homology
is infinite cyclic. The canonical ordered signed cube class is its
generator, not merely a nonzero split summand. This composes the actual
sphere induction, cube acyclicity, exact relative connecting map and
point-support comparison with the actual closed evaluation cocycle. -/
namespace WST.Hodge.CubeLocalRankOne
open CategoryTheory Limits
open WST.Hodge.AffineSingularBoundary WST.Hodge.CubePunctureChainOrientation
open WST.Hodge.CubePuncturePrimitive WST.Hodge.CubePunctureOrientedRankOne
open WST.Hodge.CubeLocalSphereReduction WST.Hodge.CubeAugmentedAcyclicity
open WST.Hodge.SphereRankOne
noncomputable section

def actualLocalRankOne (n : ℕ) : (punctureC n).homology (n+1) ≃+ ℤ :=
  cubeLocalRankOneOfSphere n (cubeAugmentedHomology_isZero n (n+2))
    (cubeAugmentedHomology_isZero n (n+1)) (sphereRankOne n)

def actualLocalOrientedIso (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (punctureC n).homology (n+1) ≅ Coeff :=
  punctureOrientedIso n ε hp hε (actualLocalRankOne n)

theorem actualLocalOrientedIso_unit (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (actualLocalOrientedIso n ε hp hε).hom (punctureClass n ε hp hε) = 1 :=
  punctureOrientedIso_unit n ε hp hε (actualLocalRankOne n)

#print axioms actualLocalRankOne
#print axioms actualLocalOrientedIso
#print axioms actualLocalOrientedIso_unit
end
end WST.Hodge.CubeLocalRankOne
