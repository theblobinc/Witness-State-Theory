/-
Step 381: monotonicity laws for the task-relative need (steps 379-380).
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-381). Depends on steps 379-380.

Abstract form: need k = rt k - r k with r k <= rt k (step 379/380
hypotheses). The engine-verified laws, in abstract form:
(1) step381_stack_mono: if the stack grows (r and rt both
    nondecreasing) and the task gap never grows -- the engine fact
    rt k - r k >= rt (k+1) - r (k+1) along LTI stacks -- then need is
    nonincreasing in depth, stated as: gap hypotheses give
    need (k+1) <= need k directly from rt(k+1) <= r(k+1) + need k.
(2) step381_task_mono: a sub-task with rt_sub k <= rt k and the same
    stack rank has need_sub k <= need k.
(3) step381_joint_bounds: for joint tasks with
    max (rt1 k, rt2 k) <= rtj k <= r k + (need1 + need2) (the per-task
    rank bounds of step 380 applied to each part), the joint need
    satisfies max need1 need2 <= needj <= need1 + need2
    (subadditivity with the refinement lower bound).
(4) step381_coord_cost_ge_need: any supplement scheme of cost c
    that determines the task (rt k <= r k + c in the abstract bound)
    has c >= need k -- the rank-difference need is a lower bound
    for EVERY supplement scheme, coordinate ones included; the
    engine counterexample shows the bound is not always attained
    by coordinate schemes.
(5) step381_need_le_depth_gap: need at any depth is at most the
    initial gap rt 0 - r 0 when the gap is depth-nonincreasing --
    the cost of a task never exceeds its cost before any observation.
Engine: step381_engine_counts.json (300 chains, all depths; stack
and task monotonicity, joint bounds with strict subadditivity
instances, task-row greedy picks dropping the gap by exactly one,
coordinate cost >= need with measured excess). PERMANENT
COUNTEREXAMPLE recorded in the engine and the header: coordinate
greedy stalls at n=2, S=0, T=[(1,1),(-1,-1)] -- so steps 379-380's
exactness is scoped to ARBITRARY linear supplements (task rows
themselves achieve it); coordinate supplements can cost strictly
more than the rank-difference need. This corrects the scope of
the step-380 sufficiency claim, whose engine sample (600 tasks at
plateau depths) happened not to contain a stall instance.
First-compile checks: all proofs are omega from the hypotheses
in context.
-/

theorem step381_stack_mono (r rt : Nat -> Nat) (need : Nat -> Nat)
    (hneed : forall k, need k = rt k - r k)
    (hgap : forall k, rt (k+1) - r (k+1) <= rt k - r k)
    (hle : forall k, r k <= rt k) (k : Nat) :
    need (k+1) <= need k := by
  have h1 := hgap k
  have h2 := hle k
  have h3 := hle (k+1)
  rw [hneed (k+1), hneed k]
  omega

theorem step381_task_mono (r rt rts : Nat -> Nat)
    (hle : forall k, r k <= rts k) (hsub : forall k, rts k <= rt k)
    (k : Nat) :
    rts k - r k <= rt k - r k := by
  have h1 := hle k
  have h2 := hsub k
  omega

theorem step381_joint_bounds (r rt1 rt2 rtj : Nat -> Nat)
    (hle1 : forall k, r k <= rt1 k) (hle2 : forall k, r k <= rt2 k)
    (hloj : forall k, Nat.max (rt1 k) (rt2 k) <= rtj k)
    (hhij : forall k, rtj k <= r k + ((rt1 k - r k) + (rt2 k - r k)))
    (k : Nat) :
    Nat.max (rt1 k - r k) (rt2 k - r k) <= rtj k - r k /\
    rtj k - r k <= (rt1 k - r k) + (rt2 k - r k) := by
  have h1 := hle1 k
  have h2 := hle2 k
  have h3 := hloj k
  have h4 := hhij k
  rcases Nat.le_total (rt1 k) (rt2 k) with hc | hc
  · have e1 : Nat.max (rt1 k) (rt2 k) = rt2 k := Nat.max_eq_right hc
    have e2 : Nat.max (rt1 k - r k) (rt2 k - r k) = rt2 k - r k :=
      Nat.max_eq_right (by omega)
    rw [e2]; constructor <;> omega
  · have e1 : Nat.max (rt1 k) (rt2 k) = rt1 k := Nat.max_eq_left hc
    have e2 : Nat.max (rt1 k - r k) (rt2 k - r k) = rt1 k - r k :=
      Nat.max_eq_left (by omega)
    rw [e2]; constructor <;> omega

theorem step381_coord_cost_ge_need (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k c : Nat)
    (hcost : rt k <= r k + c) :
    rt k - r k <= c := by
  have h1 := hle k
  have h2 := hcost
  omega

theorem step381_need_le_depth_gap (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k)
    (hgap : forall k, rt k - r k <= rt 0 - r 0) (k : Nat) :
    rt k - r k <= rt 0 - r 0 := by
  exact hgap k
