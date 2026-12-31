# Lean purity formalization — claims inventory and obstruction record

Date: Dec 31, 2026. work_id: `hodge-lean-purity-20261231`.
Classical source (verified at the text level, Dec 27, 2026):
`docs/CYCLE_PURITY.md`, `src/cycle_purity.py`,
`witnesses/cycle-purity-certificate.json`.
Toolchain: fleet image `wst-lean:v4.35.0` (Lean 4.35.0, Mathlib
56a00585), compiled on prod3 via podman; nothing compiled on prod4.

## What the classical proof claims, in dependency order

(C1) Each seed family is cut out, inside the smooth Fermat sextic
`X ⊂ P⁵`, by three equations forming part of a complete-intersection
certificate `F = Σ f_j g_j`; hence the seed scheme is contained in
`X`. The three presentations are triangular: after fixing the free
variables, each equation is monic in its own new variable — linear
plane (degrees 1, 1, 1; free `b, d, f`), Aoki–Shioda (2, 3, 1; free
`b, c, f`), type 3 (3, 2, 2; free `b, c, f`).

(C2) A monic polynomial is a nonzerodivisor over **any** commutative
coefficient ring; hence the three equations, read successively, form
a regular sequence in the polynomial ring, and the graded quotient is
finite free over the free-variable ring, of ranks 1, 6, 12.

(C3) The quotient has dimension 3 (finite over a 3-variable polynomial
ring, and every minimal prime contracts to zero by flat going-down);
hence every projective component has dimension 2, codimension 2 in
`X`. The quotient is Cohen–Macaulay (regular sequence), so there are
no embedded components. Reducedness is **not** asserted.

(C4) Hilbert series `H(t) = Π_j (1 + … + t^{d_j − 1}) / (1 − t)³`;
degree of each family is `Π d_j` = 1, 6, 12.

(C5) Cross-check (§2 of CYCLE_PURITY.md): the seed is a regular
immersion of codimension 2 in `X`; the normal sequence
`0 → N → ⊕ O(d_j) → O(6) → 0` gives
`c₂(N) = Σ_{j<k} d_j d_k − 6 Σ d_j + 36` and `[Z]² = c₂ · deg Z`;
primitive squares `[Z]² − (deg Z)²/6` are 125/6, 60, 96, agreeing
with the residue-based pairings.

## Lean status, claim by claim

### Finite arithmetic layer — `lean/HodgePurity.lean`

PROVED (receipts below): the finite content of (C4) and (C5) —
remainder counts = products of degrees (1, 6, 12), the Hilbert
numerators `[1]`, `[1,2,2,1]`, `[1,3,4,3,1]`, the `c₂` coefficients
(21, 11, 10), self-intersections (21, 66, 120), primitive squares
(125/6, 60, 96), packaged per family as `seedPurity_*` records over
ℚ. This module predates this lane (main-chat draft, Dec 27, 2026);
this lane compiled and audited it and landed it in the tree.

### (C2), first step — `lean/HodgePurityMonic.lean`

PROVED: `Monic.isSMulRegular_self` — a monic polynomial is
`IsSMulRegular` over any commutative base ring. The nonzerodivisor
content is Mathlib's own `Polynomial.Monic.mem_nonZeroDivisors`
(Mathlib/Algebra/Polynomial/RingDivision.lean:142); the module adds
the conversion to `IsSMulRegular` form and the lift of regularity
along constant polynomials `C` (`isSMulRegular_C_of_isSMulRegular`,
iterated form `isSMulRegular_C_C_of_isSMulRegular`), which is what
the triangular tower consumes.

### (C2), triangular steps — `lean/HodgePuritySequence.lean`

PROVED, in membership form, over an abstract commutative base ring
`A₀` with the tower `A₁ = A₀[T]`, `A₂ = A₁[T]`, `A₃ = A₂[T]` and
monic `p₁ ∈ A₁`, `p₂ ∈ A₂`, `p₃ ∈ A₃`:

