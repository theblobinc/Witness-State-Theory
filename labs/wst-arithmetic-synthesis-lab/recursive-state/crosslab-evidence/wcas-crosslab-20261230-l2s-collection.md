# WCAS collection registration — L2S corpus (2026-12-30)

Hugh's direction (Dec 30, 2026, 4:24 PM): the lefttosolve lab and its corpus are
to be pulled into WCAS and ingested, including all the Lean and other files.
This note registers **L2S corpus** as a first-class WCAS collection, on the
GLN/Langlands pattern (Mandates A6/A7): inventory → census → staging into the
ingest-scanned areas → Tier-S signature extraction. Registered for the WCAS
5-minute runs to pick up under Mandates A5/A7; the corpuswide coverage ledger
entry should be created from this note (no `corpuswide-coverage.md` existed in
the WCAS tree at registration time).

## Sources and provenance

- **OMA wp-hodge corpus:** github.com/lefttosolve2/open-math-agents @ main HEAD
  `5a5887fc46e7df78fc997c898e0e174e1ba30b28`, Apache-2.0 (LICENSE staged with the
  files; per-file credit headers preserved — statement credit @Hennyrick).
  Mirror of record: `labs/wst-hodge-lab/upstream/open-math-agents/`
  (manifest `upstream/open-math-agents-MANIFEST.json`, sha256 `8337f900…`).
- **L2S lab:** `labs/wst-lefttosolve-lab/` — the Dec 27, 2026 integration
  (discovery/matching/checker-receipt adapter; per its README an integration
  scaffold, not a solver).

## Inventory (verified on prod4, Dec 30, 2026)

- OMA corpus: **394 files, 105,293,697 B** — statements 1, reductions 159,
  proofs 233, LICENSE 1; all content files are `.lean` (393).
- L2S lab (whole tree): 5,450 files, 1,576,662,421 B — dominated by `runtime/`
  (5,248 files: live state, container build/qualification dirs, and a
  `checkouts/official-review` working checkout). Substantive areas staged
  (below): root docs (README/STATE/AGENTS/docs-adapter-qualification),
  `src/` (14 modules), `tests/` (11), `infra/`, `config/`, `challenges/`
  (incl. `hodge/` and `collatz/` evidence), `lean-toolchain/`.
  **`runtime/` and `mirror/` were NOT staged**: runtime is live adapter state
  (locks, logs, build dirs, a duplicate working checkout), and `mirror/` is the
  separately-managed full-repo mirror area (clone in progress at registration
  time — `mirror/clone-status.json` state "cloning", 2026-12-30T23:16:05Z).

## Staging (ingest boundary respected — ingest_cycle.py never run, no store lock touched)

The standing cycle scans (verified from `corpus/corpus-index/ingest_cycle.py`):
every `labs/wst-*` tree for `.md/.txt/.tex/.lean/.rst` files ≤ 3 MB (corpus tag
`lab:<tree>`), plus EXTRA_TREES, plus `recursive-state/crosslab-evidence/*.md`
(tag `wcas-crosslab`). Staging therefore put collection copies **inside the
WCAS lab tree**:

- `labs/wst-arithmetic-synthesis-lab/l2s-corpus/oma-open-math-agents/` — the
  complete OMA corpus, 394 files, 105,293,697 B, repo-relative paths preserved.
- `labs/wst-arithmetic-synthesis-lab/l2s-corpus/l2s-lab/` — the l2s lab's
  substantive areas, 173 files, 3,247,714 B.
- **Total staged: 567 files, 108,541,411 B. Dedupe-skipped: 0** (fresh staging
  area; every file sha256-recorded in the staging manifest, held with this run's
  records — per-file sha256 for all 567 files).
- The same files are independently ingest-eligible in their home trees
  (`lab:wst-hodge-lab`, `lab:wst-lefttosolve-lab`); the store is hash-keyed, so
  the WCAS-tree copies register the collection under WCAS's own tag without
  re-deriving anything.
