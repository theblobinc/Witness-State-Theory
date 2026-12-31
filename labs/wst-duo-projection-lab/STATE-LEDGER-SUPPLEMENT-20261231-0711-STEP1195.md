# STATE LEDGER SUPPLEMENT — 2026-12-31 7:11 AM America/Whitehorse — STEP 1192 / EXTENSION 351 REALIZED CROSS-NODE (DETACHED CARRIER) + STEP 1193 DETACHED LAUNCHED + STEP 1195 PREPARED

Work_id: proj-step1195-advance-20261231. Receipt-verified only; no unconditional claims.

- STEP 1192 / EXTENSION 351: REALIZED cross-node (detached carrier read-back: OBJAD1192 OK on BOTH prod3 and vm1; costs A354 B1 C1 D354)
- Step 1193 / extension 352: fleet ids 526a7486ada078ececee1514a68793e3 / ba7629334b2cb2eaff919c62eb430494 remain QUEUED original (fleet quota); DETACHED carrier launched this run (new route ids prod3 eb010805f1e351b7ca5515a48a95640a / vm1 9c5e23c2429e4a4d13ec1e934728edf6, launch exit 0 both: True), payload fleet_code_objad1193_fast.py (prepared earlier, costs A355 B1 C1 D355), outputs /tmp/duo1193_detached_<node>.out — NOT Realized until OK read back.
- Step 1195 / extension 354 PREPARED ONLY: fleet_code_objad1195_fast.py (RANGE doubled from 1194, costs A357 B1 C1 D357); fleet ids persisted BEFORE dispatch: prod3 31c00b7fda7e69b584d0a5645e20a350, vm1 5a3d57aac903fd9e75d97c854d2ed542. Not dispatched.
- Step 1194 / extension 353: unchanged — fast code prepared, fleet ids 77ae756054a71d903bfd00159e79478c / 100992f682f5fe35fdbdc4048becf3b5 QUEUED original, not dispatched, not verified.
- Extensions 348 (step 1189) and 349 (step 1190) remain LOCALLY VERIFIED ONLY per the 0319 correction; their closed carrier ids are never resubmitted.
- Standing missing legs unchanged (20-hex prefixes d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430), never resubmitted. PROJ-CE-R3-85P prerequisites NOT met. Disk: /datastore2/xavi-wg/math = 91106730180 bytes (under the 100 GB cap). No heavy compute ran on prod4.

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 351 Realized cross-node via detached carrier; extension 352 detached carrier launched; extension 354 prepared.
