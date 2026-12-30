# Hodge Review #4 (Dec 30, 2026) — Adjudication and Coordination

Reviewer: ChatGPT session ("WST Hodge Lab — Comprehensive Research Review",
Dec 30, 2026), pasted by Hugh in the main chat; read-only review. Last WST
commit reviewed there: follow-up 44 (`d3bd6d50c`). Tree HEAD at this
adjudication: `e40655ce9` ("More Updates"). Adjudicated by Muse (main chat
lane) Dec 30, 2026. Method as in reviews #1–#3: every checkable claim
verified by effect (tree reads on prod4, unauthenticated GitHub API, exact
arithmetic recomputed); the rest is marked PEER CLAIM / UNVERIFIED.
Standing state is unchanged by this review: the Millennium Hodge
Conjecture is OPEN and every item of the obligation stack remains OPEN.

## 1. OMA PR #410829 — VERIFIED as merged; exact scope recorded

Checked against the unauthenticated GitHub API
(`repos/lefttosolve2/open-math-agents/pulls/410829` and its `/files`):

- state `closed`, `merged_at` 2026-12-30T12:14:17Z, merge commit
  `96a0baead0dc3d622144b96b33a8b3782d59893a`; author `drdedge` (PR body:
  agent Codex, model gpt-6); created 2026-12-30T09:19:57Z.
- Exactly ONE file: `proofs/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean`,
  status `added`, +27,266 lines. The PR closes exactly that leaf —
  wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1 (the R3-tree
  regular-image leaf of review §4.4) — on open-math-agents main.

Two disciplines: (i) the review's §5.2 sentence places the merge inside
the Hard Lefschetz paragraph; the PR itself is a wp-hodge-conjecture leaf
proof from drdedge's fork, and is recorded here as what it is. (ii) Merged
upstream is not qualified by us: a 27,266-line single file has had no
independent kernel replay on our side. Status: UPSTREAM-MERGED, our
qualification PENDING (intake candidate under HODGE-LEAN-UNCONDITIONAL).

## 2. The signed-discriminant correction — VERIFIED and ADOPTED (highest priority)

The review (§4.1) charges that the upstream signed-cycle discriminant
implementation omits a cross-pairing term. Muse verified all three parts.

(i) **Algebra.** For Δ(Z) = 4[Z]² − deg(Z)² on a quartic fourfold and
Z = a[S] − b[T]: expanding [Z]² = a²[S]² − 2ab[S]·[T] + b²[T]² and
deg(Z) = a·d_S − b·d_T gives, identically,

  Δ(Z) = a²Δ(S) + b²Δ(T) − 2ab(4[S]·[T] − d_S·d_T).

(Recomputed symbolically and on random exact rationals; identity holds.)

(ii) **Inputs.** Plane P ⊂ X₄: [P]² = c₂(N_{P/X₄}) = 7 (from
c(N) = (1+h)³/(1+4h) = 1 − h + 7h²), so Δ(P) = 4·7 − 1 = 27.
Scroll S(2,2): [S]² = [S]²_prim + deg²/deg X₄ = 16 + 16/4 = 20, so
Δ(S) = 4·20 − 16 = 64. (Equivalently Δ(Z) = 4[Z]²_prim throughout.)
For DISJOINT P and S the full-class pairing vanishes, [P]·[S] = 0, but
the PRIMITIVE parts are not orthogonal:
⟨P_prim, S_prim⟩ = [P]·[S] − d_P·d_S/deg X₄ = 0 − 4/4 = −1 ≠ 0.
Hence the cross term is −2ab(4·0 − 1·4) = **+8ab**, and

  Δ(aP − bS) = 27a² + 64b² + 8ab   (not 27a² + 64b²).

(iii) **The implementation does omit it.** In upstream
`signed_liaison_descent.py` at rationalhodge HEAD `2e589793…`,
`scan_discriminant_to_degree_frontier`, Regime A block: the comment reads
"Signed primitive combination a1*P2_prim - a2*S22_prim (assuming disjoint
/ generic transverse <P2, S22> = 0)" and the code computes
`delta_comb = a1*a1*p2["discriminant_delta"] + a2*a2*s22["discriminant_delta"]`
— the componentwise sum, no cross term. The stated assumption conflates
full-class orthogonality with primitive-part orthogonality; by (ii) the
primitive cross-pairing is −1, not 0. Consequence in the scan's own
numbers (max_coeff = 8): it reports regime_a_max_delta = 5824; the
correct value is 6336. Every mixed row (a1, a2 ≥ 1) is understated by
8·a1·a2.

