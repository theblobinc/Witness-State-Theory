# LTS qualification - R3 route remainder, wave 1 (2026-12-30)

- Work_id: `lts-qualify-r3-wave1-20261230`
- Toolchain: Lean 4.35.0 / Mathlib pin 56a00585, image `docker.io/library/wst-lean:v4.35.0`, compiled on prod3 (host tbi-production-3) under podman with `lean --root=/work/src`, LEAN_PATH = image Mathlib build tree + `/work/build`. No compilation ran on prod4.
- Sharding: ONE detached server-side driver (`driver.py` in the staging dir) on prod3 with 12 parallel podman runners, files processed in dependency levels 0-7 with a level barrier on the shared build directory; claim files made the driver safe for a second node to join. vm1 was to join after a `podman save` (prod3) / `podman load` (vm1) transfer of the 11,970,238,976-byte image tar (vm1 did not hold the image and registry pull is denied there); four lanes loaded the same image concurrently on vm1 and the load had not completed when prod3 finished the wave, so all 133 files were in fact compiled on prod3. The vm1 load was left to finish on its own; no vm1 compile result is claimed.
- Staging: `/srv/xavi-recurrence-vm1-prepare/r3qual-wave1-20261230/` (prod3 view `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/r3qual-wave1-20261230/`): `filelist.json`, `src/`, `build/`, `results/` (one JSON per file), `logs/` (compile + audit logs). Two infrastructure passes were discarded and are archived in the staging dir, never counted: `run1-failed/` (first driver run: wrong `-o` path prefix and the then-missing vm1 image; all 133 results infrastructure failures) and `retry1-archive/` (72 results from the second pass in which 27 compiles had died with podman rc 125 - container-name collisions, because container names were truncated at 60 characters and long reduction names share prefixes; the driver was patched to name containers by a hash of the file path, the 27 collision victims plus every cascade dependent were recompiled, and 26 of the 72 moved to QUALIFIED). Every FAILED result in the final tables below is a genuine Lean rc 1 with its first error recorded.
- File set: derived from the mirror listing `labs/wst-hodge-lab/upstream/open-math-agents/` (proofs/ 233, reductions/ 159, statements/ 1) cross-checked against `labs/wst-lefttosolve-lab/challenges/hodge/REMAINING-20261230.md`: every file whose node lies in the R3 subtree = 151 files; minus the 12 already-qualified R3 chain modules and the 6 drift-failed files owned by the r3chainfix lane (both per THEOREM-INVENTORY-20261230 sections 3.1 and 4.1) = **133 targets (81 proofs + 52 reductions)**. Dependency closure added the statement module and the root R3 reduction, both already qualified; their oleans from the R3-chain qualification build were seeded into `build/` and not recompiled.
- Audit method (per the R3-chain qualification): for each file that compiled rc 0, an appended copy of its own source plus `#print axioms OMA.solution` (proofs) or `#print axioms OMA.R_<stem>.main` (reductions) was compiled and the axiom set checked against STD = [propext, Classical.choice, Quot.sound]; QUALIFIED requires rc 0, no sorry warning, sorryAx absent, axiom set a subset of STD. `native_decide` was checked in source text for every file.

## Totals

| Class | Count |
|---|---|
| Attempted | 133 |
| QUALIFIED (rc 0 + audit STD, sorryAx absent) | 51 |
| FAILED - primary (own first error on our toolchain) | 58 |
| FAILED - cascade (a dependency in its import chain failed first; not independently evaluated) | 24 |
| COMPILED but audit-failed | 0 |
| native_decide present in a QUALIFIED file | 0 |

Primary failures by first-error class: other 45, type-mismatch 5, synth-fail 4, rewrite-fail 3, parse-other 1.

Standing after this wave, R3 route: 12 (chain, earlier) + 51 (this wave) = 63 kernel-qualified tree artifacts; the 58 primary failures join the DRAFT class (ports owed, no new mathematics), and the 24 cascade failures stand as not-yet-evaluated behind them. Nothing here discharges a frontier leaf; R3.H2 and the root remain OPEN.

