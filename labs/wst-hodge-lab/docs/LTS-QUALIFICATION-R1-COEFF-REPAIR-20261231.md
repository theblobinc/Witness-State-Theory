# LTS qualification — R1 coefficient repair and cascade recompilation (work_id `hodge-r1-coeff-repair-20261231`)

Date: Dec 31, 2026 (America/Whitehorse). Toolchain: fleet Lean 4.35.0, pinned Mathlib 56a00585, image docker.io/library/wst-lean:v4.35.0, all compilation on prod3 (host tbi-production-3); no compilation ran on prod4.

## Origin and claim under verification

A peer session's dependency-leverage analysis (docs/R1-DEPENDENCY-LEVERAGE-CHATGPT-20261231.md, coordination handoff event 228415) reported that 43 of the 54 cascade failures in the R1 wave-1 qualification set are sole-gated by one primary failure, the reduction file R_wp_hodge_conjecture_R1_H3_R1_H2_R2.lean, whose compile log carried two errors: an unknown bare identifier `coeff` at line 267 and an unsolved goal in the same lemma at line 245. The peer prepared a candidate repair (the two occurrences of `coeff d.val p` at lines 267 and 273 rewritten in dot-notation form as `p.coeff d.val`) and staged it on the recurrence share at lts-r1qual-20261230/chatgpt-coeff-repair-20261231-v1/, but the peer's own compile attempt returned an MCP transport timeout and the repair was never qualified. This lane verified the claim by effect: the dependency counts were recomputed independently from the wave-1 receipts (deps.json and ledger-rows.json in the same staging area), and the repair was compiled and audited from a fresh staging copy.

## Independent dependency verification

Recomputed from the wave-1 receipts: 74 failed files, of which 20 are primary failures (no failed ancestor) and 54 are cascades. Exactly 43 cascades have the target as their only primary failed ancestor, and no file that depends on the target is blocked by any other primary. The recompilation set is therefore the target plus those 43 files, 44 files in total, with dependency depths from 0 (the target) to 10 within the set.

## The repair

The original file (sha256 38270f37ef348ed5abfe398ee8d91427e5bf2796ad9bbf487a91111c6753e622) was copied into this lane's staging area (lts-r1coeff-20261231/ on the recurrence share) and the two token changes were applied to the copy: line 267 now reads `p.coeff d.val • q d` inside the `refine` step of the `tensor_read` proof, and line 273 now reads `p.coeff d.val * y` inside the closing `congrArg` step of the same proof. Both changes sit inside proof bodies; no statement, definition, or lemma signature was touched, and the line-level diff against the original is exactly those two lines. The repaired file (sha256 4650ed915a9744ee5394a6209a63718921c42794a0ac034a21b4a0c146544f86) is landed in this tree at lean/oma-repairs/R_wp_hodge_conjecture_R1_H3_R1_H2_R2.lean, sha-verified on read-back. The peer's staged candidate carries the same two changes plus an appended `#print axioms` line; this lane's landed copy omits that line because the audit is run from a separate audit file, following the wave-1 pattern. The upstream mirror copy was not modified.

## Method

Compilation ran as one detached server-side driver on prod3 (driver.py in the staging area, sha256 88c423693f56684424e39f896bbec08f78ee6f9dd173223f5e79beaa64dc2380), using per-file podman runners in the pinned image with the wave-1 LEAN_PATH, ten runners in parallel, in dependency order, with the wave-1 build directory hardlinked in so that every dependency outside the recompilation set resolved from its existing qualified olean. Audits followed the wave-1 pattern exactly: for reduction files, a separate audit file importing the module and printing the axioms of its `main` declaration; for proof files, an appended copy printing the axioms of `OMA.solution`. The standard set is {propext, Classical.choice, Quot.sound} and sorryAx must be absent. A file counts as QUALIFIED only on compile exit code 0 plus a clean audit; eligibility for recompilation was never counted as qualification. Full receipts (results.json, compile-results.json, audit-results.json, per-file logs) remain in the staging area lts-r1coeff-20261231/ on the recurrence share.

## Results

Of the 44 files attempted, 13 are QUALIFIED, 6 failed with genuine errors of their own once the coefficient blocker was removed, and 25 remain blocked behind those six. The target itself is QUALIFIED: compile exit code 0, audit axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent. Its wave-1 unsolved-goal error at line 245 is gone, confirming that both recorded errors stemmed from the single coefficient defect.

The six genuine failures are the new named blockers of this subtree. The reduction file R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean fails at line 895 with "No goals to be solved" and alone blocks 14 of the 25 still-blocked files. The reduction file R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean fails at line 177 with "Function expected at" and alone blocks the other 11. The remaining four are proof files at chain ends and block nothing further within this set: wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H3.lean at line 1968 (application type mismatch), wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H2.lean at line 492 (type mismatch), wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H2.lean at line 488 (type mismatch), and wp-hodge-conjecture.R1.H3.R1.H2.R2.H2.lean at line 2259 (application type mismatch). Every still-blocked file's dependency chain was followed to its end and terminates at one of these six files.

## Standing

The R1 route's kernel-qualified total rises from 26 to 39 of its 100 route files. The coefficient repair is fully discharged and needs no further work. The next highest-leverage repairs in this subtree are the two reduction files named above: the "No goals to be solved" failure gates 14 files and the "Function expected" failure gates 11, so repairing those two files would make a further 25 files eligible for recompilation — eligibility only, since each would still have to compile and audit clean, exactly as six of this run's eligible files did not. Nothing was submitted to the desk; the desk remains paused, and the qualified files stand as our own kernel receipts in the qualification ledger.

## Per-file ledger

| File (staged path) | Compile rc | Verdict | Detail |
|---|---|---|---|
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean | 1 | FAILED-GENUINE | first error: /work/src/OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean:895:77: error: No goals to be solved |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2_H1_R1.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2_H1_R1_H1_R1.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean | 1 | FAILED-GENUINE | first error: /work/src/OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean:177:28: error: Function expected at |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1.lean |
| OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H3.lean | 1 | FAILED-GENUINE | first error: /work/src/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H3.lean:1968:53: error: Application type mismatch: The argument |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H2.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H3.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H2.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H2.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H3.lean | 0 | QUALIFIED | axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H2.lean | 1 | FAILED-GENUINE | first error: /work/src/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H2.lean:492:33: error: Type mismatch |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H2.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H3.lean | None | STILL-BLOCKED | blocked by OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H2.lean | 1 | FAILED-GENUINE | first error: /work/src/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H2.lean:488:33: error: Type mismatch |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H2.lean | 1 | FAILED-GENUINE | first error: /work/src/wp-hodge-conjecture.R1.H3.R1.H2.R2.H2.lean:2259:61: error: Application type mismatch: The argument |