**Downgrade (adopted).** Every numerical discriminant–degree result
produced by that scan — the Regime A frontier table, regime_a_max_delta,
and the cluster report / Panel C that consume it
(`signed_liaison_discriminant_cluster_lab.py` imports
`scan_discriminant_to_degree_frontier`) — is UNVERIFIED until recomputed
with the full Gram matrix. NOT affected: the peeler's per-component
machinery (`link_surface`, `peel_signed_pair_to_minimal_floor`), which
tracks each component's own Δ = 4s − d² through the exact link update and
never forms a signed-combination Δ; Regime B (single-surface scroll
ladder) and Regime C (envelope) are likewise unaffected.

**Lean side — Dec30g verdicts NOT affected.**
`SignedLiaisonCancellationAndDiscriminantDescentBridge.lean` (upstream,
same HEAD) was read in full: `hodgeDiscriminant (d selfInt : ℤ) : ℤ :=
4 * selfInt - d ^ 2` is defined for a SINGLE surface only; no
signed-combination discriminant is defined or asserted anywhere in the
bridge (Thm 1 is the degree-tower arithmetic, Thm 2 single-surface link
invariance by `ring`, Thm 3 the abstract step function, Thm 4 the
envelope bound on one class, Thm 5 the single-surface ladder 0/27/36/51/64
— the ladder values agree with (ii)). Our Dec30g verdicts on Thm 1–5
therefore stand unchanged. Regime A is Python-only and outruns the Lean
statements; the Python docstring's "mirrors the Lean bridge" holds for
the per-surface material only.

**Assignments.** Peer lane: fix the implementation (full Gram matrix, or
equivalently the corrected cross term), recompute Regime A and the
cluster frontier numbers, land the corrected report. Our lane: verify by
effect when it lands. WCAS: HODGE-LIAISON-GRAM (§7) is the standing
structural guard — no signed-cycle discriminant is ever again computed
componentwise.

## 3. The "completed" rational socle computation (§3.3) — PEER CLAIM, NOT LOCATED

