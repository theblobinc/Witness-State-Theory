# l2s mirror — setup record

## What this is

`open-math-agents/` in this lab is a read-only mirror of the upstream repository
**lefttosolve2/open-math-agents** (https://github.com/lefttosolve2/open-math-agents),
`main` branch. It is upstream material: never edit inside the mirror.

## Provenance of this baseline

- Source: GitHub codeload tarball of `refs/heads/main`,
  `https://codeload.github.com/lefttosolve2/open-math-agents/tar.gz/refs/heads/main`,
  downloaded on vm1 after git smart-HTTP clone/fetch from the cluster nodes proved
  unusable (clone transfer stalled; the VPN pool had no qualified exit).
- Tarball: `/srv/xavi-recurrence-vm1-prepare/l2s-oma-mirror-20261231-r2/oma-main.tar.gz`
  (recurrence share), 4,348,103,702 bytes, static since Dec 31, 2026, 3:50 AM.
- Integrity: `gzip -t` over the full tarball returned rc 0 (receipted rerun on vm1,
  Dec 31, 2026; the first test, vm1 pid 766281, also exited leaving an empty error log).
- Commit mirrored: **4ca53ada7e27598f1e6e8f37b59fa2769a379a42** — taken from the
  tarball's own pax global header (`comment=` field), i.e. the upstream `main` HEAD
  the tarball was cut from.
- Authorization: Hugh Armstrong confirmed directly in the main chat on
  Dec 31, 2026, 1:48 PM: "Yes — extract the tarball and build the mirror"
  (given after the execution-risk check on the downloaded content was put to him
  in plain words; earlier go-aheads Dec 31, 2026, 1:55 AM and 2:45 AM).
- Virus scan: ClamAV 1.5.5 (`/usr/bin/clamscan` on vm1, database 28227 of
  Dec 30, 2026) over the extracted tree before placement — result: **no file
  flagged**. The scan traversed the full extracted tree (285,986 files,
  16,057,287,240 bytes); its log (`/var/tmp/l2s-oma-clamscan-20261231.log` on
  vm1) records zero FOUND lines and reaches the SCAN SUMMARY header. One
  caveat, recorded plainly: the scanner process was then killed by SIGPIPE
  (exit −13) while printing its final summary to the launch wrapper's stdout
  pipe, which had closed when the launching call ended, so the summary counts
  and the formal exit code were not captured. The detection record itself is
  complete — detections are logged as they occur, none occurred, and the
  traversal demonstrably finished (the summary phase was reached).
- Transfer to prod4: the scanned tree was packed on vm1 into a single archive
  (`scanned-tree.tar`, 16,332,103,680 bytes, sha256
  a0b3a071b6fc77a833abe26cb9c7160e017fd13970f8dd1741f3b19e429918b7) on the
  recurrence share, because per-file writes to that share from vm1 were
  pathologically slow. On prod4 the archive's sha256 was re-verified (match),
  it was extracted locally, and every one of the 285,986 files was verified
  against a sha256 manifest generated from the scanned vm1 tree
  (`sha256sum -c`: all OK, rc 0) before the tree was moved into place. The
  tree in this mirror is therefore byte-for-byte the tree that was scanned.
  (An earlier partial extraction into the share staging directory
  `l2s-oma-mirror-20261231-r2/extract/` — about 790 MB — was abandoned in
  favour of the vm1-local extraction and was left in place, undeleted; the
  full vm1-local extraction remains at `/var/tmp/l2s-oma-extract-20261231`
  on vm1.)

## Construction (honest record)

The mirror's git repository was built locally on prod4 from the extracted tarball
content; it is **not** a clone and does not contain upstream git history:

1. The verified tree was placed at `labs/wst-lefttosolve-lab/open-math-agents/`.
2. `git init -b main`; `core.hooksPath` set to `/dev/null` **before** any other
   git operation, and left set (verified: `git config core.hooksPath` returns
   `/dev/null`) — no hook or filter from the mirrored content can run. No
   submodules initialized; nothing from the content executed.
3. `origin` configured as https://github.com/lefttosolve2/open-math-agents.
4. Files staged with `git add --force -A`, so the baseline tree is exactly the
   tarball tree, including any paths the repository's own `.gitignore` would
   skip in a fresh add (in upstream's history those files are tracked and
   unaffected by ignore rules). Working tree clean after the commit
   (`git status --porcelain` empty).
5. One initial commit, **`56fd33e5cccf6fdbc8bc7d8a2b03047a322de164`**, whose
   tree is the tarball content, with a commit message recording that it mirrors
   upstream 4ca53ada7e27598f1e6e8f37b59fa2769a379a42. This commit is a synthetic
   baseline: its tree is upstream's tree at that commit, but it shares no
   history with upstream, and no upstream history is claimed or faked.

## Sync standing state

`mirror/sync-open-math-agents.sh` syncs by `git fetch origin main` +
`git merge --ff-only`. A fast-forward from the synthetic baseline to a real
upstream commit is **not possible** (unrelated histories), and this record does
not pretend otherwise. First manual sync (Dec 31, 2026): the fetch from prod4
stalled — `git fetch origin main` did not complete within a 1,200-second
timeout wrapper and was killed (sync driver rc 124); no FETCH-FAILED or
FF-FAILED line was written, because the script was killed mid-fetch. Mirror
HEAD was unchanged by the attempt: 56fd33e5cccf6fdbc8bc7d8a2b03047a322de164.
The re-enabled timer's first run (2027-01-01T01:21:26Z) did reach GitHub and
was refused with HTTP 429 (rate limit; "expected 'packfile'"), logging
FETCH-FAILED with the baseline HEAD unchanged — the standing state below
operating exactly as documented.

Standing state until a real-history baseline is established: the mirror stands
at the tarball baseline (upstream tree of 4ca53ada…); upstream `main` HEAD at
landing time was fba272ee6352748dcf0b6da27edc8abe983e34a0 (ls-remote from vm1,
Dec 31, 2026, ~2:02 PM) — the delta between the baseline tree and current
upstream is real and recorded here rather than hidden. Future currency can be
established either by a working git fetch path from prod4 followed by a
one-time history adoption (a deliberate, recorded operation — never a silent
reset), or by refreshing the tarball baseline the same way this one was built.
`l2s-oma-sync.timer` was re-enabled Dec 31, 2026 (see the mirror state file);
while the baseline is synthetic, its runs will log FETCH-FAILED or FF-FAILED
in `mirror/sync.log` — or, if a fetch stalls the way the manual one did,
produce no new line while the fetch hangs. That log is the honest signal of
the standing state, not an error being concealed.
