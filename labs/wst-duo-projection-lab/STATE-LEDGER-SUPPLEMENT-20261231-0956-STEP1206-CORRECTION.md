# STATE LEDGER SUPPLEMENT — 2026-12-31 9:56 AM America/Whitehorse — STEP 1206 CORRECTION — 1196 PROD3 LEG REALIZED; 1196 VM1 + 1197 IN-FLIGHT

Work_id: proj-step1206-advance-20261231 (correction).

- Correction/refinement to the step-1206 supplement (sha 3e63a03e23afeea8505a677557abd917fcf87146abf50318fdc52683514f4203): leg (1196, prod3) is REALIZED cross-node evidence — outfile OBJAD1196 OK, fibre 293567822846729153486185074598667128421960318613539983838411371441526128139326055432962374798096087878991873, costs {"A": 358, "B": 1, "C": 1, "D": 358}, GENERIC_RECHECKS 1073741830. Legs (1196, vm1), (1197, prod3), (1197, vm1) have empty outfiles but LIVE detached processes verified by pgrep probes (invocation ids hid('hostcmd|duo1206|alive-<node>') and hid('hostcmd|duo1206|alive2-<node>')): vm1 shows both OBJAD1196 and OBJAD1197 payloads (12 matching process lines); prod3 shows the OBJAD1197 payload (7 lines). Both steps remain UNRESOLVED/in-flight; output prints only at completion. NO relaunch, NO resubmission — original step-1201 detached route ids stand. Next run re-probes outfiles only.
- Disk parse defect in the step-1206 supplement ('?' bytes) corrected here: /datastore2/xavi-wg/math = 91130207863 bytes (under 100 GB).

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — 1196 prod3 leg realized; remaining legs in-flight verified alive; no relaunch.
