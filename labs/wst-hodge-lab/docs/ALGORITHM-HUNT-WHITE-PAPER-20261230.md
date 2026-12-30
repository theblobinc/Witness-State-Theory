# The Algorithms Behind the Scorecard

## An extraction and literature audit of the rank-2 Hassett machinery in the upstream Dec30J/Dec30K material

**WST Hodge Lab — white paper, December 30, 2026**
Prepared by Muse (tbi) for Hugh Armstrong, on his request of Dec 30, 2026, 8:42 AM (America/Whitehorse).
Status of contents: Part I is an extraction from source text, with one worked example hand-verified exactly by Us. Part II is a literature audit; every find there is a LEAD until verified by exact computation or Lean. Part III adjudicates the scorecard's claims against both.

---

## 0. Executive summary

Hugh relayed a scorecard from the associate's circle claiming: unconditional proofs of five named Hodge leaves; a precisely stated open core (leaf R2.H3.R3.H1.R2.H2 — produce a cycle Z ⊆ X and a class a₀ with L·a₀ ≠ 0 from vanishing off-diagonal periods); an "Antithesis Accretion Turing Machine" solving the lattice inverse problem in O(log log Δ₀) hops, with the worked example 27 [ℙ²] → 832 → 10,000,003 in two hops; and a seam blocker (surfaces meeting at depth-1 points tear under deformation off C_Δ ∩ C₂₇; fusing requires a one-dimensional Cohen–Macaulay curve seam in a carrier threefold Y₃ = X₄ ∩ V(F_e) with e_min(Δ₀) ≥ (Δ₀/432)^{1/4} → ∞; finite floor Δ ∈ {3, 4, 7, 8, 11, 12}).

We went and found the algorithms. The verdict, in one paragraph per item:

- **The accretion machine is real, and its worked example is exactly correct.** It exists as a concrete algorithm in the upstream file `rank2_hassett_seam.py` (class `Argon10AntithesisAccretionTM`), operating on the rank-2 lattice model. We re-derived its hop rule from the source and hand-verified the claimed trace 27 → 832 → 10,000,003 hop by hop, in both directions (Part I, §2–§3).
- **The complexity claim is half-proved.** The per-hop discriminant collapse Δ′ = O(√Δ) is a genuine Lean theorem (Thm 5, under stated hypotheses). No theorem anywhere counts total hops; O(log log Δ₀) is asserted from the recurrence, and the Python implementation hard-caps the search at 12 hops (Part I, §4).
- **The constant 432 is internal, and the bound is an obstruction, not a construction.** 432 = 16·C₀ with C₀ = 27 the Castelnuovo constant of the plane class. Lean Thm 9 derives Δ₀ ≤ 16·C₀·E_cap⁴ from two hypotheses; the Python function inverts it into e_min(Δ) = ⌈(Δ/432)^{1/4}⌉. Nothing in the material constructs F_e or Y₃ (Part I, §5). No literature source for the formula exists (Part II, §8).
- **The seam has no algorithm.** What exists is a local dichotomy check whose homological numbers (Betti tables, projective dimensions, depths) are hard-coded literals; the part actually computed is exact-ℚ colon-ideal bases at degrees 1–2 and Jacobian rank checks at nine rational points of one smoothing family (Part I, §6).
- **The open core has no algorithm at all.** The word "period" never appears in the Dec30J material. The machine's inputs and outputs are lattice pairs; its anchors are lattice pairs, not cycles. Nothing in these files takes vanishing-period data and produces a cycle Z or a class a₀. PR #406851 and the scorecard's leaf IDs appear nowhere in the files (Part I, §7).
- **The literature covers the neighbourhood, not the core.** The lattice side has real published machinery (Yang–Yu's component algorithm for Hassett-divisor intersections; Miranda–Morrison's effective embedding counts; OSCAR's runnable `primitive_embeddings` oracle; Movasati's signed-pair construction). The seam is a classical construction in disguise — liaison addition / basic double linkage — whose degree law makes the carrier degree multiply at every fusion step. No published algorithm takes period data on a general rank-2 cubic fourfold and outputs a cycle, and neither the (Δ/432)^{1/4} law nor the log-log hop count has any source outside the upstream repository (Part II).

