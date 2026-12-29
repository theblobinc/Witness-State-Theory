import OMAReductions.R_wp_hodge_conjecture_R2_H3_R3_H1_R1
import Mathlib.Tactic

/-!
Algebraic sublemma of the proposed Bargmann orientation proof. It uses
the upstream HSpace 1 itself. No assertion of H1 or kernel qualification
is made by this source alone.
-/

open OMA.S_wp_hodge_conjecture
open scoped BigOperators

noncomputable section
namespace WST.OMAP1Bargmann

/-- The sign convention is the upper-right entry a + b I. -/
def bloch (a b c : ℝ) : HSpace 1 := fun ij =>
  if ij.1 = 0 then
    if ij.2 = 0 then (((1+c)/2 : ℝ) : ℂ)
    else ((a/2 : ℝ) : ℂ) + ((b/2 : ℝ) : ℂ) * Complex.I
  else
    if ij.2 = 0 then ((a/2 : ℝ) : ℂ) - ((b/2 : ℝ) : ℂ) * Complex.I
    else (((1-c)/2 : ℝ) : ℂ)

/-- Ordered cyclic trace in the actual upstream matrix space. -/
def trace3 (P Q R : HSpace 1) : ℂ :=
  ∑ i : Fin 2, ∑ j : Fin 2, ∑ k : Fin 2,
    P (i,j) * Q (j,k) * R (k,i)

def dot (a b c x y z : ℝ) : ℝ := a*x+b*y+c*z

def det3 (a b c x y z u v w : ℝ) : ℝ :=
  a*(y*w-z*v) - b*(x*w-z*u) + c*(x*v-y*u)

theorem trace3_bloch_re (a b c x y z u v w : ℝ) :
    (trace3 (bloch a b c) (bloch x y z) (bloch u v w)).re =
      (1 + dot a b c x y z + dot x y z u v w + dot u v w a b c)/4 := by
  simp [trace3, bloch, Fin.sum_univ_two, dot, Complex.add_re,
    Complex.sub_re, Complex.mul_re, Complex.mul_im, Complex.add_im,
    Complex.sub_im]
  <;> ring

theorem trace3_bloch_im (a b c x y z u v w : ℝ) :
    (trace3 (bloch a b c) (bloch x y z) (bloch u v w)).im =
      -(det3 a b c x y z u v w)/4 := by
  simp [trace3, bloch, Fin.sum_univ_two, det3, Complex.add_re,
    Complex.sub_re, Complex.mul_re, Complex.mul_im, Complex.add_im,
    Complex.sub_im]
  <;> ring

/-- The real part is positive wherever all three pairwise dot products
are nonnegative. No norm perturbation estimate is needed. -/
theorem trace3_bloch_re_pos (a b c x y z u v w : ℝ)
    (h1 : 0 ≤ dot a b c x y z) (h2 : 0 ≤ dot x y z u v w)
    (h3 : 0 ≤ dot u v w a b c) :
    0 < (trace3 (bloch a b c) (bloch x y z) (bloch u v w)).re := by
  rw [trace3_bloch_re]
  linarith

/-- Hadamard's bound for three unit vectors, by two explicit
Lagrange identities. -/
theorem det3_abs_le_one (a b c x y z u v w : ℝ)
    (ha : a^2+b^2+c^2 = 1) (hx : x^2+y^2+z^2 = 1)
    (hu : u^2+v^2+w^2 = 1) :
    |det3 a b c x y z u v w| ≤ 1 := by
  let p := y*w-z*v
  let q := z*u-x*w
  let r := x*v-y*u
  have hc : p^2+q^2+r^2 =
      (x^2+y^2+z^2)*(u^2+v^2+w^2)-(x*u+y*v+z*w)^2 := by
    dsimp [p,q,r]
    ring
  have hd : (det3 a b c x y z u v w)^2 +
      (b*r-c*q)^2+(c*p-a*r)^2+(a*q-b*p)^2 =
      (a^2+b^2+c^2)*(p^2+q^2+r^2) := by
    dsimp [p,q,r,det3]
    ring
  rw [ha,hc,hx,hu] at hd
  have hsq : (det3 a b c x y z u v w)^2 ≤ 1 := by
    nlinarith [sq_nonneg (b*r-c*q), sq_nonneg (c*p-a*r),
      sq_nonneg (a*q-b*p), sq_nonneg (x*u+y*v+z*w)]
  exact abs_le.mpr ⟨by nlinarith, by nlinarith⟩

theorem trace3_bloch_phase_sector (a b c x y z u v w : ℝ)
    (ha : a^2+b^2+c^2 = 1) (hx : x^2+y^2+z^2 = 1)
    (hu : u^2+v^2+w^2 = 1)
    (h1 : 0 ≤ dot a b c x y z) (h2 : 0 ≤ dot x y z u v w)
    (h3 : 0 ≤ dot u v w a b c) :
    |(trace3 (bloch a b c) (bloch x y z) (bloch u v w)).im| ≤
      (trace3 (bloch a b c) (bloch x y z) (bloch u v w)).re := by
  rw [trace3_bloch_re,trace3_bloch_im,abs_div,abs_neg]
  norm_num
  linarith [det3_abs_le_one a b c x y z u v w ha hx hu]

#print axioms trace3_bloch_re
#print axioms trace3_bloch_im
#print axioms trace3_bloch_re_pos
#print axioms det3_abs_le_one
#print axioms trace3_bloch_phase_sector

end WST.OMAP1Bargmann
