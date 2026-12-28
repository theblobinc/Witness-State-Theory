# Xavi-WG checker workload

This is a dedicated Left to Solve adapter runtime, not a research solver. It uses rootless Podman to build a pinned image and the existing K3s `wst-fleet` namespace and `wst-worker` service account to run bounded disposable jobs. It does not install Lean on the node or alter AppArmor, namespace rules, seccomp, or host kernel settings.

## Build and qualify

From the lab directory, using an operator-approved digest for Ubuntu 24.04 (not a floating tag):

    podman build --build-arg BASE_IMAGE=docker.io/library/ubuntu@sha256:<approved-digest> -f infra/Containerfile -t localhost/wst-lts-checker:lean4.33.1 .

The build downloads only public pinned client and formal-conjectures sources, installs the exact Lean version and warms the Mathlib cache. Use normal WG build scheduling/resource leases; do not pass secrets or private lab material as build args or context. Review base image and package provenance; the apt package versions are not yet locked for byte-identical rebuilds. Publish the built image to an approved cluster registry and record its immutable digest. No image is qualified merely by building it.

    podman run --rm --network none --cap-drop ALL --security-opt no-new-privileges localhost/wst-lts-checker:lean4.33.1 probe

This probe must return ready=true and sandbox_rc=0. It uses the same bwrap arguments as the unmodified official client, with nonroot UID. A failed probe is a real failure, not permission to disable the sandbox.

## K3s execution

    python3 infra/fleet_job.py --image <approved-registry-image@sha256:digest> --name lts-probe-001 > /tmp/lts-probe-001.json
    kubectl create --dry-run=server -f /tmp/lts-probe-001.json
    kubectl create -f /tmp/lts-probe-001.json
    kubectl -n wst-fleet logs job/lts-probe-001

Use a unique job name and reconcile uncertain creation by reading the Job and Pod, never blindly retry. Confirm effective deny-all network policy, runtimeClass and node placement. The render includes a narrow deny policy; Kubernetes network policies are additive, so other policies must not allow traffic to or from these pods. Keep probes and checks credential-free. No hostPath, privileged mode, Docker/Podman socket, broad capabilities or corpus PVCs. The disposable image filesystem is writable because the upstream checker modifies its private formal-conjectures checkout. Resource limits are starting values only; account for image/cache disk usage and adjust via existing resource scheduling if needed.