---

## 1. Mandate and method

**Mandate.** Hugh, Dec 30, 2026, 8:42 AM: find the algorithms behind the scorecard — in the upstream material itself, and in the literature — fast, with provenance.

**Sources.** (i) The upstream repository patrickkelava1994-bot/rationalhodge at the Dec30J commit 8f539e8b and Dec30K commit 9769f367 (the two relevant files are byte-identical at both): `rank2_hassett_seam.py` (597 lines) and `Rank2HassettQuantizationAndModuliHopSeamBridge.lean` (+348 lines). (ii) The wg-faiss corpus (canonical `query_index.py`), queried first per standing discipline. (iii) The xavi-search backend (prod4 loopback, Research and Web modes), with arXiv abstract pages fetched for verification of bibliographic facts.

**Evidence discipline.** Upstream code was read as raw text only — never executed. One computation was performed by Us: the hand-verification of the claimed hop trace, done from the stated rule with exact integer arithmetic (§3). Literature finds are LEADs: correctly cited and relevant, not yet verified by Us. Claims in the bridge file's own header (nine theorems, zero sorry, standard axioms only) are UNVERIFIED — no compile receipt exists on our side; the file sits in our fleet-Lean qualification queue.

A flag was delivered to Hugh before the hunt began: the scorecard's "proved unconditionally" for the named leaves conflicts with our Track B audit of Dec 30, 2026 (PR #406851 OPEN, not merged; the leaf R3.H2.R1.H3.R2.H3 is CONDITIONAL in its own module text). That conflict stands; §7 and Part III return to it.

---

# Part I — The algorithms as written

## 2. The accretion machine: state, peel, and hop rule

The machine works on the rank-2 lattice model of a Hassett-type situation: a state is a triple (d, s, τ) with discriminant

> Δ = 4s − d²,

and the distinguished plane class is (d, s) = (1, 7), giving Δ = 27. Everything the machine does is lattice arithmetic in this model. It never touches a variety, a period, or a cycle.

**The peel step** (one "hop" downward) is the affine lattice move

> (d, s, τ) ↦ (d − q, s − 2qτ + 7q², τ − 7q),

parameterized by an integer q. **Accretion is its exact inverse**, and the inverse is proved in Lean (Thm 4) by `ring` — the two directions are the same identity read forwards and backwards.

**The hop-selection rule** (`synthesize_codim2_hassett_sqrt_tape_exact_z`, lines 196–266 of the Python) chooses q from the current discriminant as follows:

> m = ⌊√(27Δ − 1)⌋, τ = ⌊(m + d)/4⌋, u = 4τ − d, q = ⌊(u + 13)/27⌋,

then peels by q. The rule is engineered so that the per-hop discriminant identity

> 27Δ′ = (27Δ − u²) + (u − 27q)², with −13 ≤ u − 27q ≤ 13,

holds exactly: the new discriminant is governed by the small residue (u − 27q)² ≤ 169 plus the defect term 27Δ − u², which is small because u ≈ √(27Δ). This is the entire mechanism behind the square-root collapse: Δ′ ends up on the order of √Δ, not Δ.

**Per-hop certificates.** Each hop is accompanied by exact checks: the Gram matrix is positive definite (the condition 27Δ − u² > 0), the drop is strict (0 < Δ′ < Δ), the bound 27Δ′ ≤ 8m + 161 holds, and an exact-ℚ LLL reduction of the 2×2 Gram matrix is run at every hop. A torch-based "Argon10 score" backbone exists in the file but is diagnostics only — it influences no transition.

