/*
Step 349 -- appends to lean/ProjectionFibres.lean (inside
namespace DuoProj, before `end DuoProj`). Core Lean 4.35.0
only; no Mathlib, no sorry/admit (the two occurrences below
are this header phrase), no custom axioms. STATUS: STAGED,
UNVERIFIED compile. REQUIRES step 348 (bMin and bMin_mono
must already be in the file; the deploy script asserts
this).

Purpose: RECURSIVE WITNESS REFINEMENT + COST OPTIMIZATION
(adopted directive B.6, built on B.5 / step 348). A staged
refinement chain reveals information stage by stage; each
stage's maximum task-image cardinality is no larger than the
previous stage's, so by bMin_mono (step 348) the task cost
bMin is monotone nonincreasing along the chain -- proved
here as two- and three-stage chain lemmas at the cardinality
level the engine measures. A strict-drop instance chain
(bMin 4 = 2, then bMin 2 = 1, then bMin 1 = 0) shows the
monotonicity is not vacuous. Cost optimization: choosing
between two candidate refinements with task-image bounds a
and b, refining to the smaller bound (min a b) costs no more
than either candidate (opt_le_left / opt_le_right), and the
optimal cost is attained by one of the two candidates
(opt_attained) -- the formal content of the engine's
exhaustive one-step optimal-choice check.
Engine seed 3493 (LOCAL, exact): 500 random staged
coordinate-revelation chains on {0,1}^n (n = 3,4; identity /
parity / mixed tasks): max task-image size and b_min
monotone nonincreasing along every chain, 0 bad; one-step
greedy supplementary-coordinate choice equals the exhaustive
optimum in all 500 checks; two-step greedy-vs-optimal gap
instances counted in step349_engine_counts.json (an
empirical measurement, not a theorem). Counts:
step349_engine_counts.json.
Temporal claims remain scoped to the ABSTRACT STACK MODEL
outside Rev 158 scope.
First compile checks: Nat.min lemmas used are core
((by omega) / (by omega) / le_min / Nat.min_eq_left-style
names -- fallback: omega after `unfold Min.min` or case
split on le_total); bMin_mono is implicit-argument (step
348) so applications supply the bound proof explicitly.
*/

theorem bMin_chain2 : forall {a b : Nat}, b <= a ->
    bMin b <= bMin a :=
  fun h => bMin_mono h

theorem bMin_chain3 : forall {a b c : Nat}, c <= b -> b <= a ->
    bMin c <= bMin b ∧ bMin b <= bMin a :=
  fun h1 h2 => ⟨bMin_mono h1, bMin_mono h2⟩

theorem bMin_strict_chain : bMin 4 = 2 ∧ bMin 2 = 1 ∧ bMin 1 = 0 ∧
    bMin 1 < bMin 2 ∧ bMin 2 < bMin 4 :=
  ⟨bMin_four, bMin_two, bMin_one, by decide, by decide⟩

theorem bMin_opt_le_left : forall {a b : Nat},
    bMin (min a b) <= bMin a :=
  fun {a b} => bMin_mono (Nat.min_le_left a b)

theorem bMin_opt_le_right : forall {a b : Nat},
    bMin (min a b) <= bMin b :=
  fun {a b} => bMin_mono (Nat.min_le_right a b)

theorem bMin_opt_attained : forall {a b : Nat},
    bMin (min a b) = bMin a ∨ bMin (min a b) = bMin b := by
  intro a b
  rcases Nat.le_total a b with h | h
  · left; rw [Nat.min_eq_left h]
  · right; rw [Nat.min_eq_right h]
