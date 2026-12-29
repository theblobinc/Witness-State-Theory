"""WR-M3 — pinned snapshot loader (contract §4.2, §10; conformance C).

Given a snapshot pin (repository name, FULL 40-hex commit SHA, path
allowlist) and a local git clone, materializes a READ-ONLY snapshot of
exactly the pinned paths at exactly the pinned commit, and records a
snapshot manifest with per-file sha256 digests in the store's
``snapshots`` stream.

Discipline:
- The pin is the only source identity. A branch name, a short SHA, or
  any other ref is REJECTED as ``pin_rejected`` — the loader never
  resolves refs and never falls back to HEAD. HEAD's value is recorded
  in the manifest for provenance only, explicitly flagged as not used
  for resolution.
- Git objects are read only (``git cat-file`` / ``git rev-parse``). The
  source tree is never checked out, never written, never disturbed.
- A commit object absent from the local clone yields the typed outcome
  ``snapshot_unavailable``. A pinned path absent at the pinned commit
  yields the per-file status ``not_found_in_snapshot``. Neither is ever
  reported as ``does_not_exist`` (contract §2, conformance N).
- Materialized files are chmod 0444 (files) / 0555 (directories):
  a pinned snapshot is immutable by construction (conformance L).
"""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from pathlib import Path

from wr_common import LAB_ROOT, canonical_json, sha256_bytes, utcnow_iso
from wr_store import WitnessStore

FULL_SHA = re.compile(r"^[0-9a-f]{40}$")


def _git(repo_path: Path, argv: list) -> subprocess.CompletedProcess:
    return subprocess.run(
        ["git", "-C", str(repo_path)] + argv,
        capture_output=True,
        timeout=120,
    )


def _head_sha(repo_path: Path):
    proc = _git(repo_path, ["rev-parse", "HEAD"])
    if proc.returncode != 0:
        return None
    return proc.stdout.decode("utf-8", "replace").strip()


def snapshot_id_for(repository: str, commit_sha: str, paths: list) -> str:
    material = canonical_json(
        {"repository": repository, "commit_sha": commit_sha, "paths": sorted(paths)}
    )
    return f"snap-{commit_sha[:12]}-{sha256_bytes(material.encode('utf-8'))[:10]}"


def load_snapshot(
    repo_path,
    repository: str,
    commit_sha: str,
    paths: list,
    dest_root,
    store: WitnessStore | None = None,
) -> dict:
    """Load one pinned snapshot. Returns the manifest dict (also stored)."""
    repo_path = Path(repo_path)
    dest_root = Path(dest_root)
    manifest = {
        "record_kind": "snapshot_manifest",
        "snapshot_id": None,
        "repository": repository,
        "commit_sha": commit_sha,
        "repo_clone": str(repo_path),
        "head_at_load": None,
        "head_used_for_resolution": False,
        "files": [],
        "outcome": None,
        "loaded_at": utcnow_iso(),
    }

    def finish(outcome: str, detail: str | None = None) -> dict:
        manifest["outcome"] = outcome
        if detail is not None:
            manifest["detail"] = detail
        if store is not None:
            store.append("snapshots", manifest)
            if outcome in ("snapshot_unavailable", "pin_rejected"):
                store.append_failure(
                    outcome,
                    manifest["snapshot_id"] or f"{repository}@{commit_sha}",
                    detail or outcome,
                    epistemic_status=(
                        "snapshot_unavailable" if outcome == "snapshot_unavailable" else "rejected"
                    ),
                    extra={"repository": repository, "commit_sha": commit_sha},
                )
        return manifest

    # --- Pin discipline: full SHA or nothing. No ref resolution, ever. ---
    if not FULL_SHA.match(commit_sha or ""):
        manifest["snapshot_id"] = f"snap-invalidpin-{sha256_bytes((commit_sha or '').encode())[:10]}"
        return finish(
            "pin_rejected",
            "commit_sha is not a full 40-hex SHA; branch names, tags and short "
            "SHAs are never resolved and HEAD is never used as a fallback",
        )

    manifest["snapshot_id"] = snapshot_id_for(repository, commit_sha, paths)
    manifest["head_at_load"] = _head_sha(repo_path)

    # --- Commit must exist as an object in the local clone. ---
    proc = _git(repo_path, ["cat-file", "-t", commit_sha])
    if proc.returncode != 0 or proc.stdout.decode("utf-8", "replace").strip() != "commit":
        return finish(
            "snapshot_unavailable",
            "pinned commit object is not present in the local clone; "
            "no fallback to HEAD or any other ref was attempted",
        )

    # --- Per-path extraction at the pinned commit, read-only git access. ---
    snap_dir = dest_root / manifest["snapshot_id"]
    all_present = True
    for rel in paths:
        proc = _git(repo_path, ["rev-parse", f"{commit_sha}:{rel}"])
        if proc.returncode != 0:
            manifest["files"].append(
                {"path": rel, "status": "not_found_in_snapshot", "sha256": None, "bytes": None}
            )
            all_present = False
            continue
        blob_sha = proc.stdout.decode("utf-8", "replace").strip()
        proc = _git(repo_path, ["cat-file", "blob", blob_sha])
        if proc.returncode != 0:
            manifest["files"].append(
                {"path": rel, "status": "not_found_in_snapshot", "sha256": None, "bytes": None}
            )
            all_present = False
            continue
        data = proc.stdout
        target = snap_dir / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        if target.exists():
            os.chmod(target, 0o644)
        target.write_bytes(data)
        os.chmod(target, 0o444)
        # Verify by effect: digest the bytes that actually landed.
        landed_sha = sha256_bytes(target.read_bytes())
        manifest["files"].append(
            {
                "path": rel,
                "status": "present",
                "sha256": landed_sha,
                "git_blob_sha": blob_sha,
                "bytes": len(data),
                "materialized_path": str(target),
            }
        )

    for dirpath, _dirnames, _filenames in os.walk(snap_dir):
        os.chmod(dirpath, 0o555)

    if all_present:
        return finish("bound")
    return finish(
        "partial_not_found_in_snapshot",
        "one or more pinned paths are absent at the pinned commit "
        "(status: not_found_in_snapshot); absence from this snapshot is "
        "not a claim about existence anywhere else",
    )


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="WR-M3 pinned snapshot loader")
    parser.add_argument("--repo", required=True, help="path to the local git clone")
    parser.add_argument("--repository", required=True, help="owner/name identity")
    parser.add_argument("--commit", required=True, help="full 40-hex commit SHA pin")
    parser.add_argument("--path", action="append", required=True, dest="paths")
    parser.add_argument(
        "--dest",
        default=str(LAB_ROOT / "store" / "snapshots"),
        help="materialization root (default: lab store/snapshots)",
    )
    parser.add_argument("--store", default=str(LAB_ROOT / "store"))
    args = parser.parse_args(argv)
    store = WitnessStore(args.store)
    manifest = load_snapshot(
        args.repo, args.repository, args.commit, args.paths, args.dest, store=store
    )
    print(json.dumps(manifest, indent=2, sort_keys=True))
    return 0 if manifest["outcome"] == "bound" else 2


if __name__ == "__main__":
    sys.exit(main())
