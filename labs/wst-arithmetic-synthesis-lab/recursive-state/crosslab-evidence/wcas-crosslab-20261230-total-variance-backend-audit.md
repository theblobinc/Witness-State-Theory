# Backend audit — law of total variance / total expectation machinery in the xavi-wg backend

Date: Dec 30, 2026 (America/Whitehorse). Auditor: Muse (WCAS cross-lab evidence lane).
Trigger: Hugh's remark (Dec 30, 2026, 5:26 PM) that "a lot of the xavi-wg backend
already uses that quite a bit here and there", made while sharing the
E[X²] = τ² + (σ² + μ²) derivation, and his approval (5:30 PM) of an audit to
verify or refute it. This audit is read-only: no backend code was edited.

## Method

Fingerprint scan over code files (extensions .py/.js/.ts/.php/.rs/.go/.jl/.r/.sh,
files ≤ 2 MB) for: `welford`, `parallel variance`, Chan-style merge/pooled-variance
identifiers, `total_variance` / "law of total" / variance-decomposition names,
mixture and second-moment formulas (`mean**2 +`, `var + mean**2`, `E[X^2]`),
conditional-expectation / expected-value / Rao–Blackwell terms, running/online/
incremental mean-variance accumulators, reciprocal-rank-fusion (RRF) terms, and
group/weighted mean-variance aggregation. Every candidate site was then read and
classified by hand as (a) genuine total-variance / total-expectation decomposition,
(b) adjacent aggregation that is not the same mathematics, or (c) false positive.

Coverage (≈51,700 code files): /datastore2/xavi-search (2,210 files),
/datastore2/xavi-wg/xavi-runtime (2,397), /datastore2/xavi-wg/xavi-router (399),
both copies of the meta-recurrence loop (298 + 69), /datastore2/xavi-wg/cluster
(1,979) plus bin/contracts/dedupe/formal (74), /datastore2/xavi-wg/data (3,554),
the 693 code files at the /datastore2/xavi-wg root, and the math tree's labs
(6,181), campaign (33,867) and corpus-index (54). Targeted greps covered
/var/www/xavi. Not scanned: /datastore2/xavi-wg/archive (historical copies),
the root-level corpus data tree (data, not code), and binary/compiled artefacts.
A full recursive scan of /var/www/xavi did not complete; the strong fingerprints
were grepped there directly instead (results below).

## Verdict on Hugh's remark

Partially confirmed, with a precise shape. The backend does **not** use the
pattern diffusely "here and there". The genuine law of total variance exists in
exactly **one** first-party module — where it is implemented explicitly, named
as such, and self-verified — plus its snapshot copies and its test. Everywhere
else, the fingerprints resolve to adjacent aggregation with different
mathematics, or to false positives. No Welford / Chan et al. parallel-variance
accumulator exists anywhere in the scanned code, and no second
total-expectation decomposition exists. The reusable piece is the one module
below; the search RRF merge and the recurrence loop's mixture strategy are the
spirit-level analogues Hugh is likely also remembering, but they are not the
same mathematics.

## (a) Genuine — one module, two call sites, one test

**`/datastore2/xavi-wg/xavi-runtime/app/xavi_runtime/probabilistic_relations.py`**
(first-party runtime code; 19,992 bytes).

- `context_mixture(source, target, contexts)` (lines 131–183) groups paired
  binary observations by a context key, computes each context's conditional
  probability `p_b_given_a` (Beta–Bernoulli smoothed via `score_counts`), and
  combines the groups with weights `weight_given_a`:
  - mixture mean `mixture_p_b_given_a = Σ w_c · p_c` — the law of total
    expectation;
  - `expected_conditional_variance = Σ w_c · p_c(1 − p_c)` — E[Var(X|C)];
  - `variance_of_conditional_expectation = Σ w_c · (p_c − p̄)²` — Var(E[X|C]);
  - `total_variance = within + between`, emitted under the literal key
    `"law_total_variance"`, and **self-checked** against the direct Bernoulli
    variance `p̄(1 − p̄)` with a `residual` field (total − direct).
  This is exactly the decomposition in Hugh's image, in its Bernoulli form:
  each context's conditional variance p(1−p) plays the role of τ².
- `multiway_cooccurrence_score(...)` (same file, ~lines 395–435) applies the
  identical within/between/total decomposition to multiway joint rates.
- The module is live machinery, not dead code: `temporal_hypergraph.py` in the
  same package imports `score_relation`, `apply_fdr_to_scores` and
  `multiway_cooccurrence_score` (lines 538, 574, 615), so the decomposition
  runs in the runtime's relation-scoring path.
- A test names the intent outright: `test_context_mixture_implements_law_of_total_variance`
  in `tests/test_probabilistic_relations.py`, asserting total == direct check
  and residual ≈ 0. The test was found in the Nov 17 node-source-release
  snapshot at `/datastore2/xavi-wg/cluster/.node-source-release-20261117/verify/tests/`;
  it was not found under the live xavi-runtime tree in this audit. Snapshot
  copies of the module itself also appear in that release tree (same content,
  counted once here).
