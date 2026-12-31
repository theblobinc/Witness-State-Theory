# Formal obligations: geometric spanning and rational descent — exact statements, lemma chains, typed obstructions

Date: Dec 31, 2026. Lane E, work_id `hodge-spanning-descent-formal-20261231`.
Scope: two of the lab's five open formal obligations — **geometric spanning**
and **formal rational descent** — for the Fermat sextic fourfold
X = {x0^6 + … + x5^6 = 0} ⊂ P^5.

## Two tiers, kept separate throughout

- **TIER-F (formal finite):** statements about finite data (census counts,
  block determinants, discriminant arithmetic, finite group theory) that
  Lean can state and prove today. A TIER-F theorem is a proof *of the
  finite statement it states* — nothing more.
- **TIER-C (computational certificate):** exact computations recorded as
  certificate data (files + shas), cross-checked, but not Lean theorems.
- **TIER-G (geometric):** statements about cycles, cohomology and period
  maps. Open until a formal geometric argument exists. Computational
  certificates are **never** relabelled as TIER-G results in this document.

Status tags per lemma: **VERIFIED-F** (Lean, in tree, receipt cited),
**VERIFIED-C** (computational certificate, in tree, sha cited),
**CLASSICAL** (published literature, cited), **OPEN** (with cheapest step).

---

## Obligation 1 — Geometric spanning

### Exact formal statement needed

TIER-G target (two strengths):

- **(SPAN-Q)** The lab's 1,751 explicit algebraic cycle classes (1,001
  linear + 720 Aoki–Shioda + 30 type-3, and their translates) span the
  rational Hodge space H^{2,2}(X) ∩ H^4(X, ℚ), which has dimension 1,751.
- **(SPAN-Z)** In the integral evaluation presentation of the spanning
  proof candidate (claim ledger Parts 33–44), the enlarged cycle lattice
  L_new equals the full integral Hodge lattice A: A/L_new = 0, i.e. the
  saturation index [Sat(L_new) : L_new] = 3^45 of Part 33 is killed by
  the cone directions and A = L + pA holds for p ∈ {2, 3}.

### Lemma chain

| # | Lemma | Status |
|---|-------|--------|
| S1 | Census: exactly 1,751 characters (6-tuples over {1..5}, sum 18) | **VERIFIED-F** — `HodgeFinite` countSum; `HodgeSpanning.spanningRankTotal` |
| S2 | Projector blocks nonsingular: 1×1 det = q ≠ 0; 2×2 det = 3q² at trace ±1 | **VERIFIED-F** — `lean/HodgeSpanning.lean` QUALIFIED (proof-obligations Q6 line; final sha `7a0aacb3…`, compile log sha `5d1aa2ed…`, sorryAx 0) |
| S3 | Translate-basis assembly: mod-109 specialization is a valid ring hom (Φ₁₂(8) ≡ 0, 57³ ≡ 2, ord(64) = 6 mod 109); the 125 block determinants are all nonzero and their product is the coordinate determinant 74 mod 109 | **VERIFIED-F (assembly + specialization)** — `lean/HodgeSpanningClosure.lean` §§A–B, NEW this lane (sha `78509b74…`, prod3 fleet compile rc 0, log sha `11a2c090…`; `blockDet_product`, `blockDets_all_nonzero`, `spec_mu/r/zeta_order` — no axioms or [propext] only). The per-group eliminations producing the 125 determinants remain **VERIFIED-C** — certificate `witnesses/translate-basis-certificate.json` sha `073a4566…`; cross-checked on prod4 Dec 31, 2026: 125 groups, 1,751 new columns, product of dets ≡ 74 (mod 109) |
| S4 | Translate-basis Gram determinant mod 109 = 62 ≠ 0 | **VERIFIED-C only** — same certificate (`gram_det_mod_p`). No block decomposition of this Gram matrix is recorded, so it is *not* presently a decidable Lean check (see OBS-SPAN-G3) |
| S5 | Discriminant arithmetic: disc ratio exactly 6 = (h²)²; disc(L) = [Sat(L):L]² · disc(Sat(L)) with [Sat(L):L] = 2²¹·3⁶⁰⁶ | **VERIFIED-F** — `HodgeSpanningClosure.discRatio`, `.saturationDisc` ([propext] only). The discriminant values themselves (2^1740·3^2493 etc.) are **VERIFIED-C** (ledger Part 29) |
| S6 | Smith/saturation data: old lattice index 2²¹·3⁶⁰⁶; enlarged L_new index 3⁴⁵, quotient (ℤ/3)⁴⁵; Smith multiplicities 1,707 + 45 = 1,752 | Counts **VERIFIED-F** (`HodgeSpanningClosure.smithEnlarged`); the Smith normal form computations are **VERIFIED-C** (ledger Parts 30, 33) — a 1,752×1,752 SNF is not a feasible kernel `decide` |
| S7 | Closure: a finite abelian group with x ↦ x^p surjective for every prime p dividing its order is trivial | **VERIFIED-F** — `HodgeSpanningClosure.finite_quotient_trivial` ([propext, Classical.choice, Quot.sound], sorryAx 0). This is the exact group-theoretic step closing (SPAN-Z) from "prime support of disc ⊆ {2,3}" + "A = L + pA, p = 2, 3" |
| S8 | Residue-period comparison: the residue-coordinate presentation computes the Betti classes of the cycles | **CLASSICAL** as published mathematics (Pham via Looijenga; Degtyarev–Shimada; Villaflor Loyola — equation-level citations in the spanning proof candidate, ledger Part 44). Formal Lean version **OPEN** — it is the residue-correspondence obligation (lane C), not this lane |
| S9 | The seed/cone cycles are algebraic cycles with the computed classes; cone integrality (Part 35 construction, Part 36/44 review) | **CLASSICAL proof candidate** (in tree: CYCLE_PURITY verified classical; SINGLE_CONE_COMPLETION + CONE_INTEGRALITY_REVIEW). Formal version **OPEN** (OBS-SPAN-G2) |
| S10 | Assembly of S1–S9 into one formal geometric spanning theorem | **OPEN**. Cheapest step: a conditional Lean theorem — a statement module taking S8/S9 as explicit hypotheses (a `ComparisonHypothesis` structure) and deriving (SPAN-Q)/(SPAN-Z) from the TIER-F layer (S2, S3, S5, S7). This makes the conditional structure itself kernel-checked without pretending S8/S9 are proved |