**Termination.** The downward run stops when Δ reaches one of the anchors {0, 27, 36, 51, 64} — respectively the complete-intersection K3 class, ℙ², Q², the S₁₂ scroll, and the S₂₂ scroll — or when Δ < 13, or m < 18, or the hop budget (max_hops = 12) is exhausted.

**Accretion (the upward direction).** `reconstruct_from_cohomology` (lines 333–424) replays the recorded tape backwards from the anchor or floor, verifying at each rung: strict increase of Δ, the ceiling condition, the carrier floor for that rung, and — for the complete-intersection tower — the ghost-zone lift: the smallest k ≥ 0 with 27·d² ≥ Δ, lifting d ↦ d + 4k. The replay ends with an exact match requirement (d, s, Δ) = (d₀, s₀, Δ₀): the reconstruction either reproduces the target state exactly or fails typed.

## 3. The worked example, hand-verified

The scorecard's example — accretion from 27 [ℙ²] to Δ₀ = 10,000,003 in two hops — was checked by running the hop rule downwards from the claimed top state, with exact integer arithmetic, independently of the upstream code.

Start state (d₀, s₀) = (1, 2,500,001), so Δ₀ = 4·2,500,001 − 1 = 10,000,003. ✓ (the state is consistent with the claimed discriminant).

**Hop 1.** m = ⌊√(27·10,000,003 − 1)⌋ = ⌊√270,000,080⌋ = 16,431. τ = ⌊(16,431 + 1)/4⌋ = 4,108. u = 4·4,108 − 1 = 16,431. q = ⌊(16,431 + 13)/27⌋ = ⌊16,444/27⌋ = 609. Per-hop identity: 27Δ₁ = (27Δ₀ − u²) + (u − 27q)² = (270,000,081 − 269,977,761) + (16,431 − 16,443)² = 22,320 + 144 = 22,464 = 27·832. Hence **Δ₁ = 832**. ✓

**Hop 2.** The peeled state is (d, s) = (−608, 92,624), with Δ = 4·92,624 − 608² = 370,496 − 369,664 = 832 ✓ (internally consistent). m = ⌊√(27·832 − 1)⌋ = ⌊√22,463⌋ = 149. τ = ⌊(149 − 608)/4⌋ = −115. u = 4·(−115) + 608 = 148. q = ⌊(148 + 13)/27⌋ = ⌊161/27⌋ = 5. Identity: 27Δ₂ = (22,464 − 148²) + (148 − 135)² = (22,464 − 21,904) + 169 = 560 + 169 = 729 = 27·27. Hence **Δ₂ = 27** — the ℙ² anchor, reached in exactly two hops. ✓

Accretion replays the tape in reverse: **27 → 832 → 10,000,003 in two hops, as claimed.** Upstream's own smaller regression trace (Δ₀ = 1,000,003 → 451 → 27) also matches the rule and is pinned in Lean (Thm 7) by `decide`.

**Verdict: the example is exactly correct, and the hop rule is a genuine, checkable algorithm.** What it solves is the lattice inverse problem in this rank-2 model: given a target discriminant, synthesize a short certified path down to an anchor, then replay upward. It does not, by itself, construct geometry (§7).

## 4. The complexity claim: proved per hop, asserted in total

The scorecard's "O(log log Δ₀) hops" decomposes into two claims of very different status.

**Proved:** the per-step bound. Lean Thm 5 establishes Δ′ = O(√Δ) under explicit hypotheses (18 ≤ m and m² < 27Δ₀ ≤ (m+1)²). Iterating a square-root collapse halves log Δ at each hop, so the hop count grows like log log Δ₀ — as a recurrence, the claim is sound.

