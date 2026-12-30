# OMA Dec30L Intake - RECONCILIATION (Dec 30, 2026)

Why this note exists: the Dec30L intake (upstream rationalhodge commit
fe9d1d87a16d082ff7ef3b0c677b011d6c33fa20) was landed TWICE on Dec 30, 2026,
into the same two filenames, producing two different sha pairs. This note
records which version is canonical and preserves what the superseded
version carried. Nothing was deleted.

## The two landings

1. Run 0923 (invocation hodge-append-20261230-0923): wrote the intake
   CONDITIONALLY (only if the files were absent).
   - docs/OMA_DEC30L_INTAKE.md sha256 512b9fc02f0e17f39eeda9ed2a261ed97dc30c2bdf7a731d30e21f572a35b133 (3,117 B)
   - witnesses/oma-dec30l-manifest.json sha256 04c36c697e620adf637197aac7f23aae47d501d05fe2940e70384719c0801376
   Evidence basis: git ls-remote + blob-filtered git clone diff (the
   unauthenticated GitHub API was rate-limited that run). Content: terse
   claim verdicts plus the full per-file git diff --stat (below).
2. Run 0938 (invocation hodge-land-20261230-0938), ~15 minutes later:
   OVERWROTE both files unconditionally.
   - docs/OMA_DEC30L_INTAKE.md sha256 e32343ec9274362147cd1d6fb986227f56e84971121e337932faa97a0291ae0f (3,302 B)
   - witnesses/oma-dec30l-manifest.json sha256 f73a1f69fee8c111d8eb27e4e113d03c1182495403da431281087742ce7ad3e0 (625 B)
   Evidence basis: the GitHub commit page read as text (API still
   rate-limited). Content: adds the commit timestamp
   (2026-12-30T16:21:47Z), a theorem-by-theorem extraction of the six
   claimed theorems of WasmNtmUniversalFloorClosureAndSeamCertBridge.lean,
   and a relevance analysis (beyond-sextic quartic screening line;
   the peel/accrete step is an exact discriminant-descent step, NOT a
   signed-cycle liaison peel). Its manifest drops the per-file list.

## Canonical version

Cite the run-0938 version - the files as they stand in the tree today
(doc e32343ec..., manifest f73a1f69...; verified by direct read-back
Dec 30, 2026). Reasons: it is the later landing; its claim extraction and
verdicts are the more complete adjudication; and subsequent tree work
(e.g. docs/VERIFY-20261230-DEC30L-ANTITHESIS.md) was built against it.
Both versions agree on the verdict substance: the Dec30L material is
UNFORMALIZED / UNVERIFIED by us, an intake DRAFT for the
HODGE-LEAN-UNCONDITIONAL queue, discharging no obligation.

## What only the superseded (0923) version carried - preserved here

Per-file git diff --stat for fe9d1d87 (13 files, 3,548 insertions,
2 deletions):
- added WasmNtmUniversalFloorClosureAndSeamCertBridge.lean (+140/-0)
- added argon10_wasm_dual_sandbox/WasmNtmUniversalFloorClosureAndSeamCertBridge.lean (duplicate path in diff stat) (+140/-0)
- modified argon10_neural_manifold/argon10_manifold/rank2_hassett_seam.py (+0/-0)
- modified argon10_neural_manifold/tests/test_argon10_package.py (+17/-0)
- added argon10_wasm_dual_sandbox/layer1_ntm_seam_v3.wasm (+0/-0)
- added argon10_wasm_dual_sandbox/layer1_ntm_seam_v3.wat (+349/-0)
- added argon10_wasm_dual_sandbox/layer2_seam_cert_v3.wasm (+0/-0)
- added argon10_wasm_dual_sandbox/layer2_seam_cert_v3.wat (+848/-0)
- added argon10_wasm_dual_sandbox/ntm_wasm_v3_seam_hodge_atlas.png (+0/-0)
- added argon10_wasm_dual_sandbox/ntm_wasm_v3_seam_hodge_report.json (+135/-0)
- added argon10_wasm_dual_sandbox/orchestrate_ntm_wasm_seam_hodge.py (+820/-0)
- added argon10_wasm_dual_sandbox/wasm_ntm_seam_runner.mjs (+180/-0)
- added orchestrate_ntm_wasm_seam_hodge.py (+820/-0)

The full 0923 texts are reconstructible byte-exactly from the local run
script (goal workspace hidden_files/append-20261230-0923.py); the
reconstruction was sha-verified on Dec 30, 2026 and reproduces both
0923 shas above exactly.
