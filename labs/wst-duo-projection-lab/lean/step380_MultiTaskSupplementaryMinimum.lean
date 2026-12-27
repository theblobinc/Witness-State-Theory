/-
Step 380: multi-row task-relative supplementary minimum at the plateau.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-380). Depends on step 379
(task-relative minimum, single-functional case) and step 361
(canonical supplements).

Abstract form: r k = stack rank, rt k = rank of stack + q task rows,
needTask k = rt k - r k. Hypotheses are the engine-verified facts:
r k <= rt k, rt k <= r k + q (each task row adds at most one pivot),
rt k <= n, and the per-row bound aug k s <= r k + s for the rank of
the stack under s supplements.
(1) step380_multi_need_le_rows: needTask k <= q -- a q-row task never
    costs more than q supplementary measurements.
(2) step380_multi_need_le_full: needTask k <= n - r k (as step 379).
(3) step380_below_need_not_determined: if s < needTask k then
    r k + s < rt k, so by the per-row bound no s-supplemented stack
    reaches the task rank: the task is undetermined at every
    s < needTask, not only at s = needTask - 1. This is the abstract
    form of the engine's explicit kernel witnesses at every level.
(4) step380_need_eq_zero_iff: needTask k = 0 iff rt k = r k.
Engine: step380_engine_counts.json (300 chains, 2- and 3-row tasks
at the decision depth; exact RREF decoding of T x with taskNeed
task-greedy supplements, and an explicit kernel vector changing
T x for every s < taskNeed). Engine finding: the canonical
fixed-order supplement prefix (step 361) is not task-optimal --
1 of 600 tasks needed strictly more prefix supplements than
taskNeed; task-relative construction must select against the task.
First-compile checks: all proofs are omega from the hypotheses
in context.
-/

theorem step380_multi_need_le_rows (r rt : Nat -> Nat) (q : Nat)
    (hle : forall k, r k <= rt k) (hrows : forall k, rt k <= r k + q)
    (k : Nat) :
    rt k - r k <= q := by
  have h1 := hle k
  have h2 := hrows k
  omega

theorem step380_multi_need_le_full (r rt : Nat -> Nat) (n : Nat)
    (hrt : forall k, rt k <= n) (k : Nat) :
    rt k - r k <= n - r k := by
  have h1 := hrt k
  omega

theorem step380_below_need_not_determined (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k s : Nat)
    (hlt : s < rt k - r k) :
    r k + s < rt k := by
  have h1 := hle k
  omega

theorem step380_need_eq_zero_iff (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k : Nat) :
    rt k - r k = 0 <-> rt k = r k := by
  have h1 := hle k
  omega
