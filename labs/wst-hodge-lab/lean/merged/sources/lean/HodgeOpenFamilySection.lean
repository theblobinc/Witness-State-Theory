import HodgeOpenFamilyKernel

/-! Actual degreewise section of the full pair projection from the
family quotient, obtained from the actual singular simplex retraction
of the inclusion of B. No assertion that the section commutes with
the differential. Contractible-kernel deformation uses this section. -/

namespace WST.Hodge.OpenFamilySection
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.OpenFamilySubdivision WST.Hodge.OpenFamilyQuotient WST.Hodge.OpenFamilyKernel
noncomputable section

variable {ι : Type*} (X : TopCat.{0}) (B A : Set X) (U : ι → Set X)

local instance familyQuotientModule (Y : TopCat.{0}) (n : ℕ) (D : Submodule ℤ ((absC Y).X n)) :
    Module ℤ (((absC Y).X n) ⧸ D) := Submodule.Quotient.module D

def complementAt (n : ℕ) : (absC X).X n ⟶ (absC X).X n :=
  𝟙 _ - actualRetraction X B n ≫ inc X B n

lemma complement_kills (n : ℕ) :
    inc X B n ≫ complementAt X B n = 0 := by
  rw [complementAt,Preadditive.comp_sub,Category.comp_id,← Category.assoc,
    actualRetraction_spec,Category.id_comp,sub_self]

lemma complement_inclusion_ker (n : ℕ) :
    imageSub X B n ≤ LinearMap.ker (complementAt X B n).hom := by
  rintro z ⟨x,rfl⟩
  exact LinearMap.mem_ker.mpr (congrArg (fun f : (subC X B).X n ⟶ (absC X).X n => f x)
    (complement_kills X B n))

def pairSection (n : ℕ) : (relativeComplex X B).X n ⟶ (absC X).X n :=
  ModuleCat.ofHom ((imageSub X B n).liftQ (complementAt X B n).hom
    (complement_inclusion_ker X B n))

lemma pairSection_beta (n : ℕ) :
    (projectionChains X B).f n ≫ pairSection X B n = complementAt X B n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

lemma inc_projection_zero (n : ℕ) :
    inc X B n ≫ (projectionChains X B).f n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  exact quotient_kills_inclusion X B n x

lemma complement_projection (n : ℕ) :
    complementAt X B n ≫ (projectionChains X B).f n = (projectionChains X B).f n := by
  rw [complementAt,Preadditive.sub_comp,Category.id_comp,Category.assoc,
    inc_projection_zero,comp_zero,sub_zero]

theorem pairSection_spec (n : ℕ) :
    pairSection X B n ≫ (projectionChains X B).f n = 𝟙 _ := by
  letI : Epi ((projectionChains X B).f n) :=
    (ModuleCat.epi_iff_surjective _).mpr (projection_surjective X B n)
  apply (cancel_epi ((projectionChains X B).f n)).mp
  rw [← Category.assoc,pairSection_beta,complement_projection,Category.comp_id]

theorem familyRight_beta (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    familyQ X A U n ≫ (familyRightChains X B A U hA hU).f n =
      (projectionChains X B).f n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

def familyRightSection (n : ℕ) :
    (relativeComplex X B).X n ⟶ (familyComplex X A U).X n :=
  pairSection X B n ≫ familyQ X A U n

theorem familyRightSection_spec (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    familyRightSection X B A U n ≫ (familyRightChains X B A U hA hU).f n = 𝟙 _ := by
  change (pairSection X B n ≫ familyQ X A U n) ≫
    ModuleCat.ofHom (rightMap X B A U hA hU n) = 𝟙 _
  have h : familyQ X A U n ≫ ModuleCat.ofHom (rightMap X B A U hA hU n) =
      (projectionChains X B).f n := familyRight_beta X B A U hA hU n
  rw [Category.assoc,h]
  exact pairSection_spec X B n

#print axioms complement_kills
#print axioms complement_inclusion_ker
#print axioms pairSection_beta
#print axioms inc_projection_zero
#print axioms complement_projection
#print axioms pairSection_spec
#print axioms familyRight_beta
#print axioms familyRightSection_spec
end
end WST.Hodge.OpenFamilySection
