import Mathlib

/-! Constructive total signed totient recurrence.  This is arithmetic only. -/
namespace WST.Hodge.KalmarTwist

def eval (z : ℤ) (n : ℕ) : ℤ :=
  if hn : 1 < n then
    ∑ d ∈ Finset.range (n + 1),
      if hd : 1 < d ∧ d ∣ n then z * (Nat.totient d : ℤ) * eval z (n / d) else 0
  else if n = 1 then 1 else 0
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) hd.1

theorem eval_zero (z : ℤ) : eval z 0 = 0 := by
  rw [eval]
  simp

theorem eval_one (z : ℤ) : eval z 1 = 1 := by
  rw [eval]
  simp

theorem eval_recurrence (z : ℤ) (n : ℕ) (hn : 1 < n) :
    eval z n =
      ∑ d ∈ (Finset.range (n + 1)).filter (fun d => 1 < d ∧ d ∣ n),
        z * (Nat.totient d : ℤ) * eval z (n / d) := by
  rw [eval]
  simp only [dif_pos hn, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro d _
  by_cases h : 1 < d ∧ d ∣ n <;> simp [h]

theorem eval_unique (z : ℤ) (f : ℕ → ℤ)
    (h0 : f 0 = 0) (h1 : f 1 = 1)
    (hrec : ∀ n, 1 < n →
      f n = ∑ d ∈ (Finset.range (n + 1)).filter (fun d => 1 < d ∧ d ∣ n),
        z * (Nat.totient d : ℤ) * f (n / d)) :
    f = eval z := by
  funext n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn0 : n = 0
    · subst n
      rw [h0, eval_zero]
    by_cases hn1 : n = 1
    · subst n
      rw [h1, eval_one]
    have hn : 1 < n := by omega
    rw [hrec n hn, eval_recurrence z n hn]
    apply Finset.sum_congr rfl
    intro d hd
    have hgt := (Finset.mem_filter.mp hd).2.1
    rw [ih (n/d) (Nat.div_lt_self (by omega) hgt)]

#print axioms eval_recurrence
#print axioms eval_unique
end WST.Hodge.KalmarTwist
