# L2S / OMA wp-hodge census — 2026-12-30

GLN-style stdlib line-based declaration census (extractor: `l2s_census.py` in this folder),
run carrier-side on prod3 against the staged collection copy
(`labs/wst-arithmetic-synthesis-lab/l2s-corpus/`, staged 2026-12-30).
Method note: line-based regex census, not a parser — same caveat as the GLN census.

## Totals

- Lean files censused: 426
- Bytes: 107337159
- Declarations: 210146
- Import edges (all `import` lines): 6450
- Intra-OMA import edges: 392 (389 `OMAReductions.*`, 3 `OMAStatements.*`); the rest are Mathlib (6,045) and l2s-lab-local modules (13).
- H-hypothesis defs (`def H<k> : Prop`): 464 across 167 files

## Per area

### oma-statements
- files 1, bytes 8428, declarations 24
- kinds: abbrev 7, def 16, theorem 1
- import edges: 9
- JSONL: oma-statements.jsonl (1603 B, sha256 d4c1be520d8efd1077ffca0e50f1b3aa4a3270ab03c6ec31d3252c825ad8c080)

### oma-reductions
- files 159, bytes 3507113, declarations 2502
- kinds: abbrev 2, def 472, lemma 1404, theorem 624
- import edges: 527
- JSONL: oma-reductions.jsonl (170499 B, sha256 5b6473bd89d6ed3e77e0cb341b698150457db4ec7c5ff955fdb40c4c2b1c4aa5)

### oma-proofs
- files 233, bytes 101766798, declarations 204412
- kinds: abbrev 4947, class 12, def 43106, instance 135, lemma 103444, structure 4215, theorem 48553
- import edges: 5890
- JSONL: oma-proofs.jsonl (8832246 B, sha256 c6562aa742421f17724ccf6fd4cc585659c7d79118c633393b278ef536bf10ad)

### l2s-lab
- files 33, bytes 2054820, declarations 3208
- kinds: def 344, structure 1, theorem 2863
- import edges: 24
- JSONL: l2s-lab.jsonl (165124 B, sha256 b45032fb944536d8cac90155d6979d369a3de3021f20a8218e34d59fb2127cdd)

## Sorry / admit

Exactly ONE sorry-bearing file in the whole corpus: `statements/wp-hodge-conjecture.lean`
(1 `sorry`, 0 `admit`) — the by-design sorry in theorem `main` of the OMA statement file.
All 159 reduction files and all 233 proof files: zero sorry, zero admit (line census).
The l2s-lab staged Lean (33 files, challenges evidence copies): zero sorry, zero admit.

## Provenance

Source: github.com/lefttosolve2/open-math-agents @ main HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28,
Apache-2.0 (LICENSE staged with the corpus). Mirror of record: labs/wst-hodge-lab/upstream/open-math-agents/
(manifest sha 8337f900...). Staging manifest: see the collection note
recursive-state/crosslab-evidence/wcas-crosslab-20261230-l2s-collection.md.
