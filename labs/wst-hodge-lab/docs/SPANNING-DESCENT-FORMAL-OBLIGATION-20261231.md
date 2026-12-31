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
| S4 | Translate-basis Gram determinant mod 109 = 62 ≠ 0 | **VERIFIED-F (assembly + block decomposition)** — `lean/HodgeGramBlockDet.lean` (sha `0a512102…`, prod3 fleet compile rc 0, log sha `c8fdada4…`; general identities `Matrix.blockDet_product`, `Matrix.blockDet_product_blockDiagonal`, `Matrix.blockDet_unit_blockTriangular`, `Matrix.blockDet_product_schurForm` audited [propext, Classical.choice, Quot.sound], arithmetic checks axiom-free or [propext] only, sorryAx absent): the decidable check `gramBlockDet_product` over the 125 recorded Schur pivot-block determinants (product 62 mod 109, all nonzero, block sizes summing to 1,751), plus `galoisBlockDet_product` (59 · 7^875 = 103 mod 109) and `gramAssembly` (74² · 103 = 62). The Schur elimination producing the per-block determinants remains **VERIFIED-C** — certificate `witnesses/translate-basis-gram-blocks-certificate.json` sha `96802c09…` |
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

## OBS-DESC-G2 - datum SUPPLIED (Dec 31, 2026) [obs-desc-g2-supplied-20261231]

The enlarged families' 45 cone-orbit directions are now exported in census schema: witnesses/enlarged-families-census-20261231.json (293,861 bytes, sha256 c1149d7504016643dcd79b3a7d0e3ad704a3c4f9efbd171d2eb4ca1301c9bc18), schema wst-hodge-enlarged-census/v1. Each of the 45 directions (orbit words taken verbatim from witnesses/cone-completion.json) carries its exact Fourier coefficients on the Fermat sextic census characters - 6-tuples over {1,2,3,4,5} with digit sum 18, the input form consumed by lean/HodgeDescent.lean - as exact pairs (x, y) = x + y*zeta6 under the cone_completion.fourier convention. Every direction's support has exactly 150 characters; the union support has 1,594 distinct characters.

