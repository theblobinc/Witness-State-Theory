import HodgeCubeCollarEvaluationTransfer
import HodgeCubeCollarCupFunctional

/-! An integral closed collar functional evaluating 1 yields a genuine
homology retraction on the full union-relative ordered cube class.
The explicit qualified collar cup functional supplies the premise for
0 < ε < 1/2. No claim that the whole homology is rank one. -/

namespace WST.Hodge.CubePairPrimitive
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeCollarFamilyKernel WST.Hodge.CubeCollarEvaluationTransfer
open WST.Hodge.CubeCollarCupFunctional
noncomputable section

/-- Any closed integral functional descends to actual homology in positive degree. -/
def homologyFunctional (C : ChainComplex (ModuleCat.{0} ℤ) ℕ) (n : ℕ)
    (φ : C.X (n+1) ⟶ Coeff) (hφ : C.d (n+2) (n+1) ≫ φ = 0) :
    C.homology (n+1) ⟶ Coeff := by
  let ψ : (C.sc (n+1)).X₂ ⟶ Coeff := φ
  exact (C.sc (n+1)).descHomology ((C.sc (n+1)).iCycles ≫ ψ) (by
    calc
      _ = ((C.sc (n+1)).toCycles ≫ (C.sc (n+1)).iCycles) ≫ ψ :=
        (Category.assoc _ _ _).symm
      _ = (C.sc (n+1)).f ≫ ψ :=
        congrArg (fun k => k ≫ ψ) (ShortComplex.toCycles_i (C.sc (n+1)))
      _ = 0 := by
        change C.d ((ComplexShape.down ℕ).prev (n+1)) (n+1) ≫ φ = 0
        have hp : (ComplexShape.down ℕ).prev (n+1) = n+2 :=
          (ComplexShape.down ℕ).prev_eq' (show (ComplexShape.down ℕ).Rel (n+2) (n+1) from rfl)
        rw [hp]
        exact hφ)

lemma homologyFunctional_beta (C : ChainComplex (ModuleCat.{0} ℤ) ℕ) (n : ℕ)
    (φ : C.X (n+1) ⟶ Coeff) (hφ : C.d (n+2) (n+1) ≫ φ = 0) :
    C.homologyπ (n+1) ≫ homologyFunctional C n φ hφ =
      C.iCycles (n+1) ≫ φ :=
  ShortComplex.π_descHomology _ _ _

def pairHomologyFunctional (d : ℕ) (ε : ℝ)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff)
    (hφ : (collarComplex (d+1) ε).d (d+2) (d+1) ≫ φ = 0) :
    relativeHomology (X d) (B d ε) (d+1) ⟶ Coeff :=
  homologyFunctional (relativeComplex (X d) (B d ε)) d
    (pairFunctional d ε φ) (pairFunctional_closed d ε φ hφ)

lemma pairCycleLift_beta (d : ℕ) (ε : ℝ) (hε : 0 < ε) :
    pairCycleLift d ε hε ≫
      (relativeComplex (X d) (B d ε)).iCycles (d+1) = cubePairGenerator d ε := by
  unfold pairCycleLift
  apply HomologicalComplex.liftCycles_i

theorem pairHomologyFunctional_chain_eval (d : ℕ) (ε : ℝ) (hε : 0 < ε)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff)
    (hφ : (collarComplex (d+1) ε).d (d+2) (d+1) ≫ φ = 0) :
    cubePairClassMap d ε hε ≫ pairHomologyFunctional d ε φ hφ =
      cubeCollarGenerator d ε ≫ φ := by
  unfold cubePairClassMap pairHomologyFunctional
  rw [Category.assoc,homologyFunctional_beta,← Category.assoc,pairCycleLift_beta,
    pairFunctional_evaluation d ε hε φ hφ]

