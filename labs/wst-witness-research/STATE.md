# STATE — WST Witness Research Lab

Current-state head + append-only run ledger. Tree:
`/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-witness-research/`

## Current state head (Dec 28, 2026)

- Lab created Dec 28, 2026 at Hugh's direction, to TEST the Local
  Witness-Seeking Research Agent Contract v1.0
  (`local-witness-research-agent@v1.0`, `sandbox-test-only`,
  `production_eligible: false`). No implementation exists yet; the §17
  milestone is seeded as the tech tree below, all nodes Unresolved or
  Extendible. Nothing in this lab has production authority.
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
  State: **Extendible** (schema vendored + package validator already
  validates the example goal). Probe: validate
  `goals/kalmar-boundary-audit-001.json` and a criterion-stripped mutant;
  conformance **B** is the exit test.
- **WR-M3** — Pinned snapshot loader: read-only, commit-SHA-bound source
  records (repository, commit, path, file digest). State: **Extendible**
  (the WR-GOAL-001 WST pinned commit exists as a local git object).
  Probe: materialize the four WST paths at
  `ee9d0f3887e510cffdb8562cdb4e3bdae369bf70` read-only and compare digests
  against the working tree; conformance **C** is the exit test.
- **WR-M4** — Local text/symbol search over pinned snapshots only.
  State: **Unresolved** (prerequisite WR-M3). Probe: symbol search for the
  Kalmár totient generating functions over the WR-M3 snapshot;
  conformance **N** discipline (absence = `not_found_in_snapshot`).
- **WR-M5** — Candidate emitter (WitnessCandidate/v1) + promotion guard:
  `kernel_checked` without a Lean receipt MUST be rejected.
  State: **Extendible** (the package validator demonstrates the guard at
  schema level — PROMOTION_GUARD_OK in the first receipt). Probe: wire
  the guard into the emitter path; conformance **D** is the exit test.
- **WR-M6** — Verifier adapters: exact-Python first; Lean strict via the
  fleet lean family on prod3/vm1 (never compile on prod4), with statement
  binding + axiom audit. State: **Unresolved** (Lean leg gated on the
  fleet lean image — the known olean-permissions defect / leanfix repin
  is a sibling-lab repair, tracked there). Probe: exact-Python adapter
  replaying the Kalmár coefficient identity on a bounded bidegree box,
  scope stated exactly; conformance **E, G, H** are the exit tests.
- **WR-M7** — JSONL witness/receipt store: immutable records, failures
  retained. State: **Extendible** (`store/` created; format is plain
  JSONL). Probe: append + replay round-trip incl. a deliberately failed
  verification record; conformance **F** is the exit test.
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
  keeps it Unresolved until WR-M3 binds both snapshots.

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
