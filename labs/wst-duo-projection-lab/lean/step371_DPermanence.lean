/-
Step 371: D_unresolved permanence -- bridge from the B.7 stabilization
iff (steps 369-370) to the priority temporal-reconstruction theorem
and the B.4 supplementary construction. Core Lean 4.35.0 only; no
Mathlib; no sorry/admit/custom axioms. STATUS: STAGED, UNVERIFIED
compile -- joins the main-chat deploy queue (348-353, 358-371);
depends on step369_rank_constant and step370_plateau_iff_invariance
(same concatenated file, earlier segments).

D(k) := n - r (S k), where r factors through the stack space S k
(e.g. r = rank of the observability stack, n = state dimension).
Invariance at k (equivalently, by step 370, a one-step plateau at k)
makes D permanently constant: the minimum number of supplementary
independent scalar linear measurements still needed never changes
again. Engine (step371_engine_counts.json, exact rational): on 300
random LTI chains, at every invariance event the canonical
supplementary set chosen at that depth (standard basis vectors at
the non-pivot columns, count exactly D) completed the stack to full
rank at every later depth -- a plateau supplement is permanent.
-/

theorem step371_D_constant_of_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x)
    (r : (alpha -> Prop) -> Nat) (n m : Nat) :
    n - r (S (k + m)) = n - r (S k) := by
  rw [step369_rank_constant S F hstep k hinv r m]

theorem step371_D_constant_of_plateau {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hplat : forall x, S (k + 1) x <-> S k x)
    (r : (alpha -> Prop) -> Nat) (n m : Nat) :
    n - r (S (k + m)) = n - r (S k) :=
  step371_D_constant_of_invariance S F hstep k
    ((step370_plateau_iff_invariance S F hstep k).mp hplat) r n m

theorem step371_full_rank_of_D_zero {alpha : Type} (S : Nat -> alpha -> Prop)
    (r : (alpha -> Prop) -> Nat) (n k : Nat)
    (hle : r (S k) <= n) (hD : n - r (S k) = 0) :
    r (S k) = n := by omega
