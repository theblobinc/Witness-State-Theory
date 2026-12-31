# Beyond-the-sextic screening — literature status of the discovery-engine generalization cases

Date: Dec 31, 2026 (America/Whitehorse). Lane: Muse delegated screening lane, work_id `hodge-beyond-sextic-screening-20261231`. Screening only: no compute was run in this lane beyond corpus queries and document reads, and no case below is labelled a discovery.

## Method and scope of the search

The adopted programme (claim ledger Part 31) generalizes the discovery engine beyond the Fermat sextic fourfold in this order: Fermat quartic fourfold (validation case), quintic fourfold (prime degree), septic fourfold (higher-degree classification), octic fourfold (prime power), nonic fourfold (higher 3-primary behaviour), higher-dimensional Fermat varieties, then non-Fermat hypersurfaces. The standing rule is screening first: for each case, establish from the literature whether it is already covered before any compute is spent, querying the wg-faiss corpus and the lab's own documents first.

Two sources were searched for every case.

First, the wg-faiss corpus was queried through the lab's verified native query path (`corpus/corpus-index/query_index.py`, corpus `wcas-crosslab`, three results per query, Dec 31, 2026), with one query per case:

- "Fermat quartic fourfold Hodge conjecture rational Hodge classes"
- "Fermat quintic fourfold Hodge conjecture degree five"
- "Fermat septic fourfold degree seven Hodge conjecture spanning"
- "Fermat octic fourfold degree eight Hodge conjecture"
- "Fermat nonic fourfold degree nine Hodge conjecture"
- "higher dimensional Fermat variety Hodge conjecture Shioda Katsura"
- "non-Fermat hypersurface Hodge conjecture algebraic cycles"

For every one of the seven queries, the retrieved hits were internal crosslab notes only — principally the WCAS run-160 exact recount of the Fermat character counts at degrees 4, 5 and 6, the LeftToSolve signature notes, and upstream-watch bookkeeping. No algebraic-geometry literature was retrieved for any case. This reconfirms the gap already recorded in the lab's standing facts: the corpus contains no retrievable algebraic-geometry literature, so the lab's own documents and claim ledger are the literature record for this screening, and every verdict below is stated against that record. A verdict of UNRESOLVED-IN-OUR-RECORDS is a statement about the scope of this search, never a claim about all literature.

Second, the lab's own documents were read for each case: `docs/FRONTIERS.md` (frontier F3), `docs/VERIFY-20261230-Q14-F3.md` (the Dec 30, 2026 screening and deciding test), `docs/FERMAT_SEPTIC_SPANNING.md`, `docs/HIGHER_FERMAT_CONE_AND_PRODUCT.md`, `docs/proof-obligations.md`, and the claim ledger Parts 44, 45, 70 and 75.

## Per-case verdicts

### 1. Fermat quartic fourfold (degree 4) — COVERED

The quartic fourfold is covered by the classical Fermat theory (Shioda; Aoki–Shioda), as recorded in the literature line of frontier F3 in `docs/FRONTIERS.md` and in the screening section of `docs/VERIFY-20261230-Q14-F3.md`. The lab's rational primitive Hodge character count for degree 4 is 141 (claim ledger Part 44.1, independently reproduced; the WCAS run-160 recount covers degrees 4, 5 and 6). The lab uses this case only as the method-validation control for the generalization machinery, and no novelty is claimed for it.

### 2. Fermat quintic fourfold (degree 5) — PARTIALLY COVERED

What is covered: the rational primitive Hodge character census is 400 (ledger Part 44.1 table, independently reproduced), linear-plane support at degree 5 is complete with deficit zero (`docs/FERMAT_SEPTIC_SPANNING.md` records that the next genuinely deficient degrees in the lab census are 8 and 9), and the F3 character-level sector battery passed at degree 5 on Dec 30, 2026 (100 Galois-orbit sectors of rank 4, sector ranks summing to 400, no unsectored character, per-sector Gram determinants nonzero at unit orbit scale). What remains: the lab's integral-spanning proof candidates cover degrees 6, 7, 8 and 9 only (ledger Parts 44–45, 70, 75), so no degree-5 spanning certificate exists; the 100 degree-5 projector-block scales q_O — the Fourier coefficients of the degree-5 linear planes — are still open at cycle level; and the geometric obligations (Chow-to-Betti, residue identification, rational descent, geometric spanning) remain open at degree 5 exactly as at the sextic. The quintic is therefore the smallest case the screening leaves genuinely unresolved.

### 3. Fermat septic fourfold (degree 7) — PARTIALLY COVERED

What is covered: the lab holds a complete integral-spanning proof candidate at degree 7, conditional on cited published results — principally the integral plane/Pham calculation of Degtyarev–Shimada (arXiv:1405.4683, Theorem 2.2) and the classical integral Pham presentation — with census 1,860 rational primitive Hodge characters and full middle rank 1,861 including h² (`docs/FERMAT_SEPTIC_SPANNING.md`). The finite rank certificate was fully replayed independently, with matrix hash, selected minor and full rank all matching (ledger Part 70). What remains: a recent preprint, *The Chaise Longue Theorem*, reports a much broader theorem for prime degrees; the lab treats that report as an unrefereed lead, claims neither priority nor independent qualification of it, and the lab's own candidate still awaits external mathematical review and Lean formalization, with the geometric obligations open as at the sextic. The corpus search retrieved no septic literature beyond the lab's own record, so the external literature status beyond the lab's citations cannot be settled from corpus plus lab documents alone.

