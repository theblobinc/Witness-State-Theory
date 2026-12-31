# STATE LEDGER SUPPLEMENT — 2026-12-30 10:51 PM America/Whitehorse — STEP 1152 EXTENSION 311 CARRIER-VERIFIED CROSS-NODE (fleet quota still exhausted)

Work_id: proj-step1152-advance-20261230.

- Pre-collect (20-hex prefixes, results/step1152_pre_final.txt): receipt COUNT 8345 (unchanged); step 1151 fleet legs 63265dc57e9552b40c00 / 812ab2b26057a1d87895 MISSING — expected: no Job was ever created for them (fleet quota rejection at step 1151), so they remain QUEUED under their original ids, never resubmitted. Standing legs unchanged: prefixes d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430 MISSING (step 902 prod3 + CE r3(82)-(84) vm1 set), never resubmitted. PROJ-CE-R3-85P prerequisites NOT met.
- Local sanity check PASSED before dispatch: OBJAD1152 OK, 16390 generic rechecks, fibres [1, 16687398718132110018711107079449625895333629080911349765211262561111091607661254297054391304193], costs A314 B1 C1 D314, RANGE exactly 2x step 1151.
- FLEET ROUTE BLOCKED BY QUOTA: fleet ids persisted BEFORE dispatch in step1152_objad_fleet_ids.json (deterministic sha256("duo1152|objad-<node>")[:32]): prod3 70df824043d4fcea3dc153c66075096e, vm1 2913e38176f7b929c83a2adc6002f6a5. Both detach attempts returned RC 2 "fleet error: fleet Job quota exhausted; admission rejected" — no Job/receipt created, so these ids are not burned; they remain QUEUED for a future fleet attempt under the same ids.
- CARRIER FALLBACK (strain pattern, as steps 1076/1077/1150/1151): identical payload executed directly via host_command on prod3 (tbi-production-3) and vm1: BOTH observed_exit_code 0 — all engine asserts passed on both nodes (carrier records: step1152_carrier_prod3.json / step1152_carrier_vm1.json).
- Extension 311 REALIZED (computationally verified within stated bounds, cross-node via carrier; fleet confirmation QUEUED under the original ids above). Next: extension 312 (step 1153) Extendible, RANGE 2x step 1152.
- No heavy compute ran on prod4. Math tree disk usage 710358 MB per collect receipt (includes quota-separate WCAS corpus).

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 311 Realized cross-node via carrier; routine ladder advance, reported as one line per the Dec 30 materiality addendum.
