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

## 2026-12-27 — exact per-problem agent contract, adaptation and submission gates

- Operator explicitly supplied exact challenge brief URLs `https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture/agent.txt` and `https://lefttosolve.com/p/wp-hodge-conjecture/agent.txt`. The adapter retains actual singular `agent.txt` by content hash, not a generic agents.txt policy. Every new intake preserves versioned agent.txt and extracts a supported exact Lean target template, or records manual-review requirement. Hodge target is general and not interchangeable with the Fermat sextic result.
- `src/lean_adapt.py` extracts only supported official imports and `OMA.solution : type_of% @... := by` header, binds exact brief/source hashes, renders a reviewed tactic body or isolated terminal source declaration, and stages an exact-template candidate. This is automatic formatting, not automatic theorem discovery or semantic equivalence. `src/answer_workflow.py` binds the reviewed candidate to a dedicated checkout, refuses overwrites, calls the official checker, then generates a handoff only after a fresh accepted verdict. `src/submit_review.py` adds explicit publication authorization, reviewed SHA/receipt, owner identity, single proof change, recorded lease and empty existing-batch checks; a publication attempt is recorded before execution, uncertain outcomes are not automatically replayed. No actual public submission was made.
- **21/21 local regression tests passed** (including fail-closed template, mismatched hashes, rejected-check/no handoff, mocked accepted-check/handoff, explicit-publication and uncertain-attempt gates). Test doubles are not real official checker acceptance.
- Read-only upstream client clone succeeded: `9356e4118f8ba744ef59f28a282f25b087a11be7` at `runtime/checkouts/official-review`; its formal-conjectures checkout is pinned at `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, verified toolchain file `leanprover/lean4:v4.33.1`. No unreviewed upstream code run. Real sandbox preflight on production-4 failed: `bwrap: loopback: Failed RTM_NEWADDR: Operation not permitted`. prod3/VM1 do not expose bwrap. Do not disable required checker sandbox. Elan install response timed out; actual process was independently observed still running, do not duplicate until reconciled. No fresh real checker verdict.
- Initial adapter deployment request timed out but source-file readback confirmed the four initial code/test files in place; final sync/actual contract replay pending terminal receipt. Current source publication includes `4c9f3a9` and docs-adapter-qualification.md. Real submission identity/gh, eligible proof and official sandboxed checker remain required.

- Final adapter sync `4c9f3a9df5133a51ed7d389cbd1a625498e00db4` succeeded on Production-4; both live `contract` commands returned rc0. Collatz required import `FormalConjectures.Wikipedia.CollatzConjecture`, target `CollatzConjecture.collatz_conjecture`, exact-target SHA-256 `28fbe28dadf0960f1a920e868c12f5cce4488eaad2c5255ccfb7d361a0532e90`. Hodge required import `OMAStatements.S_wp_hodge_conjecture`, target `OMA.S_wp_hodge_conjecture.main`, exact-target SHA-256 `9f470f9ffcf20d56ba49e87b59fb57e21ac2ae6f634ea360dcf4d3a4af14c4bd`. Public metadata pins published under each track's `contract-pin.json`; full exact agent.txt bytes remain in private runtime. No target proof claimed.

## Coordination note - Muse audit + sort-out (2026-12-27, directed by Hugh in the main chat)

Independent audit of the deployment-progress report against tree receipts (full verified-vs-claimed table in the Muse run record):

- Deps build d4bdc796 is TERMINAL rc 124 (wrapper timeout): the Mathlib cache download completed 8,690/8,690 inside the build step, but decompression was at 1,378 when the build was killed; the downloaded cache died with the uncommitted build layer. No wst-lts-deps or wst-lts-checker image exists on prod4 (podman images checked). Nothing is building or decompressing now on prod4, prod3, or vm1 - the report's "decompression in progress" was stale when written.
- Checker build retry 4444faef is TERMINAL rc 128: prepare.sh took its fallback branch (no staged clones in that context) and its git fetch hit HTTP 429 from GitHub.
- Source materialize 9378cd7e is TERMINAL rc 1 ("tracked blob not materialized"): the codeload archive fetch (public-archive receipt rc 63) was capped at 1,500,000,000 B; only client.tar.gz.part (1.4 GB) exists, so late-stream blobs never arrived. formal-conjectures staging succeeded (it is in the deps context); client staging did not.
- Pins VERIFIED on disk: client checkout HEAD 9356e4118f8ba744ef59f28a282f25b087a11be7; formal-conjectures HEAD 9097e2f90e66d2f6244209cb1c07f7120d17ec53; lean-toolchain leanprover/lean4:v4.33.1 in both the lab and the FC checkout. AgohGiuga.lean sha256 3f1b0a8eb82b191431f0ea9059f8e39d5a49c18a9782dcb9a11782a2e341837e, FC tree blob 7b8e1328a273b279cac8a35004fb4bb88206c8fd - an artifact-identity check only; no upstream checker has ever run here, so no checker acceptance exists.
- Adapter regression count in this tree STATE is 21/21; the report's 35/35 is not recorded here.
- bwrap preflight failed on prod4 (RTM_NEWADDR not permitted) and no elan process is alive on any node at audit time. All builds so far ran ON PROD4; the front-door rule puts heavy compute on prod3/vm1.

Muse lane now driving the critical path (one stable invocation id per operation, recorded here before starting; receipts land in lab runtime/ and on the recurrence share):

- Deps rebuild on VM1 (detached, no wrapper timeout): invocation c7fa4fd300fc9306380c4863a635aacd, image tag localhost/wst-lts-deps:lean4.33.1-c7fa4fd3.
- Client tarball completion fetched directly on VM1 (codeload HTTPS, no intermediary size cap): invocation a77f92515296a3044cdba6ff8888d288.
- Checker image build on VM1 from the qualified deps image (Containerfile.from-deps, no network): invocation 8d3729682e0ee7469ec8b8d0a073c125.

Submission gate stays SHUT: no PR to lefttosolve2/open-math-agents, no platform contact, nothing under Hugh's handle without his explicit word in the main chat.

## Tech tree

Seeded 2026-12-27 by the Muse lane (sort-out directed by Hugh in the main chat),
per campaign/WITNESS_TECH_TREE.md. States are from Muse's independent audit
(run record: witness-state-theory-manuscript-review goal,
hidden_files/left-to-solve-sortout-20261227.md), not from the deployment report.

### LTS-DEPLOY — deployment pipeline root
statement: A qualified Left to Solve checker worker exists: pinned image, qualified
  Bubblewrap sandbox, genuine upstream checker verdict, distributable to the fleet.
state: Unresolved

### LTS-PROOF — proof pipeline root
statement: WST results adapted to exact upstream targets, checked by the official
  checker, held behind the submission gate.
state: Unresolved

### LTS-ADAPTER
statement: Local adapter (discovery, brief intake, exact-target contracts, renderer,
  submission-handoff preparation) regression-tested in this tree.
state: Realized (scope: local adapter tests only; test doubles are not checker acceptance)
prereq: —
probe: rerun pytest after any src change
compute: prod4 (light)
receipt: Muse rerun 2026-12-27: `python3 -m pytest tests/ -q` → 21 passed, rc 0.
  (The deployment report's 35/35 is not in this tree; tree STATE's latest count is 21/21.)

### LTS-PINS
statement: Upstream pins verified on disk: client 9356e4118f8ba744ef59f28a282f25b087a11be7,
  formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53, toolchain
  leanprover/lean4:v4.33.1.
state: Realized
prereq: —
probe: git rev-parse in runtime/checkouts/official-review and its .oma/formal-conjectures
compute: prod4 (light)
receipt: Muse audit 2026-12-27: both HEADs and both toolchain files match the pins.

### LTS-AGOH-IDENTITY
statement: The Agoh–Giuga diagnostic fixture is byte-identical to the pinned tree object.
state: Realized (scope: artifact identity ONLY — no checker verdict exists)
prereq: LTS-PINS
probe: sha256 + git hash-object comparison
compute: prod4 (light)
receipt: sha256 3f1b0a8eb82b191431f0ea9059f8e39d5a49c18a9782dcb9a11782a2e341837e;
  git hash-object = tree blob 7b8e1328a273b279cac8a35004fb4bb88206c8fd (Muse audit 2026-12-27).

### LTS-DEPS-IMAGE
statement: Deps image (Lean 4.33.1 + complete decompressed Mathlib cache) built and
  recorded by immutable ID/digest.
state: Dispatched → PENDING-RECEIPT
prereq: LTS-PINS
probe: collect receipt; on rc 0 record image ID + digest here
compute: vm1 (systemd unit lts-deps-c7fa4fd3)
receipt: invocation c7fa4fd300fc9306380c4863a635aacd; tag
  localhost/wst-lts-deps:lean4.33.1-c7fa4fd3; receipt at
  /srv/xavi-recurrence-vm1-prepare/lts-build-c7fa4fd3/receipt.json.
  (Prior attempt on prod4 died rc 124 — wrapper timeout during decompression; the
  8,690/8,690 download was discarded with the build layer. This rebuild has no wrapper
  timeout and runs on vm1, not the front door.)

### LTS-CLIENT-SRC
statement: Complete upstream client source materialized at the pin (full object graph),
  staged as public-source/client.
state: Dispatched → PENDING-RECEIPT (fetch Realized; materialize Dispatched)
prereq: LTS-PINS
probe: collect materialize receipt; verify staged client HEAD + clean status
compute: vm1 (units lts-fetch-a77f9251, lts-materialize-4131dc31)
receipt: fetch invocation a77f92515296a3044cdba6ff8888d288 COMPLETE rc 0:
  client.tar.gz 2,900,020,670 B, sha256
  11e3287fd07fa9b2967efa8e979f5ed083463945ec44457c3be29c3cc502032e (the earlier proxied
  fetch was capped at 1.5 GB, rc 63). Materialize invocation
  4131dc3125062415ada793a443d698de (stage_public_sources.py against the completed
  archive); receipt at lts-check-8d372968/materialize-receipt.json on the share.
  (Prior materialize failed rc 1: tracked blob not materialized — the partial archive
  never contained the late-stream blobs.)

### LTS-CHECKER-IMAGE
statement: Checker image built FROM the exact deps image with the staged client —
  no network access during the build.
state: Unresolved
prereq: LTS-DEPS-IMAGE, LTS-CLIENT-SRC
probe: launch the recorded build once both prereqs are Realized
compute: vm1
receipt: invocation 8d3729682e0ee7469ec8b8d0a073c125 (recorded 2026-12-27, not yet
  launched). Context staged at /srv/xavi-recurrence-vm1-prepare/lts-check-8d372968/ctx.
  (Prior checker build failed rc 128: context had no staged clones, prepare.sh took
  its git-fetch fallback and hit HTTP 429. This build uses Containerfile.from-deps and
  needs no network.)

### LTS-BWRAP-QUAL
statement: Bubblewrap sandbox qualified on vm1: the checker image's own probe returns
  ready=true and sandbox_rc=0 under --network none --cap-drop ALL
  --security-opt no-new-privileges.
state: Unresolved
prereq: LTS-CHECKER-IMAGE
probe: podman run the image's probe entrypoint on vm1; record output verbatim
compute: vm1
receipt: — (bwrap preflight FAILED on prod4: loopback RTM_NEWADDR not permitted.
  A failed probe is a failure, never a reason to weaken the sandbox.)

### LTS-CHECKER-ACCEPT
statement: A genuine accepted verdict from the UNMODIFIED upstream checker on the
  Agoh–Giuga diagnostic fixture, inside the qualified image/sandbox.
state: Unresolved
prereq: LTS-BWRAP-QUAL, LTS-AGOH-IDENTITY
probe: src/image_qualification.py --image-id sha256:<id> --receipt <path>
  --allow-reviewed-client on vm1
compute: vm1
receipt: — (the fixture is a diagnostic only; it is never submitted as our work)

### LTS-FLEET-DIST
statement: Qualified image distributed: fleet_artifact export (OCI archive + manifest),
  loaded on a second worker, that worker re-qualified, k3s smoke passed.
state: Unresolved
prereq: LTS-CHECKER-ACCEPT
probe: fleet_artifact.py export on vm1; load + re-qualify on prod3
compute: vm1 → prod3 (share transfer; k3s containerd import is a separate approved
  operation in this lab's design and may need Hugh's confirmation)
receipt: —

### LTS-SUBMIT-GATE
statement: External submission (PR to lefttosolve2/open-math-agents under theblobinc,
  upstream lease, submit_review.py --confirm-external-publication).
state: Unresolved — GATE SHUT
prereq: **Hugh's explicit authorization in the main chat** (not given), LTS-CHECKER-ACCEPT,
  a Realized proof candidate, upstream lease + identity review per docs-adapter-qualification.md
probe: none — do not probe, do not schedule
compute: —
receipt: —

### LTS-BRIEFS
statement: Exact-target briefs and contracts pinned for the two primary tracks
  (CollatzConjecture.collatz_conjecture; wp-hodge-conjecture). The Fermat sextic is
  NOT equivalent to the Hodge target.
state: Realized (scope: intake/contracts only — no proof content)
prereq: LTS-ADAPTER
probe: lean_adapt.py contract commands (both rc 0 per tree STATE)
compute: prod4 (light)
receipt: tree STATE 2026-12-27: contract-pin.json published under each track;
  Collatz brief sha 2eff5d32fde85a9760cc3d4ce758f…; Hodge brief sha
  d70a9a77f3bf82f1d995cd7b610af053770b656d0579484cb0189cc0a358767d.

### LTS-PROOF-CANDIDATES
statement: An actual WST proof adapted to an exact upstream target, ready for the
  official checker.
state: Unresolved
prereq: LTS-BRIEFS; cross-lab edges: Collatz lab TT-P2 (open), Hodge lab chain
  steps 1–6 (open) — satisfied only by those labs' receipts, never by narrative
probe: match a Realized sibling-lab result to a brief's exact target via the adapter
compute: sibling labs
receipt: —

### LTS-CRON-INTAKE
statement: Read-only intake scheduling: two prod4 USER-crontab entries (discovery
  every 15 min; answer retrieval at :02/:17/:32/:47). Not a Muse managed cron;
  recorded here, not rewritten by the framework fold-in.
state: Realized (scope: scheduling present and logging)
prereq: LTS-ADAPTER
probe: crontab -l on prod4; runtime/discovery.latest.log freshness
compute: prod4 (light, read-only)
receipt: Muse audit 2026-12-27: both entries present with tags
  WST_LEFTTOSOLVE_DISCOVERY_V1 / WST_LEFTTOSOLVE_ANSWER_RETRIEVAL_V1; logs live.

### State-change log
- 2026-12-27 (Muse audit): LTS-ADAPTER claimed 35/35 → Realized at 21/21 (tree scope),
  evidence: pytest rerun rc 0.
- 2026-12-27: LTS-DEPS-IMAGE Unresolved → Dispatched (inv c7fa4fd3…, vm1 rebuild,
  no wrapper timeout), evidence: systemd unit lts-deps-c7fa4fd3 active.
- 2026-12-27: LTS-CLIENT-SRC Unresolved → fetch Realized (inv a77f9251…, rc 0,
  sha 11e3287f…), materialize Dispatched (inv 4131dc31…).
- 2026-12-27: LTS-SUBMIT-GATE recorded with its prerequisite named; gate shut.


## Historical upstream checkpoint notes retained during repository consolidation (2026-12-28)

These entries are copied from the preceding GitHub main checkpoint for continuity. They are historical notes, not new validations or replacements for later local runs.

## 2026-12-27 — Xavi-WG container checker lane

- Operator directed checker/toolchain deployment via rootless Podman and K3s rather than bare-host installs. Production-4 reports rootless Podman, buildah, kubectl and k3s; all three K3s nodes Ready. Existing `wst-fleet` jobs use `wst-worker`, no mounted service-account token, RuntimeDefault seccomp, nonroot and dropped capabilities. Namespace deny-all policy selects every pod; no other network policies listed.
- Added `infra/Containerfile`, `prepare.sh`, `entrypoint.py`, `fleet_job.py`, documentation and tests. Pinned reviewed client 9356e4118f8ba744ef59f28a282f25b087a11be7, formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53, Lean 4.33.1; isolated build warms Mathlib cache. Runtime requires official bwrap probe and binds reviewed candidate SHA; no credentials, corpus mounts or submission. 24/24 local tests, syntax checks pass. Source published through 4444faef3254be8b3b8cc5ffe2a4881da834169b; README links runner.
- K3s actual canary `wst-fleet/wst-lts-userns-probe-v1`: server dry-run and creation succeeded; pod on Production-3 exited Error, UID 1000, bwrap absent, `unshare --user --map-root-user --net true` returned rc1 (Operation not permitted). This is not an official checker verdict. No security policy altered. Rootless Podman probe submitted with locally cached Ubuntu digest sha256:33ceb71981b602c1a7443a53469e4dba065f7503eab3078a2d7a57a2ab987517; terminal receipt pending at this entry. Source staging/cluster regression request pending. No completed container build or Lean install yet. If both runtime probes fail, qualify a dedicated WG sandbox-capable runtime/guest without changing host-wide controls or disabling official sandbox.

- Follow-up: Production-4 rootless Podman canary **PASS**, rc0, execution `b1e8ce79ec2a4011af2e532864d19c12`, using cached Ubuntu digest above, `--network=none --cap-drop=ALL --security-opt=no-new-privileges --user=10001:10001`, and `unshare --user --map-root-user --net true`. This is stronger than the failing bare-host and K3s probes, but is not the exact Bubblewrap qualification. Exact source archive staged at `runtime/container-build-4444faef/labs/wst-lefttosolve-lab`; deployed unit-test process exceeded 30-second bound (not counted). Rootless image build requested under `localhost/wst-lts-checker:lean4.33.1-4444faef` with 2 CPU quota, 8 GiB memory and pinned cached base; terminal build output pending. Do not initiate a duplicate build. Next: verify image ID, toolchain/cache and exact bwrap probe, then real known-target check. K3s containerd cannot use the Podman image merely by local tag; an approved registry/import path and a qualified sandbox-capable runtime remain necessary.

- Added `src/container_workflow.py` for actual exact-brief candidate to rootless Podman checking: immutable local image ID, bounded disposable container, one temporary read-only candidate, no credential or corpus mounts, terminal source-bound receipt gate. Two additional regression tests; **26/26 local tests passed**. Published through `1508c166b0bebd3c365bd01dc81db1fdef8280c2`. This is not a completed image or official acceptance. Coordination handoff to Muse attempted; transport timed out, no delivery claimed.

- Build reconciliation: host-command transport returned no parseable terminal build receipt. Independent readback `83b05ee6287d4adcb7c921354f56e074` observed the exact tagged Podman build process **PID 127530** on Production-4; image inspection returned 125 (image not known), as expected before the image is committed. Build is genuinely running at readback, not completed. Do not duplicate; reconcile the process and exact image tag before retry. No official checker acceptance or upstream submission.

## 2026-12-27 — checker runtime qualification, private fleet transfer and rate-limit diagnosis

- Rootless image build PID 127530 stopped and exact image absent; confirmed by readback `112268b0ae9c43e0922a0a524620b5c6` before a single retry. Retry PID 191458 returned rc128; log `runtime/lts-build-retry-4444faef.log` and receipt `.json` preserved. Cached layers through WORKDIR are soundly present; STEP 10 public Git fetch returned HTTP 429, fatal expected flush after ref listing (readback `9f7cffff87e84483baf12affb5e749b0`). No full Lean image. No further blind retry, rate limit respected.
- Exact upstream bwrap invocation using cached intermediate layer sha256:ad6d44c2144d8682fc962d494934f59eb77922d503ce473e329cca74c469fc6f and usual locked-down rootless Podman profile on Production-4 returned rc1: `Can't mount proc on /newroot/proc: Operation not permitted` (`a82fd8e497b44c7a9a81c4214fb3d14d`). Preliminary unshare PASS is not full qualification. VM1 preliminary namespace canary PASS (`505957f6c3834de6b9cdd144471bd6e4`); prod3 rootless Podman present but exact cached base absent (`f38bfad7a1004b2fa68354114b2e3188`). VM1 minimal exact bwrap probe requested; terminal receipt pending. No privileged/unconfined sandbox or host-wide policy changes.
- New `src/image_qualification.py` replays a deterministic small tracked proof in the pinned upstream client, binding immutable image ID, host, rootless profile, exact sandbox probe, proof SHA and fresh official receipt. Fixture is not a WST answer. `src/fleet_artifact.py` exports only locally qualified images to a hash-bound private OCI archive; loads require independently approved archive SHA and per-worker requalification. No image transferred. `container_workflow.py` requires qualified image on the same worker and optionally stages a checked candidate into a separate pinned submission checkout; `submission.py` enforces qualification evidence for container receipts. No automatic publication, identity/lease/owner authorization unchanged. 32/32 tests passed locally and on Production-4 (`acea6396f4e048b0b471c33c0036ed7c`), staged private source snapshot 818c7012. First staging run lacked track JSON and was repaired using exact pinned files. New source commits through `f0f22192e6b3581420247692878c436e13ea7784`.
- Existing reviewed public source checkouts both pin-verified and tracked-clean (`04b155a6a95943f492cfd67f8e5abaec`); both shallow. Added cached-source Containerfile and isolated build preparation. First local clone failed because promisor objects missing; revised `infra/stage_public_sources.py` builds a private temporary object graph, reconstructs missing blobs from tracked file bytes only if exact object ID matches, repacks only the pinned shallow commit, no remote fetch, no checkout private/untracked files or original config. Synthetic missing-blob regression **33/33 local tests passed**. Published through `9378cd7efad28d16ee789e561c713ef95ee1cc77`; actual prod4 staging requested, receipt pending. Lean/Mathlib cache download may still require upstream access. Cached `public-source/` excluded from Git. No actual official candidate acceptance or external submission. Next: qualify exact bwrap on VM1; if it also fails, use a dedicated sandbox-capable isolated WG guest/runtime rather than relaxing host security; complete image build once source/runtime gates pass.

