# STATE — WST Witness Research Lab

Current-state head + append-only run ledger. Tree:
`/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-witness-research/`

## Current state head (Dec 28, 2026)

- Lab created Dec 28, 2026 at Hugh's direction, to TEST the Local
  Witness-Seeking Research Agent Contract v1.0
  (`local-witness-research-agent@v1.0`, `sandbox-test-only`,
  `production_eligible: false`). Stage 1 (WR-M2/M3/M5/M7) was implemented
  and conformance-tested on Dec 28, 2026 — see the stage-1 ledger entry
  at the end of this file; the remaining §17 nodes are seeded as the
  tech tree below. Nothing in this lab has production authority.
- Contract package vendored verbatim at `contract-package/v1.0/`,
  verified against its own MANIFEST.sha256 on prod4:
  **13/13 files OK, 0 bad** (`sha256sum -c` rc 0; build receipt
  `results/build-receipt-20261228.json`, summary
  `results/build-summary-20261228.json`). Source zip sha256
  `10f275754036d8a378872dc56d3ab432dc54205894449907314b8012b2488e9b`
  (supplied by Hugh Dec 28, 2026, from his associate). The same manifest
  check also passed on the extracted copy before transfer (13/13 OK).
- First receipt — package validator against the VENDORED copy: run on
  **prod3 (tbi-production-3)** via the carrier pattern (share-staged
  tarball, sha `9f9ee695e00c954bf2885061d82069b6ad10acc5ef812ee22706fd985483fdef`),
  system python3.12, **exit code 0**, stdout exactly the expected eight
  lines (5× SCHEMA_OK, EXAMPLE_OK, INTAKE_GUARD_OK, PROMOTION_GUARD_OK),
  stderr empty — matching the package's own `tests/validation_result.json`.
  Receipt: `results/validator-run-20261228.json`.
- Disk (two-number rule, Dec 28, 2026): math tree total
  **87,621,485,400 B**; WCAS corpus (quota-excluded)
  **31,446,511,397 B**; quota number **56,174,974,003 B** — over the
  50 GB alert, under the 100 GB cap.
- WR-GOAL-001 snapshot-availability probe (current tree, Dec 28, 2026):
  all four WST-side paths named in the goal's pinned snapshot EXIST in the
  current prod4 working tree — `lean/drafts/HodgeKalmarTwistedRecurrence.lean`
  (1,665 B), `docs/KALMAR_SIGNED_KUMMER_BOUNDARY.md` (6,698 B),
  `src/kalmar_signed_kummer_boundary.py` (4,967 B),
  `witnesses/kalmar-signed-kummer-boundary-20261228.json` (19,886 B).
  The drafts folder also holds `HodgeKalmarBoundaryConvolution.lean`
  (arrived in the Hodge lab Dec 28, 2026 — a DIFFERENT file, not one of
  the pinned paths). Caveats, recorded honestly: the working-tree HEAD is
  `35c3877695de45da524de3315ac636ab1d79eb57`, NOT the pinned
  `ee9d0f3887e510cffdb8562cdb4e3bdae369bf70`; the pinned commit DOES exist
  as a commit object in the local clone (`git cat-file -t` → `commit`),
  so a WR-M3 loader can materialize it read-only, but path digests AT the
  pinned commit have not yet been compared — the pinned snapshot is NOT
  yet bound. The rationalhodge snapshot
  (`ebc2cb1e51464e8e24372b31e5730dd2b10f117e`) was not checked (no local
  clone verified). Per the goal's own stop condition, WR-GOAL-001 stays
  Unresolved until WR-M3 binds both snapshots by digest.

## Tech tree

Node states are witness classifications (campaign/WITNESS_TECH_TREE.md);
transitions follow hysteresis Amendment 1 (two thresholds; between
thresholds the state is held). Cheapest next probe is named per node.

- **WR-M1** — Local llama-server adapter, loopback-only, producing
  LocalRuntimeWitness/v1 levels 0–5 (contract §7; levels 6–7 gated on
  M2–M7 smoke tests). State: **Unresolved**. Probe: inventory local
  llama-server availability + a registered model asset on a compute node
  (prod3/vm1), record a level-0 `declared` witness.
- **WR-M2** — Goal binder: ResearchGoal/v1 loader + validator against
  `contract-package/v1.0/schemas/research_goal_v1.schema.json`.
  State: **Realized** (Dec 28, 2026 — `src/wr_goal.py`; conformance
  **B** PASS on prod3, 5 tests; the Kalmár goal is bound in the store,
  see the stage-1 ledger entry).
