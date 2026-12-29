import HodgeOpenFamilyContraction
import HodgeOpenFamilySection
import HodgeContractibleKernelComparison
import HodgeSmallRelativeIntegralCochains

/-! Actual arbitrary-family relative comparison: for A⊆B⊆X and a family
of open subsets Uᵢ⊆B covering B, the canonical map from the ambient
family-denominator quotient to C(X)/C(B) is a chain homotopy equivalence.
Its actual integral dual map is also a cochain homotopy equivalence.
No geometry beyond the explicit open-cover assumptions. -/
noncomputable section
namespace WST.Hodge.OpenFamilyRelativeComparison
open CategoryTheory
open WST.Hodge.OpenFamilySubdivision WST.Hodge.OpenFamilyQuotient
open WST.Hodge.OpenFamilyKernel WST.Hodge.OpenFamilySection
open WST.Hodge.OpenFamilyContraction WST.Hodge.ContractibleKernelComparison
open WST.Hodge.RelativeSingularCohomology WST.Hodge.SmallRelativeIntegralCochains

variable {ι : Type*} (X : TopCat.{0}) (B A : Set X) (U : ι → Set X)
  (hA : A ⊆ B) (hU : ∀ i, U i ⊆ B)
  (hop : ∀ i, IsOpen (U i)) (hc : B ⊆ ⋃ i, U i)

noncomputable abbrev insideFamily := familyComplex (TopCat.of B) (pull X B A) (fun i => pull X B (U i))
noncomputable abbrev ambientFamily := familyComplex X A U
noncomputable abbrev fullRelative := relativeComplex X B

def insideContraction : Homotopy (𝟙 (insideFamily X B A U)) 0 :=
  openFamilyContraction (TopCat.of B) (pull X B A) (fun i => pull X B (U i))
    (fun i => pull_open X B (U i) (hop i)) (pull_cover X B U hc)

def familyComparisonEquiv : HomotopyEquiv (ambientFamily X A U) (fullRelative X B) :=
  comparisonEquiv (insideFamily X B A U) (ambientFamily X A U) (fullRelative X B)
    (familyLeftChains X B A U hA hU) (familyRightChains X B A U hA hU)
    (familyRightSection X B A U)
    (leftMap_injective X B A U hA hU)
    (family_range_eq_ker X B A U hA hU)
    (familyRightSection_spec X B A U hA hU)
    (insideContraction X B A U hop hc)

theorem familyComparison_hom :
    (familyComparisonEquiv X B A U hA hU hop hc).hom =
      familyRightChains X B A U hA hU := rfl

def familyComparisonHomologyIso (n : ℕ) :
    (ambientFamily X A U).homology n ≅ (fullRelative X B).homology n :=
  (familyComparisonEquiv X B A U hA hU hop hc).toHomologyIso n

def familyComparisonCochainEquiv :
    HomotopyEquiv (dualComplex (fullRelative X B)) (dualComplex (ambientFamily X A U)) :=
  dualHomotopyEquiv (familyComparisonEquiv X B A U hA hU hop hc)

theorem familyComparisonCochain_hom :
    (familyComparisonCochainEquiv X B A U hA hU hop hc).hom =
      dualMap (familyRightChains X B A U hA hU) := rfl

def familyComparisonCohomologyIso (n : ℕ) :
    (dualComplex (fullRelative X B)).homology n ≅ (dualComplex (ambientFamily X A U)).homology n :=
  (familyComparisonCochainEquiv X B A U hA hU hop hc).toHomologyIso n

#print axioms insideContraction
#print axioms familyComparisonEquiv
#print axioms familyComparison_hom
#print axioms familyComparisonHomologyIso
#print axioms familyComparisonCochainEquiv
#print axioms familyComparisonCochain_hom
#print axioms familyComparisonCohomologyIso
end WST.Hodge.OpenFamilyRelativeComparison
