import HodgeSmallQuotientFreeCore
import HodgeProjectiveExactContraction
import Mathlib.Algebra.Homology.Homotopy

/-! Actual small singular quotient contraction conditional only on its actual
degreewise exactness (including bottom surjectivity). The degreewise
projectivity is proved in the imported complement-basis module. No
small-chain acyclicity, subdivision mesh or excision is asserted. -/
noncomputable section
namespace WST.Hodge.ActualSmallQuotientContraction
open CategoryTheory Limits
open WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.ProjectiveExactContraction

variable (T : TopCat.{0}) (A U V : Set T)

noncomputable abbrev Q := quotientComplex T A U V

/-- A carrier alias fixes the additive group while allowing its canonical
integral module action, which need not be definitionally the ModuleCat action. -/
def carrier (n : ℕ) : Type := (Q T A U V).X n
local instance carrierGroup (n : ℕ) : AddCommGroup (carrier T A U V n) :=
  ((Q T A U V).X n).isAddCommGroup

@[instance_reducible] def actualModule (n : ℕ) : Module ℤ (carrier T A U V n) :=
  ((Q T A U V).X n).isModule

/-- The actual complement-basis projectivity holds for the canonical action
as well, since any integral module structure on this group is unique. -/
local instance carrierProjective (n : ℕ) : Module.Projective ℤ (carrier T A U V n) := by
  have hp : @Module.Projective ℤ _ (carrier T A U V n) _ (actualModule T A U V n) :=
    quotientComplex_degreewiseProjective T A U V n
  have h : actualModule T A U V n = (inferInstance : Module ℤ (carrier T A U V n)) :=
    Subsingleton.elim _ _
  exact Eq.mp (congrArg (fun m : Module ℤ (carrier T A U V n) =>
    @Module.Projective ℤ _ (carrier T A U V n) _ m) h) hp

def dCanon (n : ℕ) : carrier T A U V (n+1) →ₗ[ℤ] carrier T A U V n :=
  (show carrier T A U V (n+1) →+ carrier T A U V n from
    ((Q T A U V).d (n+1) n).hom.toAddMonoidHom).toIntLinearMap

variable
  (h0 : Function.Surjective ((Q T A U V).d 1 0))
  (he : ∀ n, LinearMap.range ((Q T A U V).d (n+2) (n+1)).hom =
    LinearMap.ker ((Q T A U V).d (n+1) n).hom)

include h0 in
theorem canonical_bottom_surjective : Function.Surjective (dCanon T A U V 0) := h0

include he in
theorem canonical_exact (n : ℕ) :
    LinearMap.range (dCanon T A U V (n+1)) = LinearMap.ker (dCanon T A U V n) := by
  ext x
  exact SetLike.ext_iff.mp (he n) x

/-- Transfer an additive map on carriers to the actual ModuleCat action.
Integer linearity follows from uniqueness of integral scalar multiplication. -/
def actualHom {i j : ℕ} (f : carrier T A U V i →+ carrier T A U V j) :
    (Q T A U V).X i ⟶ (Q T A U V).X j := by
  exact @ModuleCat.ofHom ℤ _ ((Q T A U V).X i) ((Q T A U V).X j)
    ((Q T A U V).X i).isAddCommGroup ((Q T A U V).X i).isModule
    ((Q T A U V).X j).isAddCommGroup ((Q T A U V).X j).isModule {
    toFun := fun x : (Q T A U V).X i => (f x : (Q T A U V).X j)
    map_add' := fun x y => f.map_add x y
    map_smul' := by
      intro r x
      change f ((actualModule T A U V i).smul r x) =
        (actualModule T A U V j).smul r (f x)
      exact (congrArg f (int_smul_eq_zsmul (actualModule T A U V i) r x)).trans
        ((f.map_zsmul r x).trans (int_smul_eq_zsmul (actualModule T A U V j) r (f x)).symm) }

def contractionAt (n : ℕ) : (Q T A U V).X n ⟶ (Q T A U V).X (n+1) :=
  actualHom T A U V (contraction (carrier T A U V) (dCanon T A U V)
    (canonical_bottom_surjective T A U V h0) (canonical_exact T A U V he) n)

theorem contractionAt_bottom :
    contractionAt T A U V h0 he 0 ≫ (Q T A U V).d 1 0 = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change dCanon T A U V 0 (contraction (carrier T A U V) (dCanon T A U V)
    (canonical_bottom_surjective T A U V h0) (canonical_exact T A U V he) 0 x) = x
  exact contraction_bottom (carrier T A U V) (dCanon T A U V)
    (canonical_bottom_surjective T A U V h0) (canonical_exact T A U V he) x