## QUALIFIED (51)

| File | Kind | Bytes | rc | Compile s | Audit axioms | Source sha256 (prefix) |
|---|---|---|---|---|---|---|
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1.lean` | reduction | 7894 | 0 | 50.3 | propext, Classical.choice, Quot.sound | `b4d825fd9c4b` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1.lean` | reduction | 28591 | 0 | 48.3 | propext, Classical.choice, Quot.sound | `2916c068f85d` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R2.lean` | reduction | 6769 | 0 | 28.4 | propext, Classical.choice, Quot.sound | `1532bf329134` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R2_H2_R1.lean` | reduction | 10660 | 0 | 21.4 | propext, Classical.choice, Quot.sound | `9af7e8d24eab` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H2_R1.lean` | reduction | 57713 | 0 | 112.1 | propext, Classical.choice, Quot.sound | `ce38656be0cb` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2.lean` | reduction | 31405 | 0 | 48.2 | propext, Classical.choice, Quot.sound | `cc1d6634dc06` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1.lean` | reduction | 14477 | 0 | 49.7 | propext, Classical.choice, Quot.sound | `95ce6cb22c02` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H1_R1.lean` | reduction | 40153 | 0 | 27.8 | propext, Classical.choice, Quot.sound | `204456ed4af5` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H1_R1_H2_R1.lean` | reduction | 6685 | 0 | 20.6 | propext, Classical.choice, Quot.sound | `d1ef541f3f4a` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H1_R1_H3_R1.lean` | reduction | 31318 | 0 | 31.9 | propext, Classical.choice, Quot.sound | `b47c397543f1` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H1_R1_H3_R1_H1_R1.lean` | reduction | 7249 | 0 | 18.0 | propext, Classical.choice, Quot.sound | `763d6570f00b` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1.lean` | reduction | 17659 | 0 | 17.9 | propext, Classical.choice, Quot.sound | `1b319e2d2cb8` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1.lean` | reduction | 6400 | 0 | 18.4 | propext, Classical.choice, Quot.sound | `8bd58a889f5a` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R2.lean` | reduction | 4875 | 0 | 19.4 | propext, Classical.choice, Quot.sound | `d05465e240d3` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H3_R1.lean` | reduction | 51601 | 0 | 28.2 | propext, Classical.choice, Quot.sound | `fbaf77380371` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H3_R1_H2_R1.lean` | reduction | 51152 | 0 | 33.4 | propext, Classical.choice, Quot.sound | `13c781d3bcbd` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H3_R1_H3_R1.lean` | reduction | 39499 | 0 | 27.3 | propext, Classical.choice, Quot.sound | `e2a3e557e549` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H3_R1_H4_R1.lean` | reduction | 51585 | 0 | 31.0 | propext, Classical.choice, Quot.sound | `a2f583a42b93` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H3_R1_H4_R1_H3_R1.lean` | reduction | 21987 | 0 | 23.6 | propext, Classical.choice, Quot.sound | `aa86200ba867` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H3_R2.lean` | reduction | 6780 | 0 | 17.0 | propext, Classical.choice, Quot.sound | `b90c4a461d92` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H3_R2_H2_R1.lean` | reduction | 9618 | 0 | 18.3 | propext, Classical.choice, Quot.sound | `940e8d534026` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H2_R1.lean` | reduction | 6684 | 0 | 50.2 | propext, Classical.choice, Quot.sound | `9789b14d8ca3` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H3_R1.lean` | reduction | 6800 | 0 | 55.8 | propext, Classical.choice, Quot.sound | `5133e4cc2b7d` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3.lean` | reduction | 35788 | 0 | 51.3 | propext, Classical.choice, Quot.sound | `afbce442ac9e` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1.lean` | reduction | 44752 | 0 | 112.3 | propext, Classical.choice, Quot.sound | `6d4ca36ff6e4` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1_H3_R1.lean` | reduction | 6643 | 0 | 17.0 | propext, Classical.choice, Quot.sound | `33856486d1a6` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1_H4_R1.lean` | reduction | 10862 | 0 | 43.6 | propext, Classical.choice, Quot.sound | `74ea87da189a` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1_H4_R1_H2_R1.lean` | reduction | 17603 | 0 | 39.7 | propext, Classical.choice, Quot.sound | `9745bbfeb396` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1.lean` | reduction | 30481 | 0 | 51.6 | propext, Classical.choice, Quot.sound | `3c3a5ca78b22` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1.lean` | reduction | 29168 | 0 | 28.7 | propext, Classical.choice, Quot.sound | `55b466030be4` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1.lean` | reduction | 30471 | 0 | 49.4 | propext, Classical.choice, Quot.sound | `e60a59a2bf7d` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2.lean` | reduction | 8573 | 0 | 67.2 | propext, Classical.choice, Quot.sound | `d1312766a497` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2.lean` | reduction | 26070 | 0 | 45.6 | propext, Classical.choice, Quot.sound | `3d308e1a8dc1` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2_H1_R1.lean` | reduction | 9134 | 0 | 28.3 | propext, Classical.choice, Quot.sound | `fc5381ed6189` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2_H1_R1_H1_R1.lean` | reduction | 18787 | 0 | 18.8 | propext, Classical.choice, Quot.sound | `c63bc1a284d1` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2_H1_R1_H1_R1_H1_R1.lean` | reduction | 9959 | 0 | 18.6 | propext, Classical.choice, Quot.sound | `f9ff65816dd4` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean` | reduction | 11907 | 0 | 19.4 | propext, Classical.choice, Quot.sound | `7627e08ce7d8` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2_H1_R1_H3_R1.lean` | reduction | 8059 | 0 | 18.4 | propext, Classical.choice, Quot.sound | `f82a03e58156` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2_H1_R1_H3_R1_H3_R1.lean` | reduction | 6914 | 0 | 22.8 | propext, Classical.choice, Quot.sound | `423375d9a8f2` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R2_H2_R2_H1_R1_H3_R1_H3_R1_H3_R1.lean` | reduction | 17141 | 0 | 28.2 | propext, Classical.choice, Quot.sound | `f22c6b13dc6e` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H3.R1.H1.R1.H1.lean` | proof | 478 | 0 | 15.1 | propext, Classical.choice, Quot.sound | `16adc153db57` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H3.R1.H2.lean` | proof | 65020 | 0 | 27.3 | propext, Classical.choice, Quot.sound | `06c36592cb8d` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H1.lean` | proof | 146824 | 0 | 62.1 | propext, Classical.choice, Quot.sound | `7acebff5d3f5` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H3.R1.H1.lean` | proof | 18682 | 0 | 26.8 | propext, Classical.choice, Quot.sound | `27588e08fe51` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H3.R1.H2.lean` | proof | 34161 | 0 | 28.7 | propext, Classical.choice, Quot.sound | `36c9e6775577` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H4.R1.H1.lean` | proof | 376 | 0 | 37.1 | propext, Classical.choice, Quot.sound | `a0063c828afc` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H3.lean` | proof | 158391 | 0 | 174.0 | propext, Classical.choice, Quot.sound | `c88955e41d84` |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean` | proof | 2574 | 0 | 13.4 | propext, Classical.choice, Quot.sound | `bcce7a41e328` |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean` | proof | 4310 | 0 | 13.6 | propext, Classical.choice, Quot.sound | `35b8543c58f4` |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H1.R1.H1.R1.H2.lean` | proof | 5256 | 0 | 19.4 | propext, Classical.choice, Quot.sound | `bf49bae43dbb` |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H1.R1.H2.lean` | proof | 2424 | 0 | 16.8 | propext, Classical.choice, Quot.sound | `9291280817c4` |

## FAILED - primary (58)

| File | Kind | Bytes | rc | Error class | First error |
|---|---|---|---|---|---|
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H2_R1.lean` | reduction | 77443 | 1 | parse-other | /work/src/OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H2_R1.lean:1142:52: error: Function expected at |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1.lean` | reduction | 58075 | 1 | other | /work/src/OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1.lean:245:24: error(lean.unknownIdentifier): Unknown identifier `coeff` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1.lean` | reduction | 20090 | 1 | other | /work/src/OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1.lean:353:6: error(lean.unknownIdentifier): Unknown constant `CompleteLattice.isCompactElement_i |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1_H1_R1.lean` | reduction | 31622 | 1 | other | /work/src/OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1_H1_R1.lean:113:58: error: Type mismatch |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1_H1_R1.lean` | reduction | 73355 | 1 | other | /work/src/OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1_H1_R1.lean:238:2: error: Type mismatch |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1_H2_R1.lean` | reduction | 58512 | 1 | other | /work/src/OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1_H2_R1.lean:738:24: error(lean.unknownIdentifier): Unknown identifier `coeff` |
| `wp-hodge-conjecture.R3.H2.R1.H1.lean` | proof | 180528 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H1.lean:1264:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H2.lean` | proof | 489208 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H2.lean:1280:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H1.lean` | proof | 397145 | 1 | synth-fail | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H1.lean:4104:4: error: failed to synthesize |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.H1.lean` | proof | 1889753 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.H1.lean:1917:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H2.R1.H1.lean` | proof | 1761357 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R1.H2.R1.H1.lean:1949:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H2.R1.H2.lean` | proof | 1436981 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R1.H2.R1.H2.lean:1149:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H2.R1.H3.lean` | proof | 1749357 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R1.H2.R1.H3.lean:1149:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H1.lean` | proof | 1483705 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H1.lean:1935:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H2.R1.H1.lean` | proof | 1891277 | 1 | synth-fail | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H2.R1.H1.lean:1941:8: error(lean.synthInstanceFailed): failed to synthesize instance of type class |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H2.R1.H2.lean` | proof | 551762 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H2.R1.H2.lean:1939:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H3.R1.H3.lean` | proof | 102885 | 1 | type-mismatch | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H3.R1.H3.lean:1625:19: error: Application type mismatch: The argument |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H1.lean` | proof | 1167000 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H1.lean:1945:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R1.H2.lean` | proof | 1177093 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R1.H2.lean:1947:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R2.H1.lean` | proof | 488049 | 1 | rewrite-fail | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R2.H1.lean:571:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H1.lean` | proof | 1190649 | 1 | type-mismatch | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H1.lean:416:17: error: Application type mismatch: The argument |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.lean` | proof | 1645235 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.lean:1173:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.lean` | proof | 1717129 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.lean:1177:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H1.lean` | proof | 1128622 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H1.lean:327:56: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H2.lean` | proof | 1284312 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H2.lean:451:56: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H3.R1.H2.lean` | proof | 167880 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H3.R1.H2.lean:1107:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H2.R1.H2.lean` | proof | 851873 | 1 | rewrite-fail | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H2.R1.H2.lean:566:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H2.R1.H3.lean` | proof | 1180234 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H2.R1.H3.lean:1948:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H3.lean` | proof | 95335 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H3.lean:1235:9: error: could not synthesize default value for parameter 'h₂' using tactics |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H4.lean` | proof | 1766756 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H4.lean:1943:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H3.lean` | proof | 1780798 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H3.lean:1938:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H4.lean` | proof | 1609826 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H4.lean:1924:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.lean` | proof | 1768008 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.lean:1943:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.lean` | proof | 1714691 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.lean:1142:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` | proof | 3454 | 1 | synth-fail | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean:77:6: error: failed to synthesize |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H3.R1.H2.lean` | proof | 1774890 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H3.R1.H2.lean:1923:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H3.R1.H3.lean` | proof | 1763229 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H3.R1.H3.lean:1947:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.lean` | proof | 231211 | 1 | rewrite-fail | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.lean:362:8: error: Tactic `rewrite` failed: Did not find an occurrence of the pattern |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H2.lean` | proof | 943953 | 1 | type-mismatch | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H2.lean:384:17: error: Application type mismatch: The argument |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H3.R1.H3.lean` | proof | 543770 | 1 | synth-fail | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H3.R1.H3.lean:1186:8: error(lean.synthInstanceFailed): failed to synthesize instance of type class |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H4.R1.H2.R1.H2.lean` | proof | 421919 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H4.R1.H2.R1.H2.lean:1771:56: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H2.lean` | proof | 1762924 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H2.lean:1141:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H3.lean` | proof | 188821 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H3.lean:1029:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H1.lean` | proof | 152968 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H1.lean:1026:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H2.lean` | proof | 150959 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H2.lean:54:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H1.lean` | proof | 904085 | 1 | type-mismatch | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H1.lean:380:17: error: Application type mismatch: The argument |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H2.lean` | proof | 1715732 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H2.lean:1176:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H3.lean` | proof | 759566 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H3.lean:1569:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R2.H1.lean` | proof | 219200 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H1.lean:132:18: error(lean.unknownIdentifier): Unknown constant `MvPolynomial.coeff` |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H2.lean` | proof | 1254196 | 1 | type-mismatch | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H2.lean:454:17: error: Application type mismatch: The argument |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean` | proof | 1123214 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean:326:56: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H2.lean` | proof | 129047 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H2.lean:1226:9: error: could not synthesize default value for parameter 'h₂' using tactics |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H1.lean` | proof | 181078 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H1.lean:1267:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H2.lean` | proof | 871150 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H2.lean:331:56: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H3.R1.H1.lean` | proof | 1230646 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H3.R1.H1.lean:1949:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H2.lean` | proof | 1125083 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H2.lean:327:56: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H3.lean` | proof | 860991 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H3.lean:1021:2: error: Type mismatch |
| `wp-hodge-conjecture.R3.H2.R2.H2.R2.H4.lean` | proof | 1227398 | 1 | other | /work/src/wp-hodge-conjecture.R3.H2.R2.H2.R2.H4.lean:1948:2: error: Type mismatch |