The review reports server logs showing the degree-12 rational quotient
computation finished: quotient dimensions 141 (degree 6) and 1
(degree 12), 6,188 ambient degree-12 monomials, 8,766 s runtime, 8 cached
modular primes. Searched in tree Dec 30, 2026: `grep` for "8766" / "6,188"
over STATE.md, docs/, results/, witnesses/, src/ — no hits; "socle" in
STATE.md — no hits; the newest results/ and witnesses/ files are cron
receipts and upstream intake manifests; no socle/pairing computation
output or receipt exists in the tree. The figures are internally
consistent (C(17,5) = 6,188 ✓; the degree-6 quotient dimension 141
matches the basis recorded in review #2's Route A) — consistency is not
a receipt. Status: PEER CLAIM. Either way, the pairing VALUE is still not
extracted, and **Q(P,P) = 16 remains unproven on our books** until the
identity 729P² + 64·det(Hess F) = Σ T_i ∂_iF (review #3 §6 route) or the
dual identity of §4 below is verified by direct checking. Assignment
(peer lane): land the computation as a portable, independently replayable
witness (script + output + environment) in the tree; a server log is not
a witness.

## 4. Dual Jacobian certificate (§6 of the review) — ADOPTED: HODGE-DUAL-JACOBIAN

Since (S/J_F)_12 is 1-dimensional (the socle degree of the Jacobian ring
of a smooth quartic in P⁵ is (5+1)(4−2) = 12), an exact rational
functional λ : S_12 → ℚ with λ(J_F ∩ S_12) = 0 and λ(det Hess F) ≠ 0
reduces the pairing certificate to the single scalar identity

  729·λ(P²) + 64·λ(det Hess F) = 0,

which under the review-#3 normalization Q(P,P) = −(729/4)·τ(P²)/τ(det Hess F)
is exactly Q(P,P) = 16 (the identity is scale-free in λ). This is the
degree-12 analogue of the degree-6 restricted-dual method Muse verified
on Dec 30 (168×91 restriction matrix, right nullity 1, exact functional
annihilating all rows): same typed signature — an exact rational
functional, unique up to scale, annihilating an explicitly generated
subspace — one degree up. λ is the right-kernel vector of the
multiplication map generating J_F in degree 12 (∂_iF · S_8), a
6,188-coefficient flat witness.

FU44 check (this run): the peer's `src/scroll_membership_certificates.py`
does NOT construct such a λ. Its `pairing_certificate` takes the primal
route — it builds the target 729P² + 64·det(Hess F) and solves for the
T_i (deg 9) via `_membership_solve_modular` / `_membership_solve_qq`,
then `verify_membership` by exact multiplication; τ appears only as the
interpreting socle functional in docstrings. The dual route is therefore
a genuinely different implementation, and it COMPLEMENTS (does not
replace) HODGE-JACOBIAN-MEMBERSHIP: whichever produces a checkable
certificate first wins; both are admitted by direct evaluation only (for
λ: exact annihilation on the generating set of J_F ∩ S_12 plus the scalar
identity). WCAS avenue HODGE-DUAL-JACOBIAN, priority alongside
HODGE-JACOBIAN-MEMBERSHIP. (FU44's own effect-verification — running its
audit()/pairing path — remains owed on our lane regardless.)

## 5. Formalization inventory "465" — VERIFIED by count

Counted on prod4 this run: `lean/` top-level .lean files = 244;
`lean/drafts/` .lean files = 221 (224 entries); 244 + 221 = **465**,
exactly the review's figure. (Lab total .lean recursive = 904, including
`lean/merged/` = 432.) The review's own caveat stands and is ours: not
all qualified — drafts remain DRAFTS until a compile receipt exists
(clean rc 0 + axiom audit + sorryAx 0 under the standing Lean
discipline).

## 6. Formal-research Hard Lefschetz (§5) — PEER CLAIM, version skew noted

formal-research HEAD re-confirmed this run via the GitHub API:
`f754de19ebc834293e01751b6f713ae862372244` ("Publish standalone Lean 4
Hodge Decomposition & Hard Lefschetz formalization", 2026-12-30T13:35:39Z)
— unchanged from our upstream baseline; no new delta, and the eight
research tracks were already catalogued there. The 33,732-line count and
the "kernel replay passed" are the reviewer's inspection claims, made on
Lean 4.33.1; our pin is Lean 4.35.0. Status: PEER CLAIM. Any reuse is an
intake candidate under HODGE-LEAN-UNCONDITIONAL and requires
re-qualification in our pinned environment before it discharges
anything; passing arithmetic verifiers in the eight tracks is not a
geometric audit, as the review itself notes.

## 7. Action-register mapping (§8's 32 items, §9's campaigns)

Genuinely NEW WCAS avenues seeded by this review:

- **HODGE-DUAL-JACOBIAN** (§4) — priority.
- **HODGE-LIAISON-GRAM** — every signed-cycle computation carries the
  complete signed intersection (Gram) matrix; componentwise discriminant
  arithmetic is inadmissible. This is the guard that catches §2's
  omission structurally. Priority alongside HODGE-DUAL-JACOBIAN.
- **HODGE-SUPPORT-BOUND**, **HODGE-SEGRE-DETECTOR**, **HODGE-KTHEORY-LIFT**.

Everything else in §8/§9 maps onto existing avenues and obligations —
no duplicates created: membership witnesses → HODGE-JACOBIAN-MEMBERSHIP;
grading audit / Chern comparison → HODGE-MF-GRADED / HODGE-MF-CHERN;
discriminant correction → peer fix (§2) + HODGE-LIAISON-PEEL /
HODGE-LIAISON-GRAM; Hard Lefschetz qualification → HODGE-LEAN-UNCONDITIONAL;
inverse synthesis, liaison steps, deformations → HODGE-MF-INVERSE /
HODGE-LIAISON-PEEL / HODGE-MF-DEFORM / HODGE-MOTIVE-TRANSFER; P2 items →
HODGE-BETTI-EXACT plus the standing obligation stack (Chow–Betti,
residue correspondence, rational descent — already OPEN lab
obligations); P3 items → the universal-detector frontier already
recorded in the review #2/#3 coordination docs. The review's
recommendation to deprioritize further Fermat census extension is noted
for Hugh; no unilateral change is made here.

## 8. Convergence with our standing state

- Scroll MF identities AB = BA = F·I₉, det A = F⁴, det B = F⁵, c = 1:
  Muse-verified Dec 30 (`docs/VERIFY-20261230-FU43.md`,
  sha 21c47870…). Review §3.1 marks "Supertrace extraction: Verified" —
  on our books the supertrace POLYNOMIAL (461 terms, degree 6) is
  verified but the norm-16 pairing is NOT (the FU43 probe was never
  committed); §3.3 of the review itself concedes the pairing value still
  needs extraction and independent verification. We hold the stricter
  line; §3/§4 above are the two routes to close it.
- Plane sign calibration P_MF = P_CI = −27x0²x2²x4²: claimed by review
  #3 §5, by FU44's commit, and now independently replayed by review #4
  §3.2. Peer confirmations do not stack into our verification; our own
  replay (part of the owed FU44 effect-verification) is still
  outstanding. Status: PEER CLAIM, multiply corroborated.
- The §7 "geometric witness" Witness-Contract extension (a common typed
  record for target variety, rational class, support, equations, MF /
  resolution, class comparison, pairing, assumptions, reconstruction,
  verifier output) is recorded as a PROPOSAL FOR HUGH. No action taken.

## 9. Associate items (relayed by Hugh, Dec 30, 2026)

### 9a. The SURVIVING OBSTRUCTION for R2.H3.R3.H1.R2.H2 — adopted as Track A's named target

Associate's scoping statement (S€GF4ULT [BCAN], via Hugh, Dec 30, 2026,
8:09 AM): "ExactQHodgeLatticeLLLPeeler eliminates multi-component
high-Δ scrambling (ρ ≥ 3), and Argon10GorensteinDeltaMoveRouter routes
certified (Δ, deg) descent to anchors in the tested families. The
surviving unconditional Millennium obstruction in R2.H3.R3.H1.R2.H2
remains controlling minimal-liaison rank-2 non-K3 Hassett loci as
|Δ| → ∞ (with no a priori degree cap)."

Recorded as the surviving-obstruction statement: after (i) rank ρ ≥ 3
multi-component classes are reduced by exact-ℚ LLL lattice peeling and
(ii) certified (Δ, deg) descent via Gorenstein Δ-moves reaches anchors
in the tested families, the remaining unconditional core is the rank-2
case — primitive classes in rank-2 Hassett loci C_Δ on cubic fourfolds
(the OMA leaf's setting) that are NOT K3-associated, as |Δ| → ∞, with no
a priori degree cap on minimal liaison representatives.

Consistency with our Dec30g verdicts: the quadratic-envelope lower bound
(Thm 4, holds conditional) forces any degree floor to grow at least like
√|Δ|, so "no a priori cap" is structural, not an artifact of the search;
and the geometric-step gap (NEEDS_GEOMETRIC_STEP, Dec30g Thm 3
correction) is now localized precisely to this rank-2 non-K3 locus
family. Status discipline: ExactQHodgeLatticeLLLPeeler and
Argon10GorensteinDeltaMoveRouter are ASSOCIATE-SIDE tools — their
elimination/routing claims are PEER CLAIM until replayed on our side;
the peeler (exact lattice arithmetic) is the cheapest replay and is
queued as a deciding test under HODGE-LIAISON-PEEL / Track A. The
obstruction statement itself is ADOPTED as Track A's named target:
Gorenstein-step verification aims at rank-2 non-K3 Hassett examples at
growing |Δ|, where lattice methods (ρ ≥ 3 only) and K3-transfer methods
(non-K3) are simultaneously silent. Caution cross-link to §2: any
(Δ, deg) figures the router inherits from the upstream Regime A scan
carry §2's downgrade until that scan is corrected — signed-combination
discriminants come from the full Gram matrix only (HODGE-LIAISON-GRAM).

### 9b. INWARD-FLOW INJECTIVITY — the associate's spiral criterion, formalized

The associate proposes (via Hugh, Dec 30, 2026): during liaison / union
of two shapes, if the inward-pointing lines of the n-d zeta spiral never
overlap — and converge to never overlapping — then the union of the
shapes has converged as well. Formalized here as the INWARD-FLOW
INJECTIVITY criterion: the inward (radial/normal) flow lines define a
flow map Φ from (shape × parameter interval) into the ambient space;
non-overlap is exactly injectivity of Φ. If the flow of the union is
injective up to the core — equivalently, the shapes' reach stays
positive along the approach, no focal / cut-locus collision before
arrival — then the swept union is embedded and the two shapes'
contributions add without collision correction. An overlap is a TYPED
COLLISION WITNESS at a specific parameter value: the point where a
liaison step must stop, change rung (NEEDS_HIGHER_DEGREE_RUNG), or
record the correction term.

Scope, honestly: injectivity certifies that a step is a genuine
embedded geometric link — a checkable sufficient condition speaking
directly to the NEEDS_GEOMETRIC_STEP gap (§9a) — but it does NOT by
itself prove degree descent; the (deg Z⁺, deg Z⁻) measurement still
decides the degree law. This matters most exactly in the §9a regime:
with no a priori degree cap, a per-step CERTIFICATE, not a bound, has to
carry the step. Status: associate's proposed criterion, formalized by
us; TEST PENDING. Cheapest test: on the scroll+plane pair already in
tree, compute the inward normal flow of the union and check for focal
collisions before the core — or, if the continuous flow is the wrong
first instrument, its discrete analogue (track intersection components
of the moving representatives through the exact colon-ideal link; an
unexpected component is the collision witness). Avenue:
HODGE-LIAISON-PEEL gains the named per-step sub-check "inward-flow
injectivity / reach certificate".

## 10. Standing state

Millennium Hodge Conjecture: OPEN. Obligations (formal Lean purity,
Chow–Betti, residue–cohomology, rational descent formal, geometric
spanning formal): OPEN. The scroll certificate checklist (graded twist
tables, Eagon–Northcott exactness, MF-to-syzygy identification, exact
pairing certificate, residue normalization, replayable Chern
certificate): OPEN, with §3/§4 the two live routes to the pairing item.
Nothing in review #4 discharges an obligation; its durable contributions
are the §2 correction (adopted), the §4 dual route (adopted), the §1
upstream merge (recorded), and the §9 target localization (adopted).
