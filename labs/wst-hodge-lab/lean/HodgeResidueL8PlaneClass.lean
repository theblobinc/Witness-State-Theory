import HodgeFermatSingularBetti
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! The plane fundamental class for the residue-correspondence
obligation L8, at the degree-one plane component.

Companion to `lean/HodgeResidueL8Plane.lean`, whose structure
`L8PlanePremises` names four uninstantiated definitional premises.
This module supplies the first of them, the plane fundamental class,
and states exactly what remains.

PART I is the plane package of the draft
`lean/drafts/HodgeFermatPlaneMap.lean`, ported into `lean/` with one
repair: the draft imports `Mathlib.Data.Matrix.Notation`, whose
olean does not exist in the pinned fleet image (`wst-lean:v4.35.0`,
Mathlib 56a00585), so the draft never compiled there; the vector
notation it uses lives in `Mathlib.Data.Fin.VecNotation`, whose olean
does exist, and that is the import used here. No statement of the
draft is changed. The package gives: the linear plane
`Plane = ℂP²` (the quotient of the nonzero vectors of `ℂ³` by
scaling), its parametrization into the Fermat sextic fourfold `X`
(coordinate pairs `(x, ηx)` with `η⁶ = -1`, so each pair contributes
`x⁶ + (ηx)⁶ = 0` to the Fermat form), the induced inclusion
`planeInclusion : planeTop ⟶ fermatTop`, the plane's own integral
singular homology `planeHomology`, and the pushforward
`planePush : planeHomology n ⟶ integralHomology n`.

PART II is the new content. An orientation datum for the plane is a
chosen class `gen` in `planeHomology 4` together with the assertion
that `gen` generates that group as a `ℤ`-module. Given any such
datum, the plane fundamental class is DEFINED as the pushforward

    planeClass = planePush gen : integralHomology 4,

and `plane_fundamental_class_of_orientation` proves that this class
satisfies exactly the content that the first field of
`L8PlanePremises` names: it is an element of `integralHomology 4`
equal to the pushforward, under the plane inclusion, of a generator
of the plane's own fourth homology. So field (1) is dischargeable
relative to one datum, `PlaneOrientation`.

WHAT IS *NOT* SUPPLIED, stated plainly: no term of `PlaneOrientation`
is constructed. The generation assertion in it is the classical fact
`H₄(ℂP²; ℤ) ≅ ℤ`; the pinned Mathlib contains no computation of the
singular homology of `ℂP²` (or of any projective space), so the
assertion cannot currently be proved inside the formal layer, and
this module does not pretend otherwise — the datum isolates that one
classical input as data, with its exact statement, instead of leaving
field (1) as an uninterpreted `Prop`. The datum carries no pairing
values and no statement about `X`: nothing about `21`, `125/6`, or
the residue side is assumed anywhere in this module.

The remaining fields of `L8PlanePremises` are untouched:
`intersection_pairing` (2) is not supplied — the only pairing the
present layer defines is evaluation of a homology class against a
`MiddleEvaluationDual` functional (see `planeClass_evaluation`),
which is a pairing of homology against the evaluation dual, not an
intersection pairing of homology against itself; converting it into
one is exactly the universal-coefficient content of field (3),
`uct_identification`, which also remains open, as does field (4),
`residue_plane_representative`. L8 remains OPEN. -/

namespace WST.Hodge.ResidueL8PlaneClass

open CategoryTheory AlgebraicTopology
open WST.Hodge.FermatSingularBetti
open scoped BigOperators

/-! ## Part I — the plane package (ported from the draft
    `lean/drafts/HodgeFermatPlaneMap.lean`, import repaired) -/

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
  fin_cases i <;> simp only [planeVec, Matrix.cons_val_zero', Matrix.cons_val_succ']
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

/-! ## Part II — the orientation datum and the plane fundamental class -/

/-- An orientation datum for the plane: a chosen class `gen` in the
    plane's own fourth integral homology which generates that group
    as a `ℤ`-module — every class is an integer multiple of `gen`.

    This is a structure of DATA, not a proved fact: the generation
    assertion is the classical computation `H₄(ℂP²; ℤ) ≅ ℤ`, which
    the pinned Mathlib cannot currently supply, so it is carried
    here as the exact statement a future homology computation (or a
    hand-built fundamental cycle in the singular complex) would have
    to discharge. The datum asserts nothing about pairings, nothing
    about `X`, and nothing about residues. -/
structure PlaneOrientation where
  /-- The chosen orientation generator of the plane's fourth
      integral homology. -/
  gen : planeHomology 4
  /-- `gen` generates `planeHomology 4` as a `ℤ`-module. -/
  generates : ∀ y : planeHomology 4, ∃ n : ℤ, y = n • gen

/-- The plane fundamental class `[P]`: the pushforward, under the
    plane inclusion, of the orientation datum's generator. This is
    an actual element of `integralHomology 4` — the class whose
    existence the first field of `L8PlanePremises` in
    `lean/HodgeResidueL8Plane.lean` names. -/
noncomputable def planeClass (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1)
    (O : PlaneOrientation) : integralHomology 4 :=
  planePush eta he 4 O.gen

/-- The content of the first field of `L8PlanePremises`, as a single
    proposition: for every admissible plane parametrization there is
    a generator of the plane's own fourth homology and a class in
    `integralHomology 4` which is that generator's pushforward under
    the plane inclusion. -/
def PlaneFundamentalClassStatement : Prop :=
  ∀ (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1),
    ∃ (gen : planeHomology 4) (cl : integralHomology 4),
      (∀ y : planeHomology 4, ∃ n : ℤ, y = n • gen) ∧
      cl = planePush eta he 4 gen

/-- Field (1) of `L8PlanePremises` is dischargeable relative to an
    orientation datum: from any `PlaneOrientation`, the plane
    fundamental class exists with exactly the stated content, the
    witness being `planeClass` itself. The only input is the datum;
    no pairing value and no conclusion of L8 is assumed. -/
theorem plane_fundamental_class_of_orientation (O : PlaneOrientation) :
    PlaneFundamentalClassStatement := by
  intro eta he
  exact ⟨O.gen, planeClass eta he O, O.generates, rfl⟩

/-- Evaluation of the plane fundamental class against an evaluation
    functional factors through the plane, by functoriality: this is
    the only pairing statement the present formal layer supports for
    `[P]`, and it is a statement about the evaluation dual, not an
    intersection pairing on `integralHomology 4`. -/
theorem planeClass_evaluation (eta : Fin 3 → ℂ) (he : ∀ i, eta i ^ 6 = -1)
    (O : PlaneOrientation) (f : MiddleEvaluationDual) :
    f (planeClass eta he O) = planePullEvaluation eta he f O.gen :=
  (plane_evaluation_natural eta he f O.gen).symm

#print axioms unpair_planeVec
#print axioms planeVec_nonzero
#print axioms planeVec_fermat
#print axioms planeVec_smul
#print axioms coneMap_continuous
#print axioms planeMap_injective
#print axioms plane_evaluation_natural
#print axioms plane_fundamental_class_of_orientation
#print axioms planeClass_evaluation

end WST.Hodge.ResidueL8PlaneClass
