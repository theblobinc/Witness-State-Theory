# STATE LEDGER SUPPLEMENT — 2026-12-31 5:56 AM America/Whitehorse — STEP 1191 / EXTENSION 350 REALIZED CROSS-NODE (DETACHED CARRIER) + STEP 1192 DETACHED LAUNCHED + STEP 1194 PREPARED

Work_id: proj-step1194-advance-20261231. Receipt-verified only; no unconditional claims.

- STEP 1191 / EXTENSION 350: REALIZED cross-node (detached carrier read-back: OBJAD1191 OK on BOTH prod3 and vm1; costs A353 B1 C1 D353)
- Step 1192 / extension 351: fleet ids a6e8fbb385fcf22171836bac1610950e / 0496892132a14d38bf3b1658909af2d5 remain QUEUED original (fleet quota); DETACHED carrier launched this run (new route ids prod3 a50fde8f8ba5c70392489ec49aaa0b6c / vm1 23bd2850aad811ca4f2f5a69c839ecc3, launch exit 0 both: True), payload fleet_code_objad1192_fast.py generated from the verified 1191 fast template (RANGE doubled, costs A354 B1 C1 D354), outputs /tmp/duo1192_detached_<node>.out — NOT Realized until OK read back.
- Step 1194 / extension 353 PREPARED ONLY: fleet_code_objad1194_fast.py (RANGE doubled from 1193, costs A356 B1 C1 D356); fleet ids persisted BEFORE dispatch: prod3 77ae756054a71d903bfd00159e79478c, vm1 100992f682f5fe35fdbdc4048becf3b5. Not dispatched.
- Step 1193 / extension 352: unchanged — fast code prepared, fleet ids 526a7486ada078ececee1514a68793e3 / ba7629334b2cb2eaff919c62eb430494 QUEUED original, not dispatched, not verified.
- Extensions 348 (step 1189) and 349 (step 1190) remain LOCALLY VERIFIED ONLY per the 0319 correction; their closed carrier ids are never resubmitted.
- Standing missing legs unchanged (20-hex prefixes d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430), never resubmitted. PROJ-CE-R3-85P prerequisites NOT met. Disk: /datastore2/xavi-wg/math = 91106597265 bytes (under the 100 GB cap). No heavy compute ran on prod4.

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 350 Realized cross-node via detached carrier; extension 351 detached carrier launched; extension 353 prepared.