/-- The actual relative cube class map has a left inverse under the
unit collar cocycle premise. This is stronger than nonzero class. -/
theorem cubePair_split_unit (d : ℕ) (ε : ℝ) (hε : 0 < ε)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff)
    (hφ : (collarComplex (d+1) ε).d (d+2) (d+1) ≫ φ = 0)
    (heval : φ (cubeCollarGenerator d ε 1) = 1) :
    cubePairClassMap d ε hε ≫ pairHomologyFunctional d ε φ hφ = 𝟙 Coeff := by
  rw [pairHomologyFunctional_chain_eval d ε hε φ hφ]
  apply ModuleCat.hom_ext
  apply LinearMap.ext_ring
  exact heval

theorem cubePairClass_ne_zero_of_unit (d : ℕ) (ε : ℝ) (hε : 0 < ε)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff)
    (hφ : (collarComplex (d+1) ε).d (d+2) (d+1) ≫ φ = 0)
    (heval : φ (cubeCollarGenerator d ε 1) = 1) :
    cubePairClass d ε hε ≠ 0 := by
  intro hz
  have h : pairHomologyFunctional d ε φ hφ (cubePairClass d ε hε) = 1 :=
    congrArg (fun f : Coeff ⟶ Coeff => f 1) (cubePair_split_unit d ε hε φ hφ heval)
  rw [hz,map_zero] at h
  exact zero_ne_one h

/-- Explicit closed full-pair functional, obtained from the qualified
ordered point cup on the actual collar-sum complex. -/
def actualPairOrientationFunctional (d : ℕ) (ε : ℝ) (hε : ε < 1/2) :
    (relativeComplex (X d) (B d ε)).X (d+1) ⟶ Coeff :=
  pairFunctional d ε (collarCupFunctional d ε hε)

theorem actualPairOrientation_closed (d : ℕ) (ε : ℝ) (hε : ε < 1/2) :
    (relativeComplex (X d) (B d ε)).d (d+2) (d+1) ≫
      actualPairOrientationFunctional d ε hε = 0 :=
  pairFunctional_closed d ε (collarCupFunctional d ε hε)
    (collarCupFunctional_closed d ε hε)

theorem actualPairOrientation_unit (d : ℕ) (ε : ℝ) (hpos : 0 < ε) (hε : ε < 1/2) :
    actualPairOrientationFunctional d ε hε (cubePairGenerator d ε 1) = 1 :=
  pairFunctional_unit d ε hpos (collarCupFunctional d ε hε)
    (collarCupFunctional_closed d ε hε) (collarCupFunctional_unit d ε hε)

def actualPairHomologyOrientation (d : ℕ) (ε : ℝ) (hε : ε < 1/2) :
    relativeHomology (X d) (B d ε) (d+1) ⟶ Coeff :=
  pairHomologyFunctional d ε (collarCupFunctional d ε hε)
    (collarCupFunctional_closed d ε hε)

/-- A genuine integral left inverse to the actual cube class map. -/
theorem actualCubePair_split_unit (d : ℕ) (ε : ℝ) (hpos : 0 < ε) (hε : ε < 1/2) :
    cubePairClassMap d ε hpos ≫ actualPairHomologyOrientation d ε hε = 𝟙 Coeff :=
  cubePair_split_unit d ε hpos (collarCupFunctional d ε hε)
    (collarCupFunctional_closed d ε hε) (collarCupFunctional_unit d ε hε)

theorem actualCubePairClass_ne_zero (d : ℕ) (ε : ℝ) (hpos : 0 < ε) (hε : ε < 1/2) :
    cubePairClass d ε hpos ≠ 0 :=
  cubePairClass_ne_zero_of_unit d ε hpos (collarCupFunctional d ε hε)
    (collarCupFunctional_closed d ε hε) (collarCupFunctional_unit d ε hε)

#print axioms actualPairOrientationFunctional
#print axioms actualPairOrientation_closed
#print axioms actualPairOrientation_unit
#print axioms actualPairHomologyOrientation
#print axioms actualCubePair_split_unit
#print axioms actualCubePairClass_ne_zero
#print axioms homologyFunctional
#print axioms homologyFunctional_beta
#print axioms pairCycleLift_beta
#print axioms pairHomologyFunctional_chain_eval
#print axioms cubePair_split_unit
#print axioms cubePairClass_ne_zero_of_unit
end
end WST.Hodge.CubePairPrimitive
