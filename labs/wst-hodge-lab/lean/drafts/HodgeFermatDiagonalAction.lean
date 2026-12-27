import HodgeFermatSingularBetti

/-! Actual diagonal automorphisms of the complex projective point quotient
and induced maps of its singular integral homology. No Pham comparison
or identification of any supplied character basis is assumed. -/
namespace WST.Hodge.FermatDiagonalAction
open CategoryTheory AlgebraicTopology
open WST.Hodge.FermatSingularBetti
open scoped BigOperators

def Phase := {a : Fin 6 → ℂ // ∀ i, a i ^ 6 = 1}

theorem phase_ne_zero (a : Phase) (i : Fin 6) : a.val i ≠ 0 := by
  intro h
  have h' := a.property i
  rw [h] at h'
  norm_num at h'

def diagVec (a : Phase) (x : Fin 6 → ℂ) : Fin 6 → ℂ :=
  fun i => a.val i * x i

theorem diag_form (a : Phase) (x : Fin 6 → ℂ) :
    fermatForm (diagVec a x) = fermatForm x := by
  simp [fermatForm, diagVec, mul_pow, a.property]

def coneAction (a : Phase) (x : NonzeroFermat) : NonzeroFermat :=
  ⟨diagVec a x.val, by
    constructor
    · intro h
      apply x.property.1
      funext i
      have hi : a.val i * x.val i = 0 := congrFun h i
      exact (mul_eq_zero.mp hi).resolve_left (phase_ne_zero a i)
    · rw [diag_form, x.property.2]⟩

theorem coneAction_continuous (a : Phase) : Continuous (coneAction a) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  exact continuous_const.mul ((continuous_apply i).comp continuous_subtype_val)

theorem coneAction_equiv (a : Phase) {x y : NonzeroFermat}
    (h : projectiveSetoid.r x y) :
    projectiveSetoid.r (coneAction a x) (coneAction a y) := by
  obtain ⟨c,hc,hy⟩ := h
  refine ⟨c,hc,?_⟩
  funext i
  change a.val i * y.val i = c * (a.val i * x.val i)
  rw [hy]
  change a.val i * (c * x.val i) = c * (a.val i * x.val i)
  ring

def projectiveAction (a : Phase) : FermatX → FermatX :=
  Quotient.map (coneAction a) (fun _ _ h => coneAction_equiv a h)

theorem projectiveAction_continuous (a : Phase) :
    Continuous (projectiveAction a) := by
  exact continuous_quot_map (fun _ _ h => coneAction_equiv a h) (coneAction_continuous a)

def diagonalMap (a : Phase) : fermatTop ⟶ fermatTop :=
  TopCat.ofHom ⟨projectiveAction a, projectiveAction_continuous a⟩

noncomputable def phaseInv (a : Phase) : Phase :=
  ⟨fun i => (a.val i)⁻¹, fun i => by rw [inv_pow, a.property, inv_one]⟩

theorem diagonal_inverse (a : Phase) :
    diagonalMap a ≫ diagonalMap (phaseInv a) = 𝟙 fermatTop := by
  ext x
  refine Quotient.inductionOn x ?_
  intro v
  change Quotient.mk _ (coneAction (phaseInv a) (coneAction a v)) = Quotient.mk _ v
  apply congrArg (Quotient.mk projectiveSetoid)
  apply Subtype.ext
  funext i
  change (a.val i)⁻¹ * (a.val i * v.val i) = v.val i
  rw [← mul_assoc, inv_mul_cancel₀ (phase_ne_zero a i), one_mul]

noncomputable def homologyAction (a : Phase) (n : ℕ) :
    integralHomology n ⟶ integralHomology n :=
  ((singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)).map (diagonalMap a)

theorem homologyAction_inverse (a : Phase) (n : ℕ) :
    homologyAction a n ≫ homologyAction (phaseInv a) n = 𝟙 (integralHomology n) := by
  let F := (singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)
  change F.map (diagonalMap a) ≫ F.map (diagonalMap (phaseInv a)) = 𝟙 (F.obj fermatTop)
  rw [← F.map_comp, diagonal_inverse]
  exact F.map_id fermatTop

#print axioms phase_ne_zero
#print axioms diag_form
#print axioms coneAction_continuous
#print axioms coneAction_equiv
#print axioms projectiveAction_continuous
#print axioms diagonal_inverse
#print axioms homologyAction_inverse
end WST.Hodge.FermatDiagonalAction
