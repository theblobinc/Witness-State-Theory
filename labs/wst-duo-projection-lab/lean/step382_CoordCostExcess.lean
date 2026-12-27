/-
Step 382: coordinate-supplement cost vs the rank-difference need.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-382). Depends on step 381.

Abstract form: need k = rt k - r k (steps 379-381); a coordinate
scheme of cost c determines the task only if rt k <= r k + c.
(1) step382_coord_excess_nonneg: coordNeed - need >= 0 in the
    form need k <= c for every determining coordinate cost c
    (restated as the scheme-independent lower bound).
(2) step382_excess_witness_abstract: the diagonal family in
    abstract Nat form -- an instance with need 1 and determining
    coordinate cost n has excess n - 1, for every n >= 1: from
    hypotheses rt - r = 1 and c = n, c - (rt - r) = n - 1.
(3) step382_coord_cost_le_full: supplementing ALL n coordinates
    always determines any task on an n-dimensional space in the
    abstract bound rt k <= n (rank never exceeds the ambient
    dimension) with r k >= 0, so a determining scheme of cost
    n - r k exists whenever rt k <= n -- the coordinate cost is
    at most n - r k, hence excess <= n - r k - need k.
(4) step382_need_le_coord_le_full: the sandwich
    need k <= c <= n - r k for the full-coordinate scheme cost c.
(5) step382_excess_le_ambient: excess of any determining scheme
    over the need is at most the ambient slack n - rt k + ... in
    the form c - need k <= n - r k - need k given c <= n - r k.
Engine: step382_engine_counts.json (200 random LTI chains, brute
force coordNeed over coordinate subsets; deterministic diagonal
family n=2..8: need 1, coordNeed n, excess n-1 -- coordinate
excess is UNBOUNDED in the ambient dimension, while arbitrary
(task-row) supplements attain the need exactly, step 381).
Classification of the family: computationally verified within
stated bounds (exact rational arithmetic, exhaustive subsets).
First-compile checks: all proofs are omega from the hypotheses.
-/

theorem step382_coord_excess_nonneg (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k c : Nat)
    (hcost : rt k <= r k + c) :
    rt k - r k <= c := by
  have h1 := hle k
  have h2 := hcost
  omega

theorem step382_excess_witness_abstract (n r rt c : Nat)
    (hneed : rt - r = 1) (hc : c = n) (hn : 1 <= n) :
    c - (rt - r) = n - 1 := by
  omega

theorem step382_coord_cost_le_full (r rt : Nat -> Nat) (n : Nat)
    (hle : forall k, r k <= rt k) (hamb : forall k, rt k <= n)
    (k : Nat) :
    rt k - r k <= n - r k := by
  have h1 := hle k
  have h2 := hamb k
  omega

theorem step382_need_le_coord_le_full (r rt : Nat -> Nat) (n : Nat)
    (hle : forall k, r k <= rt k) (hamb : forall k, rt k <= n)
    (k c : Nat) (hcost : rt k <= r k + c) (hfull : c <= n - r k) :
    rt k - r k <= c /\ c <= n - r k := by
  have h1 := hle k
  have h2 := hamb k
  have h3 := hcost
  constructor <;> omega

theorem step382_excess_le_ambient (r rt : Nat -> Nat)
    (hle : forall k, r k <= rt k) (k n c : Nat)
    (hcost : rt k <= r k + c) (hfull : c <= n - r k) :
    c - (rt k - r k) <= (n - r k) - (rt k - r k) := by
  have h1 := hle k
  have h2 := hcost
  omega
