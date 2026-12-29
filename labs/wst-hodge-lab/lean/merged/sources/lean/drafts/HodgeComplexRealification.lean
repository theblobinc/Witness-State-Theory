import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.Block
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring

/-! Orientation algebra: the determinant of the realification of an
actual complex matrix, in real-then-imaginary block order. This is not
a degree theorem or an orientation theorem about geometric cycles. -/
namespace WST.Hodge.ComplexRealification
open Matrix
noncomputable section

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def realPart (A : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  fun i j => (A i j).re

def imagPart (A : Matrix ι ι ℂ) : Matrix ι ι ℂ :=
  fun i j => (A i j).im

def realify (A : Matrix ι ι ℂ) : Matrix (ι ⊕ ι) (ι ⊕ ι) ℝ :=
  Matrix.fromBlocks (fun i j => (A i j).re) (fun i j => -(A i j).im)
    (fun i j => (A i j).im) (fun i j => (A i j).re)

theorem scalar_real_coordinates (z w : ℂ) :
    ((z*w).re, (z*w).im) =
      (z.re*w.re - z.im*w.im, z.im*w.re + z.re*w.im) := by
  simp [Complex.mul_re, Complex.mul_im, add_comm]

theorem complexification_blocks (A : Matrix ι ι ℂ) :
    Complex.ofRealHom.mapMatrix (realify A) =
      Matrix.fromBlocks (realPart A) (-imagPart A) (imagPart A) (realPart A) := by
  ext i j
  cases i <;> cases j <;> simp [realify, realPart, imagPart, Matrix.fromBlocks]

def basisChange (ι : Type*) [DecidableEq ι] : Matrix (ι ⊕ ι) (ι ⊕ ι) ℂ :=
  Matrix.fromBlocks (1 : Matrix ι ι ℂ) (Complex.I • (1 : Matrix ι ι ℂ))
    1 ((-Complex.I) • (1 : Matrix ι ι ℂ))

def basisReverse (ι : Type*) [DecidableEq ι] : Matrix (ι ⊕ ι) (ι ⊕ ι) ℂ :=
  Matrix.fromBlocks (1 : Matrix ι ι ℂ) 1
    ((-Complex.I) • (1 : Matrix ι ι ℂ)) (Complex.I • (1 : Matrix ι ι ℂ))

theorem basisChange_mul_reverse :
    basisChange ι * basisReverse ι = (2 : ℂ) • (1 : Matrix (ι ⊕ ι) (ι ⊕ ι) ℂ) := by
  rw [basisChange, basisReverse, Matrix.fromBlocks_multiply,
    ← (Matrix.fromBlocks_one (l := ι) (m := ι) (α := ℂ)),
    Matrix.fromBlocks_smul, Matrix.fromBlocks_inj]
  simp only [one_mul, mul_one, Matrix.smul_mul, Matrix.mul_smul, smul_smul, smul_zero]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> by_cases h : i = j <;>
    simp [Matrix.one_apply, h, Matrix.smul_apply, smul_eq_mul, Complex.I_mul_I] <;> ring

theorem basisChange_det_ne_zero : (basisChange ι).det ≠ 0 := by
  intro h
  have he := congrArg Matrix.det (basisChange_mul_reverse (ι := ι))
  rw [Matrix.det_mul, h, zero_mul, Matrix.det_smul, Matrix.det_one, mul_one] at he
  exact pow_ne_zero _ (by norm_num : (2 : ℂ) ≠ 0) he.symm

theorem intertwining (A : Matrix ι ι ℂ) :
    basisChange ι * Complex.ofRealHom.mapMatrix (realify A) =
      Matrix.fromBlocks A 0 0 ((starRingEnd ℂ).mapMatrix A) * basisChange ι := by
  rw [complexification_blocks, basisChange, Matrix.fromBlocks_multiply,
    Matrix.fromBlocks_multiply, Matrix.fromBlocks_inj]
  simp only [one_mul, mul_one, zero_mul, mul_zero, Matrix.smul_mul, Matrix.mul_smul,
    zero_smul, zero_add, add_zero]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> apply Complex.ext <;>
    simp [realPart, imagPart, Matrix.smul_apply, smul_eq_mul, Complex.mul_re,
      Complex.mul_im] <;> ring

theorem realify_det_norm_sq (A : Matrix ι ι ℂ) :
    (realify A).det = ‖A.det‖ ^ 2 := by
  have he := congrArg Matrix.det (intertwining A)
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_fromBlocks_zero₂₁,
    ← (starRingEnd ℂ).map_det] at he
  have hC : (Complex.ofRealHom.mapMatrix (realify A)).det =
      A.det * (starRingEnd ℂ) A.det := by
    apply mul_left_cancel₀ (basisChange_det_ne_zero (ι := ι))
    exact he.trans (mul_comm _ _)
  apply Complex.ofReal_injective
  change Complex.ofRealHom (realify A).det = ((‖A.det‖ ^ 2 : ℝ) : ℂ)
  rw [Complex.ofRealHom.map_det, hC, Complex.mul_conj']
  simp

theorem realify_det_pos (A : Matrix ι ι ℂ) (h : A.det ≠ 0) :
    0 < (realify A).det := by
  rw [realify_det_norm_sq]
  exact pow_pos (norm_pos_iff.mpr h) 2

#print axioms scalar_real_coordinates
#print axioms complexification_blocks
#print axioms basisChange_mul_reverse
#print axioms basisChange_det_ne_zero
#print axioms intertwining
#print axioms realify_det_norm_sq
#print axioms realify_det_pos
end
end WST.Hodge.ComplexRealification
