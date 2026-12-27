# Chronology snapshots — xavi-memory

Status: built 2026-12-20 (PCT) for Novelty Review fix #5. Machine-readable
manifest: `docs/chronology-manifest.json`, pinned by
`tests/test_chronology_manifest_v1.py`.

## Earliest dated source snapshot recovered

The upstream tree at `/datastore2/xavi-wg/xavi-memory` is a git
repository. Its earliest commit is the recovered earliest dated source
snapshot:

- commit: `3b708f8e8340f9a087d4b2af6c0364d1dccc9df8`
- date: 2026-09-13T13:05:55-07:00
- subject: Initial WG-RNN source baseline
- tree hash: `2f2296e04416582fbe388acc02e14b8100e5a5f7`

Dated in-tree backups (e.g. `Containerfile.backup-dev-rpc-20260919…`,
`podman-run.sh.backup-dev-rpc-20260918…`) corroborate active development
from September 2026, and the prod3 running image was reported by the
review as tagged `20261119`. **No immutable source revision has been
matched to that image tag**, so the image tag alone establishes no
source state.

## What this does and does not establish

The manifest records, per novelty claim from review section 3: the
evidence files in the current tree (sha256 + mtime), the first git
commit touching each, and whether each file already existed in the
earliest snapshot. Test-log summaries are recorded in the manifest's
`test_logs`.

**No precedence is asserted in either direction for any claim.** Every
claim's `precedence_status` is `unestablished`. In particular, SSGM
(2026-12-13) is a contemporary comparator: it post-dates the November
image tag but that does not establish priority over a September or
November implementation, and the September git baseline does not by
itself establish that any specific claim's mechanism existed in it —
the manifest's per-file `in_earliest_snapshot` and `first_commit`
fields are the evidence any future precedence argument must start from.
