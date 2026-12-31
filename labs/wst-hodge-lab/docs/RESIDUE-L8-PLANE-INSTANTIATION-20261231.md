# Residue L8 — one-component instantiation on the degree-one plane

**Date:** 2026-12-31 · **Lane:** Hodge formal-obligation lane D follow-on ·
**work_id:** `hodge-residue-l8-plane-20261231`
**Parent spec:** `docs/RESIDUE-CORRESPONDENCE-OBLIGATION-20261231.md`
(sha `b1f81b81…`), §6 cheapest next step, enacted verbatim.

## What was attempted

L8 is the formal correspondence of the residue certificates against
the lab's own Betti definitions (`HodgeFermatSingularBetti`,
`HodgeFermatBettiBasis`). Following the parent spec, the attack was
restricted to ONE component: the degree-one plane `P`, whose data is
already certified on both sides — `P.P = 21` in the integral Gram
certificate (`docs/INTEGRAL_BETTI_PRESENTATION.md` §2, determinant
`+1`), raw self-intersection `21` and primitive square `125/6` by the
normal-bundle computation (`docs/CYCLE_PURITY.md` §2), and the
residue-side seed self-pairing `I1 = 125/6`
(`src/cycle_certificates.py`), the two computations agreeing exactly.

## What was proved (the instantiated premise)

Module `lean/HodgeResidueL8Plane.lean` (sha `e6d30b8b…`, 7,670 B)
proves the complete arithmetic leg of the plane component:

- `plane_primitive_self_scaled` and `plane_primitive_self`: the
  certified values satisfy `21 − 1²/6 = 125/6` over `ℚ`.
- `plane_pairing_compatibility`: for ANY symmetric bilinear pairing
  `B` on a `ℚ`-module and any representatives `p`, `h` with
  `B p p = 21`, `B p h = 1`, `B h h = 6`, the primitive
  representative `p − (1/6) • h` has self-pairing exactly `125/6`,
  the residue-side evaluation. The evaluation-pairing compatibility
  for the plane component therefore holds for every pairing
  carrying the certified values; no further arithmetic input is
  needed, and any future formal Betti pairing supplied by the
  missing definitional work discharges this leg automatically.

## Compile and audit receipts (prod3, podman `wst-lean:v4.35.0`)

Driver `l8plane-20261231/driver_l8.py` (sha `931aa9a3…`) ran two
shards concurrently on prod3; staging and logs on the recurrence
share at `l8plane-20261231/` (results.json sha-recorded there).

- **Shard A — this module: rc 0 (8.1 s). QUALIFIED.**
  `plane_primitive_self_scaled`: no axioms.
  `plane_primitive_self`: `[propext, Classical.choice, Quot.sound]`.
  `plane_pairing_compatibility`: `[propext, Classical.choice,
  Quot.sound]`. sorryAx absent throughout. Log
  `logs/l8plane-a.log`, sha `ac951789…`.
- **Shard B — dependency check: `HodgeFermatSingularBetti.lean`
  compiles rc 0** with all printed axioms standard-only, so the
  lab's Betti definitions themselves are compilable as they stand.
  The draft `lean/drafts/HodgeFermatPlaneMap.lean` does **not**
  compile in the pinned image: `Mathlib.Data.Matrix.Notation`'s
  olean does not exist in the image's Mathlib build (a partial
  build), so the draft's evaluation-naturality leg remains a
  DRAFT, unverified by this lane — an environment obstruction, not
  a verdict on the draft's mathematics. Log `logs/l8plane-b.log`,
  sha `7bce9543…`.
- vm1 carried no shard: it has no `wst-lean` podman image (the
  standing, previously recorded gap); both shards ran as parallel
  containers on prod3.

## The exact remaining gap (typed obstructions)

The module's structure `L8PlanePremises` names, as uninstantiated
`Prop` fields, the four definitional premises that block full L8
instantiation even at this smallest component:

1. `plane_fundamental_class` — no element `[P]` of
   `integralHomology 4` exists in the tree: the draft
   `lean/drafts/HodgeFermatPlaneMap.lean` defines `planePush` /
   `planePullEvaluation` and proves evaluation naturality, but
   states in its own header that it does not identify an
   orientation generator of the plane's homology.
2. `intersection_pairing` — no intersection pairing, cup product,
   or Poincaré duality definition exists in
   `lean/HodgeFermatSingularBetti.lean` or
   `lean/HodgeFermatBettiBasis.lean` (grep-verified 2026-12-31);
   the value `21` exists only in the Python Gram certificate.
3. `uct_identification` — the identification of
   `MiddleEvaluationDual` with `H^4(X, ℤ)` requires the UCT and
   vanishing of `H_3`, per the definition's own comment; neither
   exists in the formal layer.
4. `residue_plane_representative` — no cycle-to-residue assignment
   for the plane (or any cycle) exists formally;
   `lean/HodgeResidue.lean` formalizes only the partner map on
   exponent tuples, and `125/6` exists as the Python residue
   computation plus the classical cross-check.

**Verdict: L8's plane-component ARITHMETIC premise is instantiated
and proved; L8 itself remains OPEN, blocked on the four named
definitional premises above — of which the cheapest to supply is
(1), a fundamental-class construction for the plane, followed by
(2), a formal pairing. Nothing here is a Betti class, a cycle
class, or a discharge of L8.**