Validation (exact computation, two independent implementations - a numpy route on prod3 and a stdlib-only route on vm1 - producing byte-identical exports, sha256 c1149d75...): the surface support matches the cone-completion certificate; the cone period sha matches (9a90c5fa076c3498..., the sha of the affine cone row); the affine extension reconstructs the cone tensor; the 45 affine rows have rank 45 over F3; the numpy route additionally re-verified cone = -push(v, line), surface square -234, and cone primitive square 1,170. Descent finite checks against the export: digit sums are 18 throughout and are preserved under digitwise negation; the union character set is closed under negation; character orbit arithmetic 1,594 = 0 fixed + 2*797 pairs (797 orbits); at direction level all 45 directions are individually negation-fixed (each direction's conjugate coefficient function equals its own), with 0 pairs and 0 unmatched - orbit count 45. The D1 orbit-count machinery now applies verbatim to the enlarged census. Scope: finite character data only; the geometric descent obligation OBS-DESC-G1 remains open. Instruments: src/enlarged_census_export.py, src/enlarged_census_export_stdlib.py. work_id hodge-desc-g2-census-export-20261231.

---

## S10 assembly — LANDED (Dec 31, 2026, work_id `hodge-s10-conditional-assembly-20261231`)

The conditional assembly named above as the cheapest next formal step for
both obligations now exists and is QUALIFIED: `lean/HodgeSpanningDescentAssembly.lean`
(sha256 `9cc77fde3e30a626a8946de8384fee7ee778710236aef6ba7b34c2f78c0032fa`, 13,066 B).
It defines one hypothesis structure, `SpanningDescentInput`, whose fields are
exactly the S8 residue-period comparison (comparison map, additivity,
ℚ-linearity, two-sided inverse, family identification, census finrank 1,751,
dimension preservation) and the S9 algebraicity/cone inputs (the cycle-class
predicate and algebraicity of all 1,751 classes; Galois conjugation with its
equivariance field `conj_family`; and the (SPAN-Z) prime-support field
{2, 3} with power-surjectivity at 2 and at 3), and proves the three
conditional endpoints from it with no sorries:

- `spanningDescent_spanQ` — (SPAN-Q) conditional form: the family spans the
  rational (2,2) space and every member is an algebraic cycle class. Proof:
  the residue family's independence is transported along the comparison and
  closed by the finite dimension count.
- `spanningDescent_spanZ` — (SPAN-Z) conditional form: the quotient is a
  subsingleton, by the kernel-proved closure lemma
  `HodgeSpanningClosure.finite_quotient_trivial` (S7) fed with the support
  and surjectivity fields.
- `spanningDescent_descent` — (DESC) conditional statement form: every
  Galois orbit average is conjugation-fixed, from equivariance and the
  involution; the census counts are collected in
  `spanningDescent_census_counts` (876 = 875 + 1; 875 · 2 + 1 = 1,751).
- `spanningDescent_assembly` — the three endpoints composed as one theorem.

Receipts: compiled on prod3 (podman `wst-lean:v4.35.0`, carrier pattern,
LEAN_PATH = Mathlib + staging build) in two parallel independent chains;
both chains returned rc 0 for all four files with byte-identical logs. The
assembly module's log (sha256 `0550db055f8390f3…`) records the axiom audit:
`spanningDescent_census_counts` depends on no axioms; `spanningDescent_spanQ`,
`spanningDescent_spanZ`, `spanningDescent_descent` and
`spanningDescent_assembly` depend only on [propext, Classical.choice,
Quot.sound]; **sorryAx is absent from every declaration**. The dependency
logs reproduce lane E's published receipts for `HodgeSpanning`
(`5d1aa2ed…`) and `HodgeDescent` (`d451c134…`) exactly. Staging share:
`s10-assembly-20261231/` on the recurrence share.

Scope, unchanged: this is a conditional theorem. (SPAN-Q), (SPAN-Z) and
(DESC) as geometric statements remain **OPEN** until a term of
`SpanningDescentInput` for the actual Fermat sextic is supplied with the
S8/S9 fields proved rather than assumed. OBS-SPAN-G1, OBS-SPAN-G2,
OBS-SPAN-G3 and OBS-DESC-G2 stand as recorded; OBS-DESC-G1's cheapest step
(the shared conditional module naming the map and its two properties) is
the part discharged here.

---

## Addendum — 2026-12-31: OBS-SPAN-G3 datum SUPPLIED

(work_id `hodge-span-g3-gram-blocks-20261231`.)

The missing datum named in OBS-SPAN-G3 is now recorded. The
translate-basis Gram determinant 62 mod 109 is decomposed into recorded
per-block determinants in
`witnesses/translate-basis-gram-blocks-certificate.json`
(sha256 `96802c09aba1903687bb1f78d52016f3ebb1205d9b835604ff3d7896e3709564`,
70,522 bytes; schema
`wst-hodge-unprojected-translate-basis-gram-blocks/v1`):

- **Coordinate side:** the 125 construction-group block determinants,
  re-eliminated from the rebuilt selected-cycle row matrix (byte-identical
  on prod3 and vm1, sha256
  `1ad85e1cb0c47e123df6f8ccb35a84b5aff2f8d65166ba698085456040db96fe`) and
  identical to the certificate's recorded values; product **74 mod 109**.
- **Pairing side, in Galois-block form:** the character pairing matrix Π
  (partner involution a ↦ 6−a digitwise, value −6⁻⁷, per
  `src/cycle_certificates.py pair()`) decomposes over its **876 Galois
  orbits** — 1 singleton block (det 59) and 875 pair blocks (det 7 each) —
  product **103 mod 109**.
- **Assembly:** 74² · 103 = **62 (mod 109)**.
- **Direct check:** the explicit 1751×1751 Gram matrix G = R·Π·Rᵀ
  (sha256 `944e0720b71c1d32310b5b5fc5a7a7e3912a73b48b412c0b62acccabff5dc313`)
  was built independently on prod3 and vm1 (byte-identical); whole-matrix
  elimination gives det **62** on both nodes (numpy on prod3; an
  independent C implementation on vm1); a blockwise Schur elimination of
  G over the 125 construction groups records 125 per-block determinants,
  identical on both nodes, all nonzero, product **62**.

Status: OBS-SPAN-G3's datum is **SUPPLIED** — S4's value is now
consumable by a `blockDet_product`-shaped TIER-F check exactly like S3.
The formal Lean check itself is follow-on work and is NOT claimed here;
S4 remains VERIFIED-C until that check lands. Compute scripts:
`src/gram_blocks_build.py`, `src/gram_blocks_det_numpy.py`,
`src/gram_blocks_det.c`.


## OBS-SPAN-G3 — formal Lean check LANDED (Dec 31, 2026) [obs-span-g3-formal-20261231]

(work_id `hodge-spanning-g3-blockdet-lean-20261231`.)

The formal Lean check named as the follow-on in the OBS-SPAN-G3 addendum above has landed, and obligation S4 is upgraded from VERIFIED-C to VERIFIED-F at the assembly level, in the same sense as S3. The new module is `lean/HodgeGramBlockDet.lean` (10,657 bytes, sha256 `0a5121020dc295451768022e444363ed06057d6cdabe2c0790367ffbf49b92d8`), compiled on prod3 with the fleet image `wst-lean:v4.35.0` (podman, carrier pattern), exit code 0 in 60.3 seconds; the compile log (sha256 `c8fdada461db2f18da7409eea313e4b183197dcfdb7c0e6f27b3f27e7266bf7d`) carries the axiom audit: the five general lemmas depend exactly on the standard axioms [propext, Classical.choice, Quot.sound], the arithmetic checks depend on no axioms or on [propext] only, and sorryAx is absent from every declaration.

The general determinant identity already exists in the pinned Mathlib, and the module records and restates it rather than re-proving it: `Matrix.blockDet_product` is `Matrix.BlockTriangular.det` (the determinant of a block-triangular matrix is the product of the determinants of its diagonal blocks, `Matrix.toSquareBlock`), and `Matrix.blockDet_product_blockDiagonal` is `Matrix.det_blockDiagonal` in the equal-block-size form this Mathlib carries. The corollaries `Matrix.blockDet_unit_blockTriangular` (a block-triangular matrix whose diagonal blocks all have determinant 1 has determinant 1) and `Matrix.blockDet_product_schurForm` (a unit-factor / middle-factor / unit-factor factorization has determinant equal to the product of the middle factor's diagonal block determinants) encode exactly the step the certificate's blockwise Schur elimination relies on: the elimination writes the Gram matrix in block LDU form whose middle factor is block-diagonal with the 125 recorded Schur pivot blocks on the diagonal and whose outer factors are unit block-triangular, so the Gram determinant is the product of the 125 pivot-block determinants. A worked instantiation, `Matrix.blockDet_product_example`, checks the block-diagonal identity over ZMod 109 on three blocks whose determinants are the certificate's first three Schur block determinants (13, 16, 16; product 58 in ZMod 109).

The certificate arithmetic is checked decidably, in the same shape as the S3 check: `gramSchurDets_length` and `gramBlockSizes_length` (125 blocks), `gramBlockSizes_sum` (the block sizes sum to the rank 1,751), `gramSchurDets_all_nonzero` (no zero pivot), `gramBlockDet_product` (the product of the 125 recorded Schur determinants is 62 mod 109), `galoisBlockDet_product` (the pairing side in Galois-block form: 59 · 7^875 = 103 mod 109, one singleton block of determinant 59 and 875 pair blocks of determinant 7), and `gramAssembly` (74² · 103 = 62 mod 109, with 74 the coordinate determinant of `HodgeSpanningClosure.blockDet_product`). The two data lists in the module were transcribed from the certificate by a generator script that re-verified the certificate's arithmetic before emitting the file; no value was hand-transcribed.

The boundary is unchanged in kind: the Schur elimination itself, and the per-block determinants it produced, remain certificate data (VERIFIED-C), exactly as the per-group eliminations do for S3. What is now kernel-backed is the determinant identity that turns the recorded block data into the determinant, and the arithmetic assembly of the recorded values. Nothing in this section promotes a certificate to a geometric proof: (SPAN-Q), (SPAN-Z) as geometric theorems and (DESC) remain OPEN.
