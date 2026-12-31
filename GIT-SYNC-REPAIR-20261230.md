# Git sync repair — Dec 30, 2026 (23:31–23:45 MST, America/Whitehorse)

## Symptom
`git add -A -- .` in this tree failed repeatedly from 23:31 onward (Hugh's VS Code git log shows the editor's git extension retrying stage-all dozens of times through 23:37):
`fatal: Unable to create '.../.git/index.lock': File exists.`

## Diagnosis (verified by effect, in order)
- `.git/index.lock`: 0 bytes, created 2026-12-30 22:35:05 -0700, never written. At repair time it was 3,857 s old and NO process held it open (full /proc fd scan: holders []). No live git process existed in the repo (`pgrep -x git` empty). The lock was stale — a git process died at ~22:35 leaving it behind; which process is not attributable from the logs available. Every later git operation in this tree (editor retries included) failed against it.
- Local/remote divergence underneath the lock: local main was 907d80c25d7af90b6baee7064126a8458c1c0513; origin/main was 4757c569f9aa70e11dfc7e478085223907a20150 — exactly one commit ahead, same parent line (no fork). The recent "Synchronize curated WST lab source" commits are authored `theblobinc <34780536+theblobinc@users.noreply.github.com>` at ~5-minute intervals (22:20, 22:25, 22:31, ~22:35): there is NO systemd unit or cron job on prod4 performing this sync — it is driven from another session/clone. That external snapshot and this live tree had both edited the same state files since 907d80c25, so a plain fast-forward was impossible.
- Pending change set at repair time: 71 files, all under `labs/` (the Dec 30 late landings). Nothing gitignored was in the set; no file over the size guard (largest staged < 50 MB; guard unstage threshold 95 MB never triggered).

## Fix (all on prod4, tree-authoritative)
1. Removed the stale `.git/index.lock` (age + no-holder verified first).
2. Committed the pending 71 files: a064dc26fbcf248954a4f79b181fa258153222f9, then a 9-file pre-merge commit 4dfc072ba79b927e4cf0c469bc1c38deb9692fc0 (live lanes kept writing STATE files during the repair).
3. Merged origin/main (4757c569f). Exactly 3 content conflicts, all live-state files both sides had edited: `labs/wst-arithmetic-synthesis-lab/recursive-state/ppl-registry-status.json`, `labs/wst-collatz-lab/STATE.md`, `labs/wst-hodge-lab/STATE.md`. Resolved OURS (this tree is the live authoritative state; the remote commit remains in history as the merge's second parent, so its versions are fully recoverable from git; copies were also snapshotted to prod4 `/datastore4/xavi-wg/authvm-diag/remote-snapshot-4757c569/`). Merge commit: b7e7177eab9515fe4a6b7365cc0943ddab08a794.
4. Pushed: `4757c569f..b7e7177ea main -> main`, rc 0.

## Verification
- Local HEAD == remote HEAD == b7e7177eab9515fe4a6b7365cc0943ddab08a794 (git ls-remote, re-checked 23:47).
- `.git/index.lock` absent; the editor's stage-all retries now succeed against a live index.
- Working tree after the push held only the next few minutes of normal lane output (queue-doc update, WCAS livefeed batch b8, Projection step-1163 supplement, Hodge Q11 script) — the ordinary flow, not a backlog.

## Standing caveat
Two writers committing the same live STATE files will keep colliding: the external ~5-minute sync (another session's lane) snapshots files this tree also edits. The durable fix is for that sync to pull this tree's HEAD before snapshotting, or to route its commits through this tree. Until then, divergences resolve the same way as above (merge, ours for live-state files) — no history was rewritten and no force-push was used in this repair.

Repair run by Muse (tbi) at Hugh's direct request, Dec 30, 2026, 11:34 PM. Operation logs: prod4 `/datastore4/xavi-wg/authvm-diag/gitsyncfix2.log`, `gitsyncfix3.log`, `gitsyncfix4.log`.
