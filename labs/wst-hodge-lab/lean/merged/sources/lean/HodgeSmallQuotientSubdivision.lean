import HodgeSingularSubdivisionNaturality
import HodgeSmallQuotientFreeCore

/-! Descended actual subdivision S and homotopy T on the qualified
small quotient C(T)/(C(A)+C(U)+C(V)). The denominator is preserved
by actual naturality; all quotient identities are checked by the
surjective canonical quotient map via categorical epi cancellation.
No mesh, local smallness, finite power vanishing or acyclicity claimed. -/

namespace WST.Hodge.SmallQuotientSubdivision
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.SingularSubdivisionMap WST.Hodge.SingularSubdivisionHomotopy
open WST.Hodge.SingularSubdivisionNaturality
noncomputable section

variable (T : TopCat.{0}) (A U V : Set T)

local instance quotientModuleHere (n : ℕ) : Module ℤ (quotientChains T A U V n) :=
  Submodule.Quotient.module (denominator T A U V n)

/-- Explicit quotient-object typed differential, definitionally the
actual differential of quotientComplex. -/
def quotD (i j : ℕ) : quotientObj T A U V i ⟶ quotientObj T A U V j :=
  ModuleCat.ofHom (quotientD T A U V i j)

/-- Explicitly type the ambient subdivision in the same actual
singular functor as the existing quotient core. -/
def ambS (n : ℕ) : (absC T).X n ⟶ (absC T).X n :=
  subdivisionAt T n

def ambT (n : ℕ) : (absC T).X n ⟶ (absC T).X (n+1) :=
  homotopyAt T n

lemma ambS_comm (n : ℕ) :
    ambS T (n+1) ≫ (absC T).d (n+1) n =
      (absC T).d (n+1) n ≫ ambS T n :=
  subdivisionAt_comm T n

lemma ambT_comm (n : ℕ) :
    ambT T (n+1) ≫ (absC T).d (n+2) (n+1) +
      (absC T).d (n+1) n ≫ ambT T n =
      ambS T (n+1) - 𝟙 ((absC T).X (n+1)) :=
  homotopyAt_comm T n

lemma ambT_comm_zero :
    ambT T 0 ≫ (absC T).d 1 0 = ambS T 0 - 𝟙 ((absC T).X 0) :=
  homotopyAt_comm_zero T

lemma denominator_S (n : ℕ) :
    denominator T A U V n ≤ (denominator T A U V n).comap (ambS T n).hom :=
  small_denominator_subdivision T A U V n

lemma denominator_T (n : ℕ) :
    denominator T A U V n ≤ (denominator T A U V (n+1)).comap (ambT T n).hom :=
  small_denominator_homotopy T A U V n

/-- Actual original canonical quotient map is epi, equivalently every
quotient element is lifted by mkQ. -/
theorem quotientMap_epi (n : ℕ) : Epi (quotientMap T A U V n) :=
  (ModuleCat.epi_iff_surjective _).mpr (denominator T A U V n).mkQ_surjective

/-- Descend the actual subdivision linear map by the certified denominator. -/
def quotientS (n : ℕ) : quotientObj T A U V n ⟶ quotientObj T A U V n :=
  ModuleCat.ofHom ((denominator T A U V n).mapQ (denominator T A U V n)
    (ambS T n).hom (denominator_S T A U V n))

/-- Descend the actual degree-raising homotopy linear map. -/
def quotientT (n : ℕ) : quotientObj T A U V n ⟶ quotientObj T A U V (n+1) :=
  ModuleCat.ofHom ((denominator T A U V n).mapQ (denominator T A U V (n+1))
    (ambT T n).hom (denominator_T T A U V n))

/-- Actual canonical quotient beta laws in ModuleCat, avoiding
pointwise semi-reducible ambient carrier aliases. -/
theorem quotientS_spec (n : ℕ) :
    quotientMap T A U V n ≫ quotientS T A U V n =
      ambS T n ≫ quotientMap T A U V n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

theorem quotientT_spec (n : ℕ) :
    quotientMap T A U V n ≫ quotientT T A U V n =
      ambT T n ≫ quotientMap T A U V (n+1) := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

lemma quotientMap_d (i j : ℕ) :
    quotientMap T A U V i ≫ quotD T A U V i j =
      (absC T).d i j ≫ quotientMap T A U V j :=
  (quotientChainMap T A U V).comm i j

