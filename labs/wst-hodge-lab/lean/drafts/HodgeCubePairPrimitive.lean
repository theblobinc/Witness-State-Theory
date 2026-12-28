import HodgeCubeCollarEvaluationTransfer

/-! UNQUALIFIED DRAFT: typed correction compile hit wall timeout, no receipt.
An integral closed collar functional evaluating 1 yields a genuine
homology retraction on the full union-relative ordered cube class.
This is a conditional split primitive/nonzero result, pending explicit
qualified unit collar cocycle. No claim that the whole homology is rank one. -/

namespace WST.Hodge.CubePairPrimitive
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeCollarFamilyKernel WST.Hodge.CubeCollarEvaluationTransfer
noncomputable section

/-- Any closed integral functional descends to actual homology in positive degree. -/
def homologyFunctional (C : ChainComplex (ModuleCat.{0} ℤ) ℕ) (n : ℕ)
    (φ : C.X (n+1) ⟶ Coeff) (hφ : C.d (n+2) (n+1) ≫ φ = 0) :
    C.homology (n+1) ⟶ Coeff := by
  let ψ : (C.sc (n+1)).X₂ ⟶ Coeff := φ
  exact (C.sc (n+1)).descHomology ((C.sc (n+1)).iCycles ≫ ψ) (by
    rw [← Category.assoc,ShortComplex.toCycles_i]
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

#print axioms homologyFunctional
#print axioms homologyFunctional_beta
#print axioms pairCycleLift_beta
#print axioms pairHomologyFunctional_chain_eval
#print axioms cubePair_split_unit
#print axioms cubePairClass_ne_zero_of_unit
end
end WST.Hodge.CubePairPrimitive
