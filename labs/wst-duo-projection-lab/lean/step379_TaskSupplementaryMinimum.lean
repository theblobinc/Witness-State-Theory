/-
Step 379: task-relative supplementary minimum at the plateau.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-379). Depends on steps 348
(b_min task-relative cost) and 378 (full supplementary minimum).

Abstract form: r k = stack rank, rt k = rank of stack + task rows,
needTask k = rt k - r k, need k = n - r k. Hypotheses are the
engine-verified facts: rt k <= n, r k <= rt k, the per-row bound
augT k s <= rt k + s for the task-augmented rank under s further
supplements, and task-determination exactly at rank rt k.
(1) step379_task_need_le_full: taskNeed <= full need -- a task
    never costs more than full reconstruction.
(2) step379_task_need_zero_iff: needTask k = 0 iff rt k = r k,
    i.e. the task is already determined by the stack.
(3) step379_task_lower_bound: any supplement making the task
    determined (task-augmented rank reaching its target with the
    task rows counted) has s >= needTask in the per-row model:
    below needTask, augT k s < rt k + (something) -- stated in the
    consumed form: if s < needTask k then r k + s < rt k, so by the
    per-row bound no s-supplemented stack alone reaches task rank.
(4) step379_single_task_le_one: if the task adds at most one new
    pivot (rt k <= r k + 1, the single-functional case verified in
    the engine on every coordinate task), then needTask k <= 1:
    a single linear functional at the plateau costs 0 or 1
    supplementary measurements, never the full D*.
Engine: step379_engine_counts.json (300 chains; every coordinate
task at the decision depth had taskNeed in {0,1}, exact task
decoding with taskNeed supplements, and an explicit kernel vector
changing the task value whenever taskNeed = 1).
First-compile checks: all proofs are omega from the hypotheses
in context.
-/

theorem step379_task_need_le_full (r rt : Nat -> Nat) (n : Nat)
    (hrt : forall k, rt k <= n) (k : Nat) :
    rt k - r k <= n - r k := by
  have h1 := hrt k
  omega

theorem step379_task_need_zero_iff (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k : Nat) :
    rt k - r k = 0 <-> rt k = r k := by
  have h1 := hle k
  omega

theorem step379_task_lower_bound (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k s : Nat)
    (hlt : s < rt k - r k) :
    r k + s < rt k := by
  have h1 := hle k
  omega

theorem step379_single_task_le_one (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k)
    (hone : forall k, rt k <= r k + 1) (k : Nat) :
    rt k - r k <= 1 := by
  have h1 := hle k
  have h2 := hone k
  omega
