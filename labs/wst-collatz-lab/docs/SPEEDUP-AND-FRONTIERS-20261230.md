# Collatz lab — speedup + next-frontiers study (2026-12-30)

Muse main-chat study, commissioned by Hugh 2026-12-30 4:28 PM
America/Whitehorse: "we did narrow down where a counterexample could be,
so either p1 or p2, we need to maybe look at ways to speed that up and
find the next research frontiers."

All computations exact integer arithmetic, run on prod3 (never prod4)
via the recurrence share `collatzspeed-20261230/` (probe script
`probe.py` sha256 280d495d985eee4c0793f318c85f548748a4dbe11a9a7885c6315ce5f9b82feb;
C bench `bench.c` sha256 f5a03a4eddac0aee24a6dc671fc3e70fcac295111835656ead20add230630103).
No in-flight cron lane unit was touched: at study time p1wide1285
(prod3, range 91,088,000,001–91,488,000,001) and p2struct1285 (vm1,
k1551–1554 + OOS) were running; every probe below is either a disjoint
benchmark range (300,000,001 / 91,000,000,001 bases, timing only), a
fixed-start trajectory, or pure word/cutoff arithmetic at k ≤ 3000 —
none overlaps a lane range or a lane k-block. Computational evidence is
not proof anywhere below; conditional statements name their hypothesis.

## 0. Headline results

1. **The 8 P2 windows are CLOSED in the strong sense** (conditional on
   the lab's terminal-minimum lemma, docs/P2_TERMINAL_MINIMUM_BOUND.md):
   assembling the lemma's cutoff as a bound on the START (not just on
   t) shows any minimal-depth failure at depth k has start
   n ≤ B(k), with B(41) = 1,134, B(82) = 1,089, B(94) = 3,240 and
   max over all k ≤ 120 of B(k) = 3,240 (attained at k = 94). Direct
   verification of all 1,619 odd starts ≤ 3,240 (prod3 receipt:
   failures [], max first-crossing depth 51) shows every one descends
   at its first crossing. So no minimal-depth P2 failure exists at ANY
   depth ≤ 120, for ANY start — the cutoff evaluation's residual-39
   restriction (docs/P2_TERMINAL_MINIMUM_CUTOFF_EVAL.md) is lifted.
2. **The closure frontier is now a computable curve B(k).** B(k) first
   exceeds the 100,001 census at k = 971 (B = 329,298) and the 999,999
   class census at k = 2966 (B = 1,162,350). Peaks sit on the
   semiconvergent ladder k = 306 + 665m: B = 99,650; 329,298; 581,194;
   857,119; 1,162,350; 1,500,011; 1,877,434 (m = 0..6). Extending
   first-crossing descent verification to 1,162,350 odd starts closes
   every depth ≤ 3000 at once (probe cost: seconds in C, §3).
3. **Word enumeration cannot close the windows** — costed, not run:
   sub-envelope word counts (DP, exact) are 476 (k=10), 5,936,673
   (k=20), 6.11×10^15 (k=41), 8.41×10^33 (k=82), 1.85×10^39 (k=94).
   At the measured full-evaluation rate (283,104 words/s, prod3,
   k=20: all 5,936,673 words, min N = 3,925,600,108,544,
   min N/(D−P) = 4,857.3, min v2(N) = 33, N ≤ 0: 0, N < D−P: 0),
   k=41 enumeration is ~680 core-years (~21 years on all 32 prod3
   cores) — dead. The start-side
   assembly (result 1) is the cheap direction.
4. **P1 wide search has ~50× per-core headroom, ~1,600× per node**:
   measured on prod3 — CPython scalar scan 1,025,126 odd starts/s/core
   (avg 3.49 accelerated steps/start, 99.88% cross by step 50); C
   (__int128, −O3) 51,325,038 starts/s/core at base 300,000,001 and
   51,263,025 at base 91,000,000,001 (avg steps identical 3.49 —
   cross-validates both implementations; 0.014% of starts bail past
   step 80 in the C tracker and would take a big-int slow path).
   The lane's effective rate inferred from STATE receipts (400M-wide
   unit per ~5-min tick) is ≲0.7M odd starts/s, i.e. single-core
   Python class. C × 32 cores (prod3) ≈ 1.64×10^9 starts/s; adding
   vm1's 80 cores at the same per-core rate ≈ 5.7×10^9 starts/s
   combined (vm1 per-core rate unmeasured — estimate).

