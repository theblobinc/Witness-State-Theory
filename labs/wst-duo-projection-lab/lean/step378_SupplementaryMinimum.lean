/-
Step 378: the supplementary need is a minimum, and full rank decodes.
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-378). Depends on step 377.

Step 377's Lean formalized finality of need(k) = n - r k but left
the matching lower bound at engine level. Abstract form here: let
aug k s be the rank of the depth-k stack augmented by s arbitrary
supplementary scalar rows. The engine-verified per-row bound is
aug k s <= r k + s (each added row raises rank by at most one).
Then:
(1) step378_supp_lower_bound: any supplement reaching full rank
    satisfies need k <= s -- fewer than need(k) rows NEVER suffice,
    for arbitrary supplements, not only coordinate ones;
(2) step378_need_is_least: with the construction hypothesis
    aug k (need k) = n (engine: the non-pivot coordinate rows),
    need k is the least sufficient size: it suffices, and every
    sufficient size is >= it. Hence M(P,X,C) at the plateau, in
    the linear scalar cost model, is a proved minimum.
(3) step378_below_need_not_full: the contrapositive form consumed
    by the dichotomy: s < need k -> aug k s < n.
The companion engine exhibits the decoder itself: exact RREF
solving of stack+supplement recovers x on every tested state
(D(P_w(x)) = x), and for every s < D* an explicit nonzero kernel
vector gives distinct states x, x+v with identical observations.
Engine: step378_engine_counts.json.
First-compile checks: all three proofs are omega once the bound
hypothesis is instantiated; no Nat-subtraction surprises beyond
hbound : r k <= n in context for (2).
-/

theorem step378_supp_lower_bound (r : Nat -> Nat) (aug : Nat -> Nat -> Nat) (n : Nat)
    (hbound : forall k, r k <= n)
    (haug : forall k s, aug k s <= r k + s)
    (k s : Nat) (hfull : aug k s = n) :
    n - r k <= s := by
  have h1 := haug k s
  have h2 := hbound k
  omega

theorem step378_below_need_not_full (r : Nat -> Nat) (aug : Nat -> Nat -> Nat) (n : Nat)
    (hbound : forall k, r k <= n)
    (haug : forall k s, aug k s <= r k + s)
    (k s : Nat) (hlt : s < n - r k) :
    aug k s < n := by
  have h1 := haug k s
  have h2 := hbound k
  omega

theorem step378_need_is_least (r : Nat -> Nat) (aug : Nat -> Nat -> Nat) (n : Nat)
    (hbound : forall k, r k <= n)
    (haug : forall k s, aug k s <= r k + s)
    (hconstr : forall k, aug k (n - r k) = n)
    (k : Nat) :
    aug k (n - r k) = n ∧
      forall s, aug k s = n -> n - r k <= s := by
  refine ⟨hconstr k, ?_⟩
  intro s hs
  exact step378_supp_lower_bound r aug n hbound haug k s hs