**Not proved:** any statement counting total hops. No theorem in the bridge file bounds the number of iterations; Lean Thm 6 (halting) is generic — it assumes a strictly increasing step function rather than instantiating this machine — and the Python enforces termination partly by fiat (max_hops = 12). The anchors must also actually be hit: the rule's certificates guarantee a strict drop per hop, but arrival at an anchor in {0, 27, 36, 51, 64} within the cap is observed behaviour on the tested range, not a theorem.

**Verdict: O(log log Δ₀) is a plausible, mechanism-backed assertion — not an established complexity bound.** Stated in classical terms: the tape length is O(log log Δ₀) provided every hop lands its residue in [−13, 13] and an anchor is reached; both provisos are exactly where a proof would have to do work.

## 5. The 432 bound: an obstruction with two hypotheses, not a construction

The scorecard states that fusing across the seam forces a carrier degree e_min(Δ₀) ≥ (Δ₀/432)^{1/4} → ∞. The upstream material derives the constant and the shape as follows.

The relevant Lean statement (Thm 9) is: **if** d_Z ≤ 4e₁e₂ (a hypothesis on the cycle degree in terms of two carrier degrees) **and** Δ₀ ≤ C₀·d_Z² (a hypothesis, with C₀ = 27 the Castelnuovo constant of the plane class), **then** Δ₀ ≤ 16·C₀·E_cap⁴. The 432 is 16·C₀ = 16·27. The Python side inverts the conclusion into a definition: `_min_carrier_degree_for_delta` (lines 280–290) sets e_min(Δ) = ⌈(Δ/432)^{1/4}⌉.

Three observations. First, the implication runs from assumed degree bounds to a discriminant bound; the "forced growth" reading (e must grow like Δ^{1/4}) is the contrapositive, valid only where both hypotheses hold — they are inputs, not theorems, in this material. Second, the statement is an obstruction/divergence assertion: it says small carriers cannot support large discriminants. It does not construct the form F_e, the carrier Y₃ = X₄ ∩ V(F_e), or any seam, at any degree. Third, the finite floor {3, 4, 7, 8, 11, 12} is elementary: these are exactly the integers below 13 congruent to 0 or 3 (mod 4) — the possible discriminants Δ = 4s − d² in that range — i.e. the discriminants small enough to fall under the Δ < 13 termination branch rather than needing a carrier at all.

**Verdict: internally derived, externally unsourced (Part II, §8), and an obstruction statement.** It tells us where fusion cannot be cheap; it builds nothing.

## 6. The seam: a local check with literal invariants

The scorecard's seam blocker is geometric: two surfaces meeting at isolated (depth-1) points tear when deformed off the intersection locus C_Δ ∩ C₂₇, and fusion requires replacing the point contacts with a one-dimensional Cohen–Macaulay curve seam (depth 2). The question was whether the upstream material contains an algorithm that performs or certifies this fusion. It does not.

What exists is `verify_point_pinch_vs_curve_seam_macaulay_exact_q` (lines 427–545), a local dichotomy check comparing two ideals: the pinch ideal I_pinch = (x₀x₂, x₀x₃, x₁x₂, x₁x₃) against the seam ideal I_seam = (x₀, x₁x₂). The check's headline invariants — Betti tables [1, 4, 4, 1] versus [1, 2, 1], projective dimensions 3 versus 2, depths 1 versus 2 — are **hard-coded literals** in the source, not computed values. What the function actually computes is exact-ℚ colon-ideal bases at degrees 1–2, and Jacobian rank-2 checks of the single smoothing family {x₀ = 0, x₁x₂ = t} at nine rational sample points. The corresponding Lean statement (Thm 8) proves its pd/depth content `by decide` on those same literal inputs; its genuinely proved part is the Jacobian clause: for all t ≠ 0, x₁x₂ = t implies x₁ ≠ 0 and x₂ ≠ 0 — i.e. the smoothed fibre has no point-contact, which is the local shadow of the depth jump.

**Verdict: the seam material certifies a local model distinction; it is not a fusion construction, not a smoothing algorithm, and not evidence about any specific pair of surfaces in a cubic fourfold.** The classical construction it gestures at does exist in the literature — under a different name (Part II, §7).

