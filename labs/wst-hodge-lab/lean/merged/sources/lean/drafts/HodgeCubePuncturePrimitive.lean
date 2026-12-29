import HodgeCubePairPrimitive
import HodgeCubePunctureRelative

/-! UNQUALIFIED DRAFT: initial bounded VM1 compile timed out without receipt.
Actual orientation transfer from the full collar-union relative
cube pair to the punctured cube pair via its qualified radial/nested
comparison homotopy equivalence. The target generator is the original
ordered signed cube chain projected directly to the puncture pair.
The resulting class is split primitive/nonzero integrally; no
claim of rank-one whole local homology or Thom/Chern identification. -/

namespace WST.Hodge.CubePuncturePrimitive
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeRadialPair WST.Hodge.CubePuncturePairSupport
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

def punctureCycleLift (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    Coeff ⟶ (punctureC n).cycles (n+1) :=
  (punctureC n).liftCycles' (punctureGenerator n) n (by rfl)
    (punctureGenerator_cycle n ε hp hε)

theorem punctureCycleLift_beta (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureCycleLift n ε hp hε ≫ (punctureC n).iCycles (n+1) =
      punctureGenerator n := by
  unfold punctureCycleLift
  apply HomologicalComplex.liftCycles_i

theorem punctureCycleLift_natural (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    pairCycleLift n ε hp ≫ HomologicalComplex.cyclesMap (collarPunctureEquiv n ε hp hε).hom (n+1) =
      punctureCycleLift n ε hp hε := by
  apply (cancel_mono ((punctureC n).iCycles (n+1))).mp
  rw [Category.assoc,HomologicalComplex.cyclesMap_i,← Category.assoc,
    pairCycleLift_beta n ε hp,punctureGenerator_natural n ε hp hε,
    punctureCycleLift_beta n ε hp hε]

def punctureClassMap (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    Coeff ⟶ (punctureC n).homology (n+1) :=
  punctureCycleLift n ε hp hε ≫ (punctureC n).homologyπ (n+1)

def punctureClass (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (punctureC n).homology (n+1) :=
  punctureClassMap n ε hp hε 1

theorem punctureClassMap_natural (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    cubePairClassMap n ε hp ≫ (collarPunctureHomologyIso n (n+1) ε hp hε).hom =
      punctureClassMap n ε hp hε := by
  change (pairCycleLift n ε hp ≫ (relativeComplex (cubeTop (n+1)) (collarUnion (n+1) ε)).homologyπ (n+1)) ≫
    HomologicalComplex.homologyMap (collarPunctureEquiv n ε hp hε).hom (n+1) = _
  rw [Category.assoc,HomologicalComplex.homologyπ_naturality,← Category.assoc,
    punctureCycleLift_natural]
  rfl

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

def punctureHomologyOrientation (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (punctureC n).homology (n+1) ⟶ Coeff :=
  (collarPunctureHomologyIso n (n+1) ε hp hε).inv ≫ actualPairHomologyOrientation n ε hε

theorem punctureClass_split_unit (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureClassMap n ε hp hε ≫ punctureHomologyOrientation n ε hp hε = 𝟙 Coeff := by
  rw [← punctureClassMap_natural n ε hp hε,punctureHomologyOrientation,Category.assoc,
    ← Category.assoc (collarPunctureHomologyIso n (n+1) ε hp hε).hom,
    (collarPunctureHomologyIso n (n+1) ε hp hε).hom_inv_id,Category.id_comp,
    actualCubePair_split_unit n ε hp hε]

theorem punctureClass_ne_zero (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureClass n ε hp hε ≠ 0 := by
  intro hz
  have h : punctureHomologyOrientation n ε hp hε (punctureClass n ε hp hε) = 1 :=
    congrArg (fun f : Coeff ⟶ Coeff => f 1) (punctureClass_split_unit n ε hp hε)
  rw [hz,map_zero] at h
  exact zero_ne_one h

#print axioms punctureGenerator_natural
#print axioms punctureGenerator_cycle
#print axioms punctureCycleLift_beta
#print axioms punctureCycleLift_natural
#print axioms punctureClassMap_natural
#print axioms punctureOrientation_closed
#print axioms punctureOrientation_eval
#print axioms punctureOrientation_unit
#print axioms punctureClass_split_unit
#print axioms punctureClass_ne_zero
end
end WST.Hodge.CubePuncturePrimitive
