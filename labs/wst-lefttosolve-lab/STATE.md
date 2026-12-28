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