### 4. Fermat octic fourfold (degree 8, prime power) — PARTIALLY COVERED

What is covered: the lab holds a complete integral-spanning proof candidate at degree 8 (`docs/HIGHER_FERMAT_CONE_AND_PRODUCT.md`): census 5,881 primitive characters, of which 3,301 lie in linear-plane support, the cone construction reaching 5,701, and the residual product completion closing the final two multisets (1,1,5,5,6,6) and (2,2,3,3,7,7), 90 permutations each, for full support 5,881 with nothing unreached. The octic product comparison was replayed independently at full strength, entry by entry (ledger Part 75). What remains: the preprint *The Heavy Sack Theorem* reports both integral cases at degrees 8 and 9; the lab claims neither priority nor independent qualification of that paper. The lab's candidate rests on the classical integral Pham presentation, published residue and cycle-class comparison, Lefschetz (1,1), the Shioda–Katsura resolution and the explicitly checked residual comparison, and it still requires independent external review of those applicability arguments and the outstanding Lean geometry. The corpus search retrieved no octic literature beyond the lab's own record.

### 5. Fermat nonic fourfold (degree 9, higher 3-primary behaviour) — PARTIALLY COVERED

What is covered: the lab holds a classical integral-spanning proof candidate at degree 9 using only integral divisor cones (`docs/HIGHER_FERMAT_CONE_AND_PRODUCT.md`): census 8,000 primitive characters, 5,120 in linear-plane support, the full 8,000 reached by cone generators, with the bad prime 3 handled by the streamed rank search whose selected rows were replayed independently by the opposite-pivot packed ternary eliminator (ledger Part 75: planes 5,120, cones 8,000, plus h² giving 8,001). The higher 3-primary behaviour named in the programme is precisely this bad-prime-3 saturation work (surface replacement rounds 171, 64, 3 at degree 9). What remains: the same *Heavy Sack Theorem* lead as at degree 8, external review pending, Lean geometry outstanding, and the geometric obligations open. The corpus search retrieved no nonic literature beyond the lab's own record.

### 6. Higher-dimensional Fermat varieties — UNRESOLVED-IN-OUR-RECORDS

Scope of the search: the lab's frontier, geometry-frontier and proof-obligation documents and a full-text search of the lab's documents for higher-dimensional case work returned nothing — every construction, census and certificate in the lab's record is for fourfolds (six character slots, middle (2,2) classes). The general formalism in `docs/HIGHER_FERMAT_CONE_AND_PRODUCT.md` states its character set H(m,n) for general dimension n, but no case with n other than 4 has been screened, enumerated or certified anywhere in the lab's records. The corpus query for this case returned only unrelated internal notes (a Langlands-handbook intake note, a Projection live-feed note, and the LeftToSolve collection note). This verdict is a statement about our records only: it is not a claim that the higher-dimensional Fermat literature is empty, and no compute should be pointed at a higher-dimensional case until a case-specific literature screening against sources beyond this corpus has been done.

### 7. Non-Fermat hypersurfaces — UNRESOLVED-IN-OUR-RECORDS

Scope of the search: no document in the lab's tree treats a non-Fermat hypersurface case; every lab construction depends on the Fermat character decomposition, which a general hypersurface does not carry. The corpus query for this case returned only internal LeftToSolve and Hodge bookkeeping notes. The lab's own obligation document states the governing fact plainly: the general Hodge conjecture remains open. This verdict is a statement about our records and about the absence of a lab method for this case, not a literature claim.

## Consequence for frontier F3

The smallest genuinely unresolved case on the programme list is unchanged: the **Fermat quintic fourfold (degree 5)**. The quartic is literature-covered and serves as validation only; degrees 7, 8 and 9 each hold a conditional lab proof candidate with full independent finite replays, so what remains at those degrees is review and formalization rather than a first deciding test; degree 5 alone has neither a spanning certificate nor cycle-level sector data. The F3 entry in `docs/FRONTIERS.md` already names the quintic as its deciding test's target (recorded there Dec 30, 2026), so no change to the F3 target is required and none has been made. The next compute this screening licenses, when a lane takes it up, is the degree-5 cycle-level work F3 already names: the 100 projector-block scales q_O for the degree-5 linear planes. No other case on the list should receive compute ahead of it on the strength of this screening.

## Honesty notes

Nothing in this document is a proof of anything. The degrees 7, 8 and 9 items are lab proof candidates conditional on cited published comparison theorems, with finite layers independently replayed; they are not externally reviewed and not Lean-qualified. The two named preprints (Chaise Longue; Heavy Sack) are unrefereed leads recorded with the lab's standing no-priority position. The corpus contains no retrievable algebraic-geometry literature, so literature verdicts rest on the lab's own documents and ledger; where those records do not settle a case's external status, this document says so per case rather than filling the gap.