### What is formalizable today vs what is not (spanning)

Formalizable as finite Lean checks **today** (done above): census counts,
block determinant forms and nonvanishing, the mod-109 specialization
checks, the block-triangular determinant *assembly* over recorded
per-group determinants, all discriminant/saturation *arithmetic*, the
Smith *multiplicity counts*, and the abstract closure lemma.
Not formalizable as finite checks: the per-group Gaussian eliminations
at full size (certificate data — replayable computationally, and the
assembly identity over their outputs is now TIER-F), the full Gram
determinant (OBS-SPAN-G3), the Smith normal forms themselves, and
everything in S8–S10 (genuinely geometric/analytic).

---

## Obligation 2 — Formal rational descent

### Exact formal statement needed

TIER-G target: **(DESC)** For every Galois orbit O of census characters,
the orbit-averaged projector class is defined over ℚ, and — via the
cycle-class map — the corresponding Betti class is the class of an
algebraic cycle defined over ℚ: the lab's construction descends from
ℚ(ζ₆) to ℚ at the level of cycle classes, not only at the level of
character combinatorics.

### Lemma chain

| # | Lemma | Status |
|---|-------|--------|
| D1 | Orbit counts under negation (the (ℤ/6)× action): 1 fixed + 875 smaller + 875 greater = 1,751; 876 orbits | **VERIFIED-F** — `lean/HodgeDescent.lean` QUALIFIED (proof-obligations Q8 line; sha `05a6fa27…`, compile log sha `d451c134…`; `galoisOrbitCount`, `censusSplit`, `fixedCount`; no axioms / [propext, Quot.sound], sorryAx 0). This lane adds nothing here — the landing already covers it |
| D2 | Negation is an involution on census digits and preserves the sum-18 condition | **VERIFIED-F** — same module (`negDigit_involutive`, `negSum_preserves`) |
| D3 | Projector block rationality: blocks are indexed by the 876 orbits; block Gram determinants have the rational forms of S2 | **VERIFIED-F** at the finite level — `HodgeSpanning` block theorems + `HodgeProjectors` (qualified in the Part 39 batch / global stack) |
| D4 | Block separation: an arbitrary direct sum of the lab's singleton and paired blocks is injective | Peer file (Patrick's `RationalHodgeBlockSeparation.lean`) adjudicated **HOLDS** (ledger Part 34); its `RationalProjectorFamily` is an *interface* — instantiation for the sextic is D3, ours. Peer compile by us was queued at Part 34; the file is peer material, not edited by this lane |
| D5 | Descent correspondence: a Galois-invariant Betti class in the image of the cycle-class map is a rational algebraic class, *as a formal statement about the lab's actual cycle-class construction* | **OPEN** (OBS-DESC-G1). Depends on the Chow–Betti obligation (lane C): there is currently no formal Betti-cohomology / cycle-class-map object in the tree's Lean stack against which (DESC) can even be *stated* in full |
| D6 | Galois stability of the enlarged (cone/contact-conic) families' 45 quotient directions | **VERIFIED-C** (ledger Parts 33, 35: all 45 orbit words replayed). Finite orbit-count formalization **OPEN** — the enlarged families' census data has not been exported in the census form D1 consumes (OBS-DESC-G2) |

### Cheapest formal step available today (descent)

A *census-model* descent theorem is statable and provable now: in the
finite character model, orbit-averaging the projector data yields
rational (indeed integral, after the recorded scaling) block data —
this is the content D1–D3 already formalize in pieces. Assembling them
into one named conditional theorem (same `ComparisonHypothesis`
pattern as S10) is the cheapest step and is shared with S10: one
assembly module discharges both obligations' *conditional* forms.

---

## Typed obstructions (geometric residue)

- **OBS-SPAN-G1 · RESIDUE-COMPARISON-FORMAL.** Missing theorem: a Lean
  statement/proof that the residue-coordinate evaluation computes Betti
  cycle classes for the sextic character basis. Type: analytic-geometric
  (period integrals), not finite. Cheapest deciding step: the S10
  conditional assembly (hypothesis structure), which converts every
  remaining TIER-G dependency into named # Formal obligations: geometric spanning and rational descent — exact statements, lemma chains, typed obstructions

