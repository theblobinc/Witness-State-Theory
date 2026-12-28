import Mathlib

/-!
Exact Fourier arithmetic for the degree-114 quadratic and cubic standard
divisor intersection tables. The tabulated intersection values must be
established geometrically separately: no cycle, divisor, or Chow construction
is claimed here. Root weights and all finite identities are proved in a
characteristic-zero field.
-/
namespace WST.Hodge.Fermat114.StandardDivisorFourier

open scoped BigOperators
open Finset

variable {K : Type*} [Field K] [CharZero K]

def quadIntersection (j h : ℕ) : ℤ :=
  if j = 0 then (if h = 0 then -6270 else 6498)
  else 114 * ((if h = 0 then 1 else 0) + if h = j % 2 then 1 else 0)

def cubicS (j r : ℕ) : ℕ := (j % 3 + 3 - r) % 3

def cubicIntersection (j r : ℕ) : ℤ :=
  if j = 0 then (if r = 0 then -8322 else 4332)
  else 114 * ((if r = cubicS j r then 1 else 0) +
    (if r = 0 then 1 else 0) + if cubicS j r = 0 then 1 else 0)

def quadRow (j : ℕ) (K : Type*) [Field K] : K :=
  ∑ h ∈ range 2, (quadIntersection j h : K) * (-1) ^ h

def cubicRow (w : K) (j : ℕ) : K :=
  ∑ r ∈ range 3, (cubicIntersection j r : K) * w ^ (r + 2 * cubicS j r)

theorem quadRow_closed (j : ℕ) :
    quadRow j K = if j = 0 then -12768 else if j % 2 = 0 then 228 else 0 := by
  by_cases hj : j = 0
  · subst j
    norm_num [quadRow, quadIntersection, Finset.sum_range_succ]
  · have hm : j % 2 = 0 ∨ j % 2 = 1 := by omega
    rcases hm with hm | hm <;>
      norm_num [quadRow, quadIntersection, hj, hm, Finset.sum_range_succ]

theorem cubicRow_closed (w : K) (hw : w^2 + w + 1 = 0) (j : ℕ) :
    cubicRow w j = if j = 0 then -12654 else if j % 3 = 0 then 342 else 0 := by
  have w3 : w^3 = 1 := by linear_combination (w-1)*hw
  have w4 : w^4 = w := by linear_combination w*w3
  have w5 : w^5 = w^2 := by linear_combination w^2*w3
  have w6 : w^6 = 1 := by linear_combination (w^3+1)*w3
  by_cases hj : j = 0
  · subst j
    norm_num [cubicRow, cubicIntersection, cubicS, Finset.sum_range_succ, w5, w4]
    linear_combination 4332*hw
  · have hm : j % 3 = 0 ∨ j % 3 = 1 ∨ j % 3 = 2 := by omega
    rcases hm with hm | hm | hm
    · norm_num [cubicRow, cubicIntersection, cubicS, Finset.sum_range_succ, hj, hm]
    · norm_num [cubicRow, cubicIntersection, cubicS, Finset.sum_range_succ, hj, hm, w6]
      linear_combination 114*hw
    · norm_num [cubicRow, cubicIntersection, cubicS, Finset.sum_range_succ, hj, hm, w3,w4]
      linear_combination 114*hw

private theorem sum_blocks2 (f : ℕ → K) (n : ℕ) :
    (∑ j ∈ range (2*n), f j) = ∑ i ∈ range n, (f (2*i) + f (2*i+1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show 2*(n+1) = 2*n+1+1 by omega]
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, ih]
    ring

private theorem sum_blocks3 (f : ℕ → K) (n : ℕ) :
    (∑ j ∈ range (3*n), f j) = ∑ i ∈ range n, (f (3*i) + f (3*i+1) + f (3*i+2)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show 3*(n+1) = 3*n+1+1+1 by omega]
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
      Finset.sum_range_succ, ih]
    ring