- Form: a reusable utility (pure functions, schema-versioned output
  `wgrnn-compound-relation-mixture/v1`), not an ad-hoc inline computation.

## (b) Adjacent aggregation — related shape, different mathematics

- **Search RRF merge** — `/datastore2/xavi-search/src/xavi_search/app.py`
  (~line 777): merged score `xavi_rrf = Σ_engines 1/(60 + rank)` plus a
  consensus tier by engine count. This combines per-engine evidence into one
  ranking score; it conditions on nothing and computes no moments. (The same
  pattern appears in the Images mode handler/title-evidence code.)
- **Recurrence mixture strategy** —
  `/datastore4/xavi-wg/xavi-meta-recurrence-loop/prediction_mixture_v1.py`:
  an equal-weight mixture of two predictive distributions, q = (p + b)/2.
  A mixture of distributions, but no moment decomposition is computed;
  `prediction_comparative_outcomes_v1.py`, `prediction_timing_strata_v1.py`,
  `prediction_summary_v1.py` and `prediction_coverage_v1.py` only carry the
  strategy's name and outcome counts.
- **Online mean only** —
  `/datastore2/xavi-wg/xavi-runtime/app/xavi_runtime/recurrent_collapse_guard.py`:
  `running_mean_log_gain = log_gain_sum / observation_count`. A cumulative
  average accumulator; no variance is tracked or combined.
- **Quantum expectation values** (math tree, not the backend proper) —
  `labs/wst-quantum-information/wsqit/core.py`: `expectation(rho, op) = Tr(ρ·op)`.
  Genuine expectation values in the Born-rule sense, with no conditioning
  split; a different construction.

## (c) False positives (the bulk of the raw hits)

- Vendored third-party code: numpy/pydantic and other `.pylibs` copies in the
  memory-stack vendor tree; llama.cpp and ComfyUI trees under xavi-runtime
  third-party and under data/federation-runtime staged copies; pip's vendored
  packages inside xavi-search state. None of this is xavi-wg's own backend.
- The third-party open-jev-2b router evaluation code (xavi-runtime third-party):
  "expected" occurs in validation error strings; its 53-hit "mixture" file
  (`reports/community-diversity-v3/audit_integration.py`) is dataset-mixture
  curation, not moments.
- `wg_srnn.py` (xavi-runtime app): its group-pattern hits are witness metadata
  identifiers (`independence_group`, `group_id`); the file contains no
  variance or weighted-moment code at all.
- Campaign tree (33,867 files): "expected" in verification scripts
  (expected-vs-actual assertions) and a diffuse "mixture" (at most 4 hits per
  file across 1,523 files, in WST identification-record verifiers) —
  terminology, not machinery. No total-variance, Welford, or accumulator hits.
- Imported rationalhodge files in the Hodge lab: "mixture" = mixture-of-experts
  (MoE) module names. The lefttosolve lab's RRF hit is a shell script in a
  runtime checkout.
- `/var/www/xavi/live/application/controllers/single_page/rnn_chat.php.pre-pg-bak`:
  a comment mentions a "law of total invariance" — a different concept, in a
  backup file; the live `rnn_chat.php` has no match. The geo-view `names-*.json`
  matches are data files.
- Clean zero-hit areas: all 693 code files at the /datastore2/xavi-wg root;
  all 399 xavi-router files; all 54 corpus-index files; contracts and dedupe.

## Reuse assessment for the labs

- **Collatz census moments over residue classes:** `context_mixture` is
  Bernoulli-specialized (binary outcomes, per-context p(1−p)), so the function
  cannot be called as-is for stopping-time or descent statistics. What ports
  directly is its combine pattern and output discipline: group → per-group
  (weight, conditional mean, conditional variance) → within/between/total,
  with a residual self-check against a direct computation. A residue-class
  census would supply the per-class moments from the affine form of the map
  on each class and combine them through exactly this pattern.
- **WCAS statistics:** no general (w, μ, σ²) group-combine utility exists
  anywhere in the backend; generalizing this module's Bernoulli case is the
  shortest path to one, and its within/between split is the typed signature
  to record in the atlas.
- **Recurrence / search scoring:** already served by their own aggregation
  (RRF, equal-weight mixture); the probabilistic-relations module is the
  reference implementation to cite when a lab needs the actual decomposition.

## Bottom line

Hugh's memory is right that the backend contains the law of total variance,
and wrong only about its spread: it lives in one well-built place —
`xavi_runtime/probabilistic_relations.py`, used by the temporal-hypergraph
relation scoring — not throughout the backend. If the labs adopt the
conditioning speedup, they adopt (and generalize) that module's pattern;
there is no other in-house implementation to reuse.