Date: Dec 31, 2026. Lane E, work_id `hodge-spanning-descent-formal-20261231`.
Scope: two of the lab's five open formal obligations — **geometric spanning**
and **formal rational descent** — for the Fermat sextic fourfold
X = {x0^6 + … + x5^6 = 0} ⊂ P^5.

## Two tiers, kept separate throughout

- **TIER-F (formal finite):** statements about finite data (census counts,
  block determinants, discriminant arithmetic, finite group theory) that
  Lean can state and prove today. A TIER-F theorem is a proof *of the
  finite statement it states* — nothing more.
- **TIER-C (computational certificate):** exact computations refields. Owner: residue
  obligation (lane C) for the theorem itself.
- **OBS-SPAN-G2 · CONE-INTEGRALITY-FORMAL.** Missing theorem: the cone
  extension T(D) (Part 35) preserves integrality — the extension from
  lines/Aoki curves to D runs through equivariance + *rational*
  spanning of the surface divisor space, and rationality alone would
  give the cone class only rationally (Part 35 review-critical step
  (ii)). Type: geometric (projective-bundle resolution, pushforward).
  Cheapest deciding step: classical — a written derivation of T(D)'s
  period vector and the 1,170 = −5·D² relation from the resolution
  (Part 35 review item (iii)); formal step waits on Chow–Betti.
- **OBS-SPAN-G3 · GRAM-DET-62-FORMAL.** Missing datum, nocorded as
  certificate data (files + shas), cross-checked, but not Lean theorems.
- **TIER-G (geometric):** statements about cycles, cohomology and period
  maps. Open until a formal geometric argument exists. Computational
  certificates are **never** relabelled as TIER-G results in this document.

Status tags per lemma: **VERIFIED-F** (Lean, in tree, receipt cited),
**VERIFIED-C** (computational certificate, in tree, sha cited),
**CLASSICAL** (published literature, cited), **OPEN** (with cheapest step).

---

## Obligation 1 — Geometric spanning

### Exact formal statement needed

TIER-G target (two strengths):

- **(SPAN-Q)** The lab's 1,751 explicit algebraic cycle classes (1,001
  linear + 720 Aoki–Shioda + 30 type-3, and their trt a theorem:
  the translate-basis Gram determinant (62 mod 109) is recorded as one
  scalar from a dense elimination, with no block decomposition, so no
  decidable Lean check can consume it. Cheapest deciding step: re-run
  the Gram elimination in Galois-block form and record per-block
  determinants in the certificate — then it becomes a
  `blockDet_product`-shaped TIER-F check exactly like S3.
- **OBS-DESC-G1 · NO-FORMAL-CYCLE-CLASS-MAP.** Missing object: a formal
  Betti realization / cycle-class map in the tree's Lean stack. Without
  it (DESC) cannot be stated in full, only in the census model.
  Cheapest deciding step: the shared S10/D-assembly conditional module
  (hypothesis structure naming the map and its two properties:
  Gaanslates) span the
  rational Hodge space H^{2,2}(X) ∩ H^4(X, ℚ), which has dimension 1,751.
- **(SPAN-Z)** In the integral evaluation presentation of the spanning
  proof candidate (claim ledger Parts 33–44), the enlarged cycle lattice
  L_new equals the full integral Hodge lattice A: A/L_new = 0, i.e. the
  saturation index [Sat(L_new) : L_new] = 3^45 of Part 33 is killed by
  the cone directions and A = L + pA holds for p ∈ {2, 3}.

### Lemma chain

| # | Lemma | Status |
|---|-------|--------|
| S1 | Census: exactly 1,751 characters (6-tuples over {1..5}, sum 18) | **VERIFIED-F** — `HodgeFinite` countSum; `HodgeSpanning.spanningRankTotal` |
| S2 | Projector blocks nonsingular: 1×1 det = q ≠ 0; 2×2 det = 3q² at trace ±1 |lois-equivariance and rationality on invariant classes).
- **OBS-DESC-G2 · ENLARGED-CENSUS-EXPORT.** Missing datum: the enlarged
  families' character census in D1's input form. Cheapest deciding
  step: export the 45-direction orbit data as a census JSON with the
  same schema as the sextic census; the D1 machinery then applies
  verbatim.

## Receipts (this lane)

- New module: `lean/HodgeSpanningClosure.lean`, sha256
  `78509b74e77b9d80f47b813348a34b680995b61a73671d75ff3de69abc006c4e`
  (7,279 B). Compiled on prod3, fleet image `wst-lean:v4.35.0`
  (podman, carrier pattern), rc 0. Axiom audit (`#print axioms` in the
  compile log, sha256 `11a2c090235eac6c90d5cb00a69e512072fba8a27c963a4eb732f11eab159d14`):
  `blockDets_length`, `blockDet **VERIFIED-F** — `lean/HodgeSpanning.lean` QUALIFIED (proof-obligations Q6 line; final sha `7a0aacb3…`, compile log sha `5d1aa2ed…`, sorryAx 0) |
| S3 | Translate-basis assembly: mod-109 specialization is a valid ring hom (Φ₁₂(8) ≡ 0, 57³ ≡ 2, ord(64) = 6 mod 109); the 125 block determinants are all nonzero and their product is the coordinate determinant 74 mod 109 | **VERIFIED-F (assembly + specialization)** — `lean/HodgeSpanningClosure.lean` §§A–B, NEW this lane (sha `78509b74…`, prod3 fleet compile rc 0, log sha `11a2c090…`; `blockDet_product`, `blockDets_all_nonzero`, `spec_mu/r/zeta_order` — no axioms or [propext] only). The per-group eliminations producing the 125 determinants remain **VERIFIED-C** — cers_all_nonzero`, `blockDet_product`,
  `familyRankSum`, `smithEnlarged` — no axioms; `spec_mu`, `spec_r`,
  `spec_zeta_order`, `discRatio`, `saturationDisc` — [propext];
  `finite_quotient_trivial` — [propext, Classical.choice, Quot.sound].
  **sorryAx absent from every declaration.** Staging share:
  `laneE-20261231/` on the recurrence share (compile logs compile1–6;
  compile6 is the clean receipt).
