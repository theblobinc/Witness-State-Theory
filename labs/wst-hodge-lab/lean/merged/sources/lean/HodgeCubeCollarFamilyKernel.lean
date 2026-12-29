import HodgeOpenFamilyKernel
import HodgeCubeCollarComparison

/-! Actual positive-dimensional cube collar-sum quotient identified
with the generic family quotient and the kernel of its existing full
pair projection. The kernel is the family quotient on the collar
union itself, with the genuine pulled-back open cover. No assumption
that the collars cover the larger cube. Contractibility/deformation
and integral orientation transfer are separate modules. -/

namespace WST.Hodge.CubeCollarFamilyKernel
open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.OpenFamilySubdivision WST.Hodge.OpenFamilyQuotient WST.Hodge.OpenFamilyKernel
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
noncomputable section

abbrev X (d : ℕ) := cubeTop (d+1)
abbrev B (d : ℕ) (ε : ℝ) := collarUnion (d+1) ε
abbrev A (d : ℕ) (ε : ℝ) : Set (X d) := plusCollar ε 0

def U (d : ℕ) (ε : ℝ) (i : Fin (d+1) × Bool) : Set (X d) :=
  if i.2 then plusCollar ε i.1 else minusCollar ε i.1

theorem U_open (d : ℕ) (ε : ℝ) (i : Fin (d+1) × Bool) : IsOpen (U d ε i) := by
  rcases i with ⟨i,b⟩
  cases b
  · exact minusCollar_open ε i
  · exact plusCollar_open ε i

theorem A_subset (d : ℕ) (ε : ℝ) : A d ε ⊆ B d ε :=
  plusCollar_subset_union ε 0

theorem U_subset (d : ℕ) (ε : ℝ) (i : Fin (d+1) × Bool) : U d ε i ⊆ B d ε := by
  rcases i with ⟨i,b⟩
  cases b
  · exact minusCollar_subset_union ε i
  · exact plusCollar_subset_union ε i

theorem U_cover (d : ℕ) (ε : ℝ) : B d ε ⊆ ⋃ i, U d ε i := by
  intro x hx
  obtain ⟨i,hi⟩ := Set.mem_iUnion.mp hx
  rcases hi with hp | hm
  · exact Set.mem_iUnion.mpr ⟨(i,true),hp⟩
  · exact Set.mem_iUnion.mpr ⟨(i,false),hm⟩

theorem collar_familyDenom (d : ℕ) (ε : ℝ) (n : ℕ) :
    familyDenominator (X d) (A d ε) (U d ε) n = collarDenom (d+1) ε n := by
  apply le_antisymm
  · apply sup_le
    · exact plus_le_denom (d+1) ε n 0
    · apply iSup_le
      rintro ⟨i,b⟩
      cases b
      · exact minus_le_denom (d+1) ε n i
      · exact plus_le_denom (d+1) ε n i
  · apply iSup_le
    intro i
    apply sup_le
    · exact (le_iSup (fun j => imageSub (X d) (U d ε j) n) (i,true)).trans le_sup_right
    · exact (le_iSup (fun j => imageSub (X d) (U d ε j) n) (i,false)).trans le_sup_right

local instance collarModule (d : ℕ) (ε : ℝ) (n : ℕ) : Module ℤ (collarChains d ε n) :=
  Submodule.Quotient.module (collarDenom d ε n)
local instance familyQuotientModule (Y : TopCat.{0}) (n : ℕ) (D : Submodule ℤ ((absC Y).X n)) :
    Module ℤ (((absC Y).X n) ⧸ D) := Submodule.Quotient.module D

abbrev familyC (d : ℕ) (ε : ℝ) := familyComplex (X d) (A d ε) (U d ε)
abbrev kernelC (d : ℕ) (ε : ℝ) :=
  familyComplex (TopCat.of (B d ε)) (pull (X d) (B d ε) (A d ε))
    (fun i => pull (X d) (B d ε) (U d ε i))

def famToCollarAt (d : ℕ) (ε : ℝ) (n : ℕ) :
    (familyC d ε).X n →ₗ[ℤ] (collarComplex (d+1) ε).X n :=
  (familyDenominator (X d) (A d ε) (U d ε) n).mapQ
    (collarDenom (d+1) ε n) LinearMap.id
      (fun _ hx => (collar_familyDenom d ε n).le hx)

def collarToFamAt (d : ℕ) (ε : ℝ) (n : ℕ) :
    (collarComplex (d+1) ε).X n →ₗ[ℤ] (familyC d ε).X n :=
  (collarDenom (d+1) ε n).mapQ
    (familyDenominator (X d) (A d ε) (U d ε) n) LinearMap.id
      (fun _ hx => (collar_familyDenom d ε n).ge hx)

