# Block-conditioning probe — does first-block conditioning decompose the
# sub-envelope word problem? (2026-12-30)

Commissioned by Hugh 2026-12-30 5:26–5:30 PM America/Whitehorse: his
law-of-total-variance suggestion (E[X²] computed by conditioning:
E[X²] = E_θ[Var(X|θ)] + E_θ[(E X|θ)²], never forming the joint object)
applied to the Collatz lab's word-counting problem, frontier F2 of
docs/SPEEDUP-AND-FRONTIERS-20261230.md. Hugh approved running both this
probe and a backend audit in parallel (5:30 PM).

**Plain statement of the question.** Counts and moments decompose over
first-block classes — that is the total-expectation mechanism: the
total over all words is the sum over first blocks of the totals over
completions, and if a small per-block summary determines how blocks
compose, the whole computation collapses to a dynamic program over
summaries. This probe determines, exactly, which summary suffices for
(a) the sub-envelope word COUNT and (b) the extremal statistics
min N/(D−P) and min v2(N) that frontier F2 actually needs, and measures
the summary's state growth out to the k=41 target.

All computations exact integer arithmetic, run on prod3 only (32 cores,
65.8 GB RAM, gcc 13.3.0, Python 3.12.3). Scripts:
`blockprobe.py` sha256 411863e85cc4ccae3fa98f38cb39866ef3c80a1c546fbd783fb30a9ec593dd91,
`states.c` sha256 19946ffac42ae52e8b45e76cff286f60e89e2be012f74a63ce688708b0a18c02,
staged on the recurrence share `collatzblock-20261230/` (sha-verified
after landing); definitions are the study's (`probe.py` sha256
280d495d985eee4c0793f318c85f548748a4dbe11a9a7885c6315ce5f9b82feb).
No in-flight cron lane unit was touched.

## 1. Definitions and the composition law

Word w = (a_1..a_k), a_j ≥ 1; A_j = a_1+…+a_j; cap_j = ⌊j·log2 3⌋.
Sub-envelope word of length k: A_j ≤ cap_j for j < k, A_k = cap_k + 1
(= A_min(k)). S_0 = 0, S_j = 3·S_{j−1} + 2^{A_{j−1}}; D = 2^A, P = 3^k.
Least realizer Rg = ((2^A − S)·(3^k)^{−1}) mod 2^{A+1} (0 ↦ 2^{A+1});
N(w) = Rg·(D−P) − S = D·(Rg − x_k), so the candidate bound N ≥ D−P is
exactly descent at the first crossing. Composition is exact: for
w = w_1 w_2 with block data (k_i, A_i, S_i),

    A = A_1 + A_2,        S = 3^{k_2}·S_1 + 2^{A_1}·S_2.

Selftest: 400 random word pairs — composition law, Rg formula,
word_of(Rg) round-trip and the identity N = D·(Rg − x_k) all verified,
0 failures (prod3 receipt).

## 2. Which state makes what composable

- **Counts — state (j, A_j).** Whether a prefix can be completed to a
  sub-envelope word, and how many completions exist, depends on the
  prefix only through (j, A_j): the remaining caps are functions of
  (j, A_j). The count therefore decomposes over first-block classes
  with a polynomial state: at most cap_j − j + 1 ≤ 24 distinct A values
  at j = 41. This is the total-expectation decomposition working
  perfectly — and it is exactly the study's `dpcount`, re-derived and
  re-verified here (§3).
- **Extremal statistics — state (A_j, S_j), and nothing smaller.**
  N(w_1 w_2) is determined by the two blocks' (A_i, S_i) pairs via the
  composition law, so (A, S) is sufficient. It is also necessary in
  the following senses. (i) The residue at the word's own modulus,
  (A_j, S_j mod 2^{A_j+1}), is **not a forward state at all**: the
  successor residue S_{j+1} mod 2^{A_{j+1}+1} depends on bits of S_j
  above bit A_j, which the state discards (arithmetically: S ≡ 5 and
  S ≡ 13 agree mod 8, but their successors 3S+2^A at A=2 are 19 ≢ 43
  mod 16). (ii) The residue at a FIXED modulus, (A_j, S_j mod 2^M)
  with M = A_target + 1, is forward-closed — but it coincides with the
  full (A_j, S_j) state at every length where S_j < 2^M; for the k=41
  target (M = 66) that is all j ≤ 38, and it was measured identical to
  the full state at every j ≤ 20 (13,472,296 states at j = 20).
  (iii) Within a first-block class at fixed modulus, Rg is constant
  and N is minimised at the class's smallest S — so class aggregation
  with min-S representatives is exact (§3 uses it) — but at the k=41
  split the classes are singletons (§4), so the aggregation buys
  nothing there.

