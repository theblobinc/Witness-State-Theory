/-
Step 383: task-adapted supplements attain the need exactly.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-383). Depends on steps 381-382.

Abstract form: r k = rank of stack, rt k = rank of stack + task.
The adapted cost is the LEAST c with rt k <= r k + c.
(1) step383_adapted_attains: c = rt k - r k satisfies
    rt k <= r k + c (attainment, given r k <= rt k).
(2) step383_adapted_least: every determining cost c satisfies
    rt k - r k <= c (minimality) -- so the adapted minimum EQUALS
    the need rt k - r k, not merely bounds it.
(3) step383_adapted_eq_need: attainment + minimality packaged:
    rt k <= r k + (rt k - r k) and no smaller cost determines.
(4) step383_coord_ge_adapted: any coordinate cost c that
    determines (rt k <= r k + c) is >= the adapted minimum --
    coordinate excess (step 382) is measured against an attained
    optimum, not a lower-bound proxy.
(5) step383_joint_need_subadditive: for two tasks with needs
    a = rt1 - r and b = rt2 - r and joint rank rj with
    rj <= rt1 + rt2 - r (shared-stack subadditivity hypothesis),
    the joint adapted need rj - r <= a + b.
Engine: step383_engine_counts.json (300 random LTI chains, 600
task instances: greedy task-row supplements attain need exactly
600/600, size = need 600/600, random smaller supplement sets never
close the gap; joint coordinate cost >= need always; parallel
family need 1 / coordNeed n (n=2..5); independent family need 2 /
coordNeed n (n=3..5)).
Classification: computationally verified within stated bounds
(exact rational arithmetic); Lean theorems analytically
established as written proofs, unresolved as compiled artifacts
until the prod4 queue runs. First-compile checks: omega.
-/

theorem step383_adapted_attains (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k : Nat) :
    rt k <= r k + (rt k - r k) := by
  have h1 := hle k
  omega

theorem step383_adapted_least (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k c : Nat)
    (hcost : rt k <= r k + c) :
    rt k - r k <= c := by
  have h1 := hle k
  have h2 := hcost
  omega

theorem step383_adapted_eq_need (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k : Nat) :
    rt k <= r k + (rt k - r k) /\
    forall c : Nat, rt k <= r k + c -> rt k - r k <= c := by
  have h1 := hle k
  constructor
  · omega
  · intro c hc
    omega

theorem step383_coord_ge_adapted (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k c : Nat)
    (hcost : rt k <= r k + c) :
    rt k - r k <= c := by
  have h1 := hle k
  have h2 := hcost
  omega

theorem step383_joint_need_subadditive (r rt1 rt2 rj : Nat)
    (h1 : r <= rt1) (h2 : r <= rt2) (hj : r <= rj)
    (hsub : rj <= rt1 + rt2 - r) :
    rj - r <= (rt1 - r) + (rt2 - r) := by
  omega