- Certificate cross-check (prod4, light read): translate-basis
  certificate — 125 groups, Σ new_columns = 1,751, Π det_mod_p ≡ 74
  (mod 109) = `coordinate_det_mod_p`, `gram_det_mod_p` = 62,
  family_ranks {linear 1001, aoki-shioda 720, type3 30}.
- Nothing in this document promotes a TIER-C certificate to a proof.
  (SPAN-Q), (Stificate `witnesses/translate-basis-certificate.json` sha `073a4566…`; cross-checked on prod4 Dec 31, 2026: 125 groups, 1,751 new columns, product of dets ≡ 74 (mod 109) |
| S4 | Translate-basis Gram determinant mod 109 = 62 ≠ 0 | **VERIFIED-C only** — same certificate (`gram_det_mod_p`). No block decomposition of this Gram matrix is recorded, so it is *not* presently a decidable Lean check (see OBS-SPAN-G3) |
| S5 | Discriminant arithmetic: disc ratio exactly 6 = (h²)²; disc(L) = [Sat(L):L]² · disc(Sat(L)) with [Sat(L):L] = 2²¹·3⁶⁰⁶ | **VERIFIED-F** — `HodgeSpanningClosure.discRatio`, `.saturationDisc` ([propext] only). The discriminant values themselves (2^1740·3^2493 etc.) are **VERIFIED-C** (ledger Part 29) |
| SPAN-Z) as geometric theorems and (DESC) remain **OPEN**;
  what closed this run is the finite layer beneath them (S3, S5, S7
  newly; S1, S2, D1–D3 already in tree) plus the named conditional
  assembly (S10) as the cheapest next formal step for both obligations.
6 | Smith/saturation data: old lattice index 2²¹·3⁶⁰⁶; enlarged L_new index 3⁴⁵, quotient (ℤ/3)⁴⁵; Smith multiplicities 1,707 + 45 = 1,752 | Counts **VERIFIED-F** (`HodgeSpanningClosure.smithEnlarged`); the Smith normal form computations are **VERIFIED-C** (ledger Parts 30, 33) — a 1,752×1,752 SNF is not a feasible kernel `decide` |
| S7 | Closure: a finite abelian group with x ↦ x^p surjective for every prime p dividing its order is trivial | **VERIFIED-F** — `HodgeSpanningClosure.finite_quotient_trivial` ([propext, Classical.choice, Quot.sound], sorryAx 0). This is the exact group-theoretic step closing (SPAN-Z) from "prime support of disc ⊆ {2,3}" + "A = L + pA, p = 2, 3" |
| S8 | Residue-period comparison: the residue-coordinate presentation computes the Betti classes of the cycles | **CLASSICAL** as published mathematics (Pham via Looijenga; Degtyarev–Shimada; Villaflor Loyola — equation-level citations in the spanning proof candidate, ledger Part 44). Formal Lean version **OPEN** — it is the residue-correspondence obligation (lane C), not this lane |
| S9 | The seed/cone cycles are algebraic cycles with the computed classes; cone integrality (Part 35 construction, Part 36/44 review) | **CLASSICAL proof candidate** (in tree: CYCLE_PURITY verified classical; SINGLE_CONE_COMPLETION + CONE_INTEGRALITY_REVIEW). Formal version **OPEN** (OBS-SPAN-G2) |
| S10 | Assembly of S1–S9 into one formal geometric spanning theorem | **OPEN**. Cheapest step: a conditional Lean theorem — a statement module taking S8/S9 as explicit hypotheses (a `ComparisonHypothesis` structure) and deriving (SPAN-Q)/(SPAN-Z) from the TIER-F layer (S2, S3, S5, S7). This makes the conditional structure itself kernel-checked without pretending S8/S9 are proved |

### What is formalizable today vs what is not (spanning)

Formalizable as finite Lean checks **today** (done above): census counts,
block determinant forms and nonvanishing, the mod-109 specialization
checks, the block-triangular determinant *assembly* over recorded
per-group determinants, all discriminant/saturation *arithmetic*, the
Smith *multiplicity counts*, and the abstract closure lemma.
Not formalizable as finite checks: the per-group Gauss# Formal obligations: geometric spanning and rational descent — exact statements, lemma chains, typed obstructions

