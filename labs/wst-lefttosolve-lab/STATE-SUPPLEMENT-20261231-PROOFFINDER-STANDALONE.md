# STATE supplement — prooffinder standalone distribution for Patrick (Dec 30, 2026)

This supplement records the completion pass for the standalone
prooffinder bundle at `distribution/prooffinder-standalone/` in this
lab: what the bundle contains, how it was verified, and the final
state of both WebAssembly routes. The packaging work was interrupted
by a service restart before its last verification steps; this pass
finished them without rebuilding anything that already existed and
verified.

## The bundle

The bundle is a snapshot copy of the canonical prooffinder for
Patrick Kelava to run on his own infrastructure. The canonical
engine and the proof-commit pipeline remain in this lab's tree
(`src/prooffinder/`, `src/reduction_graph/`); the bundle's copies of
the engine, the scaffold, and the data files
(`data/REDUCTION-GRAPH-20261230.json`,
`data/REMAINING-20261230.md`,
`data/R3-SHARED-DEPENDENCIES-20261231.json`,
`data/PROOFFINDER-QUEUE-20261231.json`) are unchanged copies. Around
them the bundle carries authored material: `README.md` (with the
snapshot-copy statement and generic self-hosting instructions),
`ORCHESTRATOR.md` (the worker contract), `LICENSE` (MIT),
`run_prooffinder.py`, `verify_install.py`, `worker.py`,
`install.sh`, and the `container/` assets used for the
container2wasm route. `PACKAGING-MANIFEST.json` has been
regenerated in this pass to cover every file in the final bundle
(path, size, sha256 for each; the manifest does not list itself).

The orchestrator contract was verified in this pass against the
worker implementation: `ORCHESTRATOR.md` in the tree bundle is the
corrected version whose job contract is kind-based — `"kind":
"leaf"` with a `"leaf"` node name, and `"kind": "queue-slice"` with
`"offset"`/`"limit"` — exactly the contract `worker.py` implements,
including the result shape (job id echoed, queue records in the
engine's record shape, `classification_record` for leaf jobs,
`queue_total` for queue slices, exit code 4 with an `error` field
for malformed jobs). An older staging copy of ORCHESTRATOR.md in
the container build context on the recurrence share still carries
the superseded job shape; it is build-context residue, not bundle
content. Two stray `ORCHESTRATOR.md.backup-dev-rpc-*` files left in
the bundle by the interrupted landing were removed in this pass;
they were backup copies of superseded drafts, not bundle content.

One snapshot delta is recorded for honesty: the canonical engine
in this lab's tree gained a cascade module (`src/prooffinder/
cascade.py`) and an updated commit pipeline in the queue-head probe
pass that landed after this bundle was packaged, so the bundle's
engine copy is the engine as of packaging time (Dec 30, 2026,
02:45 UTC per PACKAGING-MANIFEST.json), not the tree's current
engine. The bundle's data files were verified byte-identical to
their canonical counterparts in this pass, and the engine modules
other than commit.py and the package README match the canonical
sources the bundle was copied from. The commit bar described in
the bundle's ORCHESTRATOR.md is the tree-side pipeline's bar, which
is where returning work is judged in any case.

## Verification already standing

A clean-room test of the bundle on prod3 passed all checks: 442
nodes, 249 closed, 92 frontier leaves split R1 26 / R2 38 / R3 28,
cheapest closing sets of size 1 (R1), 2 (R2), and 1 (R3), and the
shared obstruction R3.H2.R1.H3 lying on 22 of the 28 R3 chains.

## The native WASM port

`wasm/prooffinder_core.wasm` — 165,231 bytes, sha256
f3c3b91fcb248113d1f6d083745d62a34414b1c11371a7ceeb0ac20dd8f9cce8 —
is a hand-written Rust port of the computational core with no node
cap, no caller-asserted triage, and exact integer arithmetic. It
passed a 23-check diff test against the Python engine on prod3.
This is the bundle's headline WASM deliverable.

## The container2wasm route

The genuine Python engine and its bundled data were packaged as a
container image (python:3.12-slim) on vm1 and a conversion to a
single WebAssembly module with container2wasm v0.8.5 was attempted
under driver-2 (STATUS2.json and driver2.log in the pfdist-work
directory on the recurrence share). The image itself built cleanly
(step podman_build2, rc 0). Both conversion attempts failed
terminally with exit code 125. The first attempt (step c2w_shim2,
03:10–03:17 UTC) failed when the podman/buildah builder rejected a
step of container2wasm's internal build, `COPY --link
--from=assets-base /assets /`, with the error: `Error: building at
STEP "COPY --link --from=assets-base /assets /": COPY only supports
the --chmod=<permissions> --chown=<uid:gid> and the
--from=<image|stage> flags`. The driver's fallback attempt with
container2wasm's `--legacy` flag (step c2w_shim2_legacy, started
03:17:32 UTC) reached the same step (step 3 of 127 in its build log)
and failed with the identical error, finishing at 03:25:00 UTC with
`c2w_converted: false` recorded in STATUS2.json; no
prooffinder-engine.wasm was produced on vm1 or copied to the share.
The completion pass did not relaunch the conversion: the evidence
shows it ran twice and failed deterministically at the same builder
limitation, so the failure is a property of the podman/buildah
builder's COPY flag support against container2wasm v0.8.5's
generated build, not of the engine or the image. The bundle
therefore ships without a container-converted engine module, and
its README says so plainly. A future attempt would need a builder
that accepts `COPY --link` (for example a Docker/buildkit builder)
or a container2wasm release whose generated build avoids it.

## Container image self-check note

The engine container image (python:3.12-slim plus the genuine
engine and data) builds cleanly under podman on vm1 (driver-2 step
podman_build2, rc 0). Its default self-check command runs
verify_install.py, which passes all of its checks inside the
container, and then a headline summary script, which exits with a
KeyError (`'routes'`) because it expects a `routes` key inside the
shared-obstruction block of the queue output that the current
engine output does not provide (driver-2 step
podman_run_selfcheck2, rc 1; STATUS2.json in the pfdist-work
directory on the recurrence share). The engine's own verification
passes; the defect is in the container's headline summary script,
not in the engine. It is recorded here so the container assets are
not mistaken for fully green.

## Handoff

This completion was handed to WCAS under work_id
wcas-prooffinder-standalone-20261231 (coordination handoff,
topic+summary only). No GitHub push was made by this pass; the peer
sessions' sync carries the tree.
