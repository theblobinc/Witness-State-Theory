/-
Step 377: exact supplementary need at the decision depth.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-377). Depends on step 376
(step376_dichotomy) and step 375.

Abstract form: define the supplementary need at depth k as
need k = n - r k (the deficit D_unresolved(k), in the linear scalar
cost model of M(P,X,C)). At the step-376 decision depth k+m:
(1) the need is FINAL -- need (k+m+j) = need (k+m) for all j, so no
    further observation of the same form changes it;
(2) the need never exceeds the initial deficit need k;
(3) need (k+m) = 0 iff the decision is FULL (r (k+m) = n);
(4) in the unresolved branch the need is positive and permanent.
Combined with the engine's matching construction (non-pivot
coordinate rows: exactly need-many suffice, fewer never do, since
each added row raises rank by at most one), the decision depth pins
the exact minimum supplementary linear witness cost: M = D*.
Engine: step377_engine_counts.json (300 random LTI chains, exact
rational RREF; finality, sufficiency of the D* non-pivot rows,
insufficiency of every proper prefix and of random supplements
below D*, and the per-row rank bound all verified; both decision
outcomes counted).
First-compile checks: iterated monotonicity r k <= r (k+m) is by
induction on m (Nat.le_trans with hmono); Nat subtraction facts
close by omega once the rank facts are in context.
-/

theorem step377_r_le_r_add (r : Nat -> Nat)
    (hmono : forall k, r k <= r (k + 1)) (k m : Nat) :
    r k <= r (k + m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have h : k + (m + 1) = (k + m) + 1 := by omega
    rw [h]
    exact Nat.le_trans ih (hmono (k + m))

theorem step377_need_final (r : Nat -> Nat) (n : Nat)
    (hmono : forall k, r k <= r (k + 1))
    (hbound : forall k, r k <= n)
    (hstrict : forall k, r (k + 1) ≠ r k -> r k + 1 <= r (k + 1))
    (hperm : forall k, r (k + 1) = r k -> forall j, r (k + j) = r k)
    (k : Nat) :
    ∃ m, m <= n - r k + 1 ∧
      (forall j, n - r (k + m + j) = n - r (k + m)) ∧
      n - r (k + m) <= n - r k ∧
      ((n - r (k + m) = 0) ↔ r (k + m) = n) := by
  obtain ⟨m, hm, _hdec, hstab⟩ := step376_dichotomy r n hmono hbound hstrict hperm k
  refine ⟨m, hm, ?_, ?_, ?_⟩
  · intro j
    have h1 : r (k + m + j) = r (k + m) := hstab j
    rw [h1]
  · have hle := step377_r_le_r_add r hmono k m
    have hb := hbound k
    omega
  · constructor
    · intro h
      have hb := hbound (k + m)
      omega
    · intro h
      rw [h]
      exact Nat.sub_self n

theorem step377_unresolved_need_positive (r : Nat -> Nat) (n : Nat)
    (hmono : forall k, r k <= r (k + 1))
    (hbound : forall k, r k <= n)
    (hstrict : forall k, r (k + 1) ≠ r k -> r k + 1 <= r (k + 1))
    (hperm : forall k, r (k + 1) = r k -> forall j, r (k + j) = r k)
    (k : Nat) (hplat : r (k + 1) = r k) (hlt : r k < n) :
    forall j, 0 < n - r (k + j) ∧ n - r (k + j) = n - r k := by
  intro j
  have hstab := hperm k hplat j
  rw [hstab]
  exact ⟨by omega, rfl⟩
