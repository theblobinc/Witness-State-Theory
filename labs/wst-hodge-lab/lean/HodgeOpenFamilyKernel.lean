import HodgeOpenFamilyQuotient
import HodgeRelativePairDegreewiseExact

/-! Actual identification of the kernel of the family-sum quotient
projection to the full relative pair. The kernel is the small
quotient on the union subspace (with its pullback topology and
pullback open family), not a quotient on the larger ambient space.
The generic proof is valid without openness; openness and covering
are needed for the separate family nilpotence/contraction. -/

namespace WST.Hodge.OpenFamilyKernel
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.OpenFamilySubdivision WST.Hodge.OpenFamilyQuotient
noncomputable section
variable {ι : Type*} (X : TopCat.{0}) (B A : Set X) (U : ι → Set X)

def pull (S : Set X) : Set (TopCat.of B) := fun x => x.val ∈ S

def pullTo (S : Set X) : TopCat.of (pull X B S) ⟶ TopCat.of S :=
  TopCat.ofHom ⟨fun x => ⟨x.val.val,x.property⟩,
    (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _⟩

def toPull (S : Set X) (h : S ⊆ B) :
    TopCat.of S ⟶ TopCat.of (pull X B S) :=
  TopCat.ofHom ⟨fun x => ⟨⟨x.val,h x.property⟩,x.property⟩,
    (continuous_subtype_val.subtype_mk _).subtype_mk _⟩

lemma pullTo_comp (S : Set X) :
    pullTo X B S ≫ inclusion X S =
      inclusion (TopCat.of B) (pull X B S) ≫ inclusion X B := by
  ext x <;> rfl

lemma toPull_comp (S : Set X) (h : S ⊆ B) :
    toPull X B S h ≫ inclusion (TopCat.of B) (pull X B S) ≫ inclusion X B =
      inclusion X S := by
  ext x <;> rfl

lemma pull_open (S : Set X) (h : IsOpen S) : IsOpen (pull X B S) :=
  h.preimage continuous_subtype_val

lemma pull_cover (h : B ⊆ ⋃ i, U i) :
    Set.univ ⊆ ⋃ i, pull X B (U i) := by
  intro x _
  obtain ⟨i,hi⟩ := Set.mem_iUnion.mp (h x.property)
  exact Set.mem_iUnion.mpr ⟨i,hi⟩

/-- Actual image of each pullback singular chain inclusion is exactly
the original subspace-chain image, if S ⊆ B. -/
theorem pull_image_map (S : Set X) (hS : S ⊆ B) (n : ℕ) :
    (imageSub (TopCat.of B) (pull X B S) n).map (inc X B n).hom =
      imageSub X S n := by
  apply le_antisymm
  · rintro z ⟨y,⟨v,rfl⟩,rfl⟩
    refine ⟨(singularF.map (pullTo X B S)).f n v,?_⟩
    have h₁ := singularF.map_comp (pullTo X B S) (inclusion X S)
    rw [pullTo_comp] at h₁
    have h₂ := singularF.map_comp (inclusion (TopCat.of B) (pull X B S)) (inclusion X B)
    have hc : singularF.map (pullTo X B S) ≫ inclusionChains X S =
        inclusionChains (TopCat.of B) (pull X B S) ≫ inclusionChains X B :=
      h₁.symm.trans h₂
    exact congrArg (fun f : subC (TopCat.of B) (pull X B S) ⟶ absC X => f.f n v) hc
  · rintro z ⟨y,rfl⟩
    refine ⟨inc (TopCat.of B) (pull X B S) n ((singularF.map (toPull X B S hS)).f n y),
      ⟨_,rfl⟩,?_⟩
    have hc : singularF.map (toPull X B S hS) ≫
        inclusionChains (TopCat.of B) (pull X B S) ≫ inclusionChains X B =
          inclusionChains X S := by
      change singularF.map (toPull X B S hS) ≫
        singularF.map (inclusion (TopCat.of B) (pull X B S)) ≫
          singularF.map (inclusion X B) = singularF.map (inclusion X S)
      rw [← Functor.map_comp, ← Functor.map_comp, toPull_comp]
    exact congrArg (fun f : subC X S ⟶ absC X => f.f n y) hc

abbrev insideD (n : ℕ) :=
  familyDenominator (TopCat.of B) (pull X B A) (fun i => pull X B (U i)) n

theorem family_image_map (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    (insideD X B A U n).map (inc X B n).hom = familyDenominator X A U n := by
  change (imageSub (TopCat.of B) (pull X B A) n ⊔
    ⨆ i, imageSub (TopCat.of B) (pull X B (U i)) n).map (inc X B n).hom = _
  rw [Submodule.map_sup, Submodule.map_iSup,pull_image_map X B A hA]
  congr 1
  exact iSup_congr (fun i => pull_image_map X B (U i) (hU i) n)

theorem familyDenominator_le_pair (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    familyDenominator X A U n ≤ imageSub X B n := by
  apply sup_le
  · exact nestedImages X A B hA n
  · apply iSup_le
    intro i
    exact nestedImages X (U i) B (hU i) n

local instance familyQuotientModule (Y : TopCat.{0}) (n : ℕ) (D : Submodule ℤ ((absC Y).X n)) :
    Module ℤ (((absC Y).X n) ⧸ D) := Submodule.Quotient.module D

def leftMap (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    familyObj (TopCat.of B) (pull X B A) (fun i => pull X B (U i)) n →ₗ[ℤ]
      familyObj X A U n :=
  (insideD X B A U n).mapQ (familyDenominator X A U n) (inc X B n).hom
    (Submodule.map_le_iff_le_comap.mp (le_of_eq (family_image_map X B A U hA hU n)))

def rightMap (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    familyObj X A U n →ₗ[ℤ] relChains X B n :=
  (familyDenominator X A U n).mapQ (imageSub X B n) LinearMap.id
    (fun _ hx => familyDenominator_le_pair X B A U hA hU n hx)

theorem leftMap_injective (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    Function.Injective (leftMap X B A U hA hU n) := by
  apply LinearMap.ker_eq_bot.mp
  apply le_antisymm _ bot_le
  intro z hz
  obtain ⟨x,rfl⟩ := (insideD X B A U n).mkQ_surjective z
  change (familyDenominator X A U n).mkQ (inc X B n x) = 0 at hz
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ,← family_image_map X B A U hA hU n] at hz
  obtain ⟨y,hy,he⟩ := hz
  have hxy : y = x := inclusion_degree_injective X B n he
  subst y
  change (insideD X B A U n).mkQ x = 0
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  exact hy

theorem rightMap_surjective (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    Function.Surjective (rightMap X B A U hA hU n) := by
  intro z
  obtain ⟨x,rfl⟩ := (imageSub X B n).mkQ_surjective z
  exact ⟨(familyDenominator X A U n).mkQ x,rfl⟩

theorem family_range_eq_ker (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) (n : ℕ) :
    LinearMap.range (leftMap X B A U hA hU n) =
      LinearMap.ker (rightMap X B A U hA hU n) := by
  apply le_antisymm
  · rintro z ⟨y,rfl⟩
    obtain ⟨x,rfl⟩ := (insideD X B A U n).mkQ_surjective y
    change (imageSub X B n).mkQ (inc X B n x) = 0
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact ⟨x,rfl⟩
  · intro z hz
    obtain ⟨x,rfl⟩ := (familyDenominator X A U n).mkQ_surjective z
    change (imageSub X B n).mkQ x = 0 at hz
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at hz
    obtain ⟨y,rfl⟩ := hz
    exact ⟨(insideD X B A U n).mkQ y,rfl⟩

def familyLeftChains (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) :
    familyComplex (TopCat.of B) (pull X B A) (fun i => pull X B (U i)) ⟶
      familyComplex X A U where
  f n := ModuleCat.ofHom (leftMap X B A U hA hU n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (insideD X B A U i).mkQ_surjective z
    change (familyDenominator X A U j).mkQ ((absC X).d i j (inc X B i x)) =
      (familyDenominator X A U j).mkQ (inc X B j ((subC X B).d i j x))
    exact congrArg (fun y => (familyDenominator X A U j).mkQ y)
      (congrArg (fun f : (subC X B).X i ⟶ (absC X).X j => f x)
        ((inclusionChains X B).comm i j))

def familyRightChains (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B) :
    familyComplex X A U ⟶ relativeComplex X B where
  f n := ModuleCat.ofHom (rightMap X B A U hA hU n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (familyDenominator X A U i).mkQ_surjective z
    rfl

#print axioms pullTo_comp
#print axioms toPull_comp
#print axioms pull_open
#print axioms pull_cover
#print axioms pull_image_map
#print axioms family_image_map
#print axioms familyDenominator_le_pair
#print axioms leftMap_injective
#print axioms rightMap_surjective
#print axioms family_range_eq_ker
#print axioms familyLeftChains
#print axioms familyRightChains
end
end WST.Hodge.OpenFamilyKernel
