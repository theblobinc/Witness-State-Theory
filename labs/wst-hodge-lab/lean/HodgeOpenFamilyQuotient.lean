import HodgeOpenFamilySubdivision

/-! Actual family quotient chain complex and descended S,T, with the
degreewise actual homotopy equations. The arbitrary-index family
pointwise nilpotence is qualified separately. The contraction built
from nilpotence and geometric collar comparison are separate. -/

namespace WST.Hodge.OpenFamilyQuotient
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open WST.Hodge.OpenFamilySubdivision
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.SingularSubdivisionMap WST.Hodge.SingularSubdivisionHomotopy
noncomputable section

variable {ι : Type*} (X : TopCat.{0}) (A : Set X) (U : ι → Set X)

local instance familyQuotientModule (n : ℕ) (D : Submodule ℤ ((absC X).X n)) :
    Module ℤ (((absC X).X n) ⧸ D) := Submodule.Quotient.module D

def familyD (i j : ℕ) : familyObj X A U i →ₗ[ℤ] familyObj X A U j :=
  (familyDenominator X A U i).mapQ (familyDenominator X A U j) ((absC X).d i j).hom
    (family_boundary_preserved X A U i j)

def famD (i j : ℕ) : familyObj X A U i ⟶ familyObj X A U j :=
  ModuleCat.ofHom (familyD X A U i j)

theorem familyD_squared (i j k : ℕ) (z : familyObj X A U i) :
    familyD X A U j k (familyD X A U i j z) = 0 := by
  obtain ⟨x,rfl⟩ := (familyDenominator X A U i).mkQ_surjective z
  change (familyDenominator X A U k).mkQ ((absC X).d j k ((absC X).d i j x)) = 0
  have h : (absC X).d j k ((absC X).d i j x) = 0 :=
    congrArg (fun f : (absC X).X i ⟶ (absC X).X k => f x) ((absC X).d_comp_d i j k)
  rw [h,map_zero]

def familyComplex : ChainComplex (ModuleCat.{0} ℤ) ℕ where
  X := familyObj X A U
  d := famD X A U
  shape i j h := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (familyDenominator X A U i).mkQ_surjective z
    change (familyDenominator X A U j).mkQ ((absC X).d i j x)=0
    rw [(absC X).shape i j h]
    simp
  d_comp_d' i j k _ _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    exact familyD_squared X A U i j k z

def familyChainMap : absC X ⟶ familyComplex X A U where
  f := familyQ X A U
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro x
    rfl

lemma familyQ_d (i j : ℕ) :
    familyQ X A U i ≫ famD X A U i j =
      (absC X).d i j ≫ familyQ X A U j :=
  (familyChainMap X A U).comm i j

theorem familyQ_epi (n : ℕ) : Epi (familyQ X A U n) :=
  (ModuleCat.epi_iff_surjective _).mpr (familyDenominator X A U n).mkQ_surjective

def familyT (n : ℕ) : familyObj X A U n ⟶ familyObj X A U (n+1) :=
  ModuleCat.ofHom ((familyDenominator X A U n).mapQ
    (familyDenominator X A U (n+1)) (famT X n).hom
      (family_homotopy_preserved X A U n))

theorem familyT_spec (n : ℕ) :
    familyQ X A U n ≫ familyT X A U n =
      famT X n ≫ familyQ X A U (n+1) := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

lemma famS_comm (n : ℕ) :
    famS X (n+1) ≫ (absC X).d (n+1) n =
      (absC X).d (n+1) n ≫ famS X n :=
  subdivisionAt_comm X n

lemma famT_comm (n : ℕ) :
    famT X (n+1) ≫ (absC X).d (n+2) (n+1) +
      (absC X).d (n+1) n ≫ famT X n =
      famS X (n+1) - 𝟙 ((absC X).X (n+1)) :=
  homotopyAt_comm X n

lemma famT_comm_zero :
    famT X 0 ≫ (absC X).d 1 0 = famS X 0 - 𝟙 ((absC X).X 0) :=
  homotopyAt_comm_zero X