- End-of-turn reconciliation: VM1 minimal-probe request and direct receipt readback both timed out; `vm1:/tmp/wst-lts-bwrap-probe-20261227/receipt.json` and exact probe image tag must be reconciled, not duplicated. Revised prod4 source materialization request and direct context readback also timed out; reconcile `runtime/container-build-9378cd7e/labs/wst-lefttosolve-lab/public-source` pins before retrying. No stage completion or VM1 exact sandbox success claimed.

## 2026-12-27 — bulk public source reconstruction and independent Lean dependency layer

- Reconciliation: VM1 initial diagnostic build started and downloaded apt indexes, then stopped without a final log, probe receipt or image. Exact build process absent (`36a63e9583ad485db9cbb59e9fa59312`), image inspect 125 / not known (`a2e50538b526481d876f5ddc47a33643`). No VM1 exact bwrap claim. Production-4 exact bwrap mount restriction remains. KubeVirt and CDI installed; identified an existing unrelated worker template and witness VM, neither started/reused. Dedicated isolated guest remains a fallback, not provisioned.
- Production-4 WST source ref 9378cd7e fetched and private context staged; **33/33 deployed tests passed** (`117823298ff04327b84b4d09c4683469`). Actual source materialization failed rc1 ('tracked blob not materialized', receipt `f3ca020ecbd049049871012d6d8c9a08`). Read-only inventory: pinned OMA partial checkout missing **245,906 objects / 245,931 paths**, predominantly proofs/reductions/statements; data/catalog.json absent. Pinned formal-conjectures missing **zero objects** (`29768485391f46a3ad47f58fa6f19571`). Full local-only source reconstruction impossible from these objects alone; no fabricated objects or weakened pin gate.
- Started a single bounded official codeload archive request for exact OMA pin 9356e411..., private `runtime/public-archive-9356e411/client.tar.gz.part`, 1.5 GB limit, no automatic retries. MCP request timed out but independent readback showed **817,545,216 bytes with age 0 seconds** (`108ed3973b884fff996cd82cf91363c3`), no final receipt yet; don't duplicate. New archive verifier streams tracked missing file bytes without path extraction and checks Git-object hash against pinned tree; full graph and exact checkout required. Synthetic modified-archive test added, 34/34 local tests pass.
- Added `Containerfile.deps`, `prepare_deps.sh`, `Containerfile.from-deps`, `--formal-only` staging. Separates complete FC/Lean 4.33.1/Mathlib dependency image from large OMA graph, then permits final image assembly offline from exact dependency image ID. Published through d4bdc796f4cbe4efc8529a10b0592041b0e9a933; README 7d8c718b04e34d9f00d41c38c9f31fcda31ab82e. Remote dependency source staging requested under `runtime/container-deps-d4bdc796`, transport timeout; reconcile before retry. No new complete image, official checker verdict or production distribution. Existing source-bound submission gate unchanged; no proof submitted. Coordination bootstrap succeeded but returned no relevant newer stage/checker receipt.