* `Monic.coeff_mem_of_mul_coeff_mem` — the engine: if `q` is monic
  and every coefficient of `q * g` lies in an ideal `J` of the
  coefficient ring, every coefficient of `g` lies in `J`
  (top-coefficient comparison + `eraseLead` induction; no hypothesis
  on the coefficient ring — this is the formal content of "even with
  zero divisors").
* `stage_one` — multiplication by `C (C p₁)` on `A₃` is injective.
* `stage_two` — `C p₂ * h ∈ (C (C p₁)) → h ∈ (C (C p₁))`.
* `stage_three` — `p₃ * h ∈ (C (C p₁), C p₂) → h ∈ (C (C p₁), C p₂)`.

These three statements are exactly the three `IsSMulRegular`
conditions of the sequence `[C (C p₁), C p₂, p₃]` transported across
the quotient identifications `A₃ ⧸ (C (C p₁)) ≅ (A₂ ⧸ (p₁))[T]` and
`A₃ ⧸ (C (C p₁), C p₂) ≅ (A₁ ⧸ (p₁))[T]`-shaped quotients — see
obstruction (O1) for the packaging step that remains.

### (C3), dimension identity — `lean/HodgePurityCodimension.lean`

PROVED as an abstract identity: `codimension_identity` — for a
Noetherian **local** ring `R` and a regular sequence `rs`,
`ringKrullDim (R ⧸ Ideal.ofList rs) + rs.length = ringKrullDim R`.
This is Mathlib's
`ringKrullDim_add_length_eq_ringKrullDim_of_isRegular`
(Mathlib/RingTheory/KrullDimension/Regular.lean:196), recorded here
as the formal codimension content of the purity argument. The
globalization to the seed schemes is obstruction (O2).

## Typed obstructions — where the formalization stops, exactly

(O1) **Packaging the three proved steps as
`RingTheory.Sequence.IsRegular A₃ [C (C p₁), C p₂, p₃]`.**
Mathlib's `IsRegular.cons'` requires regularity on the modules
`QuotSMulTop r M = M ⧸ r • ⊤` (submodule quotient), while
`stage_two`/`stage_three` are proved for the quotient **rings**
`A₃ ⧸ Ideal.span {…}` with their canonical module structures. The
missing piece is a bridge lemma identifying the
`QuotSMulTop`-iterates of `A₃` (as a module over itself) with these
quotient rings as modules, compatibly with the images of `C p₂` and
`p₃`; no such identification exists in Mathlib 56a00585
(`QuotSMulTop` API: Mathlib/RingTheory/QuotSMulTop.lean and
Mathlib/RingTheory/Regular/*; the only quotient bridge is
`isSMulRegular_quotient_iff_mem_of_smul_mem`, which this lane's
membership forms are shaped to feed). Additionally the assembled
`IsRegular` structure carries a properness field
(`top_ne_smul : (Ideal.ofList rs) • ⊤ ≠ ⊤`), i.e. `1 ∉ (f₁, f₂, f₃)`,
which for the seed presentations is the statement that the three
equations have a common zero — true for the seed families (their
defining points) but not derivable from monicity alone, and not
formalized here because the seed equations themselves have no Lean
model yet (O4).

(O2) **Globalization of the dimension conclusion.** Mathlib gives
the dimension identity only for Noetherian local rings. The
classical step "every component of the seed scheme has dimension 2"
needs: the regular sequence in the global graded ring, finite
freeness over the free-variable ring (hence flatness), and flat
going-down to conclude every minimal prime contracts to zero
(Stacks 00HS route). Mathlib 56a00585 has the ingredients in
isolation (flat going-down in Mathlib/RingTheory/RingHom/Flat.lean
and Mathlib/RingTheory/Ideal/GoingDown.lean) but no lemma composing
them into equidimensionality of the global quotient, and no lemma
transporting `IsRegular` along the flat localization maps
`R → R_𝔪` (`isWeaklyRegular_map_algebraMap_iff` transports only
under ring-isomorphism-strength hypotheses). The global statement
therefore remains unproved formally.

(O3) **Cohen–Macaulay and "no embedded components" are not
statable.** Mathlib 56a00585 contains no Cohen–Macaulay definition
(grep over the full Mathlib tree: zero hits for `CohenMacaulay`;
likewise no `CompleteIntersection` and no regular-immersion API;
`Chern` occurs only in probability). Claim (C3)'s second half and
the §2 normal-bundle sequence of (C5) therefore cannot even be
stated in current Mathlib; only their finite arithmetic outputs
(the `c₂` numbers and primitive squares) are formalized, in
`lean/HodgePurity.lean`. This is a Mathlib gap, not a gap in the
classical argument.

(O4) **The seed equations and the Fermat containment identity have
no Lean model.** (C1)'s identity `F = Σ f_j g_j` is an identity in
the explicit 12-component coefficient ring of
`src/cycle_certificates.py`; no Lean development of that ring or of
the three presentations exists in the tree, so (C1) is an input to
this formalization, not a part of it. The triangular theorems above
are proved for abstract monic `p₁, p₂, p₃`, which is exactly the
generality the classical purity argument uses.

## Recovery note (Dec 31, 2026, recovery lane, same work_id)

The first attempt at this lane ended without a final report; its
outcome was unknown, not failed. Recovery by effect found: the
claims ledger (this document's draft), four Lean modules and a
compile driver staged on the recurrence share (`purity-20261231/`),
and three compile rounds (probe, r2, r3). Round r3 receipts:
`HodgePurityMonic.lean` rc 0 and `HodgePurityCodimension.lean` rc 0
on prod3; `HodgePuritySequence.lean` rc 1 on a single infrastructure
error (the driver's LEAN_PATH carried the host path of the build
directory where the container path `/work/build` was required, so
the module could not resolve its import of `HodgePurityMonic`);
`HodgePurity.lean` rc 1 with genuine errors (it imported only
`Std.Tactic`, so `norm_num` was unavailable, the `TriangularMonic`
`decide` proofs could not synthesize a `Decidable` instance for the
non-reducible definition, and one `Nat.mul_ne_zero` term was
malformed). Nothing had landed in the tree at recovery
time and no STATE pointer for this work_id existed then. (A STATE.md
pointer for this work_id was subsequently recorded exactly once, by
the session that verified the landed files in the tree; the recovery
lane confirmed the count is exactly one and did not duplicate it.) The recovery lane fixed the driver path, applied minimal
statement-preserving repairs (in `HodgePurity.lean`: Mathlib
`norm_num` import; `TriangularMonic` marked `abbrev` so `decide`
can synthesize the instance; the `remainderCount_pos` closing term
replaced by `Nat.mul_pos`; one `List.mem_cons_self` application
updated to the current implicit-argument form. In
`HodgePuritySequence.lean`: the `coeff_mul_top` side goals repaired
—the `Finset.sum_eq_single` membership and non-membership hypotheses
were used in swapped roles, and its third side goal is closed by
`absurd` against the rfl membership; the `eraseLead` subtraction
step now goes through `eq_sub_of_add_eq`; one `Ideal.mul_mem_left`
application no longer passes the ideal explicitly, matching the
current Mathlib signature; the peel step's coefficient sum is closed
by `Ideal.sum_mem`, not `Finset.sum_eq_zero`; two membership
rewrites in `mem_span_C_iff` / `stage_three` corrected
(`Ideal.mul_mem_right` for the left-factor membership, and the
engine lemma applied at the coefficient index)), recompiled all
four modules on prod3 (the three independent modules in parallel
after their common dependency), and ran full axiom audits. The
receipts below are the recovery rounds'. A parallel finite-layer
draft module prepared by the recovery lane itself
(`HodgeCyclePurity.lean`: monic remainder existence/uniqueness plus
the same seed arithmetic in weaker form) was stood down without
landing, in favour of the first attempt's deeper modules; it is
preserved in the staging area only.

## Receipts

All compiles and audits on prod3 (`tbi-production-3`), podman image
`wst-lean:v4.35.0` (Lean 4.35.0, Mathlib 56a00585), staging area
`purity-20261231/` on the recurrence share. Every module: compile
rc 0; audit rc 0; every declaration's axiom set is a subset of
{propext, Classical.choice, Quot.sound}; `sorryAx` absent in all
four modules. Deprecation warnings only (`if_pos`/`if_neg` names) in
HodgePuritySequence; no errors.

* `lean/HodgePurity.lean` — 11,832 B, sha256
  `84caec57dfd1a2a343a9c9069f013091d71cfa53748462e55243fa97a28607c2`.
  Compile log sha `2a411d0c2a2b1fba…` (the module carries in-file
  `#print axioms` for all 25 audited declarations); external audit
  log sha `c588475f93b484f8d…`. Axiom-free declarations include the
  three `*_triangularMonic`, `remainderCount_pos`, the three rank
  theorems and the Hilbert-numerator theorems; the rest depend only
  on propext, or on the full standard set (primitive squares).
* `lean/HodgePurityMonic.lean` — 3,416 B, sha256
  `7723e860073880187292e9d3f202c5ea93891bda144cb2dbf9721b1a15eec0a7`.
  Compile log sha `93ff7811a209e2a8…` (empty log, rc 0); audit log
  sha `5b07f6d99dabe6c84…`. `isSMulRegular_of_mul_injective` is
  axiom-free; the other three declarations carry the standard set.
* `lean/HodgePuritySequence.lean` — 12,173 B, sha256
  `e134ef9bb7937016b7629f3602488ec88a9500f30943dcea70a2337f83241871`.
  Compile log sha `7f410c0adaca8a79…`; audit log sha
  `4aec26484ebf6350eb…`. All seven declarations (including
  `coeff_mul_top`, `Monic.coeff_mem_of_mul_coeff_mem`,
  `stage_one`, `stage_two`, `stage_three`) carry exactly the
  standard axiom set.
* `lean/HodgePurityCodimension.lean` — 2,243 B, sha256
  `2b33fc257ec0a252c98ae453d3cc929dbee50b93416954bf101822c3213e3ab9`.
  Compile log sha `93ff7811a209e2a8…` (empty log, rc 0); audit log
  sha `f2dcd19e40d4b03a6f…`. `codimension_identity` carries exactly
  the standard axiom set.


## Honest distance statement

The purity obligation splits into a finite part and a scheme part.
The finite part (degrees, Hilbert numerators, `c₂` coefficients,
self-intersections, primitive squares) is fully formalized and
kernel-audited. The scheme part's algebraic core — monic
nonzerodivisors and the three triangular regularity steps over an
arbitrary commutative base — is fully formalized and
kernel-audited, as is the local codimension identity. What remains
is: (O1) a `QuotSMulTop`-vs-quotient-ring bridge plus a properness
witness, both blocked on the absence of a Lean model of the seed
presentations (O4); (O2) the local-to-global dimension passage,
which needs a going-down composition Mathlib does not have; and
(O3) Cohen–Macaulayness and the normal-bundle cross-check as
scheme statements, which are not expressible in Mathlib 56a00585 at
all. The classical proof itself is complete and verified; the
remaining distance is Mathlib surface area, itemized above — not an
open mathematical step.
