/-
Step 369: abstract A-invariance stabilization theorem (directive B.7's
remaining formal item, named open in steps 363-364). Core Lean 4.35.0
only; no Mathlib; no sorry/admit/custom axioms (standard Lean axioms
funext/propext only, as in the core library). STATUS: STAGED,
UNVERIFIED compile -- joins the main-chat deploy queue
(348-353, 358-369).

Abstract model: a stack sequence of predicates S : Nat -> (alpha ->
Prop) (the row space at each depth, as a membership predicate) with a
FIXED step operator F (the LTI case: F(S) = S.A, the A-images of the
current row space) satisfying S (k+1) = S k union F (S k) pointwise.

MAIN THEOREM (stabilization): if F (S k) is contained in S k
(A-invariance of the depth-k row space), then S (k+m) = S k for every
m: the stack space, hence any rank factoring through it, is
permanently constant from k on. Proof: induction on m; the inductive
step rewrites S (k+m) to S k inside F using the predicate equality
obtained from the induction hypothesis (funext/propext), so NO
monotonicity or extensionality hypothesis on F is needed.

The fixed-F hypothesis is essential and is exactly what the
time-varying counterexample of step 363 violates (there the step
operator changes with k: ranks [1,1,2]).

Engine (step369_engine_counts.json, exact rational): on 300 random
LTI chains (n<=4), at every depth the three conditions rank-plateau /
row-space equality / A-invariance coincided, and every invariance
event was permanent to depth n+3.
-/

theorem step369_stabilization {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x) :
    forall m x, S (k + m) x <-> S k x := by
  intro m
  induction m with
  | zero => intro x; simp
  | succ m ih =>
    have hSeq : S (k + m) = S k := funext (fun x => propext (ih x))
    intro x
    have h1 : S (k + (m + 1)) x <-> S (k + m) x \/ F (S (k + m)) x := hstep (k + m) x
    rw [hSeq] at h1
    constructor
    · intro h
      rcases (h1.mp h) with h2 | h2
      · exact h2
      · exact hinv x h2
    · intro h
      exact h1.mpr (Or.inl h)

theorem step369_rank_constant {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x)
    (r : (alpha -> Prop) -> Nat) (m : Nat) :
    r (S (k + m)) = r (S k) := by
  have hSeq : S (k + m) = S k :=
    funext (fun x => propext ((step369_stabilization S F hstep k hinv m) x))
  rw [hSeq]