**Injectivity (proved, then verified).** The state (A_j, S_j) is
injective on prefixes of fixed length j: Rg is a function of
(A_j, S_j, j), and a word is recovered from its least realizer by
running the trajectory (word_of(Rg) = w, selftested). Two prefixes
with the same (A_j, S_j) have the same Rg, hence the same word. ∎
Consequently the (A,S) state count at step j equals the prefix count
at step j EXACTLY, at every j — no fit is needed for the state count
itself; §4's table is exact, and two independent implementations
(Python set iteration; a C hash-set iteration) reproduced it state
for state through j = 23 (257,978,502 states, zero collisions).

## 3. Reproduction of the baselines (exact agreement)

k=10 (A_min = 16, D−P = 6,487):

| method | words | min N | min N/(D−P) | min v2(N) | violations |
|---|---|---|---|---|---|
| counts DP (state (j,A)) | 476 | — | — | — | — |
| brute force | 476 | 2,228,224 | 2228224/6487 ≈ 343.49 | 17 | 0 |
| block DP 5+5, full pairs | 476 | 2,228,224 | — | 17 | 0 |
| block DP 5+5, class-aggregated | 476 pairs | 2,228,224 | — | 17 | 0 |

k=20 (A_min = 32, D−P = 808,182,895), split 10+10, 961 block-1 states
(all classes singletons at this split):

| method | words/pairs | min N | min N/(D−P) | min v2(N) | violations |
|---|---|---|---|---|---|
| counts DP | 5,936,673 | — | — | — | — |
| brute force | 5,936,673 | 3,925,600,108,544 | 4857.3165 | 33 | 0 |
| block DP, full pairs | 5,936,673 | 3,925,600,108,544 | — | 33 | 0 |
| block DP, class-aggregated | 5,936,673 | 3,925,600,108,544 | — | 33 | 0 |
| study (recorded) | 5,936,673 | 3,925,600,108,544 | 4857.32 | 33 | 0 |

Counts DP also reproduces the study's k=41 count exactly:
6,113,392,816,333,320 words (≈ 6.11×10^15), in 0.001 s. (Consistency
check: words_k = prefix_paths_{k−1} at k = 10, 20, 41 — every
length-(k−1) prefix closes to A_min(k) with exactly one letter, since
cap_k + 1 − cap_{k−1} ≥ 2.)

## 4. State growth — exact table

(A,S) states at step j (= prefix paths at step j, by §2's injectivity;
measured by set iteration through j = 23 — Python to j = 20, C to
j = 23 where it stopped at the 2.5×10^8 state cap after 39.0 s — and
computed exactly by the (j,A) DP beyond):

| j | states | j | states | j | states |
|---|---|---|---|---|---|
| 5 | 12 | 15 | 108,950 | 25 | 1,899,474,678 |
| 8 | 173 | 18 | 1,900,470 | 30 | 248,369,601,964 |
| 10 | 961 | 20 | 13,472,296 | 35 | 38,088,111,350,198 |
| 12 | 8,045 | 22 | 87,986,917 | 40 | 6,113,392,816,333,320 |
| 13 | 17,637 | 23 | 257,978,502 | 41 | 13,759,389,839,553,008 |

