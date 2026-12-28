import HodgeSmallQuotientSubdivision

/-! UNQUALIFIED follow-up wrapper. The actual maps, quotient beta,
global degreewise positive/zero homotopy equations and chain
endomorphism are independently kernel-qualified in
HodgeSmallQuotientSubdivision. This wrapper was extracted from the
failed larger source: zero reflexivity needed and dNext/prevD
rewrites fail implicit transparency of quotientObj versus
quotientComplex.X. No standalone compile; no packaged Homotopy,
acyclicity, mesh or excision claim. -/

namespace WST.Hodge.SmallQuotientSubdivisionHomotopyDraft
open CategoryTheory AlgebraicTopology
open WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.SmallQuotientSubdivision
noncomputable section
variable (T : TopCat.{0}) (A U V : Set T)

def quotientHomotopyFamily (i j : ℕ) :
    quotientObj T A U V i ⟶ quotientObj T A U V j :=
  if h : j = i+1 then by subst j; exact quotientT T A U V i
  else 0

lemma quotientHomotopyFamily_adjacent (n : ℕ) :
    quotientHomotopyFamily T A U V n (n+1) = quotientT T A U V n := by
  simp [quotientHomotopyFamily] <;> rfl

/-- Genuine Mathlib homotopy to identity in the actual small quotient.
This is a chain-homotopy result, not yet small-quotient acyclicity. -/
def quotientSubdivisionHomotopy :
    Homotopy (quotientSubdivision T A U V) (𝟙 (quotientComplex T A U V)) where
  hom := quotientHomotopyFamily T A U V
  zero i j h := by
    have hh : j ≠ i+1 := by
      intro h'
      apply h
      simp [ComplexShape.down_Rel,h']
    simp [quotientHomotopyFamily,hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex,Homotopy.prevD_chainComplex,
        quotientHomotopyFamily_adjacent]
      change quotientS T A U V 0 =
        0 + quotientT T A U V 0 ≫ quotD T A U V 1 0 +
          𝟙 (quotientObj T A U V 0)
      rw [quotientT_comm_zero]
      abel
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex,
        quotientHomotopyFamily_adjacent,quotientHomotopyFamily_adjacent]
      change quotientS T A U V (n+1) =
        quotD T A U V (n+1) n ≫ quotientT T A U V n +
          quotientT T A U V (n+1) ≫ quotD T A U V (n+2) (n+1) +
          𝟙 (quotientObj T A U V (n+1))
      calc
        _ = (quotientS T A U V (n+1) - 𝟙 (quotientObj T A U V (n+1))) +
            𝟙 (quotientObj T A U V (n+1)) := by abel
        _ = _ := by rw [← quotientT_comm]; abel


#print axioms quotientHomotopyFamily_adjacent
#print axioms quotientSubdivisionHomotopy

end
end WST.Hodge.SmallQuotientSubdivisionHomotopyDraft
