# ext-tools, elastic across the xavi-wg nodes (Hugh, Dec 25, 2026)

Hugh's design: the container images live **in this folder** (`images/`), and the
folder is reachable from the other machines over the local network (NFS), so a
family container can run wherever there is capacity — prod4, prod3 or vm1 —
instead of everything being pinned to prod4. Podman is the runtime on all
three nodes (4.9.3); k3s remains an option later, not a prerequisite.

## Layout

- `images/<family>.tar` — `podman save` archives of the family images, with
  `images/INDEX.json` (bytes + sha256 per archive).
- `runtimes/run-ext.sh <family> [cmd...]` — the elastic runner: loads the
  family image from `../images/` if the local podman store lacks it, then runs
  it with the family's repos bind-mounted read-only at `/ext-tools/<repo>`.
  Set `EXT_HOME` to the folder's path on the node you are on.
- `runtimes/` family folders + `ext-tools-pod.sh` — the original prod4 pod
  shape (one pod `wst-ext-tools`, one long-lived container per family).
  The runner above is the elastic form; the pod is the prod4-local form.

## Where the folder lives, per node

- prod4 (canonical): `/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools`
- NFS share copy (synced from prod4): the cluster's existing NFS fabric on
  prod3 (10.77.0.2, `/.xavi-nfs/xavi-recurrence-vm1-prepare-v1`):
  - prod4 mount: `/srv/xavi-recurrence-vm1-prepare/ext-tools`
  - vm1 mount: `/srv/xavi-recurrence-vm1-prepare/ext-tools`
  - prod3 local: `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/ext-tools`
- A dedicated NFS export of the canonical tree (instead of a synced copy in a
  shared folder) is the clean follow-up; creating one needs a sudo approval on
  the exporting node.

## Status (Dec 25, 2026)

- Repos: 15/15 cloned on prod4, HEADs verified; `LICENSES/` complete (20 files).
- Pod on prod4: python / julia / r containers created; rust pending its image.
- Images: python, julia, r saved into `images/`; rust follows once its pull
  lands (the 240s pull cap in the pods driver was too small for rust:1;
  pulls resume layer-wise, and the save + share sync run after it).
- Wolfram family: no public image (proprietary engine) — mount spec only,
  see `runtimes/wolfram/README.md`.