## FAILED - cascade (24)

| File | Kind | Bytes | rc | Blocked by (first failed dependency) |
|---|---|---|---|---|
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1.lean` | reduction | 21128 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1.lean` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1_H1_R1.lean` | reduction | 22004 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1.lean` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1_H1_R1_H1_R1.lean` | reduction | 5006 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1_H1_R1.lean` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R2.lean` | reduction | 8456 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1.lean` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R2_H2_R1.lean` | reduction | 11551 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R2.lean` |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1_H1_R1.lean` | reduction | 6230 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H1.lean` | proof | 581770 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H2.lean` | proof | 103178 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R1.H1.R1.H1.R1.H2.lean` | proof | 6224 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1_H1_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R1.H1.R1.H2.lean` | proof | 97768 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R1.H1.R1.H3.lean` | proof | 190994 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R1.H2.lean` | proof | 7916 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R2.H1.lean` | proof | 424 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R2.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R2.H2.R1.H2.lean` | proof | 11442 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1_H1_R1_H3_R2_H2_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R1.H1.R1.H1.R1.H1.lean` | proof | 842707 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R1.H1.R1.H1.R1.H2.lean` | proof | 146489 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R1.H1.R1.H2.lean` | proof | 160958 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R1.H1.R1.H3.lean` | proof | 11611 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R1.H1.R1.H4.lean` | proof | 181185 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H1_R1_H2_R1_H2_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H1.R1.H1.lean` | proof | 363 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H1.R1.H2.lean` | proof | 504051 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H1_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H1.R1.H2.lean` | proof | 1802285 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1_H1_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H2.R1.H2.lean` | proof | 1743971 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1_H2_R1.lean` |
| `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H2.R1.H3.lean` | proof | 531127 | 1 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3_H4_R1_H3_R1_H4_R1_H2_R1.lean` |

