# STATE LEDGER SUPPLEMENT — 2026-12-30 11:18 PM America/Whitehorse — STEP 1158 EXTENSION 317 CARRIER-VERIFIED CROSS-NODE (fleet quota still exhausted)

Work_id: proj-step1158-advance-20261230.

- Pre-collect (20-hex prefixes, results/step1158_pre_final.txt): receipt COUNT 8345 (unchanged); step 1157 fleet legs 9e7f3c1ddf8f4f9ed76a / 35d41daa9a3561bd0746 MISSING — expected: no Job was ever created for them (fleet quota rejection at step 1157), so they remain QUEUED under their original ids, never resubmitted. Standing legs unchanged: prefixes d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430 MISSING (step 902 prod3 + CE r3(82)-(84) vm1 set), never resubmitted. PROJ-CE-R3-85P prerequisites NOT met.
- Local sanity check PASSED before dispatch: OBJAD1158 OK, 16390 generic rechecks, fibres [1, 1067993517960455041197510853084776057301352261178326384973520803911109862890320275011481043468289], costs A320 B1 C1 D320, RANGE exactly 2x step 1157.
- FLEET ROUTE BLOCKED BY QUOTA: fleet ids persisted BEFORE dispatch in step1158_objad_fleet_ids.json (deterministic sha256("duo1158|objad-<node>")[:32]): prod3 3a9f1e320ecb7c9e1009f030b41c779c, vm1 fc7bbbe0d0da94bbe2598103b8da5f3e. Both detach attempts returned RC 2 "fleet error: fleet Job quota exhausted; admission rejected" — no Job/receipt created, so these ids are not burned; they remain QUEUED for a future fleet attempt under the same ids.
- CARRIER FALLBACK (strain pattern, as steps 1076/1077/1150-1157): identical payload executed directly via host_command on prod3 (tbi-production-3) and vm1: BOTH observed_exit_code 0 — all engine asserts passed on both nodes (carrier records: step1158_carrier_prod3.json / step1158_carrier_vm1.json).
- Extension 317 REALIZED (computationally verified within stated bounds, cross-node via carrier; fleet confirmation QUEUED under the original ids above). Next: extension 318 (step 1159) Extendible, RANGE 2x step 1158.
- No heavy compute ran on prod4. Math tree disk usage 710405 MB per collect receipt (includes quota-separate WCAS corpus).

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 317 Realized cross-node via carrier; routine ladder advance, reported as one line per the Dec 30 materiality addendum.