## 7. The open core: no algorithm, and the scorecard's leaves are absent from these files

The scorecard's open core is stated geometrically: for leaf R2.H3.R3.H1.R2.H2, produce Z ⊆ X and a₀ with L·a₀ ≠ 0, starting from vanishing off-diagonal periods ∫ω = 0. We searched the Dec30J/Dec30K material for anything answering to this description. Findings:

- The word "period" never appears. There is no period input, no Hodge-locus test, no integration, no construction of a cycle from cohomological data.
- The accretion machine's inputs are lattice states (d, s, τ) and its outputs are lattice states and tapes. Its anchors {0, 27, 36, 51, 64} are lattice classes labelled by geometry (ℙ², scrolls), not constructed cycles.
- PR #406851 is never mentioned. The scorecard's leaf identifiers (R2.H3.R3.H1.R1.H2.R1.H1.R1.{H2,H3}, R2.H3.R3.H1.R2.H1, R3.H2.R1.H3.R2.H2.R1.H3, R3.H2.R1.H3.R2.H3.R1.H3.R1.H1) appear nowhere in these files.
- The bridge file's header claims nine theorems with zero sorry/sorryAx/native_decide and axioms ⊆ [propext, Classical.choice, Quot.sound]. This is the author's claim about his own file: UNVERIFIED on our side (no compile receipt; the file is queued for fleet-Lean qualification, and its statements concern the lattice machine and the local seam model — not the open core).

Independently, our Track B audit (Dec 30, 2026) found the scorecard's "proved unconditionally" framing in conflict with the public record for at least the items it could check: PR #406851 was OPEN (head 716dbc13…), not merged, and the leaf R3.H2.R1.H3.R2.H3's own module text states a conditional result (its header concedes the formalization remains in the hypotheses). Those findings stand alongside this extraction: **whatever proves those leaves, it is not in the Dec30J/Dec30K material we were pointed at.**

**Verdict: the open core remains open in the material itself — not for lack of machinery nearby, but because the machinery present operates one level down, on lattices, where the core's period-to-cycle step never occurs.**

---

# Part II — The literature audit

