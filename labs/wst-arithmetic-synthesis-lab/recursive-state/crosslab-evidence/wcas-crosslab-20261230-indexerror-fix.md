# wcas-crosslab query_index.py IndexError — root cause, fix, self-correction

Date: 2026-12-30 (Hugh's direct order, 10:33 AM: "fix that and maybe make it so its capable of fixing its self and self correcting")
Status: FIXED and verified by effect. Defect classification was INTERMITTENT (12 consecutive positive controls passed, then recurred at WCAS run 1023 and in the same-cycle Collatz check).

## Root cause (mechanism, with evidence)

`query_index.py` builds its keep-filter from `chunks_meta.jsonl` and then indexes
the vector arrays with it (`neural = neural[keep]`, line 90 of the pre-fix file).
That is only safe if all four store components have identical row counts.

`ingest_cycle.py`'s index-add stage published the four components NON-atomically
as a set (pre-fix lines 600-606): it APPENDED the new lines to
`chunks_meta.jsonl` FIRST, then replaced `vectors_sketch.npy`,
`vectors_neural.npy`, `neural_mask.npy` one at a time via `_atomic_index_save`
(each file individually atomic; the set is not). `vectors_neural.npy` is
~2.5 GB, so the publish window lasts minutes. Store file mtimes for the
2026-12-30 10:23 cycle show the spread directly: chunks_meta.jsonl 10:24:06,
vectors_sketch.npy 10:24:07, vectors_neural.npy 10:28:29, neural_mask.npy
10:29:41 (-0700).

A query landing in that window loads len(metas) larger than neural.shape[0]
and the keep-filter raises, e.g. run 1023: "index 807413 is out of bounds for
axis 0 with size 807413" (metas 807,414 vs neural 807,413 — one cycle's tail).
Any corpus filter crashes in the window; the crosslab positive controls are
simply the queries that most often land right after a cycle. Outside the
window the store is aligned, which is why the defect looked intermittent and
why "general corpus works".

## The fix (two layers)

1. `corpus/corpus-index/query_index.py` (sha 7c2e8d57... -> c4620d58...;
   backup `query_index.py.bak-20261230T1747Z-fixidx` alongside):
   - `load_dir` now passes every store directory through
     `_align_and_repair`: all components are aligned to len(metas) on load,
     so no query can ever index out of bounds, whatever a concurrent ingest
     publish is doing. A torn final meta line (append caught mid-write) is
     dropped with a logged warning instead of crashing the parse.
   - SELF-CORRECTION: on detecting a misalignment, the loader repairs it
     from the store's own durable source (chunks_meta.jsonl): a lagging
     sketch tail is recomputed exactly (sb.project is a deterministic
     function of the chunk text), a lagging neural tail is zero-padded with
     mask False (exactly how ingest itself represents not-yet-embedded
     chunks), surplus array rows with no meta are truncated. The repair is
     written back atomically (temp file + rename, the store's own
     `_atomic_index_save` pattern) ONLY when no live ingest cycle holds
     `store/.cycle.lock` (pid liveness checked, unreadable lock treated as
     live) and no other query holds the repair lock; otherwise the
     alignment stands in memory for that query and the deferral is logged.
     Every detection, repair, verification, and deferral is appended to
     `corpus-index/query_index_corrections.log` and echoed to stderr. The
     write-back is verified in-process by re-reading the written shapes.
2. `corpus/corpus-index/ingest_cycle.py` (sha 3abe8a9d... -> 94df90fe...;
   backup `ingest_cycle.py.bak-20261230T1747Z-fixidx` alongside): the
   index-add publish order is reversed — the three vector components are
   saved FIRST and `chunks_meta.jsonl` is appended LAST, as the commit
   point, with an explanatory comment at the site. No other ingest
   behaviour changed; `ingest_guard.py` is byte-identical
   (sha 9803b394...) and the crontab was not touched. No ingest cycle was
   run to test this; the query-side behaviour was tested directly (below).

## Verification receipts

- Positive control (the query class that crashed): `query_index.py "Cartan
  ladder determinant cofactor gcd" --corpus wcas-crosslab --k 3` on prod4
  returned 3 hits (top: wcas-crosslab-20261230-1013.md, sketch 0.399),
  exit clean.
- General-corpus control: `--corpus langlands-handbook` query "local
  Langlands correspondence GL(2) L-factors epsilon factors" returned
  2 hits, exit clean.
- Regression test (scratch store at /tmp/qfix-test on prod4, driver
  /tmp/run_regression.py): a synthetic 6-chunk store with neural and mask
  truncated by exactly one entry (the production crash geometry).
  Pre-fix code: rc=1, `IndexError: index 5 is out of bounds for axis 0
  with size 5` — exact reproduction. Fixed code, first run: rc=0, 2 hits,
  corrections log records the misalignment (sizes metas 6 / sketch 6 /
  neural 5 / mask 5) and "write-back repaired ['vectors_neural.npy',
  'neural_mask.npy'] ... verified=True"; store on disk afterwards:
  neural_rows=6, mask_rows=6. Second run: rc=0, 2 hits, NO new correction
  lines — the repair is durable, not per-query survival.
- No ingest lock was touched: `store/.cycle.lock` still holds its
  (verified-dead) pid 3554723, untouched; the guard archives it at the
  next cycle start, as designed. The real store was aligned during the
  control queries, so no real-store correction has been logged yet;
  `query_index_corrections.log` will appear on the first post-growth
  detection.

## Standing behaviour from now on

A query that lands during or right after an ingest publish no longer
crashes: it aligns, logs, and — when the store is not under a live cycle —
repairs the lagging component so the next query finds a consistent index.
Retrieval verification of crosslab notes is no longer blocked-by-defect;
a future IndexError-class failure should be read against
`query_index_corrections.log` first.