After probe qualification, use a reviewed exact-template candidate (the adapter's brief/source binding must have passed):

    python3 infra/fleet_job.py --image <approved-registry-image@sha256:digest> --name lts-check-001 --problem <exact-id> --candidate /path/to/reviewed.lean > /tmp/lts-check-001.json

The candidate ConfigMap is immutable, consumed read-only, and bound by SHA-256. Never stage raw corpus search hits or unpublished source into it. Create the rendered resources only after reviewing the candidate bytes and policy. Each job runs one checker invocation, with no lease or submission functions, and emits the official adapter receipt as JSON. Require a terminal successful Job, fresh accepted receipt and matching proof/client/FC/toolchain hashes; preserve the logs before TTL cleanup. Delete the candidate ConfigMap and job-specific network policy after receipt archival. No automatic external submission. The existing submission gate remains separate and still requires owner authorization and upstream identity.

If the K3s `RuntimeDefault` sandbox denies nested namespace creation, use an explicitly provisioned dedicated sandbox-capable WG runtime (e.g. dedicated KubeVirt guest with its own policy) after its isolation and nested-bwrap probe are qualified. Do not reuse unrelated stopped guests, disable upstream sandboxing or make host-wide policy changes. The runner does not claim to qualify such a guest automatically.

## Exact-brief Podman adapter

After a successful full image qualification (below), run the staged candidate without creating a live upstream checkout on the host:

    python3 src/container_workflow.py catalogue --problem <exact-id> --image-id sha256:<verified-local-image-id> --qualification /private/path/qualification.json --proof-sha <approved-proof-sha> --brief-sha <approved-brief-sha> --allow-reviewed-client

The adapter reuses the existing exact-template, source/brief/proof hash checks and stages only a temporary read-only copy of the selected proof into the container. It writes the matching official check receipt beneath the challenge's private runtime checks directory. The local image ID must come from the qualified build; a receipt alone does not authorize upstream submission. The existing submission gate remains separate.

## Known-proof qualification and private fleet distribution

After the build completes, obtain the exact image ID using `podman image inspect`. On the actual worker run:

    python3 src/image_qualification.py --image-id sha256:<image-id> --receipt /private/path/qualification.json --allow-reviewed-client

This uses the exact Bubblewrap probe and then the official checker on a small, tracked, previously published proof selected deterministically from the pinned upstream client. It records the fixture path and SHA, pinned client and formal-conjectures commits, fresh verdict and host. The fixture is not our answer or a submission. No credentials or private research are mounted. A failed or incomplete receipt does not qualify the worker. Every destination worker must rerun this after loading the image.

Export only after qualification:

    python3 src/fleet_artifact.py export --image-id sha256:<image-id> --qualification /private/path/qualification.json --archive /approved/private/artifacts/lts.oci --manifest /approved/private/artifacts/lts.json

Transfer those two files through the approved WG private artifact lane. Do not commit OCI archives or private receipts to Git. Independently record the archive SHA-256 in the worker handoff; on the destination:

    python3 src/fleet_artifact.py load --archive /approved/private/artifacts/lts.oci --manifest /approved/private/artifacts/lts.json --approved-sha <sha256>

The destination must qualify its own rootless Podman runtime; a loaded archive is not a qualified worker. K3s containerd distribution is a separate approved image-registry/import operation and requires genuine nested-sandbox qualification too. Keep the existing RuntimeDefault restriction intact.

For an already qualified candidate, optionally add `--handoff-checkout /dedicated/pinned/client` to the container workflow. This stages only the exact hash-reviewed proof and generates the existing handoff if the real checker returned a fresh accepted verdict; the actual `submit_review.py` gate still requires owner authority, verified identity, upstream lease and a separately sandbox-capable publication environment. No external publication is automated. Known fixture receipts are never candidate handoffs.

## Cached public sources when upstream rate-limits the build

If the public Git fetch receives HTTP 429, stop the fetch lane. Use existing reviewed, clean pinned checkouts instead of retrying the rate-limited request:

    python3 infra/stage_public_sources.py --source /private/pinned/official-review --context /private/build-context
    podman build --pull=never --build-arg BASE_IMAGE=<approved-immutable-ubuntu-digest> -f infra/Containerfile.cached -t localhost/wst-lts-checker:<unique-build-tag> .

Run in the staged context. The helper creates independent clones with fresh Git configuration and no working-tree `.oma` state, untracked files, alternate object store, or shared hardlinks. It verifies both pins before and after cloning. `public-source/` is excluded from Git. This only removes the initial public Git fetches; Lean and Mathlib dependency/cache installation may still require the documented upstream access. Honor rate limits, preserve build logs, and do not disable sandboxing.

## Independent formal-conjectures dependency layer and public archive

When the pinned client is a sparse/partial checkout, the full source stage must not call it complete. A single official source archive may be downloaded to private runtime storage, honoring HTTP rate limits and bounded transfer size. Use its receipt plus exact Git tree validation, not an archive filename as provenance:

    python3 infra/stage_public_sources.py --source /private/pinned/official-review --context /private/client-context --client-archive /private/artifacts/client.tar.gz

The helper streams the archive without extracting paths, accepts only missing blobs whose exact Git object IDs match the pinned commit, and refuses an incomplete source graph. No archive or large generated object store is committed to Git.

Independently stage only the complete formal-conjectures checkout in a separate build context, then build Lean and cache dependencies:

    python3 infra/stage_public_sources.py --source /private/pinned/official-review --context /private/deps-context --formal-only
    podman build --pull=never --build-arg BASE_IMAGE=<approved-ubuntu-digest> -f infra/Containerfile.deps -t localhost/wst-lts-deps:<unique-tag> .

The dependency image is not a checker. After the exact client graph is materialized, use the immutable local dependency image ID to assemble the checker offline in the full client context:

    podman build --pull=never --network=none --build-arg DEPS_IMAGE=sha256:<verified-deps-image-id> -f infra/Containerfile.from-deps -t localhost/wst-lts-checker:<unique-tag> .

This final image still requires exact Bubblewrap probe and a fresh real upstream known-proof verdict on every worker. No credentials in either build or checker.


## Scoped upstream diagnostic

If the complete OMA object graph is not available, `stage_smoke_source.py` can prepare explicitly selected pinned client paths and the existing AgohGiuga proof fixture from hash-verified objects. `Containerfile.smoke` uses the dependency image and marks this scope. It is not a general checker image; entrypoint restricts the fixture and fleet qualification rejects a scoped receipt. A successful replay would test the upstream checker only, not qualify a new proof or the entire source graph. No partial archive is accepted as full source.
