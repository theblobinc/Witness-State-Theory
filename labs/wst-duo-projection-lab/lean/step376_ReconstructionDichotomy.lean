/-
Step 376: reconstruction dichotomy (decision form of step 375).
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-376). Depends on step 375
(step375_stabilizes_within).

Abstract form: under the step-375 hypotheses, from any depth k the
stack reaches, within n - r k + 1 steps, a depth k+m that is either
FULL (r (k+m) = n: D_unresolved = 0, exact reconstruction) or
PERMANENTLY UNRESOLVED (r (k+m) < n and r is constant from k+m
forever). There is no third outcome, so D_unresolved together with
one plateau observation is a complete stopping criterion for the
priority temporal-reconstruction theorem: keep observing while the
rank rises; at the first plateau, either the state is reconstructible
or no further observation of this form will ever help.
Engine: step376_engine_counts.json (300 random LTI chains, exact
rational RREF; dichotomy, full-reconstruction deadline and permanent
stability all verified, both outcomes counted).
First-compile checks: the case split is on Nat equality r (k+m) = n
(decide via by_cases); the unresolved branch reuses the stability
conclusion of step 375 verbatim.
-/

theorem step376_dichotomy (r : Nat -> Nat) (n : Nat)
    (hmono : forall k, r k <= r (k + 1))
    (hbound : forall k, r k <= n)
    (hstrict : forall k, r (k + 1) ≠ r k -> r k + 1 <= r (k + 1))
    (hperm : forall k, r (k + 1) = r k -> forall j, r (k + j) = r k)
    (k : Nat) :
    ∃ m, m <= n - r k + 1 ∧
      ((r (k + m) = n) ∨ (r (k + m) < n)) ∧
      forall j, r (k + m + j) = r (k + m) := by
  obtain ⟨m, hm, hstab⟩ := step375_stabilizes_within r n hmono hbound hstrict hperm k
  refine ⟨m, hm, ?_, hstab⟩
  by_cases hfull : r (k + m) = n
  · exact Or.inl hfull
  · exact Or.inr (Nat.lt_of_le_of_ne (hbound _) hfull)

theorem step376_unresolved_forever (r : Nat -> Nat) (n : Nat)
    (hmono : forall k, r k <= r (k + 1))
    (hbound : forall k, r k <= n)
    (hstrict : forall k, r (k + 1) ≠ r k -> r k + 1 <= r (k + 1))
    (hperm : forall k, r (k + 1) = r k -> forall j, r (k + j) = r k)
    (k : Nat) (hplat : r (k + 1) = r k) :
    (r k = n) ∨ (forall j, r (k + j) < n ∧ r (k + j) = r k) := by
  by_cases hfull : r k = n
  · exact Or.inl hfull
  · refine Or.inr (fun j => ⟨?_, hperm k hplat j⟩)
    rw [hperm k hplat j]
    exact Nat.lt_of_le_of_ne (hbound k) hfull
