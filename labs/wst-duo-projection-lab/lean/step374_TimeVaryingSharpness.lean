/-
Step 374: sharpness of the fixed-operator hypothesis (step 369).
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-374).

Step 369 proves permanence of a plateau for a stack sequence driven
by a FIXED step operator F. That hypothesis is necessary: here is an
explicit sequence of stack spaces (subsets of Nat, as predicates)
with a one-step plateau S 1 = S 0 pointwise, yet S 2 strictly larger
-- the abstract form of step 363's time-varying engine example
(ranks 1,1,2; re-verified with a matched LTI control in
step374_engine_counts.json). Hence no permanence theorem is possible
for time-varying step operators without extra hypotheses; the
LTI-vs-time-varying regression pair is now closed on BOTH sides in
the abstract model as well as in the engine.
-/

def step374S : Nat -> Nat -> Prop
  | 0, x => x = 0
  | 1, x => x = 0
  | _, x => x = 0 \/ x = 1

theorem step374_plateau : forall x, step374S 1 x <-> step374S 0 x := by
  intro x; rfl

theorem step374_growth_witness : step374S 2 1 := by
  right; rfl

theorem step374_not_at_plateau : ¬ step374S 0 1 := by
  intro h; exact Nat.one_ne_zero h

theorem step374_no_permanence :
    ¬ (forall m, forall x, step374S (0 + m) x <-> step374S 0 x) := by
  intro h
  have h2 := (h 2 1).mp step374_growth_witness
  exact step374_not_at_plateau h2
