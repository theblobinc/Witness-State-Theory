# STATE LEDGER SUPPLEMENT — 2026-12-31 2:04 AM America/Whitehorse — STEP 1187 EXTENSION 346 CARRIER-VERIFIED CROSS-NODE

Work_id: proj-step1187-advance-20261231.

- Predecessor: step 1186 / extension 345 REALIZED cross-node via carrier (run-20261231-0153). Standing missing legs unchanged (20-hex prefixes d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430 — step 902 prod3 + CE r3(82)-(84) vm1 set), never resubmitted; earlier fleet ids remain QUEUED under original ids (fleet quota saturated by retained terminal Jobs per run-20261231-0145; first slots free ~2027-01-01 03:34 UTC). PROJ-CE-R3-85P prerequisites NOT met.
- coordination.sync: succeeded (healthy preview returned).
- Local sanity check PASSED: OBJAD1187 OK, 2097158 generic rechecks, fibres [1, 573374653997517877902705223825521735199141247292070280934397209846730719022121202017504638277531421638657], costs {"A": 349, "B": 1, "C": 1, "D": 349}, RANGE exactly 2x step 1186.
- Carrier cross-node verification: prod3 and vm1 both returned observed_exit_code 0 under the ORIGINAL deterministic carrier invocation ids (prod3 db27af72b38e99663c9c095468ee7b25, vm1 afd4764761d4cfaf33dcf537a791d7dd — sha256("hostcmd|duo1187|carrier-<node>")[:32]; carrier records: step1187_carrier_prod3.json / step1187_carrier_vm1.json).
- Fleet ids persisted BEFORE dispatch in step1187_objad_fleet_ids.json (deterministic sha256("duo1187|objad-<node>")[:32]): prod3 ce37d5effdd0471f67230c9c725d17d5, vm1 da9114af48d05786cd6fd61d129a5159 — QUEUED for a future fleet attempt under the same ids (carrier is the standing strain/quota fallback).
- Extension 346 REALIZED (computationally verified within stated bounds, cross-node via carrier). Next: extension 347 (step 1188) Extendible, RANGE 2x step 1187; fleet code + ids already prepared (fleet_code_objad1188.py, step1188_objad_fleet_ids.json: prod3 f7e27570c71f17447717062b4aba00cf, vm1 7adee352e910619a884fb75031f07271; costs A350 B1 C1 D350), and step 1189 code + ids prepared this run with the exact doubling rule (fleet_code_objad1189.py, step1189_objad_fleet_ids.json: prod3 4cd4bdf64f97ff8e5317b77abc78e12d, vm1 fe2cffaabfd454af0c5d6f7df592829c; costs A351 B1 C1 D351).
- No heavy compute ran on prod4.

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 346 Realized cross-node via carrier; routine ladder advance, one line per the Dec 30 materiality addendum.