theorem familyS_comm (n : ℕ) :
    familyS X A U (n+1) ≫ famD X A U (n+1) n =
      famD X A U (n+1) n ≫ familyS X A U n := by
  letI : Epi (familyQ X A U (n+1)) := familyQ_epi X A U (n+1)
  apply (cancel_epi (familyQ X A U (n+1))).mp
  have h₁ :
      familyQ X A U (n+1) ≫
        (familyS X A U (n+1) ≫ famD X A U (n+1) n) =
      (famS X (n+1) ≫ (absC X).d (n+1) n) ≫ familyQ X A U n := by
    rw [← Category.assoc, familyS_spec, Category.assoc, familyQ_d,
      ← Category.assoc]
  have h₂ :
      familyQ X A U (n+1) ≫
        (famD X A U (n+1) n ≫ familyS X A U n) =
      ((absC X).d (n+1) n ≫ famS X n) ≫ familyQ X A U n := by
    rw [← Category.assoc, familyQ_d, Category.assoc, familyS_spec,
      ← Category.assoc]
  rw [h₁,h₂,famS_comm]

theorem familyT_comm (n : ℕ) :
    familyT X A U (n+1) ≫ famD X A U (n+2) (n+1) +
      famD X A U (n+1) n ≫ familyT X A U n =
      familyS X A U (n+1) - 𝟙 (familyObj X A U (n+1)) := by
  letI : Epi (familyQ X A U (n+1)) := familyQ_epi X A U (n+1)
  apply (cancel_epi (familyQ X A U (n+1))).mp
  rw [Preadditive.comp_add, Preadditive.comp_sub, Category.comp_id]
  have h₁ :
      familyQ X A U (n+1) ≫
        (familyT X A U (n+1) ≫ famD X A U (n+2) (n+1)) =
      (famT X (n+1) ≫ (absC X).d (n+2) (n+1)) ≫ familyQ X A U (n+1) := by
    rw [← Category.assoc, familyT_spec, Category.assoc, familyQ_d, ← Category.assoc]
  have h₂ :
      familyQ X A U (n+1) ≫
        (famD X A U (n+1) n ≫ familyT X A U n) =
      ((absC X).d (n+1) n ≫ famT X n) ≫ familyQ X A U (n+1) := by
    rw [← Category.assoc, familyQ_d, Category.assoc, familyT_spec, ← Category.assoc]
  rw [h₁,h₂,familyS_spec,← Preadditive.add_comp,famT_comm,
    Preadditive.sub_comp,Category.id_comp]

theorem familyT_comm_zero :
    familyT X A U 0 ≫ famD X A U 1 0 =
      familyS X A U 0 - 𝟙 (familyObj X A U 0) := by
  letI : Epi (familyQ X A U 0) := familyQ_epi X A U 0
  apply (cancel_epi (familyQ X A U 0)).mp
  rw [Preadditive.comp_sub,Category.comp_id]
  have h :
      familyQ X A U 0 ≫
        (familyT X A U 0 ≫ famD X A U 1 0) =
      (famT X 0 ≫ (absC X).d 1 0) ≫ familyQ X A U 0 := by
    rw [← Category.assoc, familyT_spec, Category.assoc, familyQ_d, ← Category.assoc]
  rw [h,familyS_spec,famT_comm_zero,Preadditive.sub_comp,Category.id_comp]

def familySubdivision : familyComplex X A U ⟶ familyComplex X A U :=
  ChainComplex.ofHom (familyS X A U) (familyS_comm X A U)

#print axioms familyD_squared
#print axioms familyComplex
#print axioms familyChainMap
#print axioms familyQ_d
#print axioms familyQ_epi
#print axioms familyT_spec
#print axioms famS_comm
#print axioms famT_comm
#print axioms famT_comm_zero
#print axioms familyS_comm
#print axioms familyT_comm
#print axioms familyT_comm_zero
#print axioms familySubdivision
end
end WST.Hodge.OpenFamilyQuotient
