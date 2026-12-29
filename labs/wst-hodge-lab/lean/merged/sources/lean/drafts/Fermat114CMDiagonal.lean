import Mathlib

/-! Exact finite Hodge-type arithmetic and root-of-unity diagonal isolation.
The cycle and its geometric realization are intentionally not assumed here. -/
namespace WST.Fermat114CMDiagonal

def a : List Nat := [39,57,63,80,103]
def b : List Nat := [1,25,43,57,102]
def age (w : List Nat) (u : Nat) : Nat :=
  (w.map (fun x => (x*u)%114)).sum / 114

theorem complementary_types :
    (List.range 114).all (fun u =>
      if Nat.gcd u 114 = 1 then
        decide ((age a u = 2 ∨ age a u = 3) ∧
          age a u + age b u = 5 ∧ age a u = age b (114-u))
      else true) = true := by decide

theorem finite_geom_telescopes {K : Type*} [Field K] (z : K) (n : Nat) :
    (∑ j ∈ Finset.range n, z^j) * (z - 1) = z^n - 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, add_mul, ih, pow_succ]
    ring

theorem finite_diagonal {K : Type*} [Field K] [CharZero K] [DecidableEq K]
    (z : K) (n : Nat) (hn : n ≠ 0) (hz : z^n = 1) :
    (∑ j ∈ Finset.range n, z^j) / (n : K) = if z = 1 then 1 else 0 := by
  by_cases h : z = 1
  · subst z
    simp [show (n : K) ≠ 0 by exact_mod_cast hn]
  · have he := finite_geom_telescopes z n
    rw [hz, sub_self] at he
    have hs : (∑ j ∈ Finset.range n, z^j) = 0 :=
      (mul_eq_zero.mp he).resolve_right (sub_ne_zero.mpr h)
    simp [hs, h]

#print axioms complementary_types
#print axioms finite_geom_telescopes
#print axioms finite_diagonal
end WST.Fermat114CMDiagonal
