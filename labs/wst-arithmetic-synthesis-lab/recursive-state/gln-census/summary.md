# gln-main statement census — summary

Date: 2026-12-30. Source: corpus/ext-tools/gln-main (Apache-2.0), read-only.
Method: line-based regex census (stdlib python extractor gln_extract.py);
sorry_count = lines containing a standalone `sorry` token (sorryAx excluded);
axiom_count = explicit `axiom` declaration lines; imports split intra-gln vs external.

- Files censused: 129,497 (1,237,758,691 bytes of .lean)
- Declarations total: 1,561,108
  - theorem: 1,151,325
  - lemma: 48,173
  - def: 282,353
  - structure: 33,353
  - class: 1,365
  - instance: 17,437
  - abbrev: 27,102
- Intra-gln import edges: 338,059 (distinct targets 127,328); external import edges: 27,833

## Sorry census
Challenge.lean is the ONLY sorry-bearing file in the tree: 516 sorry lines.

## Axiom census
Explicit `axiom` declarations: 0 across 0 files.

## Per-family
- AbcConjecture: 5,183 files, 60,845 decls, 0 sorry lines, 0 axiom decls
- AbelianVarieties: 2,470 files, 33,477 decls, 0 sorry lines, 0 axiom decls
- AlgebraicGeometry: 2,747 files, 61,589 decls, 0 sorry lines, 0 axiom decls
- AnabelianGeometry: 42,847 files, 277,143 decls, 0 sorry lines, 0 axiom decls
- ArtinConjecture: 24,666 files, 241,634 decls, 0 sorry lines, 0 axiom decls
- AutomorphicForms: 7,839 files, 59,514 decls, 0 sorry lines, 0 axiom decls
- Challenge: 1 files, 5,217 decls, 516 sorry lines, 0 axiom decls
- ForMathlib: 767 files, 11,045 decls, 0 sorry lines, 0 axiom decls
- Functoriality: 6,318 files, 221,308 decls, 0 sorry lines, 0 axiom decls
- GaussianModel: 26,908 files, 393,661 decls, 0 sorry lines, 0 axiom decls
- Motives: 1,235 files, 16,063 decls, 0 sorry lines, 0 axiom decls
- PCurvature: 659 files, 7,374 decls, 0 sorry lines, 0 axiom decls
- PadicHodgeTheory: 160 files, 2,919 decls, 0 sorry lines, 0 axiom decls
- Reciprocity: 5,016 files, 138,606 decls, 0 sorry lines, 0 axiom decls
- Results: 1,742 files, 17,306 decls, 0 sorry lines, 0 axiom decls
- ZilberPink: 939 files, 13,407 decls, 0 sorry lines, 0 axiom decls
