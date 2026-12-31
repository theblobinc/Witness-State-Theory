import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Module.Basic

namespace WST.Hodge.ResidueL8Plane

/- One-component L8 instantiation attempt: the degree-one plane.

Companion to `lean/HodgeResidueCorrespondence.lean` and to the
obligation spec `docs/RESIDUE-CORRESPONDENCE-OBLIGATION-20261231.md`
(§6, cheapest next step). L8 is the formal correspondence of the
residue certificates against the lab's own Betti definitions
(`HodgeFermatSingularBetti`, `HodgeFermatBettiBasis`). This module
attacks L8 on its smallest component, the degree-one plane `P`.

WHAT IS CERTIFIED, AND WHERE (all receipts predate this module):
* Betti/Pham side: `docs/INTEGRAL_BETTI_PRESENTATION.md` §2 — the
  full integral Gram matrix on the 2,605 Pham generators plus `P`
  has `P.P = 21` and determinant `+1`
  (`src/pham_unimodular_pairing.py`).
* Geometric side: `docs/CYCLE_PURITY.md` §2 — the normal-bundle
  computation gives raw self-intersection `[P]^2 = 21` for the
  degree-one linear plane and primitive square
  `[P]^2 - (deg P)^2 / 6 = 125/6`.
* Residue side: the residue-based seed self-pairing for the linear
  family is `I1 = 125/6` (`src/cycle_certificates.py`), agreeing
  exactly with the primitive square above; CYCLE_PURITY §2 records
  this agreement as an independent check of normalization and sign.

WHAT THIS MODULE PROVES: the complete arithmetic leg of the plane
component of L8. For ANY symmetric bilinear pairing `B` on a
`ℚ`-module, the three certified values `B p p = 21`, `B p h = 1`
(the plane has degree one, so its pairing against the hyperplane
class square is `1`), and `B h h = 6` (the sextic has degree six)
force the primitive pairing value `B (p - (1/6) • h) (p - (1/6) • h)
= 125/6` — exactly the residue-side evaluation. So the
evaluation-pairing compatibility for the plane component holds for
every pairing and every pair of representatives carrying the
certified values; no further arithmetic input is needed.

WHAT THIS MODULE DOES NOT DO: it does not supply the pairing `B`,
the plane class `p`, or the hyperplane class `h` inside the lab's
formal Betti definitions. Those are the typed obstructions named in
`L8PlanePremises` below: stating them is not instantiating them,
and L8 remains OPEN. -/

/-- The certified plane values, in scaled integer form: six times
    the primitive square is `6 * 21 - 1^2 = 125`. -/
theorem plane_primitive_self_scaled : 6 * 21 - 1 = 125 := by decide

/-- The certified plane values over `ℚ`: the primitive square of the
    degree-one plane is `21 - 1/6 = 125/6`, the residue-side
    evaluation `I1` for the linear family. -/
theorem plane_primitive_self : (21 : ℚ) - 1 ^ 2 / 6 = 125 / 6 := by
  norm_num

/-- The evaluation-pairing compatibility for the plane component,
    conditional only on a pairing carrying the certified values.

    Let `B` be a symmetric bilinear pairing on a `ℚ`-module, with
    plane representative `p` and hyperplane-square representative
    `h` satisfying `B p p = 21`, `B p h = 1`, `B h h = 6`. Then the
    primitive representative `p - (1/6) • h` — the formal analogue of
    `[P] - (deg P / 6) • H^2` — has self-pairing `125/6`, the
    residue-side evaluation. This is L8's plane-component arithmetic
    premise, instantiated: any formal Betti pairing supplied by the
    missing definitional work (see `L8PlanePremises`) automatically
    satisfies the compatibility, with no further computation. -/
