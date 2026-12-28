import HodgeCubeCollarFamilyKernel
import HodgeOpenFamilyRelativeComparison
import HodgeSmallRelativeIntegralCochains

/-! Transport a family-to-full relative comparison homotopy equivalence
through the exact cube collar family chain isomorphism. Its forward
map is literally the already-qualified comparisonChains. Also actual
integral dual/cohomology transport and ordered cube homology class
naturality. The actual family relative comparison specializes on the collar union,
so the final collar/pair equivalence has no extra comparison premise. -/

namespace WST.Hodge.CubeCollarComparisonTransport
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeCollarFamilyKernel
open WST.Hodge.SmallRelativeIntegralCochains
open WST.Hodge.OpenFamilyRelativeComparison
noncomputable section

lemma collarToFam_right (d : ℕ) (ε : ℝ) :
    collarToFam d ε ≫ genericRight d ε = comparisonChains (d+1) ε := by
  rw [← collar_comparison_binding,← Category.assoc]
  have h : collarToFam d ε ≫ famToCollar d ε = 𝟙 _ :=
    (collarFamilyIso d ε).inv_hom_id
  rw [h,Category.id_comp]

def collarEquivOfFamily (d : ℕ) (ε : ℝ)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) :
    HomotopyEquiv (collarComplex (d+1) ε) (relativeComplex (X d) (B d ε)) :=
  ((HomotopyEquiv.ofIso (collarFamilyIso d ε).symm).trans e).copy
    (Homotopy.ofEq (show collarToFam d ε ≫ e.hom = comparisonChains (d+1) ε by
      rw [he,collarToFam_right]))

lemma collarEquivOfFamily_hom (d : ℕ) (ε : ℝ)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) :
    (collarEquivOfFamily d ε e he).hom = comparisonChains (d+1) ε := rfl

def collarHomologyIsoOfFamily (d : ℕ) (ε : ℝ)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) (n : ℕ) :
    (collarComplex (d+1) ε).homology n ≅ relativeHomology (X d) (B d ε) n :=
  (collarEquivOfFamily d ε e he).toHomologyIso n

lemma collarHomologyIso_hom (d : ℕ) (ε : ℝ)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) (n : ℕ) :
    (collarHomologyIsoOfFamily d ε e he n).hom =
      HomologicalComplex.homologyMap (comparisonChains (d+1) ε) n := rfl

lemma collarClass_iso_natural (d : ℕ) (ε : ℝ) (hε : 0 < ε)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) :
    (collarHomologyIsoOfFamily d ε e he (d+1)).hom (cubeCollarClass d ε hε) =
      cubePairClass d ε hε :=
  cubePairClass_natural d ε hε

def collarCochainEquivOfFamily (d : ℕ) (ε : ℝ)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) :
    HomotopyEquiv (dualComplex (relativeComplex (X d) (B d ε)))
      (dualComplex (collarComplex (d+1) ε)) :=
  dualHomotopyEquiv (collarEquivOfFamily d ε e he)

def collarCohomologyIsoOfFamily (d : ℕ) (ε : ℝ)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) (n : ℕ) :
    (dualComplex (relativeComplex (X d) (B d ε))).homology n ≅
      (dualComplex (collarComplex (d+1) ε)).homology n :=
  (collarCochainEquivOfFamily d ε e he).toHomologyIso n

lemma collarCohomologyIso_hom (d : ℕ) (ε : ℝ)
    (e : HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)))
    (he : e.hom = genericRight d ε) (n : ℕ) :
    (collarCohomologyIsoOfFamily d ε e he n).hom =
      HomologicalComplex.homologyMap (dualMap (comparisonChains (d+1) ε)) n := rfl

/-- Actual open cover of the collar union gives the exact family comparison. -/
def actualFamilyEquiv (d : ℕ) (ε : ℝ) :
    HomotopyEquiv (familyC d ε) (relativeComplex (X d) (B d ε)) :=
  familyComparisonEquiv (X d) (B d ε) (A d ε) (U d ε)
    (A_subset d ε) (U_subset d ε) (U_open d ε) (U_cover d ε)

lemma actualFamilyEquiv_hom (d : ℕ) (ε : ℝ) :
    (actualFamilyEquiv d ε).hom = genericRight d ε := rfl

/-- Actual homotopy equivalence for the existing collar projection. -/
def actualCollarComparison (d : ℕ) (ε : ℝ) :
    HomotopyEquiv (collarComplex (d+1) ε) (relativeComplex (X d) (B d ε)) :=
  collarEquivOfFamily d ε (actualFamilyEquiv d ε) (actualFamilyEquiv_hom d ε)

lemma actualCollarComparison_hom (d : ℕ) (ε : ℝ) :
    (actualCollarComparison d ε).hom = comparisonChains (d+1) ε := rfl

def actualCollarHomologyIso (d : ℕ) (ε : ℝ) (n : ℕ) :
    (collarComplex (d+1) ε).homology n ≅ relativeHomology (X d) (B d ε) n :=
  (actualCollarComparison d ε).toHomologyIso n

lemma actualCollarClass_natural (d : ℕ) (ε : ℝ) (hε : 0 < ε) :
    (actualCollarHomologyIso d ε (d+1)).hom (cubeCollarClass d ε hε) =
      cubePairClass d ε hε :=
  cubePairClass_natural d ε hε

def actualCollarCochainEquiv (d : ℕ) (ε : ℝ) :
    HomotopyEquiv (dualComplex (relativeComplex (X d) (B d ε)))
      (dualComplex (collarComplex (d+1) ε)) :=
  dualHomotopyEquiv (actualCollarComparison d ε)

def actualCollarCohomologyIso (d : ℕ) (ε : ℝ) (n : ℕ) :
    (dualComplex (relativeComplex (X d) (B d ε))).homology n ≅
      (dualComplex (collarComplex (d+1) ε)).homology n :=
  (actualCollarCochainEquiv d ε).toHomologyIso n

lemma actualCollarCohomologyIso_hom (d : ℕ) (ε : ℝ) (n : ℕ) :
    (actualCollarCohomologyIso d ε n).hom =
      HomologicalComplex.homologyMap (dualMap (comparisonChains (d+1) ε)) n := rfl

#print axioms actualFamilyEquiv
#print axioms actualFamilyEquiv_hom
#print axioms actualCollarComparison
#print axioms actualCollarComparison_hom
#print axioms actualCollarHomologyIso
#print axioms actualCollarClass_natural
#print axioms actualCollarCochainEquiv
#print axioms actualCollarCohomologyIso
#print axioms actualCollarCohomologyIso_hom
#print axioms collarToFam_right
#print axioms collarEquivOfFamily
#print axioms collarEquivOfFamily_hom
#print axioms collarHomologyIsoOfFamily
#print axioms collarHomologyIso_hom
#print axioms collarClass_iso_natural
#print axioms collarCochainEquivOfFamily
#print axioms collarCohomologyIsoOfFamily
#print axioms collarCohomologyIso_hom
end
end WST.Hodge.CubeCollarComparisonTransport