- **Positive control (Dec 30, 2026):** `query_index.py --corpus lab` already
  retrieves OMA proof files from the Hodge-tree copies (3 hits for a
  projPt/Hermitian-projector query) — the corpus is live in wg-faiss; the
  WCAS-tree staged copies join the same scan on the next cycle.

## Census (recursive-state/l2s-census/)

GLN-style stdlib line census, run carrier-side on prod3. **426 Lean files,
210,146 declarations, 6,450 import edges** (392 intra-OMA: 389 `OMAReductions.*`
+ 3 `OMAStatements.*`; 6,045 Mathlib), **464 `def H<k>` hypothesis defs** across
167 files. Per area: statements 1 file / 24 declarations; reductions 159 files /
2,502 declarations; proofs 233 files / 204,412 declarations; l2s-lab staged Lean
33 files / 3,208 declarations.
**Sorry audit: exactly ONE sorry-bearing file** — `statements/wp-hodge-conjecture.lean`
(1 sorry, 0 admit; the by-design sorry in `main`). All 159 reductions and all 233
proofs: zero sorry, zero admit (line census). Census JSONL + summary + manifest:
`recursive-state/l2s-census/` (manifest sha256 `4b44cbce…`).

## Signatures

Tier-S extraction from the statement + three root reductions:
`wcas-crosslab-20261230-l2s-signatures.md` (this folder). Headline: the OMA
signatures match our open obligations at statement-shape level only; the
mismatch set {Q4 cycle-class correspondence, Q5 residue data, Q6 geometric
spanning content} is exactly the geometric layer the OMA tree encodes as
hypotheses. Open cores: R1.H3 / R2.H3 / R3.H2 (one signature, three encodings);
96 untouched frontier leaves registry-wide. All signatures are LEADs.

## Already covered (not re-staged)

- `labs/wst-hodge-lab/upstream/rationalhodge/` (1,299 files @ `7c99f327`) and
  `upstream/formal-research/` Hodge scope (36 files @ `f754de19`): already
  inside the scanned Hodge lab tree and already covered by ~95 crosslab-evidence
  watch notes; **not duplicated** into the WCAS tree. Recorded here as covered
  by the lab-tree scan + watch notes.

## Standing follow-on duties (for the WCAS rotation)

1. **Patrick pr-branches set:** `labs/wst-hodge-lab/upstream/open-math-agents-pr-branches/`
   did **not** exist at registration time (a parallel agent is landing the 17
   unmerged PR file-slots from PRs #402823/#405404/#406851). When it lands:
   stage it into `l2s-corpus/oma-open-math-agents-pr-branches/` (clearly marked
   UNMERGED), extend the census with a `oma-pr-branches` area, and note the
   delta in a follow-up crosslab note. Do not merge it into the main corpus copy.
2. **Mirror deltas:** the l2s lab's full-repo mirror (server timer, separate
   setup) keeps upstream main current in the l2s lab. On the A7 rotation,
   re-stage **deltas only** (changed files by sha256 against the staging
   manifest) rather than re-ingesting wholesale; upstream HEAD at registration:
   `5a5887fc…`.
3. **Retrieval control:** after one full ingest cycle, re-run the positive
   control against the WCAS-tree copies (query for `SmallSupport` /
   `OffDiagonalTest` under corpus `lab` and confirm `l2s-corpus/` paths hit);
   a staged item unretrievable after one full cycle is a defect to report.

## Disk (Dec 30, 2026)

Math tree total 90,490,244,457 B; WCAS corpus folder
(`labs/wst-arithmetic-synthesis-lab/corpus/`) 31,460,950,426 B is quota-separate;
quota number (tree minus corpus folder) = **59,029,294,031 B**, under the 100 GB cap.

## Handoff

Registered to the WCAS coordination topic, work id
`wcas-l2s-collection-20261230`.