Date: Dec 31, 2026. Lane E, work_id `hodge-spanning-descent-formal-20261231`.
Scope: two of the lab's five open formal obligations — **geometric spanning**
and **formal rational descent** — for the Fermat sextic fourfold
X = {x0^6 + … + x5^6 = 0} ⊂ P^5.

## Two tiers, kept separate throughout

- **TIER-F (formal finite):** statements about finite data (census counts,
  block determinants, discriminant arithmetic, finite group theory) that
  Lean can state and prove today. A TIER-F theorem is a proof *of the
  finite statement it states* — nothing more.
- **TIER-C (computational certificate):** exact computations reian eliminations
at full size (certificate data — replayable computationally, and the
assembly identity over their outputs is now TIER-F), the full Gram
determinant (OBS-SPAN-G3), the Smith normal forms themselves, and
everything in S8–S10 (genuinely geometric/analytic).

---

## Obligation 2 — Formal rational descent

### Exact formal statement needed

TIER-G target: **(DESC)** For every Galois orbit O of census characters,
the orbit-averaged projector class is defined over ℚ, and — via the
cycle-class map — the corresponding Betti class is the class of an
algebraic cycle defined over ℚ: the lab's construction descends from
ℚ(ζ₆) to ℚ at the level of cycle classes, not only at the level of
character combinatorics.

###corded as
  certificate data (files + shas), cross-checked, but not Lean theorems.
- **TIER-G (geometric):** statements about cycles, cohomology and period
  maps. Open until a formal geometric argument exists. Computational
  certificates are **never** relabelled as TIER-G results in this document.

Status tags per lemma: **VERIFIED-F** (Lean, in tree, receipt cited),
**VERIFIED-C** (computational certificate, in tree, sha cited),
**CLASSICAL** (published literature, cited), **OPEN** (with cheapest step).

---

## Obligation 1 — Geometric spanning

### Exact formal statement needed

TIER-G target (two strengths):

- **(SPAN-Q)** The lab's 1,751 explicit algebraic cycle classes (1,001
  linear + 720 Aoki–Shioda + 30 type-3, and their tr Lemma chain

| # | Lemma | Status |
|---|-------|--------|
| D1 | Orbit counts under negation (the (ℤ/6)× action): 1 fixed + 875 smaller + 875 greater = 1,751; 876 orbits | **VERIFIED-F** — `lean/HodgeDescent.lean` QUALIFIED (proof-obligations Q8 line; sha `05a6fa27…`, compile log sha `d451c134…`; `galoisOrbitCount`, `censusSplit`, `fixedCount`; no axioms / [propext, Quot.sound], sorryAx 0). This lane adds nothing here — the landing already covers it |
| D2 | Negation is an involution on census digits and preserves the sum-18 condition | **VERIFIED-F** — same module (`negDigit_involutive`, `negSum_preserves`) |
| D3 | Projector block rationality: blocks are indexed by the 876 orbits; block Gram determinants have the rational fanslates) span the
  rational Hodge space H^{2,2}(X) ∩ H^4(X, ℚ), which has dimension 1,751.
- **(SPAN-Z)** In the integral evaluation presentation of the spanning
  proof candidate (claim ledger Parts 33–44), the enlarged cycle lattice
  L_new equals the full integral Hodge lattice A: A/L_new = 0, i.e. the
  saturation index [Sat(L_new) : L_new] = 3^45 of Part 33 is killed by
  the cone directions and A = L + pA holds for p ∈ {2, 3}.

### Lemma chain

| # | Lemma | Status |
|---|-------|--------|
| S1 | Census: exactly 1,751 characters (6-tuples over {1..5}, sum 18) | **VERIFIED-F** — `HodgeFinite` countSum; `HodgeSpanning.spanningRankTotal` |
| S2 | Projector blocks nonsingular: 1×1 det = q ≠ 0; 2×2 det = 3q² at trace ±1 |orms of S2 | **VERIFIED-F** at the finite level — `HodgeSpanning` block theorems + `HodgeProjectors` (qualified in the Part 39 batch / global stack) |
| D4 | Block separation: an arbitrary direct sum of the lab's singleton and paired blocks is injective | Peer file (Patrick's `RationalHodgeBlockSeparation.lean`) adjudicated **HOLDS** (ledger Part 34); its `RationalProjectorFamily` is an *interface* — instantiation for the sextic is D3, ours. Peer compile by us was queued at Part 34; the file is peer material, not edited by this lane |
| D5 | Descent correspondence: a Galois-invariant Betti class in the image of the cycle-class map is a rational algebraic class, *as a formal statement about the lab's actual cycle-class construction* | ** **VERIFIED-F** — `lean/HodgeSpanning.lean` QUALIFIED (proof-obligations Q6 line; final sha `7a0aacb3…`, compile log sha `5d1aa2ed…`, sorryAx 0) |
| S3 | Translate-basis assembly: mod-109 specialization is a valid ring hom (Φ₁₂(8) ≡ 0, 57³ ≡ 2, ord(64) = 6 mod 109); the 125 block determinants are all nonzero and their product is the coordinate determinant 74 mod 109 | **VERIFIED-F (assembly + specialization)** — `lean/HodgeSpanningClosure.lean` §§A–B, NEW this lane (sha `78509b74…`, prod3 fleet compile rc 0, log sha `11a2c090…`; `blockDet_product`, `blockDets_all_nonzero`, `spec_mu/r/zeta_order` — no axioms or [propext] only). The per-group eliminations producing the 125 determinants remain **VERIFIED-C** — cerOPEN** (OBS-DESC-G1). Depends on the Chow–Betti obligation (lane C): there is currently no formal Betti-cohomology / cycle-class-map object in the tree's Lean stack against which (DESC) can even be *stated* in full |
| D6 | Galois stability of the enlarged (cone/contact-conic) families' 45 quotient directions | **VERIFIED-C** (ledger Parts 33, 35: all 45 orbit words replayed). Finite orbit-count formalization **OPEN** — the enlarged families' census data has not been exported in the census form D1 consumes (OBS-DESC-G2) |