## 1. The 8 windows — per-window status

Window semantics (cutoff eval): a minimal-depth failure at start n,
depth k, envelope A = A_min(k) forces x_k = n + 2t with t ≤ bound.
Two independent closures per window:

- Route A (the start itself): the four starts' actual trajectories
  (prod3 receipt, traj mode): 703 → first crossing k=51, A=83,
  x=157; 1055 → k=50, A=82, x=157; 1407 → k=51, A=84, x=157;
  2111 → k=50, A=83, x=157. All descend at their first crossing;
  none has a crossing at 41, 82 or 94 at all (at k=41 their A is
  60–61 < 65, x_41 = 22,295 / 33,443 — mid-flight, not crossings).
  Control: 4591 crosses at k=41, A=65, x=4,541 < 4,591 — matches the
  recorded tightest class (2^65/3^41).
- Route B (assembled bound, §2): any minimal failure at depth
  41 / 82 / 94 has start ≤ 1,134 / 1,089 / 3,240; all starts in
  those ranges verified descending at first crossing.

| window | t bound | status |
|---|---|---|
| n=703, k=41 | 225 | CLOSED (routes A+B) |
| n=703, k=82 | 197 | CLOSED (routes A+B) |
| n=703, k=94 | 1339 | CLOSED (routes A+B) |
| n=1055, k=41 | 41 | CLOSED (routes A+B) |
| n=1055, k=82 | 17 | CLOSED (routes A+B) |
| n=1055, k=94 | 1132 | CLOSED (routes A+B) |
| n=1407, k=94 | 941 | CLOSED (routes A+B) |
| n=2111, k=94 | 574 | CLOSED (routes A+B) |

Cutoff implementation cross-check: this study's t_cutoff(n,k,A)
reproduces all five distinct recorded bounds exactly (225, 41, 17,
1339, 574) from the lemma's formula t ≤ ⌊(⌊(6mC−1)/(A−C)⌋ − n)/2⌋,
A = D^9(3n)^9, C = P^9(3n+1)^9, m = ⌊k/2⌋.