/-- Check the descended chain commutation by equality after the
surjective actual quotient map. -/
theorem quotientS_comm (n : ℕ) :
    quotientS T A U V (n+1) ≫ quotD T A U V (n+1) n =
      quotD T A U V (n+1) n ≫ quotientS T A U V n := by
  letI : Epi (quotientMap T A U V (n+1)) := quotientMap_epi T A U V (n+1)
  apply (cancel_epi (quotientMap T A U V (n+1))).mp
  have h₁ :
      quotientMap T A U V (n+1) ≫
        (quotientS T A U V (n+1) ≫ quotD T A U V (n+1) n) =
      (ambS T (n+1) ≫ (absC T).d (n+1) n) ≫ quotientMap T A U V n := by
    rw [← Category.assoc, quotientS_spec, Category.assoc, quotientMap_d,
      ← Category.assoc]
  have h₂ :
      quotientMap T A U V (n+1) ≫
        (quotD T A U V (n+1) n ≫ quotientS T A U V n) =
      ((absC T).d (n+1) n ≫ ambS T n) ≫ quotientMap T A U V n := by
    rw [← Category.assoc, quotientMap_d, Category.assoc, quotientS_spec,
      ← Category.assoc]
  rw [h₁,h₂,ambS_comm]

/-- Actual descended positive-degree homotopy equation. Epi
cancellation is justified by mkQ_surjective; after beta laws the
entire equation is the qualified ambient homotopy identity. -/
theorem quotientT_comm (n : ℕ) :
    quotientT T A U V (n+1) ≫ quotD T A U V (n+2) (n+1) +
      quotD T A U V (n+1) n ≫ quotientT T A U V n =
      quotientS T A U V (n+1) - 𝟙 (quotientObj T A U V (n+1)) := by
  letI : Epi (quotientMap T A U V (n+1)) := quotientMap_epi T A U V (n+1)
  apply (cancel_epi (quotientMap T A U V (n+1))).mp
  rw [Preadditive.comp_add, Preadditive.comp_sub, Category.comp_id]
  have h₁ :
      quotientMap T A U V (n+1) ≫
        (quotientT T A U V (n+1) ≫ quotD T A U V (n+2) (n+1)) =
      (ambT T (n+1) ≫ (absC T).d (n+2) (n+1)) ≫ quotientMap T A U V (n+1) := by
    rw [← Category.assoc, quotientT_spec, Category.assoc, quotientMap_d,
      ← Category.assoc]
  have h₂ :
      quotientMap T A U V (n+1) ≫
        (quotD T A U V (n+1) n ≫ quotientT T A U V n) =
      ((absC T).d (n+1) n ≫ ambT T n) ≫ quotientMap T A U V (n+1) := by
    rw [← Category.assoc, quotientMap_d, Category.assoc, quotientT_spec,
      ← Category.assoc]
  rw [h₁,h₂,quotientS_spec,← Preadditive.add_comp,ambT_comm,
    Preadditive.sub_comp,Category.id_comp]

/-- Degree zero has no incoming T∂ term. -/
theorem quotientT_comm_zero :
    quotientT T A U V 0 ≫ quotD T A U V 1 0 =
      quotientS T A U V 0 - 𝟙 (quotientObj T A U V 0) := by
  letI : Epi (quotientMap T A U V 0) := quotientMap_epi T A U V 0
  apply (cancel_epi (quotientMap T A U V 0)).mp
  rw [Preadditive.comp_sub,Category.comp_id]
  have h :
      quotientMap T A U V 0 ≫
        (quotientT T A U V 0 ≫ quotD T A U V 1 0) =
      (ambT T 0 ≫ (absC T).d 1 0) ≫ quotientMap T A U V 0 := by
    rw [← Category.assoc, quotientT_spec, Category.assoc, quotientMap_d,
      ← Category.assoc]
  rw [h,quotientS_spec,ambT_comm_zero,Preadditive.sub_comp,Category.id_comp]

/-- Genuine actual chain endomorphism of the existing small quotient. -/
def quotientSubdivision : quotientComplex T A U V ⟶ quotientComplex T A U V :=
  ChainComplex.ofHom (quotientS T A U V) (quotientS_comm T A U V)

/- The global two-index Mathlib Homotopy wrapper remains a separate
elaboration task; the actual morphism equations are above. -/

#print axioms ambS_comm
#print axioms ambT_comm
#print axioms ambT_comm_zero
#print axioms denominator_S
#print axioms denominator_T
#print axioms quotientMap_epi
#print axioms quotientS_spec
#print axioms quotientT_spec
#print axioms quotientMap_d
#print axioms quotientS_comm
#print axioms quotientT_comm
#print axioms quotientT_comm_zero
#print axioms quotientSubdivision

end
end WST.Hodge.SmallQuotientSubdivision
