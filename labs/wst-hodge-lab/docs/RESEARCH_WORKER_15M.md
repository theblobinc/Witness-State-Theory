# Dedicated 15-minute Hodge research qualification lane

## Deployment and scope

A separate user-level timer on tbi-production-4 schedules a source-bound Lean proof queue every quarter hour (`OnCalendar=*:0/15`, interpreted by systemd as `*-*-* *:00/15:00`). It does not change the existing Hodge finite-evidence, geometry or corpus timers, or Muse's independent research cron. This is a **qualification worker**, not a replacement for an autonomous language-model research agent. The locally installed Muse CLI did not yield a verified unattended invocation; do not infer that the new timer invokes Muse or Codex. The active MCP researchers can enqueue new, non-overlapping proof candidates from their own mathematical work.

The runtime is private to the host user:
- `~/.local/share/xavi/hodge-research-15m/` — worker, pending job directories, isolated build workspaces, atomic terminal receipts and last-run status.
- `~/.config/systemd/user/xavi-wst-hodge-research-15m.{service,timer}` — deployment units.
- Lean 4.35.0 under the existing user toolchain, SHA-256 pinned to `bf8d54e4714cc4b03d3f6bb34c83b7202b87e49c8bfcbff6895c085bb90ceb38`.

The worker executes at most one approved job per activation. It uses an exclusive file lock, does not run unapproved model-generated commands, and checks literal source hashes before compiling. It only executes the pinned Lean compiler against explicitly enqueued source files, in listed dependency order, within a separate directory. It applies per-module timeouts, a total job budget, CPU/memory bounds, standard-only axiom audit and atomic receipts. Failed or blocked jobs are terminal for that immutable job ID; submit a revised source under a new ID rather than re-running the old job. The generated olean and per-module logs remain host-local. Only source-bound audited results are eligible for the existing publication workflow. Empty queue means idle, not a research advance.

## Coordination

Before enqueuing a job, inspect the current published STATE and MCP work claims, reserve a disjoint proof dependency or shard, and notify other sessions. Do not enqueue an active or previously terminal foreign job. The first research candidate is `010-five-action-v1`, a draft of encoded five-coordinate covariance/character separation; it is not qualified merely by being enqueued. The independent `000-worker-smoke-v1` checks the scheduler and receipt machinery, and must not be counted in the Hodge inventory.

## Operation

Use the versioned worker and enqueue utility. Enqueue small explicitly approved sources (maximum 12 modules, 2 MB each) in dependency order. Specify every target theorem's fully qualified printed axiom name. Example:

```sh
python3 tools/research-worker/enqueue.py my-new-proof-v1 \
  --scope 'Explicitly approved disjoint proof candidate' \
  --source /path/to/Dependency.lean --source /path/to/Target.lean \
  --audit Target.myTheorem
systemctl --user list-timers xavi-wst-hodge-research-15m.timer --all
systemctl --user status xavi-wst-hodge-research-15m.timer
cat ~/.local/share/xavi/hodge-research-15m/last-run.json
```

Pause without disturbing other lab timers using `systemctl --user disable --now xavi-wst-hodge-research-15m.timer`. An already-running proof has its own bounded lifetime. To inspect it use `systemctl --user status xavi-wst-hodge-research-15m.service` and its isolated receipt/workspace. Keep runtime files, authentication material, generated artifacts and large matrices out of Git.

## Qualification boundary

Three local worker tests use an isolated fake compiler to check one-job-per-tick and no terminal retry, source hash rejection, and audit parsing. Real compiler and scheduler status are separate runtime gates. No Hodge theorem, rank block or projection count changes on installation.

## Deployment readback (2026-12-27 Pacific / 2026-12-28 UTC)

Production-4 returned rc0 for daemon reload and timer enable/start; independent `systemctl show` confirmed `ActiveState=active`, `UnitFileState=enabled`, next calendar activation 2026-12-28 00:30Z (Dec 27 16:30 Pacific). The manual smoke job returned genuine Lean rc0 in 12.724 seconds, one axiom-free declaration. [Smoke receipt](../witnesses/research-worker-smoke-receipt.json). The first proof candidate's manifest SHA-256 is `d4fc6331e42ea6404cd9268a419ed70a4e5d31f5aacb6d6fc283e9722b9d581d`; it was queued with verified source hashes. No rank counts or proof inventory changed.


### Research worker first real job and next queued revision

`010-five-action-v1` returned terminal `failed` at 00:19:36Z: the three previously qualified dependencies rebuilt rc0 with identical olean hashes; `HodgeTameFiveAction.lean` rc1 (two five-axis translation goals remain unsolved). The character-product and character-orthogonality statements reported standard-only axiom audits, but the full module failed and no declarations are counted. The worker correctly stayed operational and retained the terminal failure. A new immutable job `020-five-character-v2` isolates the character-product/orthogonality subproofs from the failed translation goals (19 expected audits). Manifest hash independently read back `99d563b38ee833772d947daf8b26a308ee9dddfb5dd924b53eb1117f6c714a58`. This is queued, not yet qualified. The timer remains enabled and active. Other MCP sessions can replenish the queue with disjoint approved candidates; no automatic AI proof synthesis is asserted.


### Independent terminal readback of the character-only worker job

At 00:30:10 UTC on 28 December 2026, `020-five-character-v2` reached terminal `qualified`: all four modules returned rc0 and all 19 expected target declarations audited as standard-only (`propext`, `Quot.sound`), with no missing or unexpected axioms. Independent readback rehashed the exact manifest, each of the four source files, `.olean` artifacts and logs against the worker receipt (SHA-256 `8c6240d6ef8e1baa68832d7459823fc31102d222066105d46b461b8b977c12a1`). The target source is SHA-256 `d84b75840b6378ab8b42bcba7a062066d4e4ab72f47b7d35644639ae7b47f504`. The worker reported idle at 01:00 UTC with no approved unreceipted job. The target's exact qualified source and sanitized receipt await the owning session's publication/reconciliation; this terminal observation is not yet included in the public aggregate inventory. The original five-action translation goals, literal rank certificates and actual geometric binding remain separate.
