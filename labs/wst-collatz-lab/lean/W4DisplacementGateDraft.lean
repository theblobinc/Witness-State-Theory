import Mathlib

/-!
Draft arithmetic core of W4 Lemma 5 (displacement gates).
No theorem here is claimed kernel-qualified until backend compilation and axiom audit.
The original prefix-to-S bound and modular/gcd interface remain separate.
-/
namespace W4DisplacementDraft

theorem positive_displacement_small
    (D E n t S k P : ℤ)
    (hP : 0 < P) (hD : 3 * P < D) (hE : 0 < E)
    (hn : 0 < n) (ht : 0 < t)
    (heq : S = E * n + 2 * D * t)
    (hS : S ≤ k * P) : 6 * t < k := by
  have hen : 0 < E * n := mul_pos hE hn
  have hdt := mul_lt_mul_of_pos_right hD ht
  have hlt : (6 * t) * P < k * P := by
    nlinarith [hen, hdt, heq, hS]
  by_contra! h
  have hle := mul_le_mul_of_nonneg_right h (le_of_lt hP)
  linarith

theorem t0_gate
    (E t t0 H q : ℤ)
    (hE : 0 < E) (ht0 : t0 < E) (hgate : H < t0)
    (heq : t = t0 + E * q)
    (hcap : 0 ≤ t → t ≤ H) : t < 0 := by
  by_contra! htn
  have htH := hcap htn
  by_cases hq : 0 ≤ q
  · have hm : 0 ≤ E * q := mul_nonneg (le_of_lt hE) hq
    linarith
  · have hq' : q ≤ -1 := by omega
    have hm := mul_le_mul_of_nonneg_left hq' (le_of_lt hE)
    nlinarith

theorem h_gate
    (h t H q : ℤ)
    (hh : 0 < h) (hgate : H < h)
    (heq : t = h * q) (hzero : t ≠ 0)
    (hcap : 0 ≤ t → t ≤ H) : t < 0 := by
  by_contra! htn
  have htH := hcap htn
  by_cases hq : q ≤ 0
  · have hm : h * q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hh) hq
    have hz : t = 0 := by linarith
    exact hzero hz
  · have hq' : 1 ≤ q := by omega
    have hm := mul_le_mul_of_nonneg_left hq' (le_of_lt hh)
    nlinarith

end W4DisplacementDraft

#print axioms W4DisplacementDraft.positive_displacement_small
#print axioms W4DisplacementDraft.t0_gate
#print axioms W4DisplacementDraft.h_gate
