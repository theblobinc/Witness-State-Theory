# Residue L8 — the plane fundamental class premise

**Date:** 2026-12-31 · **Lane:** Hodge formal-obligation lane, L8 follow-on ·
**work_id:** `hodge-l8-plane-class-20261231`
**Parent record:** `docs/RESIDUE-L8-PLANE-INSTANTIATION-20261231.md`
(work_id `hodge-residue-l8-plane-20261231`), which proved the plane
component's arithmetic leg in `lean/HodgeResidueL8Plane.lean` and named
the four definitional premises that still block L8, as the fields of
that module's structure `L8PlanePremises`.

## The premise attacked

Field (1), `plane_fundamental_class`, names the following missing
object: a chosen plane class, an element `[P]` of `integralHomology 4`
(in `lean/HodgeFermatSingularBetti.lean`) equal to the pushforward,
under the plane inclusion, of an orientation generator of the plane's
own fourth homology. The parent record noted that the draft
`lean/drafts/HodgeFermatPlaneMap.lean` defines the pushforward but
does not identify an orientation generator, and that no element `[P]`
existed anywhere in the tree.

## What was built

The new module `lean/HodgeResidueL8PlaneClass.lean` (11,570 B,
sha256 `253c383dfe9acc0d9d4e3ac96e8496951853644dfab35aff245baebe5e3395b3`)
supplies the premise in two parts.

**Part I — the plane package, ported and repaired.** The draft
`lean/drafts/HodgeFermatPlaneMap.lean` never compiled in the pinned
fleet image, because it imports `Mathlib.Data.Matrix.Notation`, whose
olean does not exist in the image's Mathlib build (the parent lane
recorded this as an environment obstruction). The vector notation the
draft uses lives in `Mathlib.Data.Fin.VecNotation`, whose olean does
exist, so the ported package imports that instead. Two further
proof-script repairs were forced by the pinned Mathlib, neither of
which changes any statement: in `planeVec_fermat` the `simp` call now
closes the goal outright, so the draft's trailing `ring` was removed;
and in `coneMap_continuous` the evaluation of the vector at
`Fin.mk`-literal indices goes through the primed lemmas
`Matrix.cons_val_zero'` and `Matrix.cons_val_succ'` rather than the
unprimed pair. With those repairs the whole package compiles in the
tree for the first time: the plane space `Plane = ℂP²`, its
parametrization into the Fermat sextic fourfold by coordinate pairs
`(x, ηx)` with `η⁶ = -1`, the continuity and injectivity of the plane
map, the inclusion `planeInclusion : planeTop ⟶ fermatTop`, the
plane's own integral homology `planeHomology`, the pushforward
`planePush`, and evaluation naturality.

**Part II — the orientation datum and the class.** The module defines
a structure `PlaneOrientation`: a chosen class `gen` in
`planeHomology 4` together with the assertion `generates` that every
class in `planeHomology 4` is an integer multiple of `gen`. Given any
such datum, the plane fundamental class is defined as
`planeClass = planePush gen`, an actual element of
`integralHomology 4`, and the theorem
`plane_fundamental_class_of_orientation` proves that the content
named by field (1) then holds exactly: there is a generator of the
plane's own fourth homology and a class in `integralHomology 4`
which is that generator's pushforward under the plane inclusion, the
witness being `planeClass` itself. The theorem
`planeClass_evaluation` records the one pairing statement the present
layer supports for `[P]`: evaluation of `[P]` against a
`MiddleEvaluationDual` functional factors through the plane, by
functoriality.

## The exact discharge status of the four fields

