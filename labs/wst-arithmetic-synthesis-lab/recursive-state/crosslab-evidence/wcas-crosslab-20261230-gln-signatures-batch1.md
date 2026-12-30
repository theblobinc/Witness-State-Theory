# GLN typed signature records — batch 1 (Dec 30, 2026)

Source: statement-level census (`recursive-state/gln-census/`, per-family JSONL)
plus the batch-1 port (`gln-port/QUALIFICATION.md`). Signatures are extracted
from DECLARATION STATEMENTS ONLY. Every record below is **LEAD** until its
module is QUALIFIED in the ledger; batch-1 qualification covers ForMathlib
only (54 QUALIFIED of 142 batch files), so the Functoriality / Reciprocity /
AutomorphicForms records are all LEAD at this batch — their modules are
EXTRACTED, not yet ported.

Record format: SIG id — typed signature (domain → codomain / bijection data)
— typed-zero behaviour — witness in census (file, declaration) — state.

## Priority family: Functoriality (6,318 files, 221,308 declarations)

- SIG-GLN-FUNC-BASECHANGE (extends intake SIG-GLN-RECIPROCITY): base-change
  datum ↔ character datum correspondence, stated as an iff/equiv family over
  local fields. Bijection data: census equiv-sample declarations `artin`,
  `blockIndex_finSigmaFinEquiv` (a Fin-index equivalence, i.e. an explicit
  finite bijection), iff-sample `BaseChangeDatumOrCharacters`,
  `em_eq_iff`, `mem_compact_iff_mem_unitaryGroup`. Typed-zero behaviour:
  membership/emptiness stated via iff with the compact/unitary side — the
  empty case is a typed membership state, not a bare zero. State: LEAD.
- SIG-GLN-SATAKE (from intake): Satake parameter ↔ unramified representation
  bijection. Census support: equiv-bearing declarations across the family
  (12 sampled equiv statements, 12 sampled iff statements in the batch-1
  extraction). Typed-zero: unramified = trivial-on-compact typed condition.
  State: LEAD. Bridge: Projection lab Cartan ladder (see integration map).

## Priority family: Reciprocity (5,016 files, 138,606 declarations)

- SIG-GLN-LLC (from intake): Weil–Deligne representation ↔ admissible
  representation bijection preserving L-factors, ε-factors, conductor, dual
  and twist. Census equiv-sample: `groupEquiv_localGLEmbedding` (an explicit
  group equivalence for the local GL embedding), `orderEquiv_star_eq_complexConj`,
  `equiv_mem_adelicLattice_iff`. Typed-zero behaviour: `coe_ratModInt_eq_zero_iff`
  — vanishing of a coerced class stated as an iff against an explicit
  divisibility/membership condition: zero is witnessed by a condition, never
  bare. State: LEAD. Bridge: Hodge rational descent + admission gate.
- SIG-GLN-CLASSFIELD: level-group / stabiliser membership signatures —
  `mem_levelGroup_iff_stabilises_and_congr` (membership ↔ stabilises ∧
  congruence): a two-component typed membership witness. State: LEAD.

## Priority family: AutomorphicForms (7,839 files, 59,514 declarations)

- SIG-GLN-TRACE (from intake): trace-formula term signatures — Hecke
  operator families `ac_T` / `T_ac` (equiv-sample names), homogeneous-part
  membership `mem_homogeneousPart_iff`. Typed-zero behaviour: homogeneous
  components are indexed by degree with the zero component a named graded
  piece (typed empty-magnitude analogue), not an undifferentiated zero.
  State: LEAD. Bridge: Hodge QCR zeta line via Tate/Hecke functional
  equation signatures (intake SIG-GLN-TATE).

## Priority family: ForMathlib (767 files, 11,045 declarations) — batch-1 ported

- SIG-GLN-FM-VALUATION-IFF: valuation ↔ order iff family in
  ForMathlib/Curve/Place.lean — `valuation_le_one_iff` (P.1 f ≤ 1 ↔ 0 ≤ P.ord f),
  `valuation_eq_one_iff`, `residue_eq_zero_iff` (residue = 0 ↔ P.1 f < 1):
  every vanishing statement carries its order-side witness condition.
  Typed-zero behaviour: EXPLICIT — zero on the residue side is typed by a
  strict valuation inequality on the other side of the iff. State: LEAD
  (module not in batch 1; signature from statement only).
- SIG-GLN-FM-EQUIV: equiv-bearing utility declarations —
  `LinearMap.equivOfSurjective_apply`, `algEquivRing`,
  `IsDiscreteValuationRing.maximalIdeal_valuation_isEquiv`: bijection data
  packaged as equivs with apply lemmas. State: LEAD.
- Batch-1 QUALIFIED ForMathlib modules (54; see QUALIFICATION.md) now carry
  compile + axiom-audit receipts; signatures extracted from those modules'
  statements in later batches inherit QUALIFIED-module status — no
  signature in this note is promoted by that fact alone, because the
  signature records above name modules outside the qualified set.

## Method / limits

Extraction was line-based over census statements (name, kind, first
statement line, 200-char cap): equiv-sample = statements containing ≃ or
"equiv", iff-sample = statements containing ↔, 12 of each per family
sampled in census order. This is a signature ATLAS feed for WCAS training
material, not a verification: promotion requires the module's own
qualification receipts.
