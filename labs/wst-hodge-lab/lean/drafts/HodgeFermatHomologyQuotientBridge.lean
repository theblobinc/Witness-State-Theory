import HodgeFermatSingularBetti
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex

/-! DRAFT: concrete quotient presentation for the *actual* Mathlib integral
singular homology of FermatX. Only the qualified Betti module is imported.
No UCT, H_3 vanishing, freeness, Pham identification or geometry premise.
Needs a source-bound Lean 4.35.0 kernel qualification before promotion. -/

noncomputable section
namespace WST.Hodge.FermatHomologyQuotientBridge
open CategoryTheory AlgebraicTopology
open WST.Hodge.FermatSingularBetti

noncomputable def actualChains : ChainComplex (ModuleCat ℤ) ℕ :=
  ((singularChainComplexFunctor (ModuleCat ℤ)).obj (ModuleCat.of ℤ ℤ)).obj fermatTop

noncomputable abbrev middleSC := actualChains.sc' 5 4 3
noncomputable abbrev cycles4 := LinearMap.ker (actualChains.d 4 3).hom
noncomputable abbrev boundaryIntoCycles : actualChains.X 5 →ₗ[ℤ] cycles4 :=
  middleSC.moduleCatToCycles
noncomputable abbrev boundaries4 := LinearMap.range boundaryIntoCycles
noncomputable abbrev homologyQuot4 := cycles4 ⧸ boundaries4

theorem boundaryIntoCycles_apply (x : actualChains.X 5) :
    (boundaryIntoCycles x).val = actualChains.d 5 4 x := rfl

theorem actualHomology_eq : integralHomology 4 = actualChains.homology 4 := rfl

private theorem prev4 : (ComplexShape.down ℕ).prev 4 = 5 :=
  (ComplexShape.down ℕ).prev_eq' (show (ComplexShape.down ℕ).Rel 5 4 from rfl)

private theorem next4 : (ComplexShape.down ℕ).next 4 = 3 :=
  (ComplexShape.down ℕ).next_eq' (show (ComplexShape.down ℕ).Rel 4 3 from rfl)

noncomputable def middleHomologyIso : actualChains.homology 4 ≅ middleSC.homology :=
  actualChains.homologyIsoSc' 5 4 3 prev4 next4

noncomputable def quotientIso : integralHomology 4 ≅ ModuleCat.of ℤ homologyQuot4 := by
  change actualChains.homology 4 ≅ ModuleCat.of ℤ homologyQuot4
  exact middleHomologyIso ≪≫ middleSC.moduleCatHomologyIso

-- A class represented by an actual cycle, via the categorical cycle inclusion.
noncomputable def classOfCycle (x : cycles4) : integralHomology 4 :=
  middleHomologyIso.inv (middleSC.homologyπ (middleSC.moduleCatCyclesIso.inv x))

theorem quotientIso_inv_mkQ (x : cycles4) :
    quotientIso.inv (boundaries4.mkQ x) = classOfCycle x := by
  change middleHomologyIso.inv
    (middleSC.moduleCatHomologyIso.inv (boundaries4.mkQ x)) =
    middleHomologyIso.inv (middleSC.homologyπ (middleSC.moduleCatCyclesIso.inv x))
  exact congrArg (fun y : middleSC.homology => middleHomologyIso.inv y)
    (middleSC.moduleCatCyclesIso_inv_π_apply x).symm

-- Transport evaluation functionals, not a claim that cohomology already equals
-- the integral homology dual.
noncomputable def dualTransport :
    (ModuleCat.of ℤ homologyQuot4 ⟶ ModuleCat.of ℤ ℤ) ≃ MiddleEvaluationDual where
  toFun f := quotientIso.hom ≫ f
  invFun f := quotientIso.inv ≫ f
  left_inv f := by simp [← Category.assoc]
  right_inv f := by simp [← Category.assoc]

theorem dualTransport_beta
    (f : ModuleCat.of ℤ homologyQuot4 ⟶ ModuleCat.of ℤ ℤ) (x : cycles4) :
    dualTransport f (classOfCycle x) = f (boundaries4.mkQ x) := by
  rw [← quotientIso_inv_mkQ]
  change f (quotientIso.hom (quotientIso.inv (boundaries4.mkQ x))) =
    f (boundaries4.mkQ x)
  exact congrArg (fun y : ModuleCat.of ℤ homologyQuot4 => f y)
    (congrArg (fun g : ModuleCat.of ℤ homologyQuot4 ⟶ ModuleCat.of ℤ homologyQuot4 =>
      g (boundaries4.mkQ x)) quotientIso.inv_hom_id)

#print axioms boundaryIntoCycles_apply
#print axioms actualHomology_eq
#print axioms middleHomologyIso
#print axioms quotientIso
#print axioms classOfCycle
#print axioms quotientIso_inv_mkQ
#print axioms dualTransport
#print axioms dualTransport_beta
end WST.Hodge.FermatHomologyQuotientBridge
