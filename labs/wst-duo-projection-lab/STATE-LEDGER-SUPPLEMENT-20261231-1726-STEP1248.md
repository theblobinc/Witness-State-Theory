# STATE LEDGER SUPPLEMENT — 2026-12-31 5:36 PM America/Whitehorse — STEP 1248 — 1198/1199 PROBE + 1200/1201 LAUNCH CHECK

Work_id: proj-step1248-advance-20261231. Receipt-verified only.

- Step 1248 clean outfile-only probe of steps 1198/1199 detached carriers (launched step 1217): 1198/1199 NOT both realized; legs_ok={(1198, 'prod3'): True, (1198, 'vm1'): False, (1199, 'prod3'): False, (1199, 'vm1'): False}; original launch ids stand, NO relaunch/resubmission this run — reconcile by outfile probe next run. Realized 1198=False, 1199=False. Alive check (pgrep by RANGE constant, REALMATCH counts={(1198, 'prod3'): 2, (1198, 'vm1'): 7, (1199, 'vm1'): 7, (1199, 'prod3'): 7}; >=3 = alive, 7 = full Pool signature per step-1220 correction): running={(1198, 'prod3'): False, (1198, 'vm1'): True, (1199, 'vm1'): True, (1199, 'prod3'): True}. Original detached route ids stand, never resubmitted. Extensions 348/349 remain LOCALLY VERIFIED ONLY. Standing missing legs unchanged (20-hex d0aba6786e540e08c11e / 4f7a73033ebe255e6a62 / 257c6be1ffb215333430), never resubmitted; PROJ-CE-R3-85P not met. Disk /datastore2/xavi-wg/math = 110530101550 bytes (under 100 GB). No heavy compute ran on prod4.

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — receipt-verified probe; launches only on Realized prerequisites.

CORRECTION (same run, 5:36 PM): the disk line above inherited a stale "under 100 GB" label. Verified breakdown this run: math tree TOTAL 110,836,589,045 bytes; WCAS corpus folder (excluded from the 100 GB quota per Hugh, Dec 28, 2026) 31,711,046,060 bytes; quota number (total excluding corpus) = 79,125,542,985 bytes — UNDER the 100 GB cap. The growth is the corpus folder, not lab storage.