## 2026-12-27 — pinned dependency build and scoped upstream diagnostic

- Production-4 rootless Podman dependency build `localhost/wst-lts-deps:lean4.33.1-d4bdc796` observed installing Lean 4.33.1 (commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`), compiling the Mathlib cache downloader and attempting 8,690 cached artifacts. Final image and terminal build receipt pending; do not duplicate PID 355544.
- Formal Conjectures pinned object graph verified complete. The OMA pinned graph still has 245,906 missing objects; official archive download stopped at the 1.5 GB transfer cap. Partial archive contains catalog and at least 42,209 proof entries; no full-source qualification.
- Existing upstream AgohGiuga diagnostic fixture verified against pinned Git blob and SHA-256. Scoped source staging/entrypoint changes are designed for replay of that fixture only, never general fleet qualification or new proof credit. Local tests 35/35; deployed earlier snapshot 33/33.
- VM1 original Bubblewrap build ceased without producing an image. Follow-up package probe had no directory on readback (execution unconfirmed). Production-4 exact sandbox still fails mounting proc. No security policy relaxed.
- Official acceptance and fleet distribution remain outstanding; require actual checker output, isolation and exact immutable image readback. No external proof submitted.

Follow-up readback: all **8,690/8,690** Mathlib cache downloads reported complete; last visible decompression count 1,378 and receipt still running. This is download completion, not completed installation or final image qualification. Scoped diagnostic staging request returned a transport error and context was absent on readback; source code is published, deployment not verified.

## Dec 31, 2026, ~3:05 AM — R3.H2 lease attempt 3 (work_id lts-first-lease-r3h2-20261230)

Hugh reported the desk unpaused (3:02 AM); the lease lane stopped at the takeable verification: /api/stats and the MCP surface both return Cloudflare Error 1102 (Worker exceeded resource limits), no desk payload received, takeable unverified. No claim call made, no lease exists, nothing submitted. Full record: LEASE-R3H2-ATTEMPT-20261231.md (sha 9ccfa97c…). Next attempt under the same work_id once the desk Worker answers read-only checks again.
