import HodgeFermatSingularBetti
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity

/-! A genuine continuous singular simplex in the Fermat fourfold, in
the affine chart x_5 = 1. The Pham cycle is an alternating sum of
diagonal translates of this simplex. Its singular-chain boundary and
integral basis theorem are separate obligations. -/
namespace WST.Hodge.PhamSimplex
open CategoryTheory AlgebraicTopology Convexity
open WST.Hodge.FermatSingularBetti
open scoped BigOperators

abbrev Bary4 := StdSimplex ℝ (Fin 5)

noncomputable def root6 (x : ℝ) : ℝ := x ^ (1 / 6 : ℝ)

theorem root6_pow (x : ℝ) (hx : 0 ≤ x) : root6 x ^ 6 = x := by
  unfold root6
  rw [← Real.rpow_mul_natCast hx]
  norm_num

theorem root6_zero : root6 0 = 0 := by
  unfold root6
  exact Real.zero_rpow (by norm_num)

noncomputable def vector (eta : ℂ) (w : Bary4) : Fin 6 → ℂ :=
  Fin.snoc (fun i : Fin 5 => eta * (root6 (w.weights i) : ℂ)) 1

theorem vector_nonzero (eta : ℂ) (w : Bary4) : vector eta w ≠ 0 := by
  intro h
  have h' : vector eta w (Fin.last 5) = 0 := congrFun h _
  rw [show vector eta w (Fin.last 5) = 1 by exact Fin.snoc_last _ _] at h'
  exact one_ne_zero h'

theorem vector_fermat (eta : ℂ) (heta : eta ^ 6 = -1) (w : Bary4) :
    fermatForm (vector eta w) = 0 := by
  unfold fermatForm
  rw [Fin.sum_univ_castSucc]
  simp only [vector, Fin.snoc_castSucc, Fin.snoc_last, one_pow, mul_pow, heta]
  have hr (i : Fin 5) : (↑(root6 (w.weights i)) : ℂ) ^ 6 = (w.weights i : ℂ) := by
    rw [← Complex.ofReal_pow, root6_pow _ (w.weights_nonneg i)]
  simp only [hr, neg_one_mul, Finset.sum_neg_distrib, ← Complex.ofReal_sum, w.total_of_fintype]
  norm_num

noncomputable def coneSimplex (eta : ℂ) (heta : eta ^ 6 = -1) (w : Bary4) :
    NonzeroFermat :=
  ⟨vector eta w, vector_nonzero eta w, vector_fermat eta heta w⟩

theorem coneSimplex_continuous (eta : ℂ) (heta : eta ^ 6 = -1) :
    Continuous (coneSimplex eta heta) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · change Continuous (fun w : Bary4 => vector eta w (Fin.last 5))
    simp only [vector, Fin.snoc_last]
    exact continuous_const
  · change Continuous (fun w : Bary4 => vector eta w j.castSucc)
    simp only [vector, Fin.snoc_castSucc]
    apply continuous_const.mul
    apply Complex.continuous_ofReal.comp
    exact Real.continuous_rpow_const (by norm_num : 0 ≤ (1 / 6 : ℝ)) |>.comp
      (by apply StdSimplex.continuous_weights_apply)

noncomputable def phamSimplex (eta : ℂ) (heta : eta ^ 6 = -1) :
    C(Bary4, FermatX) :=
  ⟨fun w => Quotient.mk projectiveSetoid (coneSimplex eta heta w),
    continuous_quotient_mk'.comp (coneSimplex_continuous eta heta)⟩

theorem vector_face_zero (eta : ℂ) (w : Bary4) (i : Fin 5) (h : w.weights i = 0) :
    vector eta w i.castSucc = 0 := by
  simp [vector, h, root6_zero]

noncomputable def singularSimplex (eta : ℂ) (heta : eta ^ 6 = -1) :
    (TopCat.toSSet.obj fermatTop).obj (Opposite.op (SimplexCategory.mk 4)) :=
  (TopCat.toSSetObjEquiv fermatTop _).symm (phamSimplex eta heta)

#print axioms root6_pow
#print axioms vector_nonzero
#print axioms vector_fermat
#print axioms coneSimplex_continuous
#print axioms vector_face_zero
#print axioms singularSimplex
end WST.Hodge.PhamSimplex
