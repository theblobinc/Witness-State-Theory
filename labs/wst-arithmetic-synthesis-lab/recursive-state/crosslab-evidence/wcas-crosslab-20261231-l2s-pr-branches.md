# WCAS L2S corpus — Patrick PR-branches set staged (2026-12-31)

work_id: `wcas-pr-branches-stage-20261231`. This note discharges standing
follow-on duty 1 of `wcas-crosslab-20261230-l2s-collection.md`.

## The set, as enumerated from our records

Patrick Kelava's (patrickkelava1994-bot) unmerged pull-request files against
lefttosolve2/open-math-agents: 17 file-slots across three open PR branches,
deduplicated to **14 unique files, 446,125 B**, already landed in our tree at
`labs/wst-hodge-lab/upstream/open-math-agents-pr-branches/` with the source
manifest `labs/wst-hodge-lab/upstream/open-math-agents-pr-branches-MANIFEST.json`
(per-file source PRs, branches, branch head SHAs, sha256). Source PRs:
#402823 (branch `batch-wp-hodge-r3-h2-two-tate`, head 042f2979…),
#405404 (branch `batch-wp-hodge-wave1`, head f201f138…),
#406851 (branch `batch-wp-hodge-frontier`, head 79fa0f9d…).
PR #405430 is a byte-duplicate resubmission of #405404 and was skipped at
source. Per the LTS theorem inventory (Dec 30, 2026), this set discharges no
frontier leaf of the main tree.

## Staging (Dec 31, 2026)

Staged into `labs/wst-arithmetic-synthesis-lab/l2s-corpus/oma-open-math-agents-pr-branches/`,
repo-relative paths preserved (proofs/ 9 files, reductions/ 5 files), plus the
source set's README.md copied verbatim. **Every staged file's sha256 was
verified against the source manifest at staging time (14/14 match, sizes
match).** Staging manifest: `MANIFEST.json` in the staged directory
(sha256 a86d1fa03444272ac844a7cce91b2c144d2cbb216a45bcba2c63c09cc3e67c52),
carrying per-file source PRs, branches, branch head SHAs, sha256, size, and
the UNMERGED marking.

Provenance discipline: this is **peer material** (author Patrick Kelava;
licence Apache-2.0, the upstream repository licence). It is staged as a
corpus/reference set only — NOT merged into the main OMA corpus copy
(`l2s-corpus/oma-open-math-agents/`), not re-labelled as ours, and nothing
was executed from it.

## Census extension (area `oma-pr-branches`)

Same instrument as the Dec 30 census (`recursive-state/l2s-census/l2s_census.py`),
run over the staged set; JSONL at `recursive-state/l2s-census/oma-pr-branches.jsonl`,
summary at `recursive-state/l2s-census/oma-pr-branches-summary.json`:

- **14 Lean files, 446,125 B, 446 declarations** (theorem 264, def 161,
  lemma 15, abbrev 5, structure 1), **25 import edges** (0 resolved intra-set
  by basename — the files import main-tree OMA/Mathlib modules), **13
  `def H<k>` hypothesis defs**, **zero sorry/admit in any file**.
- Per subarea: proofs 9 files / 264,330 B / 270 declarations; reductions
  5 files / 181,795 B / 176 declarations.
- Comparison with the existing L2S census (Dec 30, 2026): the collection
  grows from 426 Lean files / 210,146 declarations / 6,450 import edges to
  **440 Lean files / 210,592 declarations** with this area added; the staged
  collection total grows from 567 files / 108,541,411 B to **581 files /
  108,987,536 B** (plus the staged MANIFEST.json and README in the new area).

## Retrieval positive control

Query (wg-faiss sketch space, corpus `lab`):
`wp-hodge-conjecture R2.H3.R3.H1.R2 reduction support lowering` — target: the
PR-only reduction `reductions/wp-hodge-conjecture.R2.H3.R3.H1.R2.lean`.
Result: **the exact target content was retrieved as the top hit** (score
0.6918, chunk `b8fef96c8c6a05a8`, corpus `lab:wst-hodge-lab`). The hit's
source file (`labs/wst-hodge-lab/lean/imported/rationalhodge/R_wp_hodge_conjecture_R2_H3_R3_H1_R2.lean`)
is **byte-identical** to the staged file — sha256
`2eef27c1a0fb338773de9da2c8e2b707c41a637fbe9f8e9ff62775c071ccd392` on both —
so the store holds and returns the staged set's content. Honest qualification:
path-level attribution currently points at the earlier-ingested identical
copy, not at the `l2s-corpus/` path; the staged copies were placed minutes
before the query and join the scan on the next ingest cycle. Per duty 3 of
the Dec 30 collection note, a staged item unretrievable *after one full
ingest cycle* is the defect criterion — content-level control PASSES now;
the path-level re-check is owed after the first full cycle that includes
the staged area.