- **WR-M3** — Pinned snapshot loader: read-only, commit-SHA-bound source
  records (repository, commit, path, file digest). State: **Realized** (Dec 28, 2026 — `src/wr_snapshot.py`;
  conformance **C** PASS on prod3, 5 tests, incl. branch/short-SHA pins
  rejected with no HEAD fallback. The WST Kalmár leg is digest-bound at
  the pinned commit; the rationalhodge leg is snapshot_unavailable —
  see the stage-1 ledger entry).
- **WR-M4** — Local text/symbol search over pinned snapshots only.
  State: **Unresolved** (prerequisite WR-M3). Probe: symbol search for the
  Kalmár totient generating functions over the WR-M3 snapshot;
  conformance **N** discipline (absence = `not_found_in_snapshot`).
- **WR-M5** — Candidate emitter (WitnessCandidate/v1) + promotion guard:
  `kernel_checked` without a Lean receipt MUST be rejected.
  State: **Realized** (Dec 28, 2026 — `src/wr_candidate.py`;
  conformance **D** PASS on prod3, 11 tests, incl. no-receipt and
  signals-only promotions denied).
- **WR-M6** — Verifier adapters: exact-Python first; Lean strict via the
  fleet lean family on prod3/vm1 (never compile on prod4), with statement
  binding + axiom audit. State: **Unresolved** (Lean leg gated on the
  fleet lean image — the known olean-permissions defect / leanfix repin
  is a sibling-lab repair, tracked there). Probe: exact-Python adapter
  replaying the Kalmár coefficient identity on a bounded bidegree box,
  scope stated exactly; conformance **E, G, H** are the exit tests.
- **WR-M7** — JSONL witness/receipt store: immutable records, failures
  retained. State: **Realized** (Dec 28, 2026 — `src/wr_store.py`;
  conformance **F** PASS on prod3, 4 tests; the store now holds the
  bound Kalmár goal, both snapshot manifests, and the rationalhodge
  failure records).
- **WR-M8** — Conformance suite A–O as executable tests. State:
  **Unresolved** (gated on M1–M7). Sub-nodes: A local-only, B goal
  binding (WR-M2), C snapshot pinning (WR-M3), D promotion guard
  (WR-M5), E Lean binding (WR-M6), F failure retention (WR-M7),
  G finite scope, H interval, I asset-intake safety, J sidecar
  compatibility, K resource caps, L mutation denial, M prompt-injection
  isolation, N unknown-vs-false, O human-review separation. Probe: stand
  up the test harness skeleton in `tests/` with B/C/D/F wired first
  (they need no model).
- **WR-ASSET-001** — The `concatenated.txt` / "argon" intake.
  State: **Unresolved**. `auto_load_allowed: false`. The file has NOT
  been located; nothing about it is assumed (contract §6.2). Next
  observations, exactly as in `goals/asset-intake-concatenated-argon.json`:
  actual path and file bytes; SHA-256 digest and byte size; declared and
  detected file format; source/provenance and licence; whether the file
  is weights, a dataset, source text, activation data, or a sidecar;
  architecture and base-model identity if it is a model asset.
  Conformance **I** is the standing guard.
- **WR-GOAL-001** — First test goal: `kalmar-boundary-audit-001`
  (`goals/kalmar-boundary-audit-001.json`, copied verbatim from the
  package examples; sha256
  `463d4f6e7473f97b62181ab306380d489e0fd29bbb8bff2968601ccc18cce195`).
  AUDIT of the all-orders z = −1 Kalmár boundary coefficient identity —
  arithmetic identity only; geometric transport explicitly excluded by
  the goal. State: **Unresolved**. First probe (DONE at build, see head):
  the four WST-side pinned paths exist in the current tree, the pinned
  WST commit exists as a local git object, but the snapshot is not yet
  digest-bound and the rationalhodge snapshot is unchecked — the goal's
  own stop condition (unavailable snapshot → inconclusive) therefore
  keeps it Unresolved until WR-M3 binds both snapshots. Stage-1
  outcome (Dec 28, 2026): the WST leg IS digest-bound; the
  rationalhodge leg is snapshot_unavailable (no local clone
  reachable) — so the goal stays Unresolved and the audit was not run.

## Run ledger

### 2026-12-28 — Build run (main chat / Muse)

- Package verified against its own MANIFEST.sha256 (extracted copy,
  13/13 OK) and vendored verbatim into `contract-package/v1.0/`;
  re-verified on prod4 after landing (13/13 OK, rc 0).
  Transfer: gzip tarball (26,703 B, sha256
  `9f9ee695e00c954bf2885061d82069b6ad10acc5ef812ee22706fd985483fdef`)
  via host_command chunked base64 at 750-byte chunks (48 chunks, 0 bad),
  decoded sha on prod4 matches.
