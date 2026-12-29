import HodgeFermatSingularBetti
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic.FinCases

/-! An actual linear projective plane in the Fermat fourfold, with maps
on integral singular homology and evaluation duals. This does not
identify an orientation generator or prove Poincare duality. -/
namespace WST.Hodge.FermatPlaneMap
open CategoryTheory AlgebraicTopology
open WST.Hodge.FermatSingularBetti
open scoped BigOperators

def NonzeroPlane := {x : Fin 3 → ℂ // x ≠ 0}

instance : TopologicalSpace NonzeroPlane :=
  inferInstanceAs (TopologicalSpace {x : Fin 3 → ℂ // x ≠ 0})

def planeSetoid : Setoid NonzeroPlane where
  r x y := ∃ c : ℂ, c ≠ 0 ∧ y.val = c • x.val
  iseqv := {
    refl x := ⟨1, one_ne_zero, by simp⟩
    symm := by
      rintro x y ⟨c, hc, h⟩
      exact ⟨c⁻¹, inv_ne_zero hc, by rw [h, smul_smul, inv_mul_cancel₀ hc, one_smul]⟩
    trans := by
      rintro x y z ⟨c, hc, h⟩ ⟨d, hd, h'⟩
      exact ⟨d*c, mul_ne_zero hd hc, by rw [h', h, smul_smul]⟩ }

def Plane := Quotient planeSetoid
instance : TopologicalSpace Plane :=
  inferInstanceAs (TopologicalSpace (Quotient planeSetoid))

def planeTop : TopCat := TopCat.of Plane

def planeVec (eta x : Fin 3 → ℂ) : Fin 6 → ℂ :=
  ![x 0, eta 0 * x 0, x 1, eta 1 * x 1, x 2, eta 2 * x 2]

def unpair (x : Fin 6 → ℂ) : Fin 3 → ℂ := ![x 0, x 2, x 4]

theorem unpair_planeVec (eta x : Fin 3 → ℂ) : unpair (planeVec eta x) = x := by
  funext i
  fin_cases i <;> simp [unpair, planeVec]

theorem planeVec_nonzero (eta : Fin 3 → ℂ) (x : NonzeroPlane) : planeVec eta x.val ≠ 0 := by
  intro h
  apply x.property
  have h' := congrArg unpair h
  rw [unpair_planeVec] at h'
  exact h'.trans (by funext i; fin_cases i <;> simp [unpair])

theorem planeVec_fermat (eta x : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) :
    fermatForm (planeVec eta x) = 0 := by
  simp [fermatForm, planeVec, Fin.sum_univ_succ, mul_pow, he]
  ring

def coneMap (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) (x : NonzeroPlane) :
    NonzeroFermat :=
  ⟨planeVec eta x.val, planeVec_nonzero eta x, planeVec_fermat eta x.val he⟩

theorem planeVec_smul (eta x : Fin 3 → ℂ) (c : ℂ) :
    planeVec eta (c • x) = c • planeVec eta x := by
  funext i
  fin_cases i <;> simp [planeVec, Pi.smul_apply, smul_eq_mul] <;> ring

theorem coneMap_equiv (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1)
    {x y : NonzeroPlane} (h : planeSetoid.r x y) :
    projectiveSetoid.r (coneMap eta he x) (coneMap eta he y) := by
  obtain ⟨c,hc,hy⟩ := h
  exact ⟨c,hc,by change planeVec eta y.val = c • planeVec eta x.val; rw [hy, planeVec_smul]⟩

theorem coneMap_continuous (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) :
    Continuous (coneMap eta he) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  fin_cases i <;> simp only [coneMap, planeVec, Matrix.cons_val_zero, Matrix.cons_val_succ]
  all_goals first
    | exact (continuous_apply _).comp continuous_subtype_val
    | exact continuous_const.mul ((continuous_apply _).comp continuous_subtype_val)

def planeMap (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) : Plane → FermatX :=
  Quotient.map (coneMap eta he) (fun _ _ h => coneMap_equiv eta he h)

theorem planeMap_continuous (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) :
    Continuous (planeMap eta he) :=
  continuous_quot_map (fun _ _ h => coneMap_equiv eta he h) (coneMap_continuous eta he)

theorem planeMap_injective (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) :
    Function.Injective (planeMap eta he) := by
  intro u v
  refine Quotient.inductionOn₂ u v ?_
  intro x y h
  have hr : projectiveSetoid.r (coneMap eta he x) (coneMap eta he y) := Quotient.exact h
  obtain ⟨c,hc,hy⟩ := hr
  change planeVec eta y.val = c • planeVec eta x.val at hy
  rw [← planeVec_smul] at hy
  apply Quotient.sound
  exact ⟨c,hc,by simpa only [unpair_planeVec] using congrArg unpair hy⟩

def planeInclusion (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) :
    planeTop ⟶ fermatTop :=
  TopCat.ofHom ⟨planeMap eta he, planeMap_continuous eta he⟩

noncomputable def planeHomology (n : ℕ) : ModuleCat ℤ :=
  ((singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)).obj planeTop

noncomputable def planePush (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1) (n : ℕ) :
    planeHomology n ⟶ integralHomology n :=
  ((singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)).map (planeInclusion eta he)

noncomputable def planePullEvaluation (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1)
    (f : MiddleEvaluationDual) : planeHomology 4 ⟶ ModuleCat.of ℤ ℤ :=
  planePush eta he 4 ≫ f

theorem plane_evaluation_natural (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1)
    (f : MiddleEvaluationDual) (x : planeHomology 4) :
    planePullEvaluation eta he f x = f (planePush eta he 4 x) := rfl

#print axioms unpair_planeVec
#print axioms planeVec_nonzero
#print axioms planeVec_fermat
#print axioms planeVec_smul
#print axioms coneMap_continuous
#print axioms planeMap_injective
#print axioms plane_evaluation_natural
end WST.Hodge.FermatPlaneMap
