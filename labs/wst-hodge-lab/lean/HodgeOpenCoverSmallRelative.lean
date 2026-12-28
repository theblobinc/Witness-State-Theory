import HodgeSmallQuotientNilpotence
import HodgeActualLocallyNilpotentQuotient
import HodgeSmallRelativeDeformationRetract

/-! Actual two-open-cover small relative comparison. The qualified finite
support/subdivision theorem discharges pointwise quotient nilpotence,
the cutoff-independent actual contraction discharges the quotient homotopy
premise, and the qualified deformation retract gives the actual small
relative homotopy equivalence. No geometric Thom or Hodge theorem here. -/
noncomputable section
namespace WST.Hodge.OpenCoverSmallRelative
open CategoryTheory Limits
open WST.Hodge.SmallQuotientFreeCore WST.Hodge.SmallQuotientSubdivision
open WST.Hodge.SmallQuotientNilpotence WST.Hodge.LocallyNilpotentContraction
open WST.Hodge.ActualLocallyNilpotentQuotient
open WST.Hodge.SmallRelativeDeformationRetract
open WST.Hodge.RelativeSingularCohomology

variable (X : TopCat.{0}) (A U V : Set X)

theorem iter_eq_quotientPower (n k : ℕ) (x : C X A U V n) :
    iter (sA X A U V n) k x = quotientPower X A U V n k x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change sA X A U V n (iter (sA X A U V n) k x) =
      sA X A U V n (quotientPower X A U V n k x)
    exact congrArg (sA X A U V n) ih

variable (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = Set.univ)

include hU hV hc in
theorem openCoverNil (n : ℕ) (x : C X A U V n) :
    ∃ k, iter (sA X A U V n) k x = 0 := by
  obtain ⟨k,hk⟩ := quotient_pointwise_nilpotence X A U V n x hU hV hc
  exact ⟨k,(iter_eq_quotientPower X A U V n k x).trans hk⟩

def openCoverContraction : Homotopy (𝟙 (quotientComplex X A U V)) 0 :=
  localQuotientContraction X A U V (openCoverNil X A U V hU hV hc)

include hU hV hc in
theorem openCoverQuotientHomologyZero (n : ℕ) :
    IsZero ((quotientComplex X A U V).homology n) :=
  localHomology_isZero X A U V (openCoverNil X A U V hU hV hc) n

def openCoverHomotopyEquiv :
    HomotopyEquiv (smallRelativeComplex X A U V) (relativeComplex X A) :=
  relativeHomotopyEquiv X A U V (openCoverContraction X A U V hU hV hc)

def openCoverHomologyIso (n : ℕ) :
    (smallRelativeComplex X A U V).homology n ≅ (relativeComplex X A).homology n :=
  (openCoverHomotopyEquiv X A U V hU hV hc).toHomologyIso n

#print axioms iter_eq_quotientPower
#print axioms openCoverNil
#print axioms openCoverContraction
#print axioms openCoverQuotientHomologyZero
#print axioms openCoverHomotopyEquiv
#print axioms openCoverHomologyIso
end WST.Hodge.OpenCoverSmallRelative
