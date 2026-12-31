# LTS qualification — R1 route, wave 1 (work_id `lts-qualify-r1-wave1-20261230`)

Date: Dec 30-31, 2026 (America/Whitehorse). Toolchain: fleet Lean 4.35.0, pinned Mathlib 56a00585, image docker.io/library/wst-lean:v4.35.0. Imported tree HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 (mirror labs/wst-hodge-lab/upstream/open-math-agents/).

## Method and sharding actually used

- File list derived from the mirror listing + REMAINING-20261230.md: 57 proof files (proofs/wp-hodge-conjecture.R1.*) + 43 reduction files (reductions/wp-hodge-conjecture.R1.*) + the shared statement module = a 101-file dependency closure (no non-R1 dependencies beyond the statement module).
- Files staged verbatim (sha256 in the table) to the recurrence share staging lts-r1qual-20261230/ (src/OMAStatements, src/OMAReductions, proofs at src root), compiled in dependency order by a server-side driver (r1_driver.py) with per-node parallel podman runners (PAR 8 per driver).
- Sharding: the closure was split into two shards by sorted-order parity. Shard 0 ran on prod3. Shard 1 was assigned to vm1, but the wst-lean image was absent on vm1 and the podman image load queued behind three peer loads, all four load processes found sleeping on the podman storage lock; shard 1 was therefore executed on prod3 by a second parallel driver rather than serializing the wave, while the vm1 load was left in flight. No compile ran on prod4 (coordination/light reads only).
- Audits: reductions/statement by import + #print axioms on OMA.<stem>.main / OMA.S_wp_hodge_conjecture.main; proofs by appended-copy #print axioms OMA.solution. QUALIFIED = compile rc 0 AND audit axioms exactly {propext, Classical.choice, Quot.sound} AND sorryAx absent AND native_decide absent (native_decide occurs in none of the 101 files).
- Failures were recorded, never ported (ports are the sibling r3chainfix lane's work). rc -50 = not compiled because a dependency failed (cascade); the file's own status remains CLOSED-CLASSICAL pending its dependency.

## Totals

- Attempted (closure): 101 files (57 proofs, 43 reductions, 1 statement module).
- Compiled rc 0: 27 (incl. the statement module).
- **CLOSED-QUALIFIED by this wave: 26 files (18 reductions + 8 proofs)** — converted from CLOSED-CLASSICAL to our own kernel receipts.
- Statement module: compiles rc 0, audit = STD + sorryAx — OPEN-BY-DESIGN (it is the conjecture), not qualified, as in the inventory.
- Genuine compile failures (DRAFT, drift): 20 files. Dependency-blocked (cascade, still CLOSED-CLASSICAL): 54 files.
- Route running total: R1 CLOSED-QUALIFIED 0 -> 26 of 100 route files; tree-wide CLOSED-QUALIFIED 13 -> 39 (plus the 7 scoped Dec30K intake modules, unchanged).

## Drift classes among the 20 genuine failures

- D-MvPolynomial-coeff-API: 1
- D-function-expected-drift: 2
- D-rewrite-pattern-drift: 4
- D-tactic-no-goals-drift: 3
- D-type-mismatch-drift: 7
- D-typeclass-instance-drift: 3

## Per-file ledger

| File (staged) | Upstream | Bytes | sha256 (first 16) | rc | Verdict | First error / axioms |
|---|---|---|---|---|---|---|
| OMAReductions/R_wp_hodge_conjecture_R1.lean | reductions/wp-hodge-conjecture.R1.lean | 25668 | d943b5a12d364701 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H1.R1.lean | 1501 | 7ed368beccba04c3 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H1.R1.H1.R1.lean | 1544 | 76547bc59b9deef2 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H2_R1.lean | reductions/wp-hodge-conjecture.R1.H2.R1.lean | 10770 | 6ae77e694e194ede | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H2_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H2.R1.H1.R1.lean | 56281 | 9e7359f9a9877532 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H2_R1_H2_R1.lean | reductions/wp-hodge-conjecture.R1.H2.R1.H2.R1.lean | 103607 | 2e0559ca26eab304 | 1 | DRAFT (D-type-mismatch-drift) | /work/src/OMAReductions/R_wp_hodge_conjecture_R1_H2_R1_H2_R1.lean:1478:30: error: Type mismatch |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.lean | 10389 | c25a5b59edf6b976 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H1.R1.lean | 46699 | 1246dec2665719dc | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.lean | 17145 | afc844eba82e79a2 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H1_R1_H3_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.R1.lean | 1346 | abf8aba9d644e725 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H1_R2.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H1.R2.lean | 69561 | be761e06561b4f48 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R1.lean | 22929 | 76de277efe5c1849 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R1_H3_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.lean | 10675 | 5e11375333f308dd | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R1_H3_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.lean | 6602 | d08880fff5bcf2e8 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R1_H3_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.lean | 7987 | ceee6e56e01c01e3 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R1_H3_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.lean | 10628 | a75cff508ec1993f | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.lean | 30249 | 38270f37ef348ed5 | 1 | DRAFT (D-MvPolynomial-coeff-API) | /work/src/OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2.lean:267:28: error(lean.unknownIdentifier): Unkno |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.lean | 14645 | e71ded47bd396d72 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.lean | 20876 | ba0aed39d438d1c9 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.lean | 60065 | 87c39e36a48ac5af | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.lean | 39028 | 572721e91171b9d1 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean | 31852 | bf58f058c9f313f7 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean | 36685 | eadae2b3b5ed0593 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean | 5553 | 5268b545e26bd318 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean | 4038 | 321c5cf3e945f6fc | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean | 5275 | 7e17d827d58c1116 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.lean | 19717 | cfa3d5fff5c39a80 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.lean | 15962 | 14be5ef203b4df58 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.lean | 16738 | 586a961546df2b6b | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.lean | 35045 | 8c6168f73d957bc4 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.lean | 14106 | f60eec5de733031a | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.lean | 35900 | 6533ed1950c22380 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.lean | 24767 | ec27888ea32a5683 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.lean | 8435 | e6ab97a9108218b9 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.lean | 5980 | 5508cb7f1733d809 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R3.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.lean | 23256 | 7cea5dc9c0a892ff | 1 | DRAFT (D-tactic-no-goals-drift) | /work/src/OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R3.lean:156:77: error: No goals to be solved |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R3_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.lean | 13968 | 5f0dfac097093829 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R3_H1_R1_H2_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.lean | 31364 | 62f9b15fb09fc90e | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R3_H1_R2.lean | reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R2.lean | 12314 | a2cf32f77ccf914d | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R2.lean | reductions/wp-hodge-conjecture.R1.H3.R2.lean | 37603 | f305b2daef3f8616 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R2_H1_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R2.H1.R1.lean | 25545 | 71fe2c73d2b6081e | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R2_H2_R1.lean | reductions/wp-hodge-conjecture.R1.H3.R2.H2.R1.lean | 34061 | 53bfee9e53f34ef2 | 1 | DRAFT (D-type-mismatch-drift) | /work/src/OMAReductions/R_wp_hodge_conjecture_R1_H3_R2_H2_R1.lean:341:56: error: Type mismatch |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R3.lean | reductions/wp-hodge-conjecture.R1.H3.R3.lean | 27307 | 56947cd0e133cd68 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| OMAStatements/S_wp_hodge_conjecture.lean | statements/wp-hodge-conjecture.lean | 8428 | 6954a057e3d98878 | 0 | OPEN-BY-DESIGN | STD + sorryAx (the conjecture) |
| wp-hodge-conjecture.R1.H1.R1.H1.lean | proofs/wp-hodge-conjecture.R1.H1.R1.H1.lean | 1807837 | 2b17a66cca8758e7 | 1 | DRAFT (D-typeclass-instance-drift) | /work/src/wp-hodge-conjecture.R1.H1.R1.H1.lean:1992:8: error(lean.synthInstanceFailed): failed to synthesize i |
| wp-hodge-conjecture.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H1.R1.H2.lean | 1807337 | 02aeeaca79969e70 | 1 | DRAFT (D-typeclass-instance-drift) | /work/src/wp-hodge-conjecture.R1.H1.R1.H2.lean:1986:8: error(lean.synthInstanceFailed): failed to synthesize i |
| wp-hodge-conjecture.R1.H2.R1.H1.R1.H1.lean | proofs/wp-hodge-conjecture.R1.H2.R1.H1.R1.H1.lean | 973015 | e71676f1aa32a79c | 1 | DRAFT (D-type-mismatch-drift) | /work/src/wp-hodge-conjecture.R1.H2.R1.H1.R1.H1.lean:1431:2: error: Type mismatch |
| wp-hodge-conjecture.R1.H2.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H2.R1.H1.R1.H3.lean | 336143 | e02f2b4f8b31a84b | 1 | DRAFT (D-type-mismatch-drift) | /work/src/wp-hodge-conjecture.R1.H2.R1.H1.R1.H3.lean:1392:2: error: Type mismatch |
| wp-hodge-conjecture.R1.H2.R1.H1.lean | proofs/wp-hodge-conjecture.R1.H2.R1.H1.lean | 1573923 | f636bb5c80dec95d | 1 | DRAFT (D-rewrite-pattern-drift) | /work/src/wp-hodge-conjecture.R1.H2.R1.H1.lean:1594:8: error: Tactic `rewrite` failed: Did not find an occurre |
| wp-hodge-conjecture.R1.H2.R1.H2.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H2.R1.H2.R1.H2.lean | 155526 | 72695355e6ec4629 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H2.R1.H2.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H2.R1.H2.R1.H3.lean | 206783 | 00fb42cd2d5d6b3a | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H2.R1.H2.R1.H4.lean | proofs/wp-hodge-conjecture.R1.H2.R1.H2.R1.H4.lean | 238256 | dfecb084aeae9b84 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H2.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H2.R1.H2.lean | 1809184 | 761f6fcb0f9c6b25 | 1 | DRAFT (D-typeclass-instance-drift) | /work/src/wp-hodge-conjecture.R1.H2.R1.H2.lean:2042:8: error(lean.synthInstanceFailed): failed to synthesize i |
| wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.H1.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.H1.lean | 28318 | 4e1a926c50dc9925 | 1 | DRAFT (D-tactic-no-goals-drift) | /work/src/wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.H1.lean:420:2: error: No goals to be solved |
| wp-hodge-conjecture.R1.H3.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H1.R1.H2.lean | 44817 | 64527728ca115e77 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.lean | 123947 | f07fb869f081d9d7 | 1 | DRAFT (D-type-mismatch-drift) | /work/src/wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.lean:1023:61: error: Application type mismatch: The argument |
| wp-hodge-conjecture.R1.H3.R1.H1.R2.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H1.R2.H2.lean | 45017 | 3400398134f52e95 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H1.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H1.lean | 1573219 | 0e6dd8e85fbde5b4 | 1 | DRAFT (D-rewrite-pattern-drift) | /work/src/wp-hodge-conjecture.R1.H3.R1.H1.lean:1583:8: error: Tactic `rewrite` failed: Did not find an occurre |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H1.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H1.lean | 135919 | 7006c1971f0f426b | 1 | DRAFT (D-type-mismatch-drift) | /work/src/wp-hodge-conjecture.R1.H3.R1.H2.R1.H1.lean:1024:61: error: Application type mismatch: The argument |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H2.lean | 52563 | 333e73f2f3dd64dd | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H2.lean | 48564 | e6f576f80adfc9e7 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H3.lean | 27888 | 0306d8aba32ae35d | 1 | DRAFT (D-function-expected-drift) | /work/src/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H3.lean:505:14: error: Function expected  |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2.lean | 14424 | 8a99c90019c9e518 | 1 | DRAFT (D-function-expected-drift) | /work/src/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H2.lean:222:12: error: Function expected at |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H3.lean | 4698 | 19e9353757e58416 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H2.lean | 4056 | a9c5d12f06fa74e6 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H2.lean | 2636 | 9df94a26113daea8 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 6299 | 00e16fab54b67913 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 7254 | dc8aee7c9a4ef8c1 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 77911 | f7499b50783a4cfd | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 17062 | 5b4817959e8b5ae1 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 42526 | 4829b9775820b267 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | 35217 | b49b0c916e43f742 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 3696 | ee1f59ae8eb565ef | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H2.lean | 28878 | e1bc4c53c450e42b | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean | 147043 | 782e294af15f978a | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H3.lean | 258488 | def5af40d23f5af1 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H2.lean | 16289 | 54c89b0622639149 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H3.lean | 28219 | 76418d1583c6741c | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H2.lean | 9441 | 8701794e0a64beda | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H2.lean | 13370 | 1b7da7b57270b479 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H3.lean | 19808 | 4d81b4fb8a421942 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H2.lean | 154692 | b1e622bbf82565a6 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 4235 | 298a6fe4d5f0c8c0 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | 7398 | 3e9d657fd1f7e76a | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean | 23994 | 65b8c9ac21720f2a | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H2.lean | 24063 | e1b6fde691c9885d | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H2.lean | 8227 | 9f4685412955487a | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H2.lean | 12902 | 7fac840c1d969f02 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H3.lean | 7125 | bc0a222f7c75fbb0 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H2.lean | 128583 | c6295882d3a0bb5f | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R2.H2.lean | 196681 | 7114e449ab2de87b | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.lean | 372038 | 8b673be8127044a4 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H3.lean | 469112 | 378549220fb1ec69 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R1.H2.R3.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R1.H2.R3.H2.lean | 139598 | d2b054361c4b5fc3 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R2.H1.R1.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R2.H1.R1.H2.lean | 196530 | 1bfac8b1e4ab7740 | 1 | DRAFT (D-type-mismatch-drift) | /work/src/wp-hodge-conjecture.R1.H3.R2.H1.R1.H2.lean:2257:61: error: Application type mismatch: The argument |
| wp-hodge-conjecture.R1.H3.R2.H2.R1.H1.lean | proofs/wp-hodge-conjecture.R1.H3.R2.H2.R1.H1.lean | 411996 | f368787222f35d0b | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R2.H2.R1.H4.lean | proofs/wp-hodge-conjecture.R1.H3.R2.H2.R1.H4.lean | 55843 | 4462fab23be90cf2 | -50 | BLOCKED-BY-DEPENDENCY | dependency failed to compile |
| wp-hodge-conjecture.R1.H3.R2.H3.lean | proofs/wp-hodge-conjecture.R1.H3.R2.H3.lean | 55861 | b20eb47e0593f0e3 | 0 | QUALIFIED | axioms STD, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R2.H4.lean | proofs/wp-hodge-conjecture.R1.H3.R2.H4.lean | 202238 | 00fad5db8c69f593 | 1 | DRAFT (D-tactic-no-goals-drift) | /work/src/wp-hodge-conjecture.R1.H3.R2.H4.lean:951:45: error: No goals to be solved |
| wp-hodge-conjecture.R1.H3.R3.H1.lean | proofs/wp-hodge-conjecture.R1.H3.R3.H1.lean | 117302 | 8081184fcd4d1b88 | 1 | DRAFT (D-rewrite-pattern-drift) | /work/src/wp-hodge-conjecture.R1.H3.R3.H1.lean:220:8: error: Tactic `rewrite` failed: Did not find an occurren |
| wp-hodge-conjecture.R1.H3.R3.H2.lean | proofs/wp-hodge-conjecture.R1.H3.R3.H2.lean | 145544 | 5de7d777ba7561f0 | 1 | DRAFT (D-rewrite-pattern-drift) | /work/src/wp-hodge-conjecture.R1.H3.R3.H2.lean:226:8: error: Tactic `rewrite` failed: Did not find an occurren |

Receipts: staging lts-r1qual-20261230/ on the recurrence share (manifest.json, deps.json, compileset.json, compile-results-shard{0,1}.json, audit-results-shard{0,1}.json, ledger-rows.json, per-file logs in logs/).


## Addendum (Dec 31, 2026): two feasibility scopes from the backend queue

Recorded here because the queue items they answered belonged to a superseded numbering of
docs/BACKEND-WORK-QUEUE-20261230.md (see the correction note in that document).

**Scroll rational-point counts (feasibility scope).** The seed-555 quartic X is a smooth quartic
fourfold in P^5. Direct projective enumeration costs ~p^5 point evaluations: p=31 -> 3x10^7
(feasible, minutes, sharded), p=101 -> 1x10^10 (infeasible naive), the certificate primes
p~10^4 -> 10^20 (impossible). Weil comparison values: #X(F_p) = 1 + p + p^2 + p^3 + p^4 +
p^2 * t_p with |t_p| <= 22 (b_4 = 23, one algebraic class, 22-dimensional primitive H^4).
Recommended: enumerate at p in {5,...,31} exactly and sharded, extract t_p, compare with the
character machinery's predicted Frobenius traces; a compiled kernel (Collatz-lab pattern)
extends the feasible range to p~200. Not built.

**MF determinant identity + terminology (feasibility scope).** For the folded 9x9 matrix
factorization A, B (AB = BA = F*I_9, verified in tree), the blocked identity det B = c F^5 /
det A = c^-1 F^4 reduces to one exact determinant and one scalar once A and B are serialized
(folded_matrix_factorization already returns them in-process; serialization is a polynomial-dict
JSON dump). Compute det A by evaluation-interpolation or multi-prime modular determinant +
CRT/Farey (budget ~80 primes at 10^4 scale or ~24 at 10^9 scale, per the ~679-bit coefficient
heights seen in the sigma witness); estimated minutes-to-hours sharded, stdlib only.
Terminology: the restriction matrix's kernel as computed is the RIGHT kernel (M w = 0 for column
vectors w); audit strings saying left_nullity for it should read right_nullity — a string-level
rename for the peer lane. Not built.
