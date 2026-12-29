import HodgeFermatSingularBetti

/-! Draft, not kernel-qualified. Actual coordinate-permutation maps of the
complex Fermat projective point quotient and their induced maps on integral
singular homology. This imports no geometry draft. The classical sign and
cross-chart Pham comparison is explained separately in
docs/PHAM_PERMUTATION_NATURALITY.md; it is not asserted below. -/

namespace WST.Hodge.FermatPermutationAction
open CategoryTheory AlgebraicTopology
open WST.Hodge.FermatSingularBetti
open scoped BigOperators

abbrev CoordinatePermutation := Equiv.Perm (Fin 6)

-- Pull the coordinate at p i into the output coordinate i.
def permVec (p : CoordinatePermutation) (x : Fin 6 → ℂ) : Fin 6 → ℂ :=
  fun i => x (p i)

theorem permVec_form (p : CoordinatePermutation) (x : Fin 6 → ℂ) :
    fermatForm (permVec p x) = fermatForm x := by
  unfold fermatForm permVec
  exact Equiv.sum_comp p (fun i => x i ^ 6)

theorem permVec_smul (p : CoordinatePermutation) (c : ℂ) (x : Fin 6 → ℂ) :
    permVec p (c • x) = c • permVec p x := by
  funext i
  rfl

theorem permVec_nonzero (p : CoordinatePermutation) {x : Fin 6 → ℂ}
    (hx : x ≠ 0) : permVec p x ≠ 0 := by
  intro h
  apply hx
  funext i
  have hi := congrFun h (p.symm i)
  simpa [permVec] using hi

def conePermutation (p : CoordinatePermutation) (x : NonzeroFermat) :
    NonzeroFermat :=
  ⟨permVec p x.val, permVec_nonzero p x.property.1, by
    rw [permVec_form, x.property.2]⟩

theorem conePermutation_continuous (p : CoordinatePermutation) :
    Continuous (conePermutation p) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  exact (continuous_apply (p i)).comp continuous_subtype_val

theorem conePermutation_equiv (p : CoordinatePermutation) {x y : NonzeroFermat}
    (h : projectiveSetoid.r x y) :
    projectiveSetoid.r (conePermutation p x) (conePermutation p y) := by
  obtain ⟨c,hc,hy⟩ := h
  refine ⟨c,hc,?_⟩
  change permVec p y.val = c • permVec p x.val
  rw [hy, permVec_smul]

def projectivePermutation (p : CoordinatePermutation) : FermatX → FermatX :=
  Quotient.map (conePermutation p) (fun _ _ h => conePermutation_equiv p h)

theorem projectivePermutation_continuous (p : CoordinatePermutation) :
    Continuous (projectivePermutation p) := by
  exact continuous_quot_map (fun _ _ h => conePermutation_equiv p h)
    (conePermutation_continuous p)

def permutationMap (p : CoordinatePermutation) : fermatTop ⟶ fermatTop :=
  TopCat.ofHom ⟨projectivePermutation p, projectivePermutation_continuous p⟩

-- Since permVec p x i = x (p i), reindexing by q after p has index q.trans p.
theorem permutationMap_comp (p q : CoordinatePermutation) :
    permutationMap p ≫ permutationMap q = permutationMap (q.trans p) := by
  ext x
  refine Quotient.inductionOn x ?_
  intro v
  change Quotient.mk _ (conePermutation q (conePermutation p v)) =
    Quotient.mk _ (conePermutation (q.trans p) v)
  apply congrArg (Quotient.mk projectiveSetoid)
  apply Subtype.ext
  rfl

theorem permutationMap_identity :
    permutationMap (Equiv.refl (Fin 6)) = 𝟙 fermatTop := by
  ext x
  refine Quotient.inductionOn x ?_
  intro v
  change Quotient.mk _ (conePermutation (Equiv.refl (Fin 6)) v) =
    Quotient.mk _ v
  apply congrArg (Quotient.mk projectiveSetoid)
  apply Subtype.ext
  rfl

theorem permutationMap_inverse (p : CoordinatePermutation) :
    permutationMap p ≫ permutationMap p.symm = 𝟙 fermatTop := by
  rw [permutationMap_comp]
  have hp : p.symm.trans p = Equiv.refl (Fin 6) := by
    ext i
    simp
  rw [hp, permutationMap_identity]

noncomputable def homologyPermutation (p : CoordinatePermutation) (n : ℕ) :
    integralHomology n ⟶ integralHomology n :=
  ((singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)).map
    (permutationMap p)

theorem homologyPermutation_comp (p q : CoordinatePermutation) (n : ℕ) :
    homologyPermutation p n ≫ homologyPermutation q n =
      homologyPermutation (q.trans p) n := by
  let F := (singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)
  change F.map (permutationMap p) ≫ F.map (permutationMap q) =
    F.map (permutationMap (q.trans p))
  rw [← F.map_comp, permutationMap_comp]

theorem homologyPermutation_identity (n : ℕ) :
    homologyPermutation (Equiv.refl (Fin 6)) n = 𝟙 (integralHomology n) := by
  let F := (singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)
  change F.map (permutationMap (Equiv.refl (Fin 6))) = 𝟙 (F.obj fermatTop)
  rw [permutationMap_identity]
  exact F.map_id fermatTop

theorem homologyPermutation_inverse (p : CoordinatePermutation) (n : ℕ) :
    homologyPermutation p n ≫ homologyPermutation p.symm n =
      𝟙 (integralHomology n) := by
  let F := (singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)
  change F.map (permutationMap p) ≫ F.map (permutationMap p.symm) =
    𝟙 (F.obj fermatTop)
  rw [← F.map_comp, permutationMap_inverse]
  exact F.map_id fermatTop

-- The evaluation dual is of actual singular middle homology. It is not
-- called H^4 here until the UCT comparison is supplied.
noncomputable def pullEvaluation (p : CoordinatePermutation) (f : MiddleEvaluationDual) :
    MiddleEvaluationDual :=
  homologyPermutation p 4 ≫ f

theorem pullEvaluation_apply (p : CoordinatePermutation) (f : MiddleEvaluationDual)
    (h : integralHomology 4) :
    pullEvaluation p f h = f (homologyPermutation p 4 h) := rfl

theorem pullEvaluation_comp (p q : CoordinatePermutation) (f : MiddleEvaluationDual) :
    pullEvaluation p (pullEvaluation q f) = pullEvaluation (q.trans p) f := by
  unfold pullEvaluation
  rw [← Category.assoc, homologyPermutation_comp]

theorem pullEvaluation_inverse (p : CoordinatePermutation) (f : MiddleEvaluationDual) :
    pullEvaluation p (pullEvaluation p.symm f) = f := by
  unfold pullEvaluation
  rw [← Category.assoc, homologyPermutation_inverse, Category.id_comp]

#print axioms permVec_form
#print axioms permVec_smul
#print axioms permVec_nonzero
#print axioms conePermutation_continuous
#print axioms conePermutation_equiv
#print axioms projectivePermutation_continuous
#print axioms permutationMap_comp
#print axioms permutationMap_identity
#print axioms permutationMap_inverse
#print axioms homologyPermutation_comp
#print axioms homologyPermutation_identity
#print axioms homologyPermutation_inverse
#print axioms pullEvaluation_apply
#print axioms pullEvaluation_comp
#print axioms pullEvaluation_inverse
end WST.Hodge.FermatPermutationAction
