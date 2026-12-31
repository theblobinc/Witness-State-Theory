# W2 deepened — Death-depth census over the 367 surviving residue classes mod 8192, extended to 2^28

**Work item:** W2 deepening, the named next probe of
`docs/LTS-W2-DEATH-DEPTH-CENSUS-20261231.md` §6 (deepen the census to
2^24–2^28 and test the measured thinning rates for a level at which the
first class actually dies).
**work_id:** `collatz-w2-deepen-20261231`. **Date:** Dec 31, 2026.
**Status:** COMPLETE as a census. Everything in this document is
**computational evidence, not proof**, and this item is **not a
submission candidate** (it is P2-line evidence, as W2 was).

## 1. Headline result

**No class dies by 2^28.** The census was extended first to 2^24 and,
that pass completing cleanly with every class still surviving, on to
the stretch bound 2^28. At both bounds, every one of the 367 surviving
classes still carries non-contracting lifts under the desk's Terras
cylinder criterion: the death depth K*(r) of every class is 28,
censored at the new probe bound. The death-depth distribution over the
367 classes is therefore degenerate at both depths — 367 classes at
K* = 24 (censored), and the same 367 at K* = 28 (censored) — and no
class becomes eliminable by a finite check in @Twalways's H1 pattern at
any modulus up to 2^28 under this criterion. W2b consequently still has
no newly eliminated classes to formalize.

## 2. Method — the validated criterion, unchanged

The deepened census reuses the validated capped-criterion program's
criterion logic verbatim. The functions `tc_of`, `pow3_lt_pow2` and
`dacc_of` in the new program `src/lts_w2_census_deep.c` (sha256
`725cc8f3703108325f453f599b062abd022c814539c83cb0986eefaafc7b2fdf`)
are byte-for-byte the functions of `src/lts_w2_census.c` (sha256
`db2985ee76546c6e4d121b2bbdef4c6123aa0749bb1b74c55c19f660a93d8ed6`):
a lift x at level K is non-contracting exactly when it has no prefix t
with 3^o(t) < 2^e(t) and e(t) ≤ K, the comparison is exact in 128-bit
integer arithmetic in the range that arises, and the accelerated
first-descent statistic is the same least-k search to a bound of 1000
Syracuse steps. Only the level range and the bookkeeping were
generalized (levels are parameters; per-level arrays are allocated for
the lift count; the descent statistics are collected at the top level
over all lifts, as the original collected them at its censoring
level). Every level is computed independently for every lift — no
heredity assumption is made, exactly as in the original. The widened
uncapped companion run of the original census is not used anywhere in
this document and must not be quoted as a sieve result, here either.

**Validation gate.** Before any deep level was run, the deepened
program was run over levels 13–20 on prod3 and its output compared
field by field against the original census data file
(`data/lts-w2-death-depth-census-20261231.csv`, sha256
`b78c6aa5c91b8da4486d4801b53b4e00429ddea5021d7b2ed502794256e4e5e4`):
survivor counts at all eight levels, death depth, censoring flag, and
the full level-20 descent statistics including the survivor lists —
367 classes, ten compared fields per class, **zero mismatches**. The
deepened instrument is therefore the validated instrument, extended.

