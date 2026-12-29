# STATE LEDGER SUPPLEMENT — 2026-12-28

# DUO Projection watchdog run — 2026-12-28 11:43 AM MST (America/Whitehorse)

- coordination.sync: healthy, no lab-specific peer handoff acted on.
- STATE-CURRENT head: v168 / step 607 / Rev 350. Extendible nodes: PROJ-DEPLOY-608, PROJ-STATE-MERGE (both prod4 bookkeeping only). All other open nodes Unresolved (r3 ladder, Lie WL019-20, reflection, objectives A-D, centre preimage, paper status, S54).
- Fleet receipts glob (prod4 ~/.local/state/wst-fleet/receipts/): 6,914 files total; latest receipts are other labs' wst-python jobs — no new receipt identified this run for the r3(81)-(84) dispatches (steps 628/629), which per STATE-CURRENT remain receipt-absent. Per invocation discipline: NOT resubmitted; nodes stay Unresolved, probe = receipt glob.
- Disk: /datastore2/xavi-wg/math = 85G (under 100G cap; WCAS corpus folder is quota-separate per Hugh Dec 28).
- Supplement STATE-LEDGER-SUPPLEMENT-20261227.md = 9,222 B on prod4.
- Verdict: EXTENDING (watchdog receipt collection + state verification; no discharge this run).
- Receipt files written on prod4: results/watchdog-20261228-1143.txt, results/watchdog-20261228-1143b.txt.

# DUO Projection watchdog run - 2026-12-28 12:43 PM MST (America/Whitehorse)

- Receipt collection (original ids only, no resubmission): PROJ-CE-R3-81 -> Realized, cross-node verified: prod3 wst-python-c5b58354063cafeb608e exit 0 passed + vm1 wst-python-e2d098b6fe32635a7058 exit 0 passed, log sha256 both 3b0e2c546b08b77d528491b63f7452d53cba83dfb4c6a7a9a53e49295f056e4c; table d1_snf [1,1,1,80,80], d2_snf [1,1,82]. STATE-CURRENT's 'receipts absent' line for step 628 is stale - corrected here.
- PROJ-CE-R3-82/83/84 stay Unresolved (partial): prod3 legs passed exit 0 (log shas 7db28387... / bcb1cd11... / 24b8ed91...); 82-vm1 receipt absent; 83-vm1 + 84-vm1 receipts 'submitted' only, not terminal. PROJ-CE-R3-85P not dispatched (prereqs unmet).
- Extendible unchanged: PROJ-DEPLOY-608, PROJ-STATE-MERGE (bookkeeping only; 608 deploy-split still not executed - flagged for main chat).
- Disk /datastore2/xavi-wg/math = 85G. Fleet receipts total 6,914.
- Verdict: EXTENDING. Full record: results/watchdog-20261228-1243.txt (sha256 9a3d5843fbef13b4adfb5bf23cc4c5fc6f5451b2befbfa470bb83dc189409bca).

## Watchdog run 2026-12-28 16:03 America/Whitehorse - receipt reconciliation (steps 628/629)
- Verdict: EXTENDING (receipt reconciliation for the CE r3 ladder, core question M(P,X,C) / CE exceptional-prime certificates; no hypothesis discharged, a stale head corrected by receipts).
- PROJ-CE-R3-81 -> Realized (cross-node verified). Receipts FOUND, contradicting STATE-CURRENT 'receipts absent': prod3 id c5b58354063cafeb608e18f806e6bbed passed exit 0 node tbi-production-3 log_sha256 3b0e2c546b08b77d528491b63f7452d53cba83dfb4c6a7a9a53e49295f056e4c; vm1 id e2d098b6fe32635a7058f1bc60b426f4 passed exit 0 node vm1.theblobinc.com SAME log_sha256. Log CE628: r3(81) d1_snf [1,1,1,80,80], d2_snf [1,1,82]. Computationally verified within stated bounds.
- PROJ-CE-R3-82: prod3 id 0b3e9a5941fb28c771eeea1d08736cf3 passed exit 0 log_sha256 7db28387192fdcb8d150cf8c9bda319df68c10c003fb5bf949e58f5da7a0d2d1, log r3(82) d1 [1,1,1,81,81] d2 [1,1,83]; vm1 id 62bacb0e109791bea7293caa4947e8a8 receipt ABSENT (find empty). State held Unresolved (single-node only, hysteresis); NOT resubmitted.
- PROJ-CE-R3-83: prod3 id 444851ee23d3ad9cca0e936234d6f535 passed exit 0 log_sha256 bcb1cd11f0f2cbfbdfe5ec3815d1a90f1a271a6c0b06bf4f73fe8346e31f96bc; vm1 id 511bb1522e376f4091d19cef8fb717ba status submitted only. Held Unresolved; NOT resubmitted.
- PROJ-CE-R3-84: prod3 id ca7ae94e9e48baa547a2a596b49ba381 passed exit 0 log_sha256 24b8ed91346c3933c616fe5b0e838cc17482bbc6b68d5fc5b06b0d18f97b0072; vm1 id be2ecdfb2b048276f7256c2bb65678b3 status submitted only. Held Unresolved; NOT resubmitted.
- PROJ-CE-R3-85P remains Unresolved: prerequisite 83/84 cross-node not yet satisfied (vm1 legs outstanding under original ids).
- PROJ-DEPLOY-608 / PROJ-STATE-MERGE remain Extendible (prod4 bookkeeping); not executed this run - deploy-split still owed, no head install claimed.
- Disk: /datastore2/xavi-wg/math total 87625472876 B (du -sb, this run); WCAS corpus folder excluded from quota per Hugh Dec 28 (separate count not re-measured this run).
- coordination.sync healthy at run start. No dispatch resubmitted under any fresh id.
