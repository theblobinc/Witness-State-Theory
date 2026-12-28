# RESTRUCTURE — DUO Projection Lab (Dec 27, 2026)

Directed by Hugh, Dec 27, 2026 (~11:16–11:24 PM, America/Whitehorse):
the lab "really does need to be restructured and simply improved
upon"; "its file and folder layout is pretty terrible"; the lab adopts
the witness tech-tree execution model (Projection + Collatz are the
two pilots for a programme-wide spec). Executed the same night.
Nothing was deleted. STATE.md is byte-unchanged.

## What changed — records

1. **STATE-CURRENT.md** (new, tree root; 18,391 B, sha256
   2ca50e61df048ce9d6a58b39996f7a55bad1103c85cbd0ade912cb0a7cd01aaa)
   is the current-state head: the verified position in one screen
   (proved core; temporal reconstruction PROVED, steps 120/128–131,
   A.3 closed step 448; recursive refinement incl. the greedy 802/810
   negative; CE r3 frontier; WCAS attributed inputs; open items),
   the layout map, and the **seeded TECH TREE** (below).
2. **STATE-LEDGER-SUPPLEMENT-20261227.md** (new; 9,222 B, sha256
   16583d96871731d38f494e3daebe4ebccd5e47784e91eef8ea216b5694f40737)
   carries the post-607 ledger: §S.1 folds STATE-CORRECTION-20261227.md
   in verbatim (its job is done; the original stays for provenance),
   §S.2 step 628 dispatches, §S.3 step 629 cross-node verifications +
   dispatches, §S.4 WCAS handoff update, §S.5 this restructure.
   Direct STATE.md appends remain blocked through both write lanes
   (audit finding, file-specific), so the head + supplement pattern
   stands until the next head install folds the supplement in
   (tech-tree node PROJ-STATE-MERGE).
3. **Cron `wst-duo-projection-lab` upgraded and RE-ENABLED** (5m,
   America/Whitehorse; enabled verified by cron.status Dec 27, 2026,
   next run 11:33 PM MST): added TECH TREE EXECUTION (watchdog model:
   collect receipts, update node states, launch every Extendible node
   with free compute in parallel, never resubmit) and RECORDS, LAYOUT,
   AND WRITE LANES sections; corrected the fleet text (dispatcher
   RECOVERED Dec 27 ~11:18 PM — exit-128s were intermittent
   container-start failures in strain windows, 13/3,515 receipts;
   B-FLEET-DISPATCH-128 CLOSED; fleet-first, carrier pattern as
   strain-window fallback); added exact host identifiers (prod4
   "tbi-production-4", prod3 "tbi-production-3", vm1 "vm1") and the
   750-byte chunked host_command bookkeeping lane with sha-verified
   read-back + the companion-supplement rule. All other body sections
   preserved verbatim.

## Tech tree (seeded in STATE-CURRENT.md)

Node format is generic and programme-liftable: id, statement,
prerequisites, state (Realized / Extendible / Unresolved /
Inadmissible), cheapest next probe, assigned compute, receipt when
Realized. Roots: PROJ-ROOT-MINWIT, PROJ-ROOT-RECON, PROJ-ROOT-CELIE,
PROJ-ROOT-PAPER. Seeded: 10 Realized (incl. two recorded negatives —
canonical overshoot step 382; greedy 802/810 — and two attributed
WCAS input nodes), 2 Extendible (PROJ-DEPLOY-608, PROJ-STATE-MERGE),
and the Unresolved set: deploy chain 609–620 (strict prerequisite
chain), CE r3 receipt nodes 81/82 (step 628), 83/84 (step 629),
early-gaps (71-vm1, 73–76, 77/78), ladder extension 85+, S54.1
reconciliation (PROJ-S54 — ledger UNRESOLVED vs the step-461/462
resolution record, named honestly), five Lie-chapter Lean items
(general-p DUO, Heisenberg isomorphism, 4H/WL019–WL020, reflection
criteria, objectives A–D costs, centre preimage), and the paper
status surfaces node. NO dispatch was resubmitted; all original
invocation ids stand.

## What changed — layout

Pre-restructure tree: 4,178 files, 1,645,470,441 B. The root held
1,245 files, of which only 7 were charter/status documents:

| old location | new location | files | rule |
|---|---|---|---|
| root `duo_*.py` + probe `.txt` | `steps/` | 601 | step working artefacts, one home |
| root `duoNNN_partK.txt` + `*.b64` | `archive/transfer-chunks/` | 572 | drip-feed transfer segments |
| root `*.backup-dev-rpc-*` | `archive/dev-rpc-backups/` | 62 | dev_rpc backup copies |
| root `.rootsweep-*` + extensionless | `archive/misc/` | 3 | unclear home → dated archive rule |
| root (kept) | root | 7 | README, CHARTER, ROADMAP, STATE.md, STATE-CORRECTION-20261227.md, CHANGELOG, LICENSE |

Symlinks left at the old path (referenced by in-tree records):
`duo497_part0.txt`, `duo498_part0.txt`, `duo505_part0.txt` →
`archive/transfer-chunks/<name>` (named in
`results/step{497,498,505}_existence.txt`).

Unchanged (already charter-shaped): `results/` (1,435 files),
`lean/` (675), `src/` (331), `releases/` (166 files, ~1.56 GB),
`tests/` (308), `manuscript/` (5), `references/` (5),
`experiments/` (4), `figures/` (1), `visualizer/` (2),
`verification/` (1). Noted, not touched: `src/__pycache__/` holds
159 files / 8.4 MB of bytecode residue.

Per-file old→new mapping: `restructure-scratch/move-mapping.json`
during the run; preserved with the run record in the goal workspace
(hidden_files/restructure-20261227.md).

## Verification (by effect)

- Pre-move inventory: 1,245 root files. Post-move: all 1,245
  accounted for at their new homes, 0 missing, 0 size mismatches.
- Inbound-reference scan before moving: 2,474 in-tree text files;
  only 3 root artefacts referenced from elsewhere (the chunk files
  above — symlinked). Root .py cross-references (88) are all within
  the moved set, which stayed co-located in `steps/`.
- Post-move scan: 0 dangling references; manuscript input
  `chapters/witnessed_lie_algebras` resolves (path check only — no
  build on prod4).
- STATE.md sha256 unchanged: 00ef44adc4ec2d0800dd82a59aec6a1b9e42
  33300b314d7b24244b92473b8f68 (955,894 B, 8,823 lines).

## What remains queued (and why)

- Steps 608–620 deploys: dry-runs assembled in the goal workspace;
  deploy in order behind Rev 350 under the tech-tree chain
  (PROJ-DEPLOY-608 is Extendible). The deploy-split is the cron's
  first tree work.
- CE r3 receipts for 81/82 (step 628), 83/84 (step 629), and the
  early gaps: recovery is by receipt glob under the ORIGINAL ids
  only — never resubmission.
- PROJ-STATE-MERGE: fold the supplement into STATE.md at the next
  head install; STATE.md writes stay companion-file until a lane
  executes.
- S54.1 reconciliation (PROJ-S54) and the Lie Lean items: seeded as
  nodes; the watchdog cron works them under the tree model.

*Run record: goal workspace hidden_files/restructure-20261227.md.*