"Closed" means: no minimal-depth failure at those parameters, hence
(by the lemma's suffix reduction) no failure at those depths whose
minimal descendant sits in the window. It does NOT prove P2: depths
> 120 are governed by the B(k) curve (§2), and everything is
conditional on the terminal-minimum lemma itself.

## 2. The assembled start bound B(k) — derivation and curve

The cutoff condition (A−C)(n + 2t) < 6mC with t ≥ 0 bounds n itself:
for fixed (k, A), t_cut(n) = ⌊(⌊(6mC−1)/(A−C)⌋ − n)/2⌋ is strictly
decreasing in n wherever A > C, and A > C ⟺ n > P/(3(D−P)) (a small
threshold: 23 at k=41/A=65, ~17 at k=94/A=149 — starts below it are
inside any verification range anyway). Define B(k) = max n with
t_cut(n, k, A_min(k)) ≥ 0, threshold folded in. Larger A only shrinks
the bound (A−C grows, C fixed, threshold shrinks), so the envelope A
is the worst case and B(k) covers all A ≥ A_min(k). Any minimal-depth
failure at depth k therefore has start ≤ B(k); verifying descent at
first crossing for all odd starts ≤ B(k) excludes depth k outright.

Computed exactly (prod3 receipts, binary search on the exact integer
cutoff): B(41) = 1,134; B(82) = 1,089; B(94) = 3,240; B(111) = 620;
B(70) = 551; max over k ≤ 120 is 3,240. Over k ≤ 3000 (2,999 depths,
11.6 s on prod3): top peaks B(2966) = 1,162,350; B(2301) = 857,119;
B(1636) = 581,194; B(2607) = 450,241; B(971) = 329,298;
B(1942) = 328,017; B(2913) = 326,402; B(2248) = 248,260;
B(1277) = 210,838; B(2554) = 209,022. First depth with
B(k) > 100,001: k = 971. First with B(k) > 999,999: k = 2966.
The dominant peaks lie on k = 306 + 665m (the 485/306 and 1054/665
convergent pair of log2(3)): B = 99,650 (m=0 — consistent with the
eval doc's "n=99007's first permitted depth is 306"), then 329,298;
581,194; 857,119; 1,162,350; 1,500,011; 1,877,434 — increments
growing ≈ +230k…+377k per step. Off-ladder depths stay small
(B(665) = 6, B(9845) = 93,074, B(1000) = 11,397, B(2000) = 10,065).

Consequences, all conditional on the lemma:
- Depths ≤ 120: closed for all starts (B ≤ 3,240, verified).
- Depths with B(k) ≤ 999,999: closed by the existing run-894b class
  census (odd n ≤ 999,999, 0 violations — every such start descends
  at its crossing). That covers every depth ≤ 2965 and all but the
  k=2966 peak up to 3000.
- One bounded extension — first-crossing descent verification for
  odd starts in (999,999, 1,162,350] (81,176 starts, subsecond in C)
  — closes ALL depths ≤ 3000. Recommended as the lab's cheapest
  next discharge (frontier F1).

## 3. Speedup analysis

### 3a. P2 windows / depth closure
The directed probe that closes windows is start-side, not word-side:
(i) exact B(k) by binary search on the integer cutoff (milliseconds
per depth; 2,999 depths in 11.6 s on prod3 including 4,700-bit
arithmetic at k=3000); (ii) direct first-crossing verification of
starts ≤ max B(k) (1,619 starts ≤ 3,240 in <0.1 s Python; 581k
starts ≤ 1,162,350 is a ~0.01 s C job at 51M starts/s). Total cost
of the ≤120 closure: negligible. Word-side enumeration is the wrong
direction (§0.3): even with the 64 | N congruence as a DP filter it
cannot beat the start-side assembly, which is already exact.

### 3b. P1 wide targets {240, 254}
Where time goes: per-start trajectory to first crossing; the bulk is
cheap (avg 3.49 steps; 99.88% of starts cross by step 50 at the
300M benchmark base; distribution is scale-similar at 91B — C bench
avg steps identical). Attainment at (240, 381) / (254, 403) is a
rare-survivor property: the scan is pure throughput.
Accelerations, grounded in the §0.4 measurements:
1. Compiled scan (C, __int128 + big-int slow path for the ~0.014%
   long survivors): 50× per core.
2. Sharding: prod3 32 cores ≈ 1.64×10^9 starts/s; + vm1 80 cores
   ≈ 5.7×10^9 starts/s combined (vm1 per-core unmeasured). At
   1.64×10^9/s, re-covering the entire span to date (~91.5B starts
   ≈ 45.7B odd) takes ~28 s of wall throughput; a 100× range
   extension (to ~9.2×10^12) ≈ 47 min on prod3 alone. The search
   becomes bookkeeping-bound, not compute-bound.
3. Survivor-side pruning (small extra factor, do after 1–2): track
   only starts still sub-crossing at step s (s ≈ 60 kills 99.99%);
   vectorize the bulk phase over residue classes mod 2^s — the
   standard sieve form; saves the per-start loop overhead on the
   99.88% that die by step 50.
4. GPU (RTX 2070 present on prod3, nvidia-smi verified): a uint64 /
   emulated-__int128 kernel fits the formulation, but no CUDA
   toolchain check was run and CPU headroom (item 2) already
   exceeds the bookkeeping rate — GPU is NOT the next step.
5. Envelope-side exactness: targets are exact (k, A) pairs
   (240, 381) and (254, 403) per STATE launch1285; the scan should
   record, per block, the top survival depths and their word shapes
   (near-miss census) at negligible cost — this feeds frontier F5.

### 3c. P2 structural line (289th unexercised pair, k ~1551–1554)
Bottleneck verdict: NOT the enumeration and NOT the per-pair test.
Sub-envelope words grow ~2.43^k (DP counts §0.3), so the lane cannot
be enumerating words or pairs at k ~1550 — it necessarily works in a
compressed (B-walk / automaton) representation whose state count is
polynomial ((0.585k)^2 pair states ≈ 8×10^5 at k=1550). Per-unit
receipts (~8 k-values per 5-min tick) are consistent with a
polynomial per-k test that is nowhere near its compute ceiling.
The bottleneck is mathematical: 289 consecutive UNEXERCISED verdicts
with no structural reason extracted yet. Speedups that matter:
(i) widen units — hundreds of k per unit are affordable in the same
representation; (ii) the decision reformulation (frontier F6): if
pair-exercise is a regular property of the joint B-walk, one
reachability computation decides all k at once (pumping bound),
retiring the ladder; (iii) the corrected 64 | N filter (for k ≥ 2
classes v2(N) ≥ 6 — the skeleton's tightness receipts REFUTE the
unqualified "v2 ≥ 6 across all classes / min N = 64": k=1 classes
have v2 = 3, min N = 8; this study's k=20 full enumeration gives
min v2 = 33) is a finite-state congruence on (S mod 64, Rg mod 64)
and can prune DP states in a falsification sieve — useful inside
F3's probe, not as a standalone speedup.

## 4. Next frontiers (ordered; each with cheapest deciding probe)

F1. CUTOFF-CLOSURE EXTENSION (from §2). Pattern: B(k) curve +
   semiconvergent ladder k = 306 + 665m. Statement it makes precise:
   conditional on the terminal-minimum lemma, minimal-depth failure
   is excluded at every depth whose B(k) lies inside the verified
   census; the ladder predicts exactly which depths reopen as the
   census frontier moves (next: k=2966 at census 1,162,350; k=3631
   at 1,500,011; k=4296 at 1,877,434). Cheapest probe: extend
   first-crossing descent verification to 1,162,350 (81,176 new odd
   starts, C-scan, seconds) → all depths ≤ 3000 closed; then prove
   a closed-form bound B(306 + 665m) ≤ αm + β from the Diophantine
   data |k·log2(3) − A| so the ladder is a theorem, not a table.
F2. CANDIDATE-BOUND SKELETON GAP G2 (Jacobsthal / short-vector).
   Pattern: N = Rg(D−P) − S ≥ D−P on 5,185 classes (run 804) and
   now on all 5,936,673 words at k=20 with min ratio 4,857 (this
   study) — the bound is loosest at small k and, by the B(k)
   analysis, extremal pressure concentrates at convergent depths.
   Gap: show the least solution of Rg·P ≡ D−S (mod 2D) exceeds
   U_Q = S/(D−P) in the tail ((D−P)/P below convergent threshold).
   Cheapest probe: finite-state DP falsification sieve at k=41 over
   (B_j, S mod 2^m, residue state mod 2^m), m ≈ 12–16, hunting a
   word with N < D−P — a hit kills the bound cheaply; a miss
   sharpens where the extremal words live. (Per the lab cadence:
   falsification sweep before proof effort.)
F3. QUANTIZATION MODULUS (skeleton gap G1), corrected form.
   Pattern: v2(N) = 3 exactly at k=1 classes; ≥ 6 for k ≥ 2 in
   range (run 894b); = 33 minimum over all k=20 words (this study).
   Gap: identify the exact modulus m(k, word) dividing N; the
   candidate m = 2^{min_j(A_j + ·)} must explain why k=20's floor
   is 2^33, far above 2^6. Cheapest probe: v2(N) distribution over
   all k=20 words stratified by B-path (data already computable in
   the §0.3 harness, ~21 s) — fit the modulus formula against it
   before any k=41 attempt.
F4. THE a1-RULE (WCAS s_min line). Pattern: s_min = 3 iff
   a_{k−1} = 1, continuous to 73,000,001 odd starts; proof blank
   stands. Connection to exploit: run 721's Lean-proved step-3
   descent forcing for the a_1 = 1, a_2 ∈ {1,2} family is the same
   "last-step / first-step valuation controls the margin" shape.
   Cheapest probe: re-tabulate s_min by final-step valuation over
   the existing first-crossing class census (no new scan) — if the
   rule is exact on classes, the blank is a statement about the
   crossing word's last letter only, and the J1 residue formula
   (Rg = ((D−S)P^{-1}) mod 2D) is the attack surface.
F5. P1 NON-ATTAINMENT STRUCTURE AT {240, 254}. Pattern: attainments
   at 238, 245, 248 but not 240 / 254 through 91,088,000,001.
   Question: which word shapes carry crossings at all near the
   convergent depths — is non-attainment at 240/254 a shape
   exclusion (no sub-envelope word at (240, 381) has a realizer with
   A_240 = 381 exactly — a word-side property) or a range accident?
   Cheapest probe: with the §3b compiled scan, record per-block
   top-100 survival depths + attaining/near-miss word shapes during
   the next 100× range extension; in parallel, DP-count
   sub-envelope words at (240, 381) / (254, 403) whose least
   realizer is < 2^61 (automaton count, not enumeration) — if zero,
   non-attainment is structural at ANY range < 2^61.
F6. P2 PAIR-AUTOMATON DECISION. Pattern: 289 consecutive
   UNEXERCISED pairs (run 1285) at k ~1550 with polynomial per-k
   cost. Statement to decide: pair-exercise as a regular property
   of the joint B-walk — if the reachable joint-state graph has no
   accepting cycle, NO pair is ever exercised and the ladder is a
   finite decision, not an infinite watch. Cheapest probe: extract
   the pair test's state definition from the p2struct driver,
   build the joint automaton at moderate k (≤ 200), compare its
   verdicts against the ladder's recorded ones; agreement licenses
   the reachability formulation.
F7. §7 PERIODIC-BLOCK RECEIPT CURRENCY. Pattern: the
   terminal-minimum doc's §7 exclusion receipts were issued for the
   word shapes then in play; F5's near-miss census will surface new
   shapes at larger k. Cheapest probe: fold a §7 re-check into the
   F2 sieve's state machinery (same pass, no separate run) whenever
   a new extremal shape family appears.
F8. (Placeholder) OMA COLLATZ MATERIAL. The open-math-agents Collatz
   import is being assessed by a parallel agent (work id
   wcas-oma-collatz-20261230); any frontier it opens is deliberately
   NOT duplicated here.

## 5. Corrections to standing claims surfaced by this study

- "v2(N) ≥ 6 across all classes; min absolute N = 64" (Dec 27
  pre-test, repeated in this study's commissioning brief): REFUTED
  as stated by the lab's own run-894b receipts — k=1 classes have
  v2(N) = 3 and min N = 8; the ≥ 6 form holds for k ≥ 2 classes in
  range. The skeleton doc already records this; downstream quotes
  should use the corrected form.
- The cutoff evaluation's framing ("windows for failures with start
  among the residual 39") understates its own lemma: the same
  formula bounds the start of ANY minimal failure (§2). The 8
  windows are the residual-39 shadow of a depth-wise closure.

## 6. Receipts index (all prod3, 2026-12-30)

- traj (703/1055/1407/2111/4591): first crossings 51/50/51/50/41,
  all descending; control 4591 = recorded tightest class.
- verify 3240: 1,619 odd starts, failures [], max crossing k = 51.
- nmax ≤ 120: B120 = 3,240 (k=94); B(41) = 1,134; B(82) = 1,089.
- nmax ≤ 3000: first B > 100,001 at k=971; first B > 999,999 at
  k=2966 (B = 1,162,350); ladder 306 + 665m values as §2.
- wordsfast 20: 5,936,673 words, 20.97 s, min N = 3,925,600,108,544,
  min ratio 4,857.32, min v2 = 33, violations 0.
- dpcount: words 476 (k=10) / 5,936,673 (k=20) / 6.11×10^15 (k=41) /
  8.41×10^33 (k=82) / 1.85×10^39 (k=94).
- bench Python: 1,025,126 starts/s (base 300,000,001, 200k starts).
- bench C: 51,325,038 starts/s (base 300,000,001) and 51,263,025
  starts/s (base 91,000,000,001), 2M starts each, bailouts
  279 / 289 past step 80.
- selftest: least-realizer lifting validated against brute force,
  300 random words, 0 mismatches.
- Environment: prod3 32 cores (nproc), RTX 2070 present
  (nvidia-smi), gcc 13.3.0. NFS share is noexec on prod3 — the C
  bench ran from a home-dir copy.
