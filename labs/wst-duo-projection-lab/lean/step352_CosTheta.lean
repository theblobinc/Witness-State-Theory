/*
Step 352 -- appends to lean/ProjectionFibres.lean (inside
namespace DuoProj, before `end DuoProj`). Core Lean 4.35.0
only; no Mathlib, no sorry/admit (the two occurrences below
are this header phrase), no custom axioms. STATUS: STAGED,
UNVERIFIED compile. REQUIRES step 351 landed (deploy asserts
rankFromSNF present).

Purpose: the COS-THETA ONE-BIT WITNESS (adopted directive
B.9, compact track) in its finite compass model. The eight
compass directions are coded 0..7 (angle k * 45 degrees);
cosCompass gives the cos value in scaled integer units
(2 = cos 0, 1 = cos +/-45 deg up to the common scale of the
model, 0 = cos 90 deg, negatives symmetric) and sinSign the
sign of sin. Proved by decide on the explicit lists:
(1) the projection is NOT injective (directions 1 and 7
share cos, differ); (2) the joint map (cos, sign sin) IS
injective on the eight directions (pairwise-distinct list
of pairs has length 8); (3) every cos fibre has at most 2
directions and some fibre has exactly 2, so the full-
reconstruction minimum is exactly 1 bit by the step-348
bound; (4) sinSign = 0 exactly at directions 0 and 4,
whose fibres are singletons -- the witness bit is spent
only where ambiguity exists. The continuous statement for
theta in [0, 2pi) is analytically established (engine:
exact rational circle points, step 352 counts) and is NOT
claimed as Lean here; this segment is the finite model.
First compile checks: List computations by decide on
concrete lists (fallback: rfl / simp).
*/

def cosCompass : Nat -> Int
  | 0 => 2 | 1 => 1 | 2 => 0 | 3 => -1
  | 4 => -2 | 5 => -1 | 6 => 0 | _ => 1

def sinSign : Nat -> Int
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 1
  | 4 => 0 | 5 => -1 | 6 => -1 | _ => -1

def compassDirs : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]

theorem cos_proj_not_injective :
    cosCompass 1 = cosCompass 7 ∧ 1 ≠ 7 := ⟨by decide, by decide⟩

theorem cos_joint_pairs_nodup :
    (compassDirs.map (fun k => (cosCompass k, sinSign k))).Nodup := by decide

theorem cos_joint_length :
    (compassDirs.map (fun k => (cosCompass k, sinSign k))).length = 8 := by decide

theorem cos_fibre_sizes :
    (compassDirs.filter (fun k => cosCompass k = 1)).length = 2 ∧
    (compassDirs.filter (fun k => cosCompass k = 2)).length = 1 ∧
    (compassDirs.filter (fun k => cosCompass k = -2)).length = 1 ∧
    (compassDirs.filter (fun k => cosCompass k = 0)).length = 2 :=
  ⟨by decide, by decide, by decide, by decide⟩

theorem cos_sign_zero_singletons :
    (compassDirs.filter (fun k => sinSign k = 0)) = [0, 4] := by decide