private theorem geom_zero (x : K) (n : ℕ) (hx : x ≠ 1) (hn : x^n = 1) :
    (∑ i ∈ range n, x^i) = 0 := by
  have h : (∑ i ∈ range n, x^i)*(x-1) = x^n-1 := by
    clear hn hx
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, add_mul, ih, pow_succ]
      ring
  rw [hn, sub_self] at h
  exact (mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr hx)

theorem quadratic_fourier (q : K) (hq : q^114 = 1) (hneq : q^2 ≠ 1) :
    (∑ j ∈ range 114, q^j * quadRow j K) = -12996 := by
  change (∑ j ∈ range (2*57), q^j * quadRow j K) = _
  rw [sum_blocks2]
  have hblock : ∀ i : ℕ, q^(2*i)*quadRow (2*i) K +
      q^(2*i+1)*quadRow (2*i+1) K =
      228*(q^2)^i + (if i = 0 then -12996 else 0) := by
    intro i
    have ho : (2*i+1) % 2 = 1 := by omega
    have he : (2*i) % 2 = 0 := by omega
    have hne : 2*i+1 ≠ 0 := by omega
    rw [quadRow_closed, quadRow_closed]
    by_cases hi : i = 0
    · subst i
      norm_num
    · have hni : 2*i ≠ 0 := by omega
      simp [hi,hni,hne,ho,he,pow_mul]
      ring
  simp_rw [hblock]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, geom_zero (q^2) 57 hneq (by rwa [← pow_mul])]
  norm_num

theorem cubic_fourier (q w : K) (hq : q^114 = 1) (hneq : q^3 ≠ 1)
    (hw : w^2 + w + 1 = 0) :
    (∑ j ∈ range 114, q^j * cubicRow w j) = -12996 := by
  change (∑ j ∈ range (3*38), q^j * cubicRow w j) = _
  rw [sum_blocks3]
  have hblock : ∀ i : ℕ, q^(3*i)*cubicRow w (3*i) +
      q^(3*i+1)*cubicRow w (3*i+1) + q^(3*i+2)*cubicRow w (3*i+2) =
      342*(q^3)^i + (if i = 0 then -12996 else 0) := by
    intro i
    have h0 : (3*i) % 3 = 0 := by omega
    have h1 : (3*i+1) % 3 = 1 := by omega
    have h2 : (3*i+2) % 3 = 2 := by omega
    have hn1 : 3*i+1 ≠ 0 := by omega
    have hn2 : 3*i+2 ≠ 0 := by omega
    rw [cubicRow_closed w hw, cubicRow_closed w hw, cubicRow_closed w hw]
    by_cases hi : i = 0
    · subst i
      norm_num
    · have hni : 3*i ≠ 0 := by omega
      simp [hi,hni,hn1,hn2,h0,h1,h2,pow_mul]
      ring
  simp_rw [hblock]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, geom_zero (q^3) 38 hneq (by rwa [← pow_mul])]
  norm_num

/-- Conditional on the geometric table and root weighting, the normalized
quadratic projection pairing is nonzero. -/
theorem quadratic_projection (q : K) (hq : q^114 = 1) (hneq : q^2 ≠ 1)
    (pairing : K)
    (htable : pairing = (∑ j ∈ range 114, q^j * quadRow j K) / 228) :
    pairing = -57 ∧ pairing ≠ 0 := by
  rw [htable, quadratic_fourier q hq hneq]
  norm_num

/-- Conditional on the geometric table and root weighting, the normalized
cubic projection pairing is nonzero. -/
theorem cubic_projection (q w : K) (hq : q^114 = 1) (hneq : q^3 ≠ 1)
    (hw : w^2 + w + 1 = 0) (pairing : K)
    (htable : pairing = (∑ j ∈ range 114, q^j * cubicRow w j) / 342) :
    pairing = -38 ∧ pairing ≠ 0 := by
  rw [htable, cubic_fourier q w hq hneq hw]
  norm_num

#print axioms quadratic_projection
#print axioms cubic_projection
end WST.Hodge.Fermat114.StandardDivisorFourier
