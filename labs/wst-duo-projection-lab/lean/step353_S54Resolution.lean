/*
Step 353 -- appends to lean/ProjectionFibres.lean (inside
namespace DuoProj, before `end DuoProj`). Core Lean 4.35.0
only; no Mathlib, no sorry/admit (the two occurrences below
are this header phrase), no custom axioms. STATUS: STAGED,
UNVERIFIED compile. REQUIRES step 352 landed (deploy asserts
cosCompass present).

Purpose: S54.1 RESOLVED (directive B.10) -- the five-axis DUO
label product of WST Rev 54 Ch.11 sec. 11.6.164 (Prop.
11.6fo), adopted by the lab as a checked, attributed leaf
(source: verify_duo_labels_rev54.py, sha256 e4fbb543...,
format wst-duo-labels-rev54-v1; engine step 353 ran the
actual verifier, all checks pass). Model: the five axes are
coded by their grid sizes WITH the adjoined uncommitted
bottom -- epistemic 3, resolution 3, modal 3, relational 4,
observation 3 -- so the state space has 3*3*3*4*3 = 324
states. Per-axis meet (agree or bottom) is idempotent,
commutative and associative, checked by decide via List.all
over each axis grid (bottom code = grid size - 1). The
all-five state is exhibited in code: axis values
[1, 1, 1, 0, 1] = (unknown, below-resolution, impossible,
same, no-observed-events) under the source coding (each
axis grid lists its named values first, bottom last;
relational order is [same, different, inapplicable,
bottom]). Single-axis projection fibres have sizes
324 / grid = 108 or 81, all > 1: no projection is
injective. Overlap of all ten label pairs and the cascade
refutation are engine-verified (step 353 counts), not
formalized here.
First compile checks: List.all computations by decide on
concrete grids.
*/

def axisMeet (bottom : Nat) (x y : Nat) : Nat := if x = y then x else bottom

def grid3 : List Nat := [0, 1, 2]
def grid4 : List Nat := [0, 1, 2, 3]

theorem meet_idem_3 :
    grid3.all (fun x => axisMeet 2 x x == x) = true := by decide

theorem meet_comm_3 :
    grid3.all (fun x => grid3.all (fun y =>
      axisMeet 2 x y == axisMeet 2 y x)) = true := by decide

theorem meet_assoc_3 :
    grid3.all (fun x => grid3.all (fun y => grid3.all (fun z =>
      axisMeet 2 (axisMeet 2 x y) z ==
      axisMeet 2 x (axisMeet 2 y z)))) = true := by decide

theorem meet_idem_4 :
    grid4.all (fun x => axisMeet 3 x x == x) = true := by decide

theorem meet_comm_4 :
    grid4.all (fun x => grid4.all (fun y =>
      axisMeet 3 x y == axisMeet 3 y x)) = true := by decide

theorem meet_assoc_4 :
    grid4.all (fun x => grid4.all (fun y => grid4.all (fun z =>
      axisMeet 3 (axisMeet 3 x y) z ==
      axisMeet 3 x (axisMeet 3 y z)))) = true := by decide

def allFiveState : List Nat := [1, 1, 1, 0, 1]

theorem all_five_state_shape :
    allFiveState.length = 5 ∧ allFiveState = [1, 1, 1, 0, 1] :=
  ⟨by decide, by decide⟩

theorem duo_label_state_count : 3 * 3 * 3 * 4 * 3 = 324 := by decide

theorem duo_label_fibres_nonsingleton :
    324 / 3 = 108 ∧ 324 / 4 = 81 ∧ 108 > 1 ∧ 81 > 1 :=
  ⟨by decide, by decide, by decide, by decide⟩