### Cheapest formal step available today (descent)

A *census-model* descent theorem is statable and provable now: in the
finite character model, orbit-averaging the projector data yields
rational (indeed integral, aftificate `witnesses/translate-basis-certificate.json` sha `073a4566…`; cross-checked on prod4 Dec 31, 2026: 125 groups, 1,751 new columns, product of dets ≡ 74 (mod 109) |
| S4 | Translate-basis Gram determinant mod 109 = 62 ≠ 0 | **VERIFIED-C only** — same certificate (`gram_det_mod_p`). No block decomposition of this Gram matrix is recorded, so it is *not* presently a decidable Lean check (see OBS-SPAN-G3) |
| S5 | Discriminant arithmetic: disc ratio exactly 6 = (h²)²; disc(L) = [Sat(L):L]² · disc(Sat(L)) with [Sat(L):L] = 2²¹·3⁶⁰⁶ | **VERIFIED-F** — `HodgeSpanningClosure.discRatio`, `.saturationDisc` ([propext] only). The discriminant values themselves (2^1740·3^2493 etc.) are **VERIFIED-C** (ledger Part 29) |
| Ster the recorded scaling) block data —
this is the content D1–D3 already formalize in pieces. Assembling them
into one named conditional theorem (same `ComparisonHypothesis`
pattern as S10) is the cheapest step and is shared with S10: one
assembly module discharges both obligations' *conditional* forms.

---

## Typed obstructions (geometric residue)

- **OBS-SPAN-G1 · RESIDUE-COMPARISON-FORMAL.** Missing theorem: a Lean
  statement/proof that the residue-coordinate evaluation computes Betti
  cycle classes for the sextic character basis. Type: analytic-geometric
  (period integrals), not finite. Cheapest deciding step: the S10
  conditional assembly (hypothesis structure), which converts every
  remaining TIER-G dependency into named 6 | Smith/saturation data: old lattice index 2²¹·3⁶⁰⁶; enlarged L_new index 3⁴⁵, quotient (ℤ/3)⁴⁵; Smith multiplicities 1,707 + 45 = 1,752 | Counts **VERIFIED-F** (`HodgeSpanningClosure.smithEnlarged`); the Smith normal form computations are **VERIFIED-C** (ledger Parts 30, 33) — a 1,752×1,752 SNF is not a feasible kernel `decide` |
| S7 | Closure: a finite abelian group with x ↦ x^p surjective for every prime p dividing its order is trivial | **VERIFIED-F** — `HodgeSpanningClosure.finite_quotient_trivial` ([propext, Classical.choice, Quot.sound], sorryAx 0). This is the exact group-theoretic step closing (SPAN-Z) from "prime support of disc ⊆ {2,3}" + "A = L + pA, p = 2, 3" |
| S8 | Residue-period comparison: thfields. Owner: residue
  obligation (lane C) for the theorem itself.
- **OBS-SPAN-G2 · CONE-INTEGRALITY-FORMAL.** Missing theorem: the cone
  extension T(D) (Part 35) preserves integrality — the extension from
  lines/Aoki curves to D runs through equivariance + *rational*
  spanning of the surface divisor space, and rationality alone would
  give the cone class only rationally (Part 35 review-critical step
  (ii)). Type: geometric (projective-bundle resolution, pushforward).
  Cheapest deciding step: classical — a written derivation of T(D)'s
  period vector and the 1,170 = −5·D² relation from the resolution
  (Part 35 review item (iii)); formal step waits on Chow–Betti.
- **OBS-SPAN-G3 · GRAM-DET-62-FORMAL.** Missing datum, noe residue-coordinate presentation computes the Betti classes of the cycles | **CLASSICAL** as published mathematics (Pham via Looijenga; Degtyarev–Shimada; Villaflor Loyola — equation-level citations in the spanning proof candidate, ledger Part 44). Formal Lean version **OPEN** — it is the residue-correspondence obligation (lane C), not this lane |
| S9 | The seed/cone cycles are algebraic cycles with the computed classes; cone integrality (Part 35 construction, Part 36/44 review) | **CLASSICAL proof candidate** (in tree: CYCLE_PURITY verified classical; SINGLE_CONE_COMPLETION + CONE_INTEGRALITY_REVIEW). Formal version **OPEN** (OBS-SPAN-G2) |
| S10 | Assembly of S1–S9 into one formal geometric spanning theorem | **OPEN**. Cheapest t a theorem:
  the translate-basis Gram determinant (62 mod 109) is recorded as one
  scalar from a dense elimination, with no block decomposition, so no
  decidable Lean check can consume it. Cheapest deciding step: re-run
  the Gram elimination in Galois-block form and record per-block
  determinants in the certificate — then it becomes a
  `blockDet_product`-shaped TIER-F check exactly like S3.
