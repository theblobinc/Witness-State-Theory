/-
Step 370: converse and iff characterization for B.7 stabilization.
Core Lean 4.35.0 only; no Mathlib; no sorry/admit/custom axioms.
STATUS: STAGED, UNVERIFIED compile -- joins the main-chat deploy
queue (348-353, 358-370); depends on step 369's
step369_stabilization (same concatenated file, earlier segment).

Step 369 proved: fixed F + invariance F(S k) subset S k => permanent
plateau. The converse needs NO induction and NO fixed-F strength
beyond the step equation at k itself: if S (k+1) = S k pointwise,
then F (S k) x => S (k+1) x (hstep, right branch) => S k x. Hence
for fixed F the three are equivalent: invariance at k, one-step
plateau at k, permanent plateau from k. The time-varying negative
control (engine, step370_engine_counts.json: ranks [1,1,2] with
step-0 invariance holding) shows the fixed-F hypothesis is essential
for the permanence leg: with F varying, plateau + invariance at one
step do not imply permanence.
-/

theorem step370_invariance_of_plateau {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hplat : forall x, S (k + 1) x <-> S k x) :
    forall x, F (S k) x -> S k x := by
  intro x hx
  exact (hplat x).mp ((hstep k x).mpr (Or.inr hx))

theorem step370_plateau_of_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) (hinv : forall x, F (S k) x -> S k x) :
    forall x, S (k + 1) x <-> S k x := by
  intro x
  constructor
  · intro h
    rcases ((hstep k x).mp h) with h2 | h2
    · exact h2
    · exact hinv x h2
  · intro h
    exact (hstep k x).mpr (Or.inl h)

theorem step370_plateau_iff_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) :
    (forall x, S (k + 1) x <-> S k x) <-> (forall x, F (S k) x -> S k x) :=
  ⟨step370_invariance_of_plateau S F hstep k,
   step370_plateau_of_invariance S F hstep k⟩

theorem step370_permanent_iff_invariance {alpha : Type} (S : Nat -> alpha -> Prop)
    (F : (alpha -> Prop) -> alpha -> Prop)
    (hstep : forall k x, S (k + 1) x <-> (S k x \/ F (S k) x))
    (k : Nat) :
    (forall m x, S (k + m) x <-> S k x) <-> (forall x, F (S k) x -> S k x) := by
  constructor
  · intro hperm
    exact step370_invariance_of_plateau S F hstep k (hperm 1)
  · intro hinv
    exact step369_stabilization S F hstep k hinv
