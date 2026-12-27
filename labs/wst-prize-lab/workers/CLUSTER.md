# Xavi WG Santa 2026 cluster operations

All three tbi user managers run xavi-wg-prize26.service (rootless Podman, offline Solver5, 12 seconds per puzzle). VM1 8 slots, prod3 6, prod4 2. Each node runs independent seeds, saves the completed batch cursor plus verified improvements in ~/.local/share/xavi-wg/prize-santa26/state/fleet.json and stops starting batches at 2027-01-28 23:59 UTC. The deployed app/fleet_v1.py is the copy of workers/fleet_v2.py. The worker baseline is sync69. All new improvements are compared with current production winners during collection.

Production-4 alone owns submissions/submission_best.csv. Its user timer xavi-wg-prize26-merge.timer collects checkpoints over the existing Xavi LAN aliases 90 seconds after each collection, then executes the isolated verifier with serialized promotion. See results/sync_receipt.json. Each nodes array records timestamp, attempts, valid candidates, errors, number of locally improved puzzle IDs, instructions saved in this merge. A stale timestamp means check that node, even if the merge itself is valid. Historical gains are in workers/gains.jsonl from v3 onward.

## Muse handoff

Never run the legacy prod4_sync_assemble scripts. They overwrite the production submission before validation. Never replace either submission_best.csv or incumbent.json from another workspace.

Transfer your latest full CSV to workers/import-runNNN.csv under a unique name. Stage with a .partial extension then rename on completion. Alternatively upload existing syncNNN_part000.txt etc and syncNNN_manifest.json to workers/ or src/, using the sync69 format, unique numeric NNN and manifest last. No command registration is needed. The timer accepts complete, verified inputs only. Check workers/imports.json by SHA256 and workers/pending.json for incomplete or invalid inputs. Keep source until confirmed. Each program competes independently, so a higher total can still contribute. Use this route also for new solver families.

## Controls

On any participating host use systemctl --user status xavi-wg-prize26.service or journalctl --user -u xavi-wg-prize26.service. Stop or start the service to pause or resume. On prod4 inspect systemctl --user list-timers xavi-wg-prize26-merge.timer. Nothing submits to Kaggle.