theorem contractionAt_positive (n : ℕ) :
    (Q T A U V).d (n+1) n ≫ contractionAt T A U V h0 he n +
      contractionAt T A U V h0 he (n+1) ≫ (Q T A U V).d (n+2) (n+1) = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  have hx := contraction_positive (carrier T A U V) (dCanon T A U V)
    (canonical_bottom_surjective T A U V h0) (canonical_exact T A U V he) n x
  change (contraction (carrier T A U V) (dCanon T A U V)
    (canonical_bottom_surjective T A U V h0) (canonical_exact T A U V he) n
      (dCanon T A U V n x)) + dCanon T A U V (n+1)
    (contraction (carrier T A U V) (dCanon T A U V)
      (canonical_bottom_surjective T A U V h0) (canonical_exact T A U V he) (n+1) x) = x
  exact (add_comm _ _).trans hx

def contractionFamily (i j : ℕ) : (Q T A U V).X i ⟶ (Q T A U V).X j :=
  if h : j = i+1 then by subst j; exact contractionAt T A U V h0 he i else 0

theorem contractionFamily_adjacent (n : ℕ) :
    contractionFamily T A U V h0 he n (n+1) = contractionAt T A U V h0 he n := by
  simp [contractionFamily]

/-- Actual categorical homotopy from the identity of the quotient complex
to its zero chain map, under explicitly supplied actual exactness. -/
def quotientContraction : Homotopy (𝟙 (Q T A U V)) 0 where
  hom := contractionFamily T A U V h0 he
  zero i j h := by
    have hh : j ≠ i+1 := by
      intro hj
      apply h
      simp [ComplexShape.down_Rel, hj]
    simp [contractionFamily, hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex, Homotopy.prevD_chainComplex,
        contractionFamily_adjacent]
      change 𝟙 ((Q T A U V).X 0) = 0 + contractionAt T A U V h0 he 0 ≫
        (Q T A U V).d 1 0 + 0
      rw [zero_add, add_zero, contractionAt_bottom]
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex,
        contractionFamily_adjacent, contractionFamily_adjacent]
      change 𝟙 ((Q T A U V).X (n+1)) =
        (Q T A U V).d (n+1) n ≫ contractionAt T A U V h0 he n +
        contractionAt T A U V h0 he (n+1) ≫ (Q T A U V).d (n+2) (n+1) + 0
      rw [add_zero, contractionAt_positive]

include h0 he in
/-- The actual categorical homology identity vanishes in every degree. -/
theorem quotientHomology_id_zero (n : ℕ) :
    𝟙 ((Q T A U V).homology n) = 0 := by
  simpa using (quotientContraction T A U V h0 he).homologyMap_eq n

include h0 he in
/-- Hence actual homology objects are zero, under those explicit premises. -/
theorem quotientHomology_isZero (n : ℕ) : IsZero ((Q T A U V).homology n) := by
  exact (IsZero.iff_id_eq_zero _).mpr (quotientHomology_id_zero T A U V h0 he n)

variable {G : Type} [AddCommGroup G]

theorem quotientDual_bottom (phi : (Q T A U V).X 0 →+ G) (x : (Q T A U V).X 0) :
    phi ((Q T A U V).d 1 0 (contractionAt T A U V h0 he 0 x)) = phi x := by
  have hx := congrArg (fun f : (Q T A U V).X 0 ⟶ (Q T A U V).X 0 => f x)
    (contractionAt_bottom T A U V h0 he)
  exact congrArg phi hx

theorem quotientDual_positive (n : ℕ) (phi : (Q T A U V).X (n+1) →+ G)
    (x : (Q T A U V).X (n+1)) :
    phi ((Q T A U V).d (n+2) (n+1) (contractionAt T A U V h0 he (n+1) x)) +
    phi (contractionAt T A U V h0 he n ((Q T A U V).d (n+1) n x)) = phi x := by
  rw [← map_add]
  have hx := congrArg (fun f : (Q T A U V).X (n+1) ⟶ (Q T A U V).X (n+1) => f x)
    (contractionAt_positive T A U V h0 he n)
  change contractionAt T A U V h0 he n ((Q T A U V).d (n+1) n x) +
    (Q T A U V).d (n+2) (n+1) (contractionAt T A U V h0 he (n+1) x) = x at hx
  exact congrArg phi ((add_comm _ _).trans hx)

#print axioms canonical_bottom_surjective
#print axioms canonical_exact
#print axioms contractionAt_bottom
#print axioms contractionAt_positive
#print axioms quotientContraction
#print axioms quotientHomology_id_zero
#print axioms quotientHomology_isZero
#print axioms quotientDual_bottom
#print axioms quotientDual_positive
end WST.Hodge.ActualSmallQuotientContraction
