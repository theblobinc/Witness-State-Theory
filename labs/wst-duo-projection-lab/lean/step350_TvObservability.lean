/*
Step 350 -- appends to lean/ProjectionFibres.lean (inside
namespace DuoProj, before `end DuoProj`). Core Lean 4.35.0
only; no Mathlib, no sorry/admit (the two occurrences below
are this header phrase), no custom axioms. STATUS: STAGED,
UNVERIFIED compile. REQUIRES step 349 landed (deploy asserts
bMin_chain2 present, as the chain marker).

Purpose: TIME-VARYING vs LTI OBSERVABILITY -- the B.7
PERMANENT REGRESSION PAIR, at the ABSTRACT STACK MODEL level
(temporal claims remain scoped there outside Rev 158).
Model: `nextRank f r` is the rank after adding one more
block under a FIXED dynamics operator, abstracted as a
function f on Nat ranks. LTI side: if a rank is a fixed
point of f (one-step plateau: f r = r, the abstract form of
row-space A-invariance at a plateau), then every iterate
stays at r -- the plateau is permanent (induction on the
number of further blocks). TV side: the explicit rank
sequence 1, 1, 2 (engine-verified exactly for P = [1 0],
A0 = I, A1 = swap) is a plain Nat sequence with a one-step
plateau followed by growth, and it is proved NOT to arise
as iterates of any single f with f 1 = 1: under such an f
the third value would be forced to 1. The pair pins the
exact hypothesis (fixed dynamics / invariance) that the
LTI plateau theorem consumes and the time-varying setting
lacks.
Engine seed 3503 (LOCAL, exact rational): 400 random LTI
systems (n = 2,3): every one-step plateau permanent over
2n further steps, 0 bad; explicit TV example ranks exactly
1,1,2; 400 random TV sequences contain plateau-then-growth
instances (count in step350_engine_counts.json). Numerical
observability (SVD effective dimension at declared
tolerance 1e-8, Gramian condition) recorded in the same
counts file as float diagnostics only.
First compile checks: Function.iterate_succ_apply' /
iterate_fixed names in core 4.35.0 -- the proofs below
avoid them, using a bespoke induction on `iter f m r`
defined here, so the only risks are `Nat.rec` motive
inference in iter_const (fallback: prove by induction
with `simp [iter]` / equation lemmas) and decide on the
TV sequence values (fallback: rfl lemmas per index).
*/

def iter (f : Nat -> Nat) : Nat -> Nat -> Nat
  | 0, r => r
  | (m+1), r => iter f m (f r)

theorem iter_fixed : forall (f : Nat -> Nat) (r : Nat),
    f r = r -> forall m : Nat, iter f m r = r := by
  intro f r hf m
  induction m with
  | zero => rfl
  | succ k ih => show iter f k (f r) = r; rw [hf]; exact ih

theorem lti_plateau_permanent : forall (f : Nat -> Nat) (r : Nat),
    f r = r -> forall m : Nat, iter f (m+1) r = iter f m r :=
  fun f r hf m => by rw [iter_fixed f r hf, iter_fixed f r hf]

def tvRanks : Nat -> Nat
  | 0 => 1
  | 1 => 1
  | _ => 2

theorem tv_plateau_then_growth :
    tvRanks 0 = 1 ∧ tvRanks 1 = 1 ∧ tvRanks 2 = 2 ∧ tvRanks 1 = tvRanks 0 ∧ tvRanks 0 < tvRanks 2 :=
  ⟨rfl, rfl, rfl, rfl, by decide⟩

theorem tv_not_lti_iterates : forall (f : Nat -> Nat), f 1 = 1 ->
    ¬ (iter f 0 1 = tvRanks 0 ∧ iter f 1 1 = tvRanks 1 ∧ iter f 2 1 = tvRanks 2) := by
  intro f hf h
  have h2 : iter f 2 1 = 1 := iter_fixed f 1 hf 2
  rw [h2] at h; exact absurd h.2.2 (by decide)
