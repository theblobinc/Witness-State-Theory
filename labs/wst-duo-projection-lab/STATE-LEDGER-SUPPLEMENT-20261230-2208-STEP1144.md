# STATE LEDGER SUPPLEMENT — 2026-12-30 10:08 PM America/Whitehorse — STEP 1144 EXTENSION 303 CROSS-NODE VERIFIED; STEP 1145 DISPATCH

Work_id: proj-step1145-advance-20261230. Predecessor: STATE-LEDGER-SUPPLEMENT-20261230-2205-DECISION.md (extension 302 Realized by Hugh's decision; extension 303 dispatched detached).

## Step 1144 (PROJ-LIE-OBJAD extension 303) — REALIZED, cross-node verified

- Receipt collection this run (20-hex prefixes, results/step1148_pre_final.txt, host_command rc 0, execution d75f025025b948cc986e348b727d7983): receipt COUNT 8321 (was 8317).
- prod3 leg d867c3b68ef5d0a51ad5: status passed, node tbi-production-3, exit 0, log sha256 8ebafb2cd30301ff621eddc9b84a3396d493ed66bec1e7e7895730f6ab3e28e3.
- vm1 leg b71342b6f2fe9f85574f: status passed, node vm1.theblobinc.com, exit 0, log sha256 8ebafb2cd30301ff621eddc9b84a3396d493ed66bec1e7e7895730f6ab3e28e3 — identical log hash across nodes.
- Values match the locally sanity-checked record exactly: OBJAD1144 OK, 16390 generic rechecks, fibres [1, 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716033], costs A306 B1 C1 D306, RANGE exactly 2x step 1143. Classification: computationally verified within stated bounds (analytic counting + full generic rechecks at checkpoints), cross-node.

## Step 1145 (PROJ-LIE-OBJAD extension 304) — dispatched detached

- Local sanity check PASSED on this host before dispatch: OBJAD1145 OK, 16390 generic rechecks, fibres [1, 130370302485407109521180524058200202307293977194619920040712988758680403184853549195737432065], costs A307 B1 C1 D307, RANGE exactly 2x step 1144.
- Fleet ids (minted this run, persisted in the goal workspace step1145_objad_fleet_ids.json): prod3 6c00b6ad57c2eabafad2a965f60db91b, vm1 866e9c96c329eff79b00bb1d1b5e051a. Dispatch via the DETACHED path (ttlSecondsAfterFinished 86400); terminal receipts collected by re-entering under the SAME ids.
- Standing legs unchanged: prefixes d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430 MISSING (step 902 prod3 + CE r3(82)-(84) vm1 set), never resubmitted. PROJ-CE-R3-85P prerequisites NOT met. Step 1143 lost legs remain terminally LOST under their original ids, never resubmitted.
- No heavy compute ran on prod4. Math tree disk usage 710274 MB per collect receipt (includes quota-separate WCAS corpus).

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 303 Realized cross-node; extension 304 dispatched.
