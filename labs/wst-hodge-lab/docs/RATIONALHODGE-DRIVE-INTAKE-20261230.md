# Rationalhodge Drive Zip Intake — Dec 30, 2026

## Provenance

- Source: Patrick Kelava's `rationalhodge` repository snapshot, sent by Patrick Kelava to Hugh Armstrong via Google Drive on Dec 30, 2026. Hugh described it as containing "some of the missing guts from Patrick's repo."
- Archive as received on prod4: `/datastore2/xavi-wg/math/rationalhodge-main-20261231T010358Z-1-001.zip`
- Archive size: 48,288,142 bytes. Archive sha256: `3fba57edb699dc0ff92d804992c97560afc11e62cf45560373dfe376dfa0936c`.
- Processing approval: Hugh Armstrong, Dec 30, 2026, 6:11 PM America/Whitehorse ("Process the zip — proceed with the intake"), given after the first intake attempt stopped on a tooling execution-risk flag and asked for an explicit decision.
- Handling discipline: storage only. The archive was hashed, listed, extracted to staging, diffed by per-file sha256, and text-searched. Nothing in the archive was executed: no code was run, no git operation was performed inside it, and nothing was built. The original zip is untouched.
- Attribution: all material is Patrick Kelava's work (with the upstream Open Math Agents material his repository carries). It is staged as upstream material with provenance, never as our own work. Every claim in the material is a LEAD until verified exactly by us; this intake verifies nothing.

## Prior attempts and reconciliation

- Attempt 1 probe `rhdrive-probe1` (invocation id `c9f0d49fbd1e85cffc28a60de287c589`) was confirmed never executed: zero records in the ops command history and queue (burned-id pattern), recorded in `~/workspace/rh-drive-intake/ids.json`. It was not resubmitted.
- Attempt 2 ids `rhdrive2-zipstat` (`cb0eaf63cb310a94c997344293cebfbc`), `rhdrive2-zipsha` (`afa8f0d9c6237ee80dde34d31e90e3f0`), and `rhdrive2-findmanifest` (`10646fefa556f2d1a211c2661572bc39`) likewise returned empty with zero history records and are treated the same way: unrecorded, never executed.
- Attempt 3 (this intake) proceeded under fresh invocation ids minted under the burned-id rule (the `rhdrive3-*` series, persisted in `~/workspace/rh-drive-intake/ids3.json`), using the proven helper pattern (mkcmd/devrpc helpers with the full conversation arguments). The zip stat and sha256 were carried by the host_command lane; the orchestrator scripts were landed by dev_rpc write_file and run by host_command; result files were read back through dev_rpc read_file and host_command dd slices. One dev_rpc read of a results file returned "operation was not replayed" twice and was routed around through the host_command lane in the same run, per the standing read-refusal rule.

## Inventory

- Zip entries: 1,299 (a single top-level directory, `rationalhodge-main/`). Uncompressed total: 76,411,289 bytes. All 1,299 entries extracted cleanly; no path-traversal entries were present and none were skipped.
- File types: 719 `.lean`, 270 `.py`, 118 `.json`, 58 `.png`, 22 `.csv`, 21 `.md`, 13 `.pdf`, 10 `.wat`, 10 `.wasm`, 9 `.html`, 8 `.txt`, 5 `.gif`, 5 `.zip`, 5 `.mjs`, 4 with no extension, and a small tail of other types.
- Staging: `labs/wst-hodge-lab/upstream/rationalhodge-drive-20261230/rationalhodge-main/` in the prod4 tree.

## Identification and diff

The archive is a snapshot of rationalhodge at HEAD `7c99f3271a8a3dae45af507dd55a696fa7d9be26` — the same HEAD as the Dec 30, 2026 full import (`upstream/rationalhodge-MANIFEST.json`, 1,299 files, 76,411,289 bytes; identical file count, identical total size, and identical per-extension counts). The per-file sha256 diff against that import gives:

- IDENTICAL: 1,298 files.
- CHANGED: 0 files.
- NEW: 1 file — `hodge43(1).lean`.
- MISSING from the drive archive: 1 file — `hodge43.lean`.