theorem plane_pairing_compatibility
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    (B : V → V → ℚ)
    (hsub_left : ∀ x y z : V, B (x - y) z = B x z - B y z)
    (hsub_right : ∀ x y z : V, B x (y - z) = B x y - B x z)
    (hsmul_left : ∀ (c : ℚ) (x y : V), B (c • x) y = c * B x y)
    (hsmul_right : ∀ (c : ℚ) (x y : V), B x (c • y) = c * B x y)
    (hsymm : ∀ x y : V, B x y = B y x)
    (p h : V)
    (hpp : B p p = 21) (hph : B p h = 1) (hhh : B h h = 6) :
    B (p - (1 / 6 : ℚ) • h) (p - (1 / 6 : ℚ) • h) = 125 / 6 := by
  rw [hsub_left, hsub_right, hsub_right, hsmul_left, hsmul_right,
    hsmul_left, hsmul_right, hsymm h p, hpp, hph, hhh]
  norm_num

/-- DRAFT — the definitional premises of L8 at the plane component,
    named as uninstantiated `Prop` fields (the same discipline as
    `ResidueCorrespondencePremises` in
    `lean/HodgeResidueCorrespondence.lean`). Each field's comment
    names exactly what is missing in the lab's formal layer and what
    would supply it. No field is instantiated in this module or, as
    of 2026-12-31, anywhere in the tree. -/
structure L8PlanePremises where
  /-- A chosen plane class: an element `[P]` of
      `integralHomology 4` (in `HodgeFermatSingularBetti`) equal to
      the pushforward, under the plane inclusion, of an orientation
      generator of the plane's own fourth homology. MISSING: the
      draft `lean/drafts/HodgeFermatPlaneMap.lean` defines
      `planePush` and `planePullEvaluation`, and proves evaluation
      naturality, but states in its header that it "does not
      identify an orientation generator"; no element `[P]` exists
      in any module in the tree. SUPPLIED BY: a fundamental-class
      construction for the plane (a chosen generator of its
      `H_4` together with its image under `planePush`). -/
  plane_fundamental_class : Prop
  /-- A Poincaré intersection pairing on `integralHomology 4`
      under which the plane class has self-pairing `21`. MISSING:
      no intersection pairing, cup product, or Poincaré duality
      definition exists in `lean/HodgeFermatSingularBetti.lean` or
      `lean/HodgeFermatBettiBasis.lean` (grep-verified 2026-12-31);
      the value `21` currently exists only in the Python Gram
      certificate of `docs/INTEGRAL_BETTI_PRESENTATION.md` §2.
      SUPPLIED BY: a formal Poincaré-duality pairing on the
      lab's singular homology, or an axiomatic-free construction
      of the evaluation pairing from `MiddleEvaluationDual` plus
      a formal fundamental class of `X` itself. -/
  intersection_pairing : Prop
  /-- The universal-coefficient identification of
      `MiddleEvaluationDual` with `H^4(X, ℤ)`. MISSING: the
      definition's own comment in `HodgeFermatSingularBetti`
      records that this identification "requires the UCT and
      vanishing of `H_3`"; neither a UCT instance nor an
      `H_3`-vanishing result exists in the lab's formal layer.
      SUPPLIED BY: a UCT short-exact-sequence formalization for
      this space together with a proof that `integralHomology 3`
      vanishes (or is torsion-free in the needed range). -/
  uct_identification : Prop
  /-- A residue representative for the plane: a Jacobian-ring
      datum assigned to the plane component whose partner-pairing
      evaluation (the pairing of `lean/HodgeResidue.lean`, scale
      `-1/6^7`) is the certified `125/6`. MISSING:
      `lean/HodgeResidue.lean` formalizes only the partner map on
      exponent tuples; no cycle-to-residue assignment for the
      plane — or for any cycle — exists in the formal layer; the
      value `125/6` exists as the Python residue computation and
      as the classical normal-bundle cross-check. SUPPLIED BY:
      the cycle-class / residue-assignment construction for the
      linear plane family (the Chow-to-Betti lane's plane case),
      after which this module's `plane_pairing_compatibility`
      discharges the pairing-compatibility leg with no further
      arithmetic. -/
  residue_plane_representative : Prop

#print axioms plane_primitive_self_scaled
#print axioms plane_primitive_self
#print axioms plane_pairing_compatibility

end WST.Hodge.ResidueL8Plane