**Execution (elastic, per Hugh's Dec 31, 2026 directive).** Each phase
ran as 32 detached shards in one batch — shards 0–15 on prod3
(`tbi-production-3`) and shards 16–31 on vm1 — compiled with gcc -O2
from node-local copies under /tmp (the recurrence share is mounted
noexec), with shard identities recorded before launch and receipts
collected from the share staging directory `w2deep-20261231/`. No
computation ran on prod4. One incident is recorded honestly: in the
2^24 batch, the two vm1 invocations (the main batch and the
cross-check) initially shared one node-local work directory, the
cross-check's recompile overwrote the binary while the main batch was
still launching, and vm1 shards 16–31 failed to execute ("Text file
busy" in their logs, no output files produced). The runner was fixed
to use a per-invocation work directory, the missing sixteen shards
were re-run under that fix, and their outputs are part of the merged
receipts below; no result in this document rests on the failed
attempt. The 2^28 batch ran under the fixed runner throughout.

**Cross-checks.** In each phase, one shard boundary was re-run on the
opposite node and compared byte for byte: at 2^24, shard 0 (prod3
main, vm1 re-run) sha256
`6edf36473f9b6cf841af728944e8fc0d4f5fad68fea336d6e7ccbc88aa5a2ec0`
on both nodes, and shard 16 (vm1 main, prod3 re-run) sha256
`cf3def17961c0e6b0841ac4965efaa3ae69d31d7a49489493257e2a99320b79f`
on both nodes; at 2^28, shard 0 sha256
`80f86c73ad0c563d1a5aaed48a6e8565fad43efe2dc63adc2486303a03a90ebf`
and shard 16 sha256
`682a3ef9fb533707a23cbd3742c6594717f91304b766678a3b4d3fee01dc47d5`,
byte-identical on both nodes in each case.

## 3. Surviving lifts per level, 2^13–2^28

Levels 13–20 are the original census's counts; levels 21–28 are this
run's. The thinning continues and does not close.

| level K | lifts | surviving | fraction |
|---|---|---|---|
| 13 | 367 | 367 | 1.000 |
| 14 | 734 | 734 | 1.000 |
| 15 | 1,468 | 1,295 | 0.882 |
| 16 | 2,936 | 2,114 | 0.720 |
| 17 | 5,872 | 4,228 | 0.720 |
| 18 | 11,744 | 7,495 | 0.638 |
| 19 | 23,488 | 14,990 | 0.638 |
| 20 | 46,976 | 27,328 | 0.582 |
| 21 | 93,952 | 46,611 | 0.496 |
| 22 | 187,904 | 93,222 | 0.496 |
| 23 | 375,808 | 168,807 | 0.449 |
| 24 | 751,616 | 286,581 | 0.381 |
| 25 | 1,503,232 | 573,162 | 0.381 |
| 26 | 3,006,464 | 1,037,374 | 0.345 |
| 27 | 6,012,928 | 1,762,293 | 0.293 |
| 28 | 12,025,856 | 3,524,586 | 0.293 |

The paired pattern the original census showed at levels 15–20
persists through the deepened range: the survivor count exactly
doubles from each odd level to the next even level (93,222 =
2 × 46,611; 3,524,586 = 2 × 1,762,293), and the thinning happens on
the odd steps. Per two levels the surviving fraction falls by a
factor of roughly 0.77 (2^20→2^22), 0.77 (2^22→2^24), 0.91
(2^24→2^26) and 0.85 (2^26→2^28) — slower than the 0.64–0.72 per two
levels measured in the tail of the original range, so the deepening
measurably flattens the thinning rate even as the tree keeps
thinning in absolute terms.

## 4. Distribution over classes

At 2^24, the fraction of a class's 2,048 lifts still non-contracting
ranges from 0.193 to 0.967, with median 0.454. The thinnest classes
retain 395 of 2,048 lifts, and they are the same family that was
thinnest at 2^20: 63, 71, 103, 127, 155, 239, 359, 411, 415 and 479
(each congruent to its own value mod 1024). Class 8191 remains the
thickest, retaining 1,980 of 2,048 lifts; classes 5359, 6303, 7167
and 7935 retain 1,808.

At 2^28, the per-class surviving fraction ranges from 0.137 to
0.907, with median 0.342. The thinnest classes are again the same
ten, retaining 4,494 of 32,768 lifts; class 8191 retains 29,710 of
32,768, and classes 5359, 6303, 7167 and 7935 retain 25,426.

The lab's four P2 window classes remain in the hard core at both
depths:

- **703** and **1055**: 1,454 of 2,048 lifts alive at 2^24, and
  18,894 of 32,768 alive at 2^28; accelerated first-descent over all
  lifts at 2^28 has minimum 11, lower median 19, and maximum 157
  (703) and 171 (1055).
- **1407** and **2111**: 929 of 2,048 lifts alive at 2^24, and
  11,194 of 32,768 alive at 2^28; first-descent minimum 10, lower
  median 15, maximum 131 (1407) and 147 (2111).

Across all classes, every lift descends within the 1000-step
accelerated bound at both depths: all 751,616 lifts at level 24 and
all 12,025,856 lifts at level 28 have a recorded first-descent depth,
with zero failures. The per-class lower-median first-descent depth
has median 15 at both depths; the largest per-class maximum is 181
at level 24 and 249 at level 28.

## 5. What this means for the work list

The death-depth question W2 posed is now answered to 2^28: the
cylinder patterns that would let a never-descending seed persist are
still present in every surviving class, and the per-class survivor
fractions (minimum 0.137 at 2^28) are far from the point where the
next few levels could plausibly close a class. A further pure
deepening of the same census has diminishing value as a probe; the
surviving lifts at 2^28, recorded in the staging receipts, are the
explicit finite set of cylinder patterns any further sieve, corridor,
or envelope argument must address, and the thinnest ten classes named
in §4 are its natural first targets. This is evidence for the P2
line, not a proof of anything, and it eliminates no class.

## 6. Files and receipts

- Data (one row per class: survivor counts at every level 13–28,
  death depth and censoring at 28, and the level-28 descent
  statistics): `data/lts-w2-death-depth-census-deepen-20261231.csv`
  (31,154 bytes, sha256
  `57de7f4cfa4be082991ac3ae03e1b86371de0680735d53acb8b35744e3495874`).
- Program: `src/lts_w2_census_deep.c` (sha256
  `725cc8f3703108325f453f599b062abd022c814539c83cb0986eefaafc7b2fdf`);
  the class list it consumed is the 367 first-column entries of the
  original census data file (staging copy sha256
  `0ec2eaeb079020c333d97a94a0bf1cd023976f280ee9b1b12f416f04f742a`).
- Full shard outputs, including the per-class survivor lists at
  levels 24 and 28, are preserved in the recurrence-share staging
  directory `w2deep-20261231/` (subdirectories `val/`, `out24/`,
  `out28/`, `xcheck24/`, `xcheck24b/`, `xcheck28/`, `xcheck28b/`);
  they are deterministic outputs of the landed program and class
  list, and the four cross-check shard hashes in §2 pin two of them
  per phase to both nodes.
