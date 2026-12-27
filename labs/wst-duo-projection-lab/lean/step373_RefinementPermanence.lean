/-
Step 373: recursive-refinement gain permanence -- bridge from B.6
recursive refinement + cost optimization (step 349) to the B.7/B.5
permanence results (steps 369-372). Core Lean 4.35.0 only; no
Mathlib; the only sorry/admit occurrence is this disclaimer. STATUS:
STAGED, UNVERIFIED compile -- joins the main-chat deploy queue
(348-353, 358-373); depends on step372_cost_constant_of_invariance
and step 348's bMin (same concatenated file, earlier segments).

Once the stack space is invariant, refining by any later depth buys
nothing: the refinement optimum over later depths equals the current
cost, and the refinement gain (current cost minus refined cost, in
Nat subtraction) is permanently 0. Engine
(step373_engine_counts.json, exact integer, finite domain
{-1,0,1}^n): on 200 random LTI chains, at every invariance event the
full and per-coordinate task b_min values at every later depth equal
the values at the invariance depth, so every later-depth refinement
gain is 0 and the refinement optimum equals the current cost.
-/

theorem step373_opt_constant_of_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x)
    (opt : (alpha -> Prop) -> Nat) (m : Nat) :
    opt (S (k + m)) = opt (S k) :=
  step372_cost_constant_of_invariance S F hstep k hinv opt m

theorem step373_gain_constant_of_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x)
    (card opt : (alpha -> Prop) -> Nat) (m : Nat) :
    bMin (card (S (k + m))) - opt (S (k + m)) = bMin (card (S k)) - opt (S k) := by
  rw [step372_bmin_constant_of_invariance S F hstep k hinv card m,
      step373_opt_constant_of_invariance S F hstep k hinv opt m]

theorem step373_gain_constant_of_plateau {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hplat : forall x, S (k + 1) x <-> S k x)
    (card opt : (alpha -> Prop) -> Nat) (m : Nat) :
    bMin (card (S (k + m))) - opt (S (k + m)) = bMin (card (S k)) - opt (S k) :=
  step373_gain_constant_of_invariance S F hstep k
    ((step370_plateau_iff_invariance S F hstep k).mp hplat) card opt m
