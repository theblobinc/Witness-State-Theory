import HodgeOpenFamilySection
import HodgeContractibleKernelComparison
import HodgeSmallRelativeIntegralCochains

/-! For A⊆B⊆X, the actual nested relative chain quotient sequence
C(B)/C(A) → C(X)/C(A) → C(X)/C(B) is degreewise split exact.
The kernel uses the actual pullback subspace A in B. If this kernel
has a genuine contraction, the canonical quotient induces actual
chain and integral dual cochain homotopy equivalences. No geometric
contractibility of the kernel is assumed or asserted. -/
noncomputable section
namespace WST.Hodge.NestedRelativeComparison
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact
open WST.Hodge.OpenFamilyKernel WST.Hodge.OpenFamilySection
open WST.Hodge.ContractibleKernelComparison WST.Hodge.SmallRelativeIntegralCochains
variable (X : TopCat.{0}) (B A : Set X) (hA : A ⊆ B)

noncomputable abbrev K := relativeComplex (TopCat.of B) (pull X B A)
noncomputable abbrev M := relativeComplex X A
noncomputable abbrev Q := relativeComplex X B

abbrev insideD (n : ℕ) := imageSub (TopCat.of B) (pull X B A) n

local instance quotientModule (Y : TopCat.{0}) (n : ℕ) (D : Submodule ℤ ((absC Y).X n)) :
    Module ℤ (((absC Y).X n) ⧸ D) := Submodule.Quotient.module D

def leftMap (n : ℕ) :
    relChains (TopCat.of B) (pull X B A) n →ₗ[ℤ] relChains X A n :=
  (insideD X B A n).mapQ (imageSub X A n) (inc X B n).hom
    (Submodule.map_le_iff_le_comap.mp (le_of_eq (pull_image_map X B A hA n)))

theorem leftMap_injective (n : ℕ) :
    Function.Injective (leftMap X B A hA n) := by
  apply LinearMap.ker_eq_bot.mp
  apply le_antisymm _ bot_le
  intro z hz
  obtain ⟨x,rfl⟩ := (insideD X B A n).mkQ_surjective z
  change (imageSub X A n).mkQ (inc X B n x) = 0 at hz
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ,← pull_image_map X B A hA n] at hz
  obtain ⟨y,hy,he⟩ := hz
  have hxy : y = x := inclusion_degree_injective X B n he
  subst y
  change (insideD X B A n).mkQ x = 0
  rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
  exact hy

theorem nested_range_eq_ker (n : ℕ) :
    LinearMap.range (leftMap X B A hA n) =
      LinearMap.ker (tripleRightMap X A B hA n) := by
  apply le_antisymm
  · rintro z ⟨y,rfl⟩
    obtain ⟨x,rfl⟩ := (insideD X B A n).mkQ_surjective y
    change (imageSub X B n).mkQ (inc X B n x) = 0
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ]
    exact ⟨x,rfl⟩
  · intro z hz
    obtain ⟨x,rfl⟩ := (imageSub X A n).mkQ_surjective z
    change (imageSub X B n).mkQ x = 0 at hz
    rw [← LinearMap.mem_ker,Submodule.ker_mkQ] at hz
    obtain ⟨y,rfl⟩ := hz
    exact ⟨(insideD X B A n).mkQ y,rfl⟩

def leftChains : K X B A ⟶ M X A where
  f n := ModuleCat.ofHom (leftMap X B A hA n)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    intro z
    obtain ⟨x,rfl⟩ := (insideD X B A i).mkQ_surjective z
    change (imageSub X A j).mkQ ((absC X).d i j (inc X B i x)) =
      (imageSub X A j).mkQ (inc X B j ((subC X B).d i j x))
    exact congrArg (fun y => (imageSub X A j).mkQ y)
      (congrArg (fun f : (subC X B).X i ⟶ (absC X).X j => f x)
        ((inclusionChains X B).comm i j))

noncomputable abbrev rightChains := tripleRightChains X A B hA

theorem right_beta (n : ℕ) :
    (projectionChains X A).f n ≫ (rightChains X B A hA).f n =
      (projectionChains X B).f n := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  rfl

def rightSection (n : ℕ) : (Q X B).X n ⟶ (M X A).X n :=
  pairSection X B n ≫ (projectionChains X A).f n

theorem rightSection_spec (n : ℕ) :
    rightSection X B A n ≫ (rightChains X B A hA).f n = 𝟙 _ := by
  rw [rightSection,Category.assoc,right_beta]
  exact pairSection_spec X B n

variable (con : Homotopy (𝟙 (K X B A)) 0)

def nestedComparisonEquiv : HomotopyEquiv (M X A) (Q X B) :=
  comparisonEquiv (K X B A) (M X A) (Q X B)
    (leftChains X B A hA) (rightChains X B A hA) (rightSection X B A)
    (leftMap_injective X B A hA) (nested_range_eq_ker X B A hA)
    (rightSection_spec X B A hA) con

theorem nestedComparison_hom :
    (nestedComparisonEquiv X B A hA con).hom = rightChains X B A hA := rfl

def nestedComparisonHomologyIso (n : ℕ) :
    (M X A).homology n ≅ (Q X B).homology n :=
  (nestedComparisonEquiv X B A hA con).toHomologyIso n

def nestedComparisonCochainEquiv :
    HomotopyEquiv (dualComplex (Q X B)) (dualComplex (M X A)) :=
  dualHomotopyEquiv (nestedComparisonEquiv X B A hA con)

def nestedComparisonCohomologyIso (n : ℕ) :
    (dualComplex (Q X B)).homology n ≅ (dualComplex (M X A)).homology n :=
  (nestedComparisonCochainEquiv X B A hA con).toHomologyIso n

#print axioms leftMap_injective
#print axioms nested_range_eq_ker
#print axioms leftChains
#print axioms right_beta
#print axioms rightSection_spec
#print axioms nestedComparisonEquiv
#print axioms nestedComparison_hom
#print axioms nestedComparisonHomologyIso
#print axioms nestedComparisonCochainEquiv
#print axioms nestedComparisonCohomologyIso
end WST.Hodge.NestedRelativeComparison