1. **`plane_fundamental_class` — dischargeable relative to one named
   datum.** The class `[P]` is now defined in the formal layer, and
   field (1)'s stated content is proved from any `PlaneOrientation`.
   What remains is a single term of `PlaneOrientation` itself: the
   generation assertion in it is the classical computation
   `H₄(ℂP²; ℤ) ≅ ℤ`, and the pinned Mathlib contains no computation
   of the singular homology of `ℂP²` (or of any projective space)
   from which such a term could be built. The premise has therefore
   been converted from an uninterpreted `Prop` into one datum with an
   exact type and statement; it is **not** claimed as unconditionally
   discharged, and the datum carries no pairing values and no
   statement about `X` — nothing about `21`, `125/6`, or the residue
   side is assumed anywhere in the module.
2. **`intersection_pairing` — remains open.** It was attempted only
   to the extent of establishing why it cannot follow from Part I:
   the only pairing the present formal layer defines is evaluation of
   a homology class against a `MiddleEvaluationDual` functional
   (recorded for `[P]` as `planeClass_evaluation`), which pairs
   homology against the evaluation dual, not homology against itself.
   An intersection pairing on `integralHomology 4` requires Poincaré
   duality for `X`, or the universal-coefficient identification of
   field (3) applied to a fundamental class of `X` itself; neither is
   supplied by the plane class, and defining a substitute here would
   have meant assuming exactly what field (3) names.
3. **`uct_identification` — remains open**, unchanged by this lane:
   no universal-coefficient instance and no `H₃`-vanishing result
   exists in the formal layer.
4. **`residue_plane_representative` — remains open**, unchanged by
   this lane: no cycle-to-residue assignment exists in the formal
   layer for the plane or for any cycle.

L8 remains **OPEN**. Of its four named definitional premises at the
plane component, the first is now dischargeable relative to the single
named datum `PlaneOrientation`; the other three stand exactly as the
parent record left them.

## Compile and audit receipts (prod3, podman `wst-lean:v4.35.0`)

Driver `driver_l8pc.py` (sha256 `7b8c612d871b7a3917b5d4618c037907854552eb4e3898fc1583f5aec9f5084a`),
staging and logs on the recurrence share at `l8planeclass-20261231/`.
The final run executed two shards as parallel containers on prod3;
no compute ran on prod4, and vm1 carried no shard because it has no
`wst-lean` podman image (the standing, previously recorded gap).

- **Shard A — the dependency chain `HodgeFermatSingularBetti.lean`
  then `HodgeResidueL8PlaneClass.lean`: rc 0 (101.9 s). QUALIFIED.**
  Both files exit 0. Every audited declaration — the four of
  `HodgeFermatSingularBetti` and the nine of
  `HodgeResidueL8PlaneClass` (`unpair_planeVec`, `planeVec_nonzero`,
  `planeVec_fermat`, `planeVec_smul`, `coneMap_continuous`,
  `planeMap_injective`, `plane_evaluation_natural`,
  `plane_fundamental_class_of_orientation`,
  `planeClass_evaluation`) — depends only on the standard axioms
  `[propext, Classical.choice, Quot.sound]`, with `sorryAx` absent
  throughout and no errors or warnings in the log. Log
  `logs/l8pc-a.log`, sha256
  `9e2b4d3a13e1a79fcd8218b8405505006c3252b05f064978588a12f52ddd9f5e`.
- **Shard B — regression cross-check: `HodgeResidueL8Plane.lean`
  recompiled rc 0**, its log byte-identical to the parent lane's
  (sha256 `ac951789269cdfd9bfcdee15f25ce1af99875ea2b5225cb6c7e94e1ac4009962`),
  so the premises module itself is untouched and still qualified.
- The module as landed in the tree is byte-identical to the compiled
  staging copy (sha256 `253c383d…` verified by read-back after
  landing).
- Attempt history, recorded for completeness: the first compile
  exposed the two proof-script defects named in Part I (both fixed,
  statements unchanged); one later shard-A attempt failed before Lean
  ran, on a podman/crun scope collision (rc 126, an infrastructure
  transient); the final run was launched detached on prod3 after two
  synchronous launches were cut by local timeouts, and its receipts
  were recovered from the staging directory.
