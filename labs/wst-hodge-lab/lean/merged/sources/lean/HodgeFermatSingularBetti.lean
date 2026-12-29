import Mathlib.Analysis.Complex.Basic
import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Category.ModuleCat.Colimits

/-! Classical complex projective points with quotient topology, and the
actual Mathlib singular homology functor with integral coefficients.
The homology presentation, UCT, Hodge decomposition and cycle classes
are not identified by these definitions. -/
namespace WST.Hodge.FermatSingularBetti
open CategoryTheory AlgebraicTopology
open scoped BigOperators

def fermatForm (x : Fin 6 → ℂ) : ℂ := ∑ i, x i ^ 6

def NonzeroFermat := {x : Fin 6 → ℂ // x ≠ 0 ∧ fermatForm x = 0}

instance : TopologicalSpace NonzeroFermat :=
  inferInstanceAs (TopologicalSpace {x : Fin 6 → ℂ // x ≠ 0 ∧ fermatForm x = 0})

theorem fermatForm_smul (c : ℂ) (x : Fin 6 → ℂ) :
    fermatForm (c • x) = c ^ 6 * fermatForm x := by
  unfold fermatForm
  simp only [Pi.smul_apply, smul_eq_mul, mul_pow, Finset.mul_sum]

def projectiveSetoid : Setoid NonzeroFermat where
  r x y := ∃ c : ℂ, c ≠ 0 ∧ y.val = c • x.val
  iseqv := {
    refl x := ⟨1, one_ne_zero, by simp⟩
    symm := by
      rintro x y ⟨c, hc, h⟩
      exact ⟨c⁻¹, inv_ne_zero hc, by rw [h, smul_smul, inv_mul_cancel₀ hc, one_smul]⟩
    trans := by
      rintro x y z ⟨c, hc, h⟩ ⟨d, hd, h'⟩
      exact ⟨d*c, mul_ne_zero hd hc, by rw [h', h, smul_smul]⟩ }

def FermatX := Quotient projectiveSetoid

instance : TopologicalSpace FermatX :=
  inferInstanceAs (TopologicalSpace (Quotient projectiveSetoid))

def fermatTop : TopCat := TopCat.of FermatX

noncomputable def integralHomology (n : ℕ) : ModuleCat ℤ :=
  ((singularHomologyFunctor (ModuleCat ℤ) n).obj (ModuleCat.of ℤ ℤ)).obj fermatTop

-- This is the genuine integral evaluation dual of singular middle homology.
-- Its identification with H^4(X,Z) requires the UCT and vanishing of H_3.
noncomputable abbrev MiddleEvaluationDual :=
  integralHomology 4 ⟶ ModuleCat.of ℤ ℤ

theorem cohomology_evaluation_ext (a b : MiddleEvaluationDual)
    (h : ∀ x : integralHomology 4, a x = b x) : a = b := by
  ext x
  exact h x

#print axioms fermatForm_smul
#print axioms projectiveSetoid
#print axioms integralHomology
#print axioms cohomology_evaluation_ext
end WST.Hodge.FermatSingularBetti
