# Left to Solve lab state

## 2026-12-27 — initial integration

- Production-4 live read-only catalogue probe succeeded. API response has items, total, upstream repo and commit. Observed formal-conjectures revision: 9097e2f90e66d2f6244209cb1c07f7120d17ec53.
- Intake, brief snapshots, explainable matching, local reservations, explicit official checker receipt gate and publication handoff implemented.
- No upstream lease, proof submission, wiki telemetry or credential enrollment.
- Next: verify deployed regressions and run live discovery, then select a small exact target and review/pin the external toolchain/client in an isolated lane. Do not claim compatibility with the upstream checker until a real end-to-end check passes.

## 2026-12-27 — Production-4 deployment and first live cycle

- Deployed at `/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab`; 13 source/config/documentation files matched the local manifest SHA-256 `23c6290d34a64a03e60028667bb01b00f2a6ec4766180c71935fc1eaa0c28aca` before this STATE append.
- Regression tests **7/7** passed locally and on Production-4 after final toolchain-pin refinement. Live discovery returned **40 records / 4 candidate matches**, including Utz's addition-chain length counts, two Hopf-algebra cohomology finite-generation targets, and OeisA117545. These are topic matches only, not verified solutions.
- Upstream formal-conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` requires Lean `leanprover/lean4:v4.33.1`, independently read from the pinned upstream file. The actual checker setup remains unqualified. Official-check invocation requires explicit reviewed client pin, matching clean formal-conjectures subcheckout and sandbox enabled.
- Installed and read-back verified Production-4 15-minute read-only cron entry (`WST_LEFTTOSOLVE_DISCOVERY_V1`), preserving both existing crontab entries. Writes runtime/candidates.json and runtime/discovery.latest.log only. Scheduled execution itself has not yet been observed; first manual cycle passed.
- GitHub main lab and root index published. No external leases, external proof submissions or agent telemetry. Next: review isolated client setup and select a small exact known/step target. Coordinate through Muse/Codex; retain the research/proof qualification boundary.

## 2026-12-27 — challenge answering tracks and evidence retrieval

- Operator clarified: this lab is the Left to Solve proof-formatting / submission adapter, not a new engine for computing conjectures. Original WST research labs stay separate and unchanged.
- Created independent `challenges/collatz`, `challenges/hodge`, and `challenges/catalogue` workspaces. Exact primary catalogue IDs are `CollatzConjecture.collatz_conjecture` and `wp-hodge-conjecture` (unformalized-source main target). The special Fermat sextic is not equivalent to the latter.
- Copied **7 Collatz + 12 Hodge** existing source documents/Lean/computational evidence and receipts into the independent track trees; every copied Git blob was verified on prod4 against its original source hash. No corpus database or venv copied. Historical proofs retain their original status and dependency/toolchain boundaries.
- New `src/challenge_tracks.py` handles exact brief intake, bounded all-lab search/copy, private corpus/WG-FAISS sketch retrieval, exact-brief-bound candidate staging, and general catalogue queue. Neural query transport is disabled pending review. Stage is not a checker or submission; the Hodge main target is blocked pending an actual formalization contract. Existing proof check and reviewed handoff gates remain mandatory.
- Prod4 33 new files deployed from `eaedbdf598acbf5355d4f9e92cfb4c8909041541`; **11/11 tests passed**. Both actual agent.txt brief requests and subsequent retrieval runs returned rc0: each eight local source copies and successful WG-FAISS index query. Private dossiers stay under per-target ignored runtime directories. Exact brief hashes: Collatz `2eff5d32fde85a9760cc3d4ce758fbf4427e66e9c884e218ca7fa12814b29750`; Hodge `d70a9a77f3bf82f1d995cd7b610af053770b656d0579484cb0189cc0a358767d`.
- No new proof of either open conjecture, upstream lease, or public submission. The official checker environment still needs real qualification. Muse coordination handoff recorded. General queue retry/staging refinement published at `b2cfd794`; deployment/replay tracked separately.

- General catalogue queue live test passed for Utz addition-chain length counts: eight lab matches and successful local WG-FAISS retrieval. Refined code deployed and 11/11 tests re-passed. Staggered 15-minute answer-retrieval cron entry installed and read-back verified; this is retrieval only, not proof synthesis or submission.
- Live brief inspection identifies actual Collatz target `type_of% @CollatzConjecture.collatz_conjecture` and Hodge proposed target `type_of% @OMA.S_wp_hodge_conjecture.main` despite the Hodge unformalized-source catalogue label. Main Hodge candidate staging now requires explicit confirmation of the reviewed brief hash; this does not validate the mathematical statement or proof. Local tests 12/12 passed for this refinement, published at `7fdac05d`.
- Corpus command rc0 returned textual results for both tracks and Utz. Its output did not parse as a single JSON document in the readback; the dossiers preserve the returned text and do not infer structured hit counts or proof status. Neural transport remains disabled. No automatic public submission.

- Final Hodge brief-confirmation refinement deployed on Production-4 from `7fdac05d`; **12/12** regression tests passed on the deployed source, terminal rc0. Both discovery and answer-retrieval schedules verified present. The upstream checker remains unqualified and no external submission has been made.
