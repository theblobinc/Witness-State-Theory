/-
Step 375: stabilization countdown (quantitative form of steps 369/370).
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-375).

Abstract form: let r : Nat -> Nat be the rank sequence of an LTI
observability stack, bounded by the state dimension n, monotone,
strictly increasing at every non-plateau step, and permanent once a
plateau occurs (step 370). Then a plateau is reached within
n - r k + 1 steps of any depth k: D_unresolved(k) = n - r k is an
exact countdown budget for the priority temporal-reconstruction
theorem -- each unresolved dimension costs at most one further
observation block before the stack either resolves it or plateaus
forever. Engine: step375_engine_counts.json (300 random LTI chains,
exact rational RREF; strict steps, D-drops and the countdown all
verified, tight cases counted).
First-compile checks: the `omega` closings after `rcases` in
step375_countdown_aux; if `Nat.add_sub_cancel` orientation differs,
rewrite hD as r k + (n - r k) = n via Nat.add_sub_of_le / omega.
-/

theorem step375_countdown_aux (r : Nat -> Nat) (n : Nat)
    (hmono : forall k, r k <= r (k + 1))
    (hstrict : forall k, r (k + 1) ≠ r k -> r k + 1 <= r (k + 1)) :
    forall d k, r k + d <= r (k + d) ∨
      ∃ i, i < d ∧ r (k + i + 1) = r (k + i) := by
  intro d
  induction d with
  | zero => intro k; left; simp
  | succ d ih =>
    intro k
    rcases ih k with h | ⟨i, hi, hpl⟩
    · by_cases hstep : r (k + d + 1) = r (k + d)
      · right; exact ⟨d, Nat.lt_succ_self d, hstep⟩
      · left
        have h1 := hstrict (k + d) (by simpa [Nat.add_assoc] using hstep)
        have h2 : k + (d + 1) = k + d + 1 := by omega
        rw [h2]; omega
    · right; exact ⟨i, Nat.lt_succ_of_lt hi, hpl⟩

theorem step375_stabilizes_within (r : Nat -> Nat) (n : Nat)
    (hmono : forall k, r k <= r (k + 1))
    (hbound : forall k, r k <= n)
    (hstrict : forall k, r (k + 1) ≠ r k -> r k + 1 <= r (k + 1))
    (hperm : forall k, r (k + 1) = r k -> forall j, r (k + j) = r k) :
    forall k, ∃ m, m <= n - r k + 1 ∧ forall j, r (k + m + j) = r (k + m) := by
  intro k
  rcases step375_countdown_aux r n hmono hstrict (n - r k) k with h | ⟨i, hi, hpl⟩
  · -- no plateau yet: rank forced onto n, so the next step plateaus
    have hD : r k + (n - r k) = n := Nat.add_sub_of_le (hbound k)
    have hb : r (k + (n - r k)) <= n := hbound _
    have htop : r (k + (n - r k)) = n := by omega
    have hnext : r (k + (n - r k) + 1) = n := by
      apply Nat.le_antisymm (hbound _)
      have hm := hmono (k + (n - r k))
      omega
    refine ⟨n - r k, by omega, fun j => ?_⟩
    have := hperm (k + (n - r k)) (hnext.trans htop.symm) j
    simpa [Nat.add_assoc] using this
  · refine ⟨i, by omega, fun j => ?_⟩
    have h1 := hperm (k + i) hpl j
    have h2 : k + i + j = k + i + j := rfl
    have h3 : (k + i) + j = k + (i + j) := by omega
    rw [show k + i + j = (k + i) + j from rfl] at *
    exact h1