- **OBS-DESC-G1 · NO-FORMAL-CYCLE-CLASS-MAP.** Missing object: a formal
  Betti realization / cycle-class map in the tree's Lean stack. Without
  it (DESC) cannot be stated in full, only in the census model.
  Cheapest deciding step: the shared S10/D-assembly conditional module
  (hypothesis structure naming the map and its two properties:
  Gastep: a conditional Lean theorem — a statement module taking S8/S9 as explicit hypotheses (a `ComparisonHypothesis` structure) and deriving (SPAN-Q)/(SPAN-Z) from the TIER-F layer (S2, S3, S5, S7). This makes the conditional structure itself kernel-checked without pretending S8/S9 are proved |

### What is formalizable today vs what is not (spanning)

Formalizable as finite Lean checks **today** (done above): census counts,
block determinant forms and nonvanishing, the mod-109 specialization
checks, the block-triangular determinant *assembly* over recorded
per-group determinants, all discriminant/saturation *arithmetic*, the
Smith *multiplicity counts*, and the abstract closure lemma.
Not formalizable as finite checks: the per-group Gausslois-equivariance and rationality on invariant classes).
- **OBS-DESC-G2 · ENLARGED-CENSUS-EXPORT.** Missing datum: the enlarged
  families' character census in D1's input form. Cheapest deciding
  step: export the 45-direction orbit data as a census JSON with the
  same schema as the sextic census; the D1 machinery then applies
  verbatim.

## Receipts (this lane)

- New module: `lean/HodgeSpanningClosure.lean`, sha256
  `78509b74e77b9d80f47b813348a34b680995b61a73671d75ff3de69abc006c4e`
  (7,279 B). Compiled on prod3, fleet image `wst-lean:v4.35.0`
  (podman, carrier pattern), rc 0. Axiom audit (`#print axioms` in the
  compile log, sha256 `11a2c090235eac6c90d5cb00a69e512072fba8a27c963a4eb732f11eab159d14`):
  `blockDets_length`, `blockDetian eliminations
at full size (certificate data — replayable computationally, and the
assembly identity over their outputs is now TIER-F), the full Gram
determinant (OBS-SPAN-G3), the Smith normal forms themselves, and
everything in S8–S10 (genuinely geometric/analytic).

---

## Obligation 2 — Formal rational descent

### Exact formal statement needed

TIER-G target: **(DESC)** For every Galois orbit O of census characters,
the orbit-averaged projector class is defined over ℚ, and — via the
cycle-class map — the corresponding Betti class is the class of an
algebraic cycle defined over ℚ: the lab's construction descends from
ℚ(ζ₆) to ℚ at the level of cycle classes, not only at the level of
character combinatorics.

### Lemma chain

| # | Lemma | Status |
|---|-------|--------|
| D1 | Orbit counts under negation (the (ℤ/6)× action): 1 fixed + 875 smaller + 875 greater = 1,751; 876 orbits | **VERIFIED-F** — `lean/HodgeDescent.lean` QUALIFIED (proof-obligations Q8 line; sha `05a6fa27…`, compile log sha `d451c134…`; `galoisOrbitCount`, `censusSplit`, `fixedCount`; no axioms / [propext, Quot.sound], sorryAx 0). This lane adds nothing here — the landing already covers it |
| D2 | Negation is an involution on census digits and preserves the sum-18 condition | **VERIFIED-F** — same module (`negDigit_involutive`, `negSum_preserves`) |
| D3 | Projector block rationality: blocks are indexed by the 876 orbits; block Gram determinants have the rational fs_all_nonzero`, `blockDet_product`,
  `familyRankSum`, `smithEnlarged` — no axioms; `spec_mu`, `spec_r`,
  `spec_zeta_order`, `discRatio`, `saturationDisc` — [propext];
  `finite_quotient_trivial` — [propext, Classical.choice, Quot.sound].
  **sorryAx absent from every declaration.** Staging share:
  `laneE-20261231/` on the recurrence share (compile logs compile1–6;
  compile6 is the clean receipt).
- Certificate cross-check (prod4, light read): translate-basis
  certificate — 125 groups, Σ new_columns = 1,751, Π det_mod_p ≡ 74
  (mod 109) = `coordinate_det_mod_p`, `gram_det_mod_p` = 62,
  family_ranks {linear 1001, aoki-shioda 720, type3 30}.
- Nothing in this document promotes a TIER-C certificate to a proof.
  (SPAN-Q), (Sorms of S2 | **VERIFIED-F** at the finite level — `HodgeSpanning` block theorems + `HodgeProjectors` (qualified in the Part 39 batch / global stack) |
| D4 | Block separation: an arbitrary direct sum of the lab's singleton and paired blocks is injective | Peer file (Patrick's `RationalHodgeBlockSeparation.lean`) adjudicated **HOLDS** (ledger Part 34); its `RationalProjectorFamily` is an *interface* — instantiation for the sextic is D3, ours. Peer compile by us was queued at Part 34; the file is peer material, not edited by this lane |
| D5 | Descent correspondence: a Galois-invariant Betti class in the image of the cycle-class map is a rational algebraic class, *as a formal statement about the lab's actual cycle-class construction* | **PAN-Z) as geometric theorems and (DESC) remain **OPEN**;
  what closed this run is the finite layer beneath them (S3, S5, S7
  newly; S1, S2, D1–D3 already in tree) plus the named conditional
  assembly (S10) as the cheapest next formal step for both obligations.
