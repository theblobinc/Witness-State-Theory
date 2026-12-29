import HodgeCubePunctureChainOrientation

/-! Actual homology class of the directly projected signed cube
and its integral homology left inverse by the qualified closed
puncture orientation functional. The class is split primitive/nonzero;
the whole local rank is not asserted. -/

namespace WST.Hodge.CubePuncturePrimitive
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeRadialPair WST.Hodge.CubePuncturePairSupport WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubePunctureRelative WST.Hodge.CubePairPrimitive
open WST.Hodge.CubePunctureChainOrientation
noncomputable section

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

def punctureHomologyOrientation (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (punctureC n).homology (n+1) ⟶ Coeff :=
  homologyFunctional (punctureC n) n (punctureOrientationFunctional n ε hp hε)
    (punctureOrientation_closed n ε hp hε)

theorem punctureClass_chain_eval (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureClassMap n ε hp hε ≫ punctureHomologyOrientation n ε hp hε =
      punctureGenerator n ≫ punctureOrientationFunctional n ε hp hε := by
  unfold punctureClassMap punctureHomologyOrientation
  rw [Category.assoc,homologyFunctional_beta,← Category.assoc,punctureCycleLift_beta]

theorem punctureClass_split_unit (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureClassMap n ε hp hε ≫ punctureHomologyOrientation n ε hp hε = 𝟙 Coeff := by
  rw [punctureClass_chain_eval n ε hp hε]
  apply ModuleCat.hom_ext
  apply LinearMap.ext_ring
  exact punctureOrientation_unit n ε hp hε

theorem punctureClass_ne_zero (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    punctureClass n ε hp hε ≠ 0 := by
  intro hz
  have h : punctureHomologyOrientation n ε hp hε (punctureClass n ε hp hε) = 1 :=
    congrArg (fun f : Coeff ⟶ Coeff => f 1) (punctureClass_split_unit n ε hp hε)
  rw [hz,map_zero] at h
  exact zero_ne_one h

#print axioms punctureCycleLift_beta
#print axioms punctureCycleLift_natural
#print axioms punctureClassMap_natural
#print axioms punctureHomologyOrientation
#print axioms punctureClass_chain_eval
#print axioms punctureClass_split_unit
#print axioms punctureClass_ne_zero
end
end WST.Hodge.CubePuncturePrimitive
