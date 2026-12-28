import HodgeCubePairPrimitive
import HodgeCubePunctureRelative

/-! Actual orientation transfer from the full collar-union relative
cube pair to the punctured cube pair via its qualified radial/nested
comparison homotopy equivalence. The target generator is the original
ordered signed cube chain projected directly to the puncture pair.
This module concerns the actual chain cycle and closed, unit-evaluating
functional. Homology split primitive, rank one and Thom/Chern are separate. -/

namespace WST.Hodge.CubePunctureChainOrientation
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeRadialPair WST.Hodge.CubePuncturePairSupport WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubeSignedFaces
open WST.Hodge.CubePunctureRelative WST.Hodge.CubePairPrimitive
open WST.Hodge.CubeCollarEvaluationTransfer
open WST.Hodge.NestedRelativeComparison
noncomputable section

abbrev punctureC (n : ℕ) := relativeComplex (cubeTop (n+1)) (puncturedSet n)

def punctureGenerator (n : ℕ) : Coeff ⟶ (punctureC n).X (n+1) :=
  cubeChainMap (n+1) ≫ (projectionChains (cubeTop (n+1)) (puncturedSet n)).f (n+1)

theorem punctureGenerator_natural (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    cubePairGenerator n ε ≫ (collarPunctureEquiv n ε hp hε).hom.f (n+1) =
      punctureGenerator n := by
  rw [collarPuncture_hom,cubePairGenerator,Category.assoc,right_beta]
  rfl

theorem punctureGenerator_cycle (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureGenerator n ≫ (punctureC n).d (n+1) n = 0 := by
  rw [← punctureGenerator_natural n ε hp hε,Category.assoc,
    (collarPunctureEquiv n ε hp hε).hom.comm,← Category.assoc,
    cubePairGenerator_cycle n ε hp,zero_comp]

def punctureOrientationFunctional (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (punctureC n).X (n+1) ⟶ Coeff :=
  (collarPunctureEquiv n ε hp hε).inv.f (n+1) ≫ actualPairOrientationFunctional n ε hε

theorem punctureOrientation_closed (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (punctureC n).d (n+2) (n+1) ≫ punctureOrientationFunctional n ε hp hε = 0 := by
  rw [punctureOrientationFunctional,← Category.assoc,
    ← (collarPunctureEquiv n ε hp hε).inv.comm,Category.assoc,
    actualPairOrientation_closed,comp_zero]

theorem punctureOrientation_eval (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureGenerator n ≫ punctureOrientationFunctional n ε hp hε =
      cubePairGenerator n ε ≫ actualPairOrientationFunctional n ε hε := by
  rw [← punctureGenerator_natural n ε hp hε,punctureOrientationFunctional]
  calc
    _ = cubePairGenerator n ε ≫
        ((collarPunctureEquiv n ε hp hε).hom ≫ (collarPunctureEquiv n ε hp hε).inv).f (n+1) ≫
          actualPairOrientationFunctional n ε hε := by simp only [HomologicalComplex.comp_f,Category.assoc]
    _ = cubePairGenerator n ε ≫ (𝟙 (relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε))).f (n+1) ≫
          actualPairOrientationFunctional n ε hε :=
      homotopy_evaluation (collarPunctureEquiv n ε hp hε).homotopyHomInvId n
        (cubePairGenerator n ε) (actualPairOrientationFunctional n ε hε)
        (cubePairGenerator_cycle n ε hp) (actualPairOrientation_closed n ε hε)
    _ = _ := by simp

theorem punctureOrientation_unit (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureOrientationFunctional n ε hp hε (punctureGenerator n 1) = 1 :=
  (congrArg (fun f : Coeff ⟶ Coeff => f 1) (punctureOrientation_eval n ε hp hε)).trans
    (actualPairOrientation_unit n ε hp hε)

#print axioms punctureGenerator_natural
#print axioms punctureGenerator_cycle
#print axioms punctureOrientation_closed
#print axioms punctureOrientation_eval
#print axioms punctureOrientation_unit
end
end WST.Hodge.CubePunctureChainOrientation