def famToCollar (d : ℕ) (ε : ℝ) : familyC d ε ⟶ collarComplex (d+1) ε where
  f n := ModuleCat.ofHom (famToCollarAt d ε n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (familyDenominator (X d) (A d ε) (U d ε) i).mkQ_surjective z
    rfl

def collarToFam (d : ℕ) (ε : ℝ) : collarComplex (d+1) ε ⟶ familyC d ε where
  f n := ModuleCat.ofHom (collarToFamAt d ε n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (collarDenom (d+1) ε i).mkQ_surjective z
    rfl

def collarFamilyIso (d : ℕ) (ε : ℝ) : familyC d ε ≅ collarComplex (d+1) ε where
  hom := famToCollar d ε
  inv := collarToFam d ε
  hom_inv_id := by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (familyDenominator (X d) (A d ε) (U d ε) n).mkQ_surjective z
    rfl
  inv_hom_id := by
    apply HomologicalComplex.hom_f_injective
    funext n
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (collarDenom (d+1) ε n).mkQ_surjective z
    rfl

abbrev genericRight (d : ℕ) (ε : ℝ) :=
  familyRightChains (X d) (B d ε) (A d ε) (U d ε)
    (A_subset d ε) (U_subset d ε)

abbrev genericLeft (d : ℕ) (ε : ℝ) :=
  familyLeftChains (X d) (B d ε) (A d ε) (U d ε)
    (A_subset d ε) (U_subset d ε)

theorem collar_comparison_binding (d : ℕ) (ε : ℝ) :
    famToCollar d ε ≫ comparisonChains (d+1) ε = genericRight d ε := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨x,rfl⟩ := (familyDenominator (X d) (A d ε) (U d ε) n).mkQ_surjective z
  rfl

def collarKernelInclusion (d : ℕ) (ε : ℝ) :
    kernelC d ε ⟶ collarComplex (d+1) ε :=
  genericLeft d ε ≫ famToCollar d ε

theorem collarKernel_injective (d : ℕ) (ε : ℝ) (n : ℕ) :
    Function.Injective ((collarKernelInclusion d ε).f n) := by
  have hf : Function.Injective ((famToCollar d ε).f n) := by
    intro x y h
    have hh := congrArg (fun z => (collarToFam d ε).f n z) h
    have k := congrArg (fun f : familyC d ε ⟶ familyC d ε => f.f n x)
      (collarFamilyIso d ε).hom_inv_id
    have k' := congrArg (fun f : familyC d ε ⟶ familyC d ε => f.f n y)
      (collarFamilyIso d ε).hom_inv_id
    exact k.symm.trans (hh.trans k')
  exact hf.comp (leftMap_injective (X d) (B d ε) (A d ε) (U d ε)
    (A_subset d ε) (U_subset d ε) n)

theorem collarKernel_range_eq_ker (d : ℕ) (ε : ℝ) (n : ℕ) :
    LinearMap.range ((collarKernelInclusion d ε).f n).hom =
      LinearMap.ker ((comparisonChains (d+1) ε).f n).hom := by
  have hh := family_range_eq_ker (X d) (B d ε) (A d ε) (U d ε)
    (A_subset d ε) (U_subset d ε) n
  have hβ (z : (familyC d ε).X n) :
      (comparisonChains (d+1) ε).f n ((famToCollar d ε).f n z) =
      (genericRight d ε).f n z :=
    congrArg (fun f => f.f n z) (collar_comparison_binding d ε)
  apply le_antisymm
  · rintro z ⟨y,rfl⟩
    change (comparisonChains (d+1) ε).f n
      ((famToCollar d ε).f n ((genericLeft d ε).f n y)) = 0
    rw [hβ]
    have h : (genericLeft d ε).f n y ∈
        LinearMap.range (leftMap (X d) (B d ε) (A d ε) (U d ε)
          (A_subset d ε) (U_subset d ε) n) := ⟨y,rfl⟩
    rw [hh] at h
    exact h
  · intro z hz
    let y := (collarToFam d ε).f n z
    have hy : (famToCollar d ε).f n y = z :=
      congrArg (fun f => f.f n z) (collarFamilyIso d ε).inv_hom_id
    have h : y ∈ LinearMap.ker (rightMap (X d) (B d ε) (A d ε) (U d ε)
        (A_subset d ε) (U_subset d ε) n) := by
      change (genericRight d ε).f n y = 0
      rw [← hβ,hy]
      exact hz
    rw [← hh] at h
    obtain ⟨w,hw⟩ := h
    refine ⟨w,?_⟩
    change (famToCollar d ε).f n ((genericLeft d ε).f n w) = z
    rw [show (genericLeft d ε).f n w = y from hw,hy]

theorem pulled_U_open (d : ℕ) (ε : ℝ) (i : Fin (d+1) × Bool) :
    IsOpen (pull (X d) (B d ε) (U d ε i)) :=
  pull_open (X d) (B d ε) (U d ε i) (U_open d ε i)

theorem pulled_U_cover (d : ℕ) (ε : ℝ) :
    Set.univ ⊆ ⋃ i, pull (X d) (B d ε) (U d ε i) :=
  pull_cover (X d) (B d ε) (U d ε) (U_cover d ε)

#print axioms U_open
#print axioms A_subset
#print axioms U_subset
#print axioms U_cover
#print axioms collar_familyDenom
#print axioms famToCollar
#print axioms collarToFam
#print axioms collarFamilyIso
#print axioms collar_comparison_binding
#print axioms collarKernelInclusion
#print axioms collarKernel_injective
#print axioms collarKernel_range_eq_ker
#print axioms pulled_U_open
#print axioms pulled_U_cover
end
end WST.Hodge.CubeCollarFamilyKernel
