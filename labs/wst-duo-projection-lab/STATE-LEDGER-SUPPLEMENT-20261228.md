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
