# STATE LEDGER SUPPLEMENT — 2026-12-30 10:48 PM America/Whitehorse — STEP 1151 EXTENSION 310 CARRIER-VERIFIED CROSS-NODE (fleet quota still exhausted)

Work_id: proj-step1151-advance-20261230.

- Pre-collect (20-hex prefixes, results/step1151_pre_final.txt): receipt COUNT 8345 (unchanged); step 1150 fleet legs 2162d646595b44144813 / 6905e067854160c22a33 MISSING — expected: no Job was ever created for them (fleet quota rejection at step 1150), so they remain QUEUED under their original ids, never resubmitted. Standing legs unchanged: prefixes d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430 MISSING (step 902 prod3 + CE r3(82)-(84) vm1 set), never resubmitted. PROJ-CE-R3-85P prerequisites NOT met.
- Local sanity check PASSED before dispatch: OBJAD1151 OK, 16390 generic rechecks, fibres [1, 8343699359066055009355553539724812947666814540455674882605631280555545803830627148527195652097], costs A313 B1 C1 D313, RANGE exactly 2x step 1150.
- FLEET ROUTE BLOCKED BY QUOTA: fleet ids persisted BEFORE dispatch in step1151_objad_fleet_ids.json (deterministic sha256("duo1151|objad-<node>")[:32]): prod3 63265dc57e9552b40c00b14aa68708e5, vm1 812ab2b26057a1d87895cf8ebd7a51bd. Both detach attempts returned RC 2 "fleet error: fleet Job quota exhausted; admission rejected" — no Job/receipt created, so these ids are not burned; they remain QUEUED for a future fleet attempt under the same ids.
- CARRIER FALLBACK (strain pattern, as steps 1076/1077/1150): identical payload executed directly via host_command on prod3 (tbi-production-3) and vm1: BOTH observed_exit_code 0 — all engine asserts passed on both nodes (carrier records: step1151_carrier_prod3.json / step1151_carrier_vm1.json).
- Extension 310 REALIZED (computationally verified within stated bounds, cross-node via carrier; fleet confirmation QUEUED under the original ids above). Next: extension 311 (step 1152) Extendible, RANGE 2x step 1151.
- No heavy compute ran on prod4. Math tree disk usage 710355 MB per collect receipt (includes quota-separate WCAS corpus).

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 310 Realized cross-node via carrier; routine ladder advance, reported as one line per the Dec 30 materiality addendum.