OPEN** (OBS-DESC-G1). Depends on the Chow–Betti obligation (lane C): there is currently no formal Betti-cohomology / cycle-class-map object in the tree's Lean stack against which (DESC) can even be *stated* in full |
| D6 | Galois stability of the enlarged (cone/contact-conic) families' 45 quotient directions | **VERIFIED-C** (ledger Parts 33, 35: all 45 orbit words replayed). Finite orbit-count formalization **OPEN** — the enlarged families' census data has not been exported in the census form D1 consumes (OBS-DESC-G2) |

### Cheapest formal step available today (descent)

A *census-model* descent theorem is statable and provable now: in the
finite character model, orbit-averaging the projector data yields
rational (indeed integral, after the recorded scaling) block data —
this is the content D1–D3 already formalize in pieces. Assembling them
into one named conditional theorem (same `ComparisonHypothesis`
pattern as S10) is the cheapest step and is shared with S10: one
assembly module discharges both obligations' *conditional* forms.

---

## Typed obstructions (geometric residue)

- **OBS-SPAN-G1 · RESIDUE-COMPARISON-FORMAL.** Missing theorem: a Lean
  statement/proof that the residue-coordinate evaluation computes Betti
  cycle classes for the sextic character basis. Type: analytic-geometric
  (period integrals), not finite. Cheapest deciding step: the S10
  conditional assembly (hypothesis structure), which converts every
  remaining TIER-G dependency into named fields. Owner: residue
  obligation (lane C) for the theorem itself.
- **OBS-SPAN-G2 · CONE-INTEGRALITY-FORMAL.** Missing theorem: the cone
  extension T(D) (Part 35) preserves integrality — the extension from
  lines/Aoki curves to D runs through equivariance + *rational*
  spanning of the surface divisor space, and rationality alone would
  give the cone class only rationally (Part 35 review-critical step
  (ii)). Type: geometric (projective-bundle resolution, pushforward).
  Cheapest deciding step: classical — a written derivation of T(D)'s
  period vector and the 1,170 = −5·D² relation from the resolution
  (Part 35 review item (iii)); formal step waits on Chow–Betti.
- **OBS-SPAN-G3 · GRAM-DET-62-FORMAL.** Missing datum, not a theorem:
  the translate-basis Gram determinant (62 mod 109) is recorded as one
  scalar from a dense elimination, with no block decomposition, so no
  decidable Lean check can consume it. Cheapest deciding step: re-run
  the Gram elimination in Galois-block form and record per-block
  determinants in the certificate — then it becomes a
  `blockDet_product`-shaped TIER-F check exactly like S3.
- **OBS-DESC-G1 · NO-FORMAL-CYCLE-CLASS-MAP.** Missing object: a formal
  Betti realization / cycle-class map in the tree's Lean stack. Without
  it (DESC) cannot be stated in full, only in the census model.
  Cheapest deciding step: the shared S10/D-assembly conditional module
  (hypothesis structure naming the map and its two properties:
  Galois-equivariance and rationality on invariant classes).
- **OBS-DESC-G2 · ENLARGED-CENSUS-EXPORT.** Missing datum: the enlarged
  families' character census in D1's input form. Cheapest deciding
  step: export the 45-direction orbit data as a census JSON with the
  same schema as the sextic census; the D1 machinery then applies
  verbatim.

## Receipts (this lane)

- New module: `lean/HodgeSpanningClosure.lean`, sha256
  `78509b74e77b9d80f47b813348a34b680995b61a73671d75ff3de69abc006c4e`
  (7,279 B). Compiled on prod3, fleet image `wst-lean:v4.35.0`
  (podman, carrier pattern), rc 0. Axiom audit (`#print axioms` in the
  compile log, sha256 `11a2c090235eac6c90d5cb00a69e512072fba8a27c963a4eb732f11eab159d14`):
  `blockDets_length`, `blockDets_all_nonzero`, `blockDet_product`,
  `familyRankSum`, `smithEnlarged` — no axioms; `spec_mu`, `spec_r`,
  `spec_zeta_order`, `discRatio`, `saturationDisc` — [propext];
  `finite_quotient_trivial` — [propext, Classical.choice, Quot.sound].
  **sorryAx absent from every declaration.** Staging share:
  `laneE-20261231/` on the recurrence share (compile logs compile1–6;
  compile6 is the clean receipt).
- Certificate cross-check (prod4, light read): translate-basis
  certificate — 125 groups, Σ new_columns = 1,751, Π det_mod_p ≡ 74
  (mod 109) = `coordinate_det_mod_p`, `gram_det_mod_p` = 62,
  family_ranks {linear 1001, aoki-shioda 720, type3 30}.
- Nothing in this document promotes a TIER-C certificate to a proof.
  (SPAN-Q), (SPAN-Z) as geometric theorems and (DESC) remain **OPEN**;
  what closed this run is the finite layer beneath them (S3, S5, S7
  newly; S1, S2, D1–D3 already in tree) plus the named conditional
  assembly (S10) as the cheapest next formal step for both obligations.