- Skeleton landed (28 files at build receipt): README.md, CHARTER.md,
  ROADMAP.md, STATE.md, CHANGELOG.md, LICENSE (MIT); `src/`, `tests/`,
  `results/`, `witnesses/`, `docs/`, `references/`, `goals/`, `store/`
  (each with a README placeholder); `goals/` holds the Kalmár goal and
  the asset-intake record, byte-identical to the package examples
  (shas in the head above and in `results/build-receipt-20261228.json`).
- Validator receipt: `tests/validate_package.py` from the vendored copy
  run on prod3, exit 0, expected output exact (see head).
  `results/validator-run-20261228.json`.
- Kalmár snapshot probe: see head. Verdict: PARTIAL — current-tree paths
  present (4/4), pinned snapshot not yet digest-bound, rationalhodge
  side unchecked. Recorded, not assumed.
- No sibling lab tree was edited. No GitHub push. No heavy compute on
  prod4 (validator ran on prod3).

### 2026-12-28 — Stage 1 build (WR-M2, WR-M3, WR-M5, WR-M7)

Stage 1 of the ROADMAP is implemented and conformance-tested. All code
is Python stdlib-first in `src/`; validation uses the `jsonschema`
package (Draft 2020-12) where importable and a recorded builtin subset
otherwise (see "Validation actually enforced" below).

**Implementation (landed in tree, sha-verified on prod4):**

- `src/wr_common.py` — shared helpers (digests, canonical JSON, paths).
  sha256 `bde635054abfd5947f22c86afd21544e387b14c0cd1a67878716361bdca75eca`
- `src/wr_schema.py` — validation engines (jsonschema / builtin subset).
  sha256 `5c477d2ca437293649930ac13a2554203a71a7d6f5b11ac9f4bffd7879989236`
- `src/wr_store.py` — WR-M7 append-only JSONL witness store.
  sha256 `b087c569f386edab83620dccb1c114744ae12dbf419ae13cf1834805f7e15bf4`
- `src/wr_goal.py` — WR-M2 goal binder/validator.
  sha256 `c9b8f3ddd4866806d8030828b16b374d37cb2c003c0d15853a48581399c96326`
- `src/wr_snapshot.py` — WR-M3 pinned snapshot loader.
  sha256 `f1f1c21734b4302871e727f4ce5892184e4ad417d0e5b450490c3a969184ea89`
- `src/wr_candidate.py` — WR-M5 candidate emitter + promotion guard.
  sha256 `ce79f28a8b2087f73a51a3f8fb56a9083351341ddb6938eb9b16a6b8751ce123`
- `tests/test_stage1_conformance.py` — conformance B/C/D/F tests.
  sha256 `1b3c24fb29bb864d2bd86ec5e01c82da1ce1c75aee7fd5104b55ab39ce785028`
- `tests/run_stage1_tests.py` — test runner + receipt writer.
  sha256 `064dc8f375de165cb80d2582e5f898ca6b1761db48b8cedf01b161841e75c12d`

Landing: chunked base64 (750-byte chunks) via host_command, tar sha256
`b31c5723f0aee101e02e6f62d40122fdc01162704df0db8eb7857f5169e3ea15`,
per-file shas verified on prod4 (`results/stage1-land-receipt-20261228.json`).

**Conformance tests (stage-1 subset) — ALL PASS on prod3:**
node `tbi-production-3`, system python 3.12.3, validation engine
`jsonschema-4.10.3/draft2020-12`; 25 tests, 0 failures, 0 errors,
exit code 0. Per letter: **B PASS** (5 tests — goal binding),
**C PASS** (5 — immutable snapshot, incl. branch-name and short-SHA
pins rejected with NO HEAD fallback), **D PASS** (11 — candidate/proof
separation + promotion guard, incl. promotion without a receipt denied,
signals-only promotion denied, receipt-conclusion mismatch denied, the
package's own kernel_checked-without-receipt fixture schema-invalid,
and a valid lean_strict receipt reaching kernel_checked),
**F PASS** (4 — failure retention, append-only prefix property,
unknown-never-written-as-false). Receipt:
`results/stage1-test-run-20261228.json`. The same suite also passes
under the builtin subset engine (25/25, verified in the build sandbox),
so the subset is a tested fallback, not a hope. First prod3 run had 2
errors in C-test teardown (read-only snapshot dirs vs rmtree) — a test
harness defect, fixed (parent-directory chmod in the cleanup handler)
and re-run green; the failed run's receipt was superseded by the
passing one.

**Validation actually enforced:** with jsonschema present (prod3,
prod4, and the build sandbox all have 4.10.3), full Draft 2020-12
validation of the vendored schemas — the same engine as the package's
own validator. The builtin subset (used only when jsonschema is
absent) enforces: type (incl. type lists), const, enum, pattern,
minLength/maxLength, minimum/maximum, required, properties,
additionalProperties=false, items, minItems, uniqueItems, allOf,
if/then/else, and date-time sanity. NOT enforced by the subset:
$ref resolution (no vendored schema uses $ref), propertyNames,
contains, dependentRequired, unevaluatedProperties, non-date-time
formats. Under the jsonschema engine, `format` is annotation-only
(the package validator supplies no format checker either).

