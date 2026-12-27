/-
Step 372: task-relative witness-cost permanence -- bridge from the
B.7 stabilization theorem (steps 369-371) to the B.5 task-relative
minimum witness b_min(P, f) (step 348). Core Lean 4.35.0 only; no
Mathlib; the only sorry/admit occurrence is this disclaimer. STATUS:
STAGED, UNVERIFIED compile -- joins the main-chat deploy queue
(348-353, 358-372); depends on step369_stabilization and step 348's
bMin (same concatenated file, earlier segments).

Any cost that factors through the stack space S k -- in particular
bMin of the maximum fibre task-image cardinality, and D_unresolved --
is permanently constant from an invariance depth: once the fibres
stop refining, no task gets cheaper to resolve, ever. Engine
(step372_engine_counts.json, exact integer, finite domain
{-1,0,1}^n): on 200 random LTI chains, at every invariance event the
full vector of task b_min values (all coordinates and pairwise sums)
and the full-reconstruction b_min were constant at all later depths;
b_min was nonincreasing in depth and <= the full cost throughout.
-/

theorem step372_cost_constant_of_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x)
    (g : (alpha -> Prop) -> Nat) (m : Nat) :
    g (S (k + m)) = g (S k) := by
  have hSeq : S (k + m) = S k :=
    funext (fun x => propext ((step369_stabilization S F hstep k hinv m) x))
  rw [hSeq]

theorem step372_bmin_constant_of_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x)
    (card : (alpha -> Prop) -> Nat) (m : Nat) :
    bMin (card (S (k + m))) = bMin (card (S k)) :=
  step372_cost_constant_of_invariance S F hstep k hinv (fun T => bMin (card T)) m

theorem step372_bmin_constant_of_plateau {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hplat : forall x, S (k + 1) x <-> S k x)
    (card : (alpha -> Prop) -> Nat) (m : Nat) :
    bMin (card (S (k + m))) = bMin (card (S k)) :=
  step372_bmin_constant_of_invariance S F hstep k
    ((step370_plateau_iff_invariance S F hstep k).mp hplat) card m