Growth law: successive ratios oscillate between 2.02 and 3.12 (the
cap-increment pattern of ⌊j·log2 3⌋); least-squares fits of
ln(states) give a per-step factor of 2.59 (fit over j = 10..23,
max residual 0.19), 2.64 (j = 15..23), 2.68 (j = 18..25) — predicting
states_41 between 5.7×10^15 and 1.33×10^16 against the exact
13,759,389,839,553,008. The fits are shown for honesty; the exact DP
values supersede them. **The state grows at exactly the word rate
(~2.6^k), because it IS the word count: conditioning produces no
compression of the extremal problem at all.**

## 5. What k=41 would cost under block conditioning

- Split 20/21: block-1 states 13,472,296 (≈ 216 MB at 16 B/state),
  block-2 states ≈ 4.0×10^7 (≈ 640 MB) — storage is not the wall.
  The combination is: exactly words_41 = 6,113,392,816,333,320 pair
  evaluations, identical to brute force. At this probe's measured
  Python pair rate (5,936,673 pairs in 27.2 s ≈ 2.18×10^5/s) that is
  ≈ 890 core-years; at the study's full-evaluation rate
  (283,104 words/s) ≈ 684 core-years; at an optimistic C rate of
  10^7–10^8 pair evaluations/s it is ≈ 2–19 core-years — but a C
  brute force over the same words gets exactly the same constant, so
  conditioning contributes nothing at any implementation level.
- Forward DP instead of a split: the state set at j = 41 is
  13,759,389,839,553,008 states ≈ 2.2×10^17 bytes at 16 B/state
  (≈ 220 PB). Dead on memory alone.
- Class aggregation at the k=41 split: block-1 classes
  (A_1, S_1 mod 2^66) are all singletons (S_1 < 2^66 throughout the
  split range), so class pairs = word pairs. No relief.

## 6. Verdict

- **Counts (and any statistic factoring through (j, A_j)): PROMOTE.**
  Hugh's conditioning decomposes the count exactly, with a polynomial
  state; verified at k = 10, 20, 41 against brute force and the
  study's recorded values. Already embodied in the lab's `dpcount`;
  this probe re-derived and re-verified it end to end.
- **Extremal statistics at k=41 via block-conditioned DP: KILL.**
  The composable state is (A, S); it is provably injective on
  prefixes, so the DP state count equals the word-prefix count at
  every length (verified by two implementations through 2.58×10^8
  states) and the k=41 combination is exactly the 6.11×10^15-word
  brute force. State growth is not merely exponential like the word
  count — it is the word count. Conditioning changes the bookkeeping,
  not the problem.
- **Frontier F2 overall: ITERATE on two reductions that change the
  problem rather than the bookkeeping.** (i) The short-vector /
  lattice formulation (the study's gap G2): for a fixed suffix, the
  minimum of Rg(D−P) − 3^{k_2}·S_1 over block-1 classes is a
  closest-vector problem on a modular line — Rg is a sawtooth
  function of S_1 with slope −(3^{k_1})^{−1} mod 2^{A+1} — and a
  lattice attack on it is the one remaining route that could beat
  the pair count. (ii) The fixed-modulus falsification sieve over
  (B_j, S mod 2^m), m ≈ 12–16: polynomial state (≤ 66·2^m states),
  composable by the same conditioning, able to FIND a word with
  N < D−P cheaply if one exists — but a miss certifies nothing about
  the minimum, so it is a falsification instrument, not a decision
  procedure for the bound.

Computational evidence only; nothing here is a proof of the candidate
bound or of P2. The injectivity statement in §2 is a proof (about the
DP state, not about Collatz).

## 7. Receipts (all prod3, 2026-12-30, share `collatzblock-20261230/`)

- selftest.txt — 400 trials, bad 0.
- counts10.txt / counts20.txt / counts41.txt — words 476 /
  5,936,673 / 6,113,392,816,333,320; prefix41.csv — full prefix table.
- brute10.txt / brute20.txt — full evaluations (§3 values).
- block10.txt / block20.txt — two-block combinations, full-pair and
  class-aggregated (§3 values); block20 27.2 s.
- statesPy20.txt — Python state iteration to j = 20 (18.6 s);
  statesC.txt — C state iteration to j = 23, stopped at the
  2.5×10^8 state cap (39.0 s), states_AS = prefix_paths at every j.
