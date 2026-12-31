# STATE LEDGER SUPPLEMENT — 2026-12-30 22:11 America/Whitehorse — STEP 1144 (EXTENSION 303) DISPATCHED AND PASSED BOTH LEGS; EXTENSION-302 REPLAY CONFIRMS THE ACCEPTED VALUES

Work_ids: proj-step1144-advance-20261230; proj-ext302-replay-confirm-20261230. Enacts Hugh's decisions of Dec 30, 2026, 10:05 PM (accept extension 302 on the locally verified OBJAD1143 values; advance to step 1144) and 10:07 PM (run the extension-302 replay afterwards as confirmation only — not a gate on step 1144, and it does not reopen the acceptance). Decision record: STATE-LEDGER-SUPPLEMENT-20261230-2205-DECISION.md. Custody record for the lost original legs: results/step1143_custody.json.

## Step 1144 — PROJ-LIE-OBJAD extension 303: REALIZED (cross-node verified)

Dispatched under the persisted, previously unused fleet ids from step1144_objad_fleet_ids.json (no new ids minted), via the dispatcher's DETACHED path (--detach; ttlSecondsAfterFinished=86400) per the custody process lesson; terminal receipts collected by re-entering the dispatcher under the same ids with identical specs.

- prod3 leg: invocation d867c3b68ef5d0a51ad538774b878f92, job wst-python-d867c3b68ef5d0a51ad5 — status passed, exit code 0, node tbi-production-3, spec sha256 81d482344f10381f4680ee365b6e10c6e25d40265c8aff3b946e678c53e310cb, log sha256 8ebafb2cd30301ff621eddc9b84a3396d493ed66bec1e7e7895730f6ab3e28e3.
- vm1 leg: invocation b71342b6f2fe9f85574fdc7259a9978c, job wst-python-b71342b6f2fe9f85574f — status passed, exit code 0, node vm1.theblobinc.com, spec sha256 68472a92fc153f2732ef7ded76d19942c9b2711a42f614f846046d5648a3a9c7, log sha256 8ebafb2cd30301ff621eddc9b84a3396d493ed66bec1e7e7895730f6ab3e28e3.
- Outputs (identical on both legs — same log sha256): FIBRESIZES [1, 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716033]; COSTS A306 B1 C1 D306; GENERIC_RECHECKS 16390; OBJAD1144 OK. These match the locally sanity-checked extension-303 values on record exactly. Cross-node agreement: EXACT, no mismatch. Fleet output archived at results/step1144_fleet_output.txt; dispatch/collect records at results/step1144_detach_prod3.txt, step1144_detach_vm1.txt, step1144_collect_prod3.txt, step1144_collect_vm1.txt.
- Extension 303 is Realized. The OBJAD ladder now stands at extension 303 (step 1144); the next watchdog run prepares step 1145 (extension 304) under the standing pattern.

## Extension-302 replay — CONFIRMED

The OBJAD1143 computation was re-run on both nodes under FRESH invocation ids recorded in the tree before dispatch (results/step1143_replay_ids.json, sha256 0bb5b9687f9141ba14624153823c59a25d03471a4c5387398c9efe36efe94aa3). The lost original ids (prod3 a6bcaee2ff2b0c45fe8bb83e804e6665, vm1 292bd3ee0631e43a605468158436af4b) were not reused and were not re-entered; the replay is a new operation, not a resubmission. Detached dispatch, receipts collected by same-id re-entry.

- prod3 leg: invocation 77de1da0a5dcdbe609370ace22d323d5, job wst-python-77de1da0a5dcdbe60937 — status passed, exit code 0, node tbi-production-3, log sha256 ea61e10dbe57149d4ade20b0f11e8832e52ee3a6170669733128d926f20bbf99.
- vm1 leg: invocation d9b379b9244ac27c990f32c233206dd8, job wst-python-d9b379b9244ac27c990f — status passed, exit code 0, node vm1.theblobinc.com, log sha256 ea61e10dbe57149d4ade20b0f11e8832e52ee3a6170669733128d926f20bbf99.
- Replay output: FIBRESIZES [1, 32592575621351777380295131014550050576823494298654980010178247189670100796213387298934358017]; COSTS A305 B1 C1 D305; GENERIC_RECHECKS 16390; OBJAD1143 OK — AGREEMENT with the accepted locally verified values on every field, and the two replay legs are byte-identical to each other. Full record: results/step1143_replay_confirm.json (alongside results/step1143_custody.json); fleet output at results/step1143_replay_fleet_output.txt.
- Effect: extension 302's accepted values are now cross-node confirmed post-hoc. The acceptance decision itself is unchanged and was never gated on this replay.

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder) — extension 303 Realized cross-node; extension 302 confirmed cross-node post-hoc; no legs outstanding from this work.
