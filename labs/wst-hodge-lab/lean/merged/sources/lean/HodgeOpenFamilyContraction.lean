import HodgeLocallyNilpotentContraction
import HodgeOpenFamilyQuotient
import Mathlib.Algebra.Homology.Homotopy

/-! Actual arbitrary-family quotient contraction from qualified geometric
pointwise nilpotence and descended S/T/d equations. No extra algebraic
exactness or projectivity hypothesis. -/
noncomputable section
namespace WST.Hodge.OpenFamilyContraction
open CategoryTheory Limits
open WST.Hodge.OpenFamilySubdivision
open WST.Hodge.OpenFamilyQuotient
open WST.Hodge.LocallyNilpotentContraction

variable {ι : Type*} (X : TopCat.{0}) (A : Set X) (U : ι → Set X)

noncomputable abbrev Q := familyComplex X A U
abbrev C (n : ℕ) : Type := familyObj X A U n

def dA (n : ℕ) : C X A U (n+1) →+ C X A U n :=
  (famD X A U (n+1) n).hom.toAddMonoidHom

def sA (n : ℕ) : C X A U n →+ C X A U n :=
  (familyS X A U n).hom.toAddMonoidHom

def tA (n : ℕ) : C X A U n →+ C X A U (n+1) :=
  (familyT X A U n).hom.toAddMonoidHom

theorem dS (n : ℕ) (x : C X A U (n+1)) :
    dA X A U n (sA X A U (n+1) x) =
      sA X A U n (dA X A U n x) :=
  congrArg (fun f : familyObj X A U (n+1) ⟶ familyObj X A U n => f x)
    (familyS_comm X A U n)

theorem dT_bottom (x : C X A U 0) :
    dA X A U 0 (tA X A U 0 x) = sA X A U 0 x - x :=
  congrArg (fun f : familyObj X A U 0 ⟶ familyObj X A U 0 => f x)
    (familyT_comm_zero X A U)

theorem dT_positive (n : ℕ) (x : C X A U (n+1)) :
    dA X A U (n+1) (tA X A U (n+1) x) +
      tA X A U n (dA X A U n x) = sA X A U (n+1) x - x :=
  congrArg (fun f : familyObj X A U (n+1) ⟶ familyObj X A U (n+1) => f x)
    (familyT_comm X A U n)

theorem iter_eq_familyPower (n k : ℕ) (x : C X A U n) :
    iter (sA X A U n) k x = familyPower X A U n k x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change sA X A U n (iter (sA X A U n) k x) = sA X A U n (familyPower X A U n k x)
    exact congrArg (sA X A U n) ih

theorem familyNil (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i)
    (n : ℕ) (x : C X A U n) : ∃ k, iter (sA X A U n) k x = 0 := by
  obtain ⟨k,hk⟩ := family_pointwise_nilpotence X A U n x hop hc
  exact ⟨k,(iter_eq_familyPower X A U n k x).trans hk⟩

def actualHom {i j : ℕ} (f : C X A U i →+ C X A U j) :
    (Q X A U).X i ⟶ (Q X A U).X j := by
  exact @ModuleCat.ofHom ℤ _ ((Q X A U).X i) ((Q X A U).X j)
    ((Q X A U).X i).isAddCommGroup ((Q X A U).X i).isModule
    ((Q X A U).X j).isAddCommGroup ((Q X A U).X j).isModule {
    toFun := fun x : (Q X A U).X i => (f x : (Q X A U).X j)
    map_add' := fun x y => f.map_add x y
    map_smul' := by
      intro r x
      change f (((Q X A U).X i).isModule.smul r x) =
        ((Q X A U).X j).isModule.smul r (f x)
      exact (congrArg f (int_smul_eq_zsmul ((Q X A U).X i).isModule r x)).trans
        ((f.map_zsmul r x).trans (int_smul_eq_zsmul ((Q X A U).X j).isModule r (f x)).symm) }

variable (nil : ∀ n (x : C X A U n), ∃ k, iter (sA X A U n) k x = 0)