**Live first use — the Kalmár goal is bound (WR-M2):**
`goals/kalmar-boundary-audit-001.json` validated and bound into
`store/goals.jsonl` (seq 0, record sha256
`c0cb6c3ca22956b4af6ca69693987d6d3b60192dcf9e2e0f4943ecdd9c38dd86`);
source goal file sha256
`463d4f6e7473f97b62181ab306380d489e0fd29bbb8bff2968601ccc18cce195`
(matches the build record). Lifecycle state: `goal_bound`.

**Live first use — Kalmár snapshot binding (WR-M3), per leg:**

- WST leg — **BOUND**. Pin
  `ee9d0f3887e510cffdb8562cdb4e3bdae369bf70`, snapshot id
  `snap-ee9d0f3887e5-2e197c4ea6`, materialized read-only under
  `store/snapshots/snap-ee9d0f3887e5-2e197c4ea6/`. HEAD at load was
  `fd806feee5ddee008a87111abec18960c05e1746` (recorded for provenance
  only; `head_used_for_resolution: false`). Per-file digests AT THE
  PINNED COMMIT:
  - `labs/wst-hodge-lab/lean/drafts/HodgeKalmarTwistedRecurrence.lean`
    — 1,665 B, sha256 `c068e12b977c6721bc584852e410fbdb1dd81555c3ad0dc8c421f29283700605`
  - `labs/wst-hodge-lab/docs/KALMAR_SIGNED_KUMMER_BOUNDARY.md`
    — 6,698 B, sha256 `42416681ad8e3fe08588e1e0c6a14fb7a7e37b00269ef96ecb2c52933083bf10`
  - `labs/wst-hodge-lab/src/kalmar_signed_kummer_boundary.py`
    — 4,967 B, sha256 `f8753796d4927e38c4a9584c9b319a796d9fd558d75c9ead721c9d817ba5f9df`
  - `labs/wst-hodge-lab/witnesses/kalmar-signed-kummer-boundary-20261228.json`
    — 19,886 B, sha256 `db031153b046c0d822744a12def405a5668904631c75c65ec724e2cde3bd67dc`
- rationalhodge leg — **snapshot_unavailable** (typed outcome, NOT a
  claim of non-existence). Pin
  `ebc2cb1e51464e8e24372b31e5730dd2b10f117e`; snapshot manifest
  recorded as `snap-ebc2cb1e5146-77a93ec15e` with outcome
  `snapshot_unavailable`, plus a clarifying failure record
  (`snapshot_unavailable_no_local_clone`) in `store/failures.jsonl`.
  Evidence: no local clone of `patrickkelava1994-bot/rationalhodge`
  is reachable from this lane — bounded searches for the pinned file
  `kalmar_totient_generating_function.py` (unique to that repo)
  returned zero hits on prod4 (`/datastore2/xavi-wg` and `/home/tbi`
  to depth 6; `/srv/xavi-version-control` and `/srv/xavi-models` to
  depth 5, also zero `*rationalhodge*` name hits; the `/srv` shallow
  listing shows only service dirs), prod3 (`/home/tbi`, `/srv`,
  `/tmp`) and vm1 (`/home/tbi`, `/srv`, `/tmp`). A deep walk of the
  `/srv` recurrence-share mount timed out and is recorded as
  unsearched rather than empty. Repository fetch is an
  operator-authorized ingestion step (contract §3.3) and was not
  attempted; no fallback to any other commit was made.

**WR-GOAL-001 snapshot prerequisite:** the WST leg is digest-bound;
the rationalhodge leg is not. Per the goal's own stop condition
("Stop and report inconclusive if either pinned repository snapshot
is unavailable"), the audit itself remains Unresolved and was NOT
run in stage 1 — stage 1 is machinery + binding only.

**Node flips (this entry is the receipt-backed record):**
WR-M2 **Realized**, WR-M3 **Realized**, WR-M5 **Realized**,
WR-M7 **Realized** — each on the prod3 conformance receipt above.
WR-M8 sub-nodes B, C, D, F now have executable tests passing; the
remaining letters stay Unresolved until their stages. WR-M1, WR-M4,
WR-M6 unchanged.

**Disk (two-number rule, Dec 28, 2026, after stage 1):** math tree
total **87,625,800,406 B**; WCAS corpus (quota-excluded)
**31,446,511,397 B**; quota number **56,179,289,009 B** — over the
50 GB alert, under the 100 GB cap.

No sibling lab tree was edited (the snapshot loader reads git objects
only). No GitHub push. No heavy compute on prod4.