The one apparent difference is a naming artifact of the download, not new content: `hodge43(1).lean` in the zip (78,525 bytes, sha256 `e4d83dcdec3cf2f24afb649b58f91c630e131734070dad1e917f3a5389efada8`) is byte-for-byte identical to `hodge43.lean` in the Dec 30 import (same size, same sha256). The "(1)" suffix is the standard duplicate-download rename. The file is Patrick's `SigmoidF52IntervalCert` interval-verified certificate module (it imports `hodge22.lean` and `hodge32.lean`), already in our holdings under its original name.

The diff against the Dec 30 delta staging (`upstream/rationalhodge-delta-20261230-MANIFEST.json`, 6 staged files) adds nothing either: no NEW or CHANGED file from the zip appears in the delta set, and the delta's staged files are all present in the zip only in their identical full-import form.

**Conclusion of the diff: this zip contains no material beyond what the Dec 30, 2026 full import and delta intake already staged. It is the same snapshot, re-delivered.**

## Keyword characterization (text search over the extracted snapshot)

- `R2.H3.R2.H1`: 5 files — `oma_proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean`, `wp-hodge-conjecture.R2.H3.R2.H1.lean`, `OMACodimensionOneSingleHypersurfaceReduction.lean`, `multipass_detached_pde_cascade_completer.py`, `submit_oma_batch_no_clone.py`. All five are byte-identical to copies already in our holdings; the claimed proof file in `oma_proofs/` is the same file already staged from the Dec 30 delta intake.
- `scroll_monad`: 0 files. The snapshot contains no scroll monad material at all.
- `liaison`: 37 files (all identical to holdings).
- `period`: 208 files (all identical to holdings).
- `simplexPeriod`: 34 files, all in the Open Math Agents shell (`OMAStatements/`, `OMAReductions/`, `oma_proofs/`, `oma_reductions/`, and root reduction files), all identical to holdings.
- `WASM`: 41 files, concentrated in `argon10_wasm_dual_sandbox/` (14), `argon10_distributed_cluster/` (9), and `argon10_neural_manifold/` (6), plus Wasm bridge Lean modules at the root (`WasmZeroOracleBypassSanityAndImplicitCertBridge.lean`, `WasmNtmAllThreeMacroscopicMultihopStreamBridge.lean`, `WasmNtmElasticGrowthAndBlochSeamSmoothingBridge.lean`, `WasmNtmUniversalFloorClosureAndSeamCertBridge.lean`, `Argon10CliffordResolventAndGriffithsVariationBridge.lean`). All identical to holdings.
- `glove`: 66 files, concentrated in `glove/` (13) and `glove_mcp/` (4), plus GLOVE bridge modules. All identical to holdings.

## Bearing on the open gaps

- Claimed proof of OMA leaf R2.H3.R2.H1: the zip carries the same claimed proof file already staged from the delta intake, byte-identical. It adds no new evidence; the adjudication of that claim (its node name does not occur in our 92-leaf REMAINING-20261230 ledger) is unchanged and still requires verification by effect before the claim counts for anything. LEAD status stands.
- Scroll matrix-factorization A/B serialization gap: not filled. `scroll_monad` occurs nowhere in the snapshot, and no serialization of the A/B matrices is present. The determinant test remains blocked on that serialization.
- R3.H2 period-duality material: the snapshot contains the same R3.H2 reduction files already imported (identical hashes), and no new R3.H2 material. The R3 frontier is unchanged.
- Signed-cancellation liaison package: present in the snapshot in the same form already staged from the delta intake; no new content. Its √|Δ| degree claim remains a LEAD awaiting exact recomputation.

## Landed records

- Extracted staging: `labs/wst-hodge-lab/upstream/rationalhodge-drive-20261230/rationalhodge-main/` (1,299 files).
- Intake manifest: `labs/wst-hodge-lab/upstream/rationalhodge-drive-20261230-MANIFEST.json` — per-file path, size, sha256, and status against the Dec 30 import; sha256 of the manifest itself: `66f419fcae03ebae7e3ebc4ae3c9cccd99b2978669f7d7c8bdfc27ee8c43c2a9`.
- This intake record: `labs/wst-hodge-lab/docs/RATIONALHODGE-DRIVE-INTAKE-20261230.md`.
- Run receipts on prod4: `labs/wst-hodge-lab/results/rhdrive3-phase1.json`, `rhdrive3-phase2.json`, `rhdrive3-summary1.txt`, `rhdrive3-summary2.txt`, `rhdrive3-summary3.txt`.