/-- Chosen genuine quotient homotopy maps, using the already-qualified
bridge from additive carriers to the actual ModuleCat integral action. -/
def localAt (n : ℕ) : (Q X A U).X n ⟶ (Q X A U).X (n+1) :=
  actualHom X A U
    (contraction (C X A U) (sA X A U) (tA X A U) nil n)

theorem localAt_bottom :
    localAt X A U nil 0 ≫ (Q X A U).d 1 0 = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change dA X A U 0 (contraction (C X A U) (sA X A U) (tA X A U) nil 0 x) = x
  exact contraction_bottom (C X A U) (dA X A U) (sA X A U) (tA X A U)
    (dT_bottom X A U) nil x

theorem localAt_positive (n : ℕ) :
    (Q X A U).d (n+1) n ≫ localAt X A U nil n +
      localAt X A U nil (n+1) ≫ (Q X A U).d (n+2) (n+1) = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change contraction (C X A U) (sA X A U) (tA X A U) nil n (dA X A U n x) +
    dA X A U (n+1) (contraction (C X A U) (sA X A U) (tA X A U) nil (n+1) x) = x
  exact (add_comm _ _).trans
    (contraction_positive (C X A U) (dA X A U) (sA X A U) (tA X A U)
      (dS X A U) (dT_positive X A U) nil n x)

def localFamily (i j : ℕ) : (Q X A U).X i ⟶ (Q X A U).X j :=
  if h : j = i+1 then by subst j; exact localAt X A U nil i else 0

theorem localFamily_adjacent (n : ℕ) :
    localFamily X A U nil n (n+1) = localAt X A U nil n := by
  simp [localFamily]

/-- The actual quotient identity is homotopic to zero under elementwise
nilpotence alone, not an extra exactness or projectivity hypothesis. -/
def localQuotientContraction : Homotopy (𝟙 (Q X A U)) 0 where
  hom := localFamily X A U nil
  zero i j h := by
    have hh : j ≠ i+1 := by
      intro hj
      apply h
      simp [ComplexShape.down_Rel, hj]
    simp [localFamily, hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex, Homotopy.prevD_chainComplex, localFamily_adjacent]
      change 𝟙 ((Q X A U).X 0) = 0 + localAt X A U nil 0 ≫ (Q X A U).d 1 0 + 0
      rw [zero_add,add_zero,localAt_bottom]
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex,
        localFamily_adjacent,localFamily_adjacent]
      change 𝟙 ((Q X A U).X (n+1)) =
        (Q X A U).d (n+1) n ≫ localAt X A U nil n +
        localAt X A U nil (n+1) ≫ (Q X A U).d (n+2) (n+1) + 0
      rw [add_zero,localAt_positive]

include nil in
theorem localHomology_id_zero (n : ℕ) : 𝟙 ((Q X A U).homology n) = 0 := by
  simpa using (localQuotientContraction X A U nil).homologyMap_eq n

include nil in
theorem localHomology_isZero (n : ℕ) : IsZero ((Q X A U).homology n) :=
  (IsZero.iff_id_eq_zero _).mpr (localHomology_id_zero X A U nil n)

/-- Actual arbitrary open-cover quotient is contractible, including degree zero. -/
def openFamilyContraction (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i) :
    Homotopy (𝟙 (Q X A U)) 0 :=
  localQuotientContraction X A U (familyNil X A U hop hc)

theorem openFamilyHomology_isZero (hop : ∀ i, IsOpen (U i)) (hc : Set.univ ⊆ ⋃ i, U i)
    (n : ℕ) : IsZero ((Q X A U).homology n) :=
  localHomology_isZero X A U (familyNil X A U hop hc) n

#print axioms openFamilyContraction
#print axioms openFamilyHomology_isZero
#print axioms dS
#print axioms dT_bottom
#print axioms dT_positive
#print axioms iter_eq_familyPower
#print axioms familyNil
#print axioms actualHom
#print axioms localAt_bottom
#print axioms localAt_positive
#print axioms localQuotientContraction
#print axioms localHomology_id_zero
#print axioms localHomology_isZero
end WST.Hodge.OpenFamilyContraction
