import HodgeLocallyNilpotentContraction
import HodgeSmallQuotientSubdivision
import HodgeActualSmallQuotientContraction

/-! UNQUALIFIED DRAFT (MCP connection timeout; no terminal Lean receipt).
Direct actual small quotient contraction under only elementwise nilpotence
of descended subdivision. The actual S/T/d equations are qualified imports.
No exactness or projectivity premise and no geometric nilpotence proof. -/
noncomputable section
namespace WST.Hodge.ActualLocallyNilpotentQuotient
open CategoryTheory Limits
open WST.Hodge.SmallQuotientFreeCore
open WST.Hodge.SmallQuotientSubdivision
open WST.Hodge.LocallyNilpotentContraction

variable (X : TopCat.{0}) (A U V : Set X)

noncomputable abbrev Q := quotientComplex X A U V
abbrev C (n : ℕ) : Type := quotientObj X A U V n

def dA (n : ℕ) : C X A U V (n+1) →+ C X A U V n :=
  (quotD X A U V (n+1) n).hom.toAddMonoidHom

def sA (n : ℕ) : C X A U V n →+ C X A U V n :=
  (quotientS X A U V n).hom.toAddMonoidHom

def tA (n : ℕ) : C X A U V n →+ C X A U V (n+1) :=
  (quotientT X A U V n).hom.toAddMonoidHom

theorem dS (n : ℕ) (x : C X A U V (n+1)) :
    dA X A U V n (sA X A U V (n+1) x) =
      sA X A U V n (dA X A U V n x) :=
  congrArg (fun f : quotientObj X A U V (n+1) ⟶ quotientObj X A U V n => f x)
    (quotientS_comm X A U V n)

theorem dT_bottom (x : C X A U V 0) :
    dA X A U V 0 (tA X A U V 0 x) = sA X A U V 0 x - x :=
  congrArg (fun f : quotientObj X A U V 0 ⟶ quotientObj X A U V 0 => f x)
    (quotientT_comm_zero X A U V)

theorem dT_positive (n : ℕ) (x : C X A U V (n+1)) :
    dA X A U V (n+1) (tA X A U V (n+1) x) +
      tA X A U V n (dA X A U V n x) = sA X A U V (n+1) x - x :=
  congrArg (fun f : quotientObj X A U V (n+1) ⟶ quotientObj X A U V (n+1) => f x)
    (quotientT_comm X A U V n)

theorem iter_eq_function (n k : ℕ) (x : C X A U V n) :
    iter (sA X A U V n) k x = (sA X A U V n)^[k] x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change sA X A U V n (iter (sA X A U V n) k x) = _
    rw [ih, Function.iterate_succ_apply']

variable (nil : ∀ n (x : C X A U V n), ∃ k, iter (sA X A U V n) k x = 0)

/-- Chosen genuine quotient homotopy maps, using the already-qualified
bridge from additive carriers to the actual ModuleCat integral action. -/
def localAt (n : ℕ) : (Q X A U V).X n ⟶ (Q X A U V).X (n+1) :=
  WST.Hodge.ActualSmallQuotientContraction.actualHom X A U V
    (contraction (C X A U V) (sA X A U V) (tA X A U V) nil n)

theorem localAt_bottom :
    localAt X A U V nil 0 ≫ (Q X A U V).d 1 0 = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change dA X A U V 0 (contraction (C X A U V) (sA X A U V) (tA X A U V) nil 0 x) = x
  exact contraction_bottom (C X A U V) (dA X A U V) (sA X A U V) (tA X A U V)
    (dT_bottom X A U V) nil x

theorem localAt_positive (n : ℕ) :
    (Q X A U V).d (n+1) n ≫ localAt X A U V nil n +
      localAt X A U V nil (n+1) ≫ (Q X A U V).d (n+2) (n+1) = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  change contraction (C X A U V) (sA X A U V) (tA X A U V) nil n (dA X A U V n x) +
    dA X A U V (n+1) (contraction (C X A U V) (sA X A U V) (tA X A U V) nil (n+1) x) = x
  exact (add_comm _ _).trans
    (contraction_positive (C X A U V) (dA X A U V) (sA X A U V) (tA X A U V)
      (dS X A U V) (dT_positive X A U V) nil n x)

def localFamily (i j : ℕ) : (Q X A U V).X i ⟶ (Q X A U V).X j :=
  if h : j = i+1 then by subst j; exact localAt X A U V nil i else 0

theorem localFamily_adjacent (n : ℕ) :
    localFamily X A U V nil n (n+1) = localAt X A U V nil n := by
  simp [localFamily]

/-- The actual quotient identity is homotopic to zero under elementwise
nilpotence alone, not an extra exactness or projectivity hypothesis. -/
def localQuotientContraction : Homotopy (𝟙 (Q X A U V)) 0 where
  hom := localFamily X A U V nil
  zero i j h := by
    have hh : j ≠ i+1 := by
      intro hj
      apply h
      simp [ComplexShape.down_Rel, hj]
    simp [localFamily, hh]
  comm i := by
    cases i with
    | zero =>
      rw [Homotopy.dNext_zero_chainComplex, Homotopy.prevD_chainComplex, localFamily_adjacent]
      change 𝟙 ((Q X A U V).X 0) = 0 + localAt X A U V nil 0 ≫ (Q X A U V).d 1 0 + 0
      rw [zero_add,add_zero,localAt_bottom]
    | succ n =>
      rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex,
        localFamily_adjacent,localFamily_adjacent]
      change 𝟙 ((Q X A U V).X (n+1)) =
        (Q X A U V).d (n+1) n ≫ localAt X A U V nil n +
        localAt X A U V nil (n+1) ≫ (Q X A U V).d (n+2) (n+1) + 0
      rw [add_zero,localAt_positive]

include nil in
theorem localHomology_id_zero (n : ℕ) : 𝟙 ((Q X A U V).homology n) = 0 := by
  simpa using (localQuotientContraction X A U V nil).homologyMap_eq n

include nil in
theorem localHomology_isZero (n : ℕ) : IsZero ((Q X A U V).homology n) :=
  (IsZero.iff_id_eq_zero _).mpr (localHomology_id_zero X A U V nil n)

#print axioms dS
#print axioms dT_bottom
#print axioms dT_positive
#print axioms iter_eq_function
#print axioms localAt_bottom
#print axioms localAt_positive
#print axioms localQuotientContraction
#print axioms localHomology_id_zero
#print axioms localHomology_isZero
end WST.Hodge.ActualLocallyNilpotentQuotient