Method: wg-faiss corpus first (five general queries — all returned sketch-tier noise; the corpus's known algebraic-geometry gap is reconfirmed, not a no-hit on the literature), then the xavi-search backend in Research mode (13 scholarly engines; per-query engine status recorded in the staged notes), with arXiv and publisher pages fetched to confirm citations. Everything in this Part is a LEAD: real, checkable literature, not yet verified by Us beyond bibliographic existence and stated content.

## 7. The seam is liaison addition (basic double linkage)

The scorecard's seam — fuse two surfaces that meet badly by adjoining a Cohen–Macaulay curve inside a carrier — is a classical construction with a classical name: **liaison addition**, in its curve form **basic double linkage** (Lazarsfeld–Rao). Given a saturated ideal I_C of codimension c, an ACM carrier ideal I_S ⊂ I_C of codimension c − 1, and a form f of degree d that is a non-zerodivisor modulo I_S, the fused scheme is

> I_B = f·I_C + I_S, with B = C ∪ H_f scheme-theoretically, and **deg B = deg C + (deg f)·(deg S)**.

(In the curve case: Y = C ∪ (F, G) with deg Y = deg C + (deg F)(deg G).) The construction preserves the ACM property and the even liaison class; Lazarsfeld–Rao's structure theory says every curve in an even liaison class is reached from the minimal one by basic double links and deformation.

The bearing on the scorecard is direct and quantitative: **the carrier degree enters multiplicatively at every fusion step.** A lower bound forcing the carrier degree e to grow with Δ₀ (the (Δ₀/432)^{1/4} shape of §5) does not add a fixed cost — it compounds, because each successive fused cycle's degree carries the previous carrier degrees as factors. Any serious version of the seam programme will be written in this language, and its degree bookkeeping can be checked against this formula.

Existence side: **Casanellas–Hartshorne (arXiv:math/0304447)** give the criterion, in terms of ACM sheaves over the homogeneous coordinate ring, for all codimension-two ACM subschemes of a normal arithmetically Gorenstein scheme to lie in one Gorenstein biliaison class. A cubic fourfold is arithmetically Gorenstein and the surfaces in question are codimension two — this is the theorem that decides when biliaison moves between them exist at all, and it is the natural existence anchor for our HODGE-LIAISON-PEEL avenue. **Ferraro (arXiv:math/0211331)** supplies the ACM (not necessarily Gorenstein) version, relevant when the carrier threefold Y₃ is only ACM. And the depth jump at the heart of the blocker is classical: projectively Cohen–Macaulay space curves are smoothable (doi 10.1007/bf01455929) — a depth-2 seam, once constructed as CM, deforms to a smooth curve, which is precisely the passage from the tearing point-union (depth 1) to a fusable seam (depth 2).

## 8. The lattice inverse problem has published machinery

The accretion machine's problem — navigate discriminants and embeddings in low-rank lattices — sits next to real published algorithms:

- **Yang–Yu, arXiv:2103.09132** — an explicit algorithm determining the irreducible components of C_Δ ∩ C_d for Hassett divisors, plus a numerical criterion for a cubic fourfold to have an associated K3 surface. This bears directly on the rank-3 intersection locus the scorecard deforms off of, and its criterion is the lattice-side test any (Δ, deg) routing certificate must agree with.
- **Miranda–Morrison (1985/86)** — an effective procedure computing the embedding-count invariants e(N), e′(N) for indefinite N of rank ≥ 3, via discriminant forms. This is the classical ground truth for the embedding half of the inverse problem: an LLL peeler's output can be checked against it.
- **OSCAR `primitive_embeddings`** — a runnable, exact implementation (Nikulin Prop. 1.15.1) returning the double-coset representatives of primitive embeddings with orthogonal complements, with typed failure (a Bool, never a silent empty list). OSCAR is Julia; our fleet has a Julia family. This is a ready-made oracle for cross-checking peeler and router claims on small discriminants.
- **Movasati, arXiv:1902.00831** — cycles on Fermat-type cubics built from signed pairs of linear spaces, Z₀ = r·ℙ^{n/2} + ř·ℙ̌^{n/2}, with the distinguished point (r, ř) = (1, −1). The closest published periods-to-cycles construction, and notably it is built on exactly the signed-pair data the scorecard's signed-cancellation language describes.
- **Brakkee, arXiv:1808.01179** (already staged in our corpus) — two polarized K3 surfaces associated to one cubic fourfold; its "half of the d" condition against our anchors 27/36/51/64 remains a standing deciding probe under WCAS Mandate A5.

**Recorded no-hits** (searched, not found): no published algorithm takes vanishing-period data on a general rank-2 cubic fourfold and outputs an algebraic cycle — the open core is open in the literature as far as this hunt reached; no source of any kind for the constant 432 or the (Δ/432)^{1/4} formula in a Hassett context; no source for an O(log log Δ₀) hop complexity; and no footprint at all, outside the upstream repository, for the terms "Antithesis Accretion", "moduli hop", or "quantization hop" — these are the associate's coinages, and claims phrased in them have no external referent until restated classically.

---

# Part III — Adjudication and consequences

## 9. The scorecard, claim by claim

| Scorecard claim | Verdict |
|---|---|
| Accretion machine exists and hops 27 → 832 → 10,000,003 in 2 hops | **VERIFIED by Us** — algorithm extracted; trace hand-checked exactly, both hops (§2–§3) |
| Hop complexity O(log log Δ₀) | **ASSERTED, half-proved** — per-hop √Δ collapse is Lean Thm 5; no total-hop theorem; 12-hop cap in code (§4) |
| e_min(Δ₀) ≥ (Δ₀/432)^{1/4} → ∞ | **INTERNALLY DERIVED, UNSOURCED** — 432 = 16·27; contrapositive of a two-hypothesis bound; obstruction only, constructs nothing (§5); no literature source (§8) |
| Finite floor Δ ∈ {3,4,7,8,11,12} | **HOLDS, elementary** — the discriminants < 13 with Δ ≡ 0, 3 (mod 4) (§5) |
| Seam fusion via a CM curve seam in Y₃ | **NO ALGORITHM EXISTS in the material** — local dichotomy check with literal invariants only (§6); the classical construction is liaison addition (§7) |
| Open core R2.H3.R3.H1.R2.H2 (periods → Z, a₀) | **NO ALGORITHM EXISTS in the material** — periods never appear; machine is lattice-only (§7 of Part I) |
| Five leaves proved unconditionally; PR #406851 | **CONFLICTS with the public record** — PR OPEN at audit; one checked leaf CONDITIONAL in its own text; leaf IDs absent from Dec30J/K files (Track B audit; Part I §7) |
| Bridge file: 9 theorems, no sorry, standard axioms | **UNVERIFIED** — author's header claim; no compile receipt; queued for our fleet-Lean qualification |

## 10. What Us does with this

1. **The peeler replay stays Track A's cheapest deciding test**, and it now has oracles: Miranda–Morrison counts and OSCAR `primitive_embeddings` (Julia, fleet-runnable) give independent ground truth for the embedding claims the LLL machinery makes, and Yang–Yu's criterion disciplines the (Δ, deg) router on the intersection locus.
2. **Seam work gets restated classically.** Any future seam claim is to be expressed as basic double linkage with the degree law deg B = deg C + (deg f)·(deg S) written out, so its bookkeeping is checkable; Casanellas–Hartshorne is the existence anchor for HODGE-LIAISON-PEEL, and the HODGE-LIAISON-GRAM avenue (seeded after the review-#4 cross-term correction) guards the discriminant arithmetic the same way.
3. **The open core is where it was.** Nothing found — upstream or published — performs the period-to-cycle step for a general rank-2 cubic fourfold. Programmes that claim otherwise should be asked for the construction, in classical terms, with a checkable certificate; the typed outcome until then is the one the associate's own framework names: the obstruction stands, and any certificate that would need a higher-degree rung is recorded as NEEDS_HIGHER_DEGREE_RUNG, never fabricated.
4. **Qualification queue unchanged in content, sharper in priority:** the Dec30J bridge file and the Dec30K H2/H3 claims go through fleet Lean (narrowed imports first — the blanket `import Mathlib` caveat stands) before any leaf counts as closed on our books.

## Provenance

Extraction: raw-text reads of rationalhodge @ 8f539e8b / 9769f367 (Dec30J/K), Dec 30, 2026; nothing executed; hop trace verified by hand from the stated rule. Literature hunt: wg-faiss corpus queries (no relevant hits — recorded), xavi-search Research/Web queries with engine-status summaries logged in the staged notes, arXiv/publisher pages fetched Dec 30, 2026. Staged records: `labs/wst-arithmetic-synthesis-lab/recursive-state/crosslab-evidence/wcas-crosslab-20261230-0852-alghunt-lattice-inverse-r2.md` (5,376 B, sha256 cf158e10…) and `…-alghunt-seam-liaison-r2.md` (6,266 B, sha256 5d1bc6c2…), both sha-verified in the prod4 tree. Track B audit and reviews #1–#4: WST Hodge lab records, Dec 30, 2026. This white paper's canonical copy belongs in `labs/wst-hodge-lab/docs/` in the prod4 tree; it is filed there as the coordination lane allows.

*All of Us's own work is MIT, completely free. Upstream material remains its authors'.*
