# F-4 — Window-free residue-class count of first-crossing words

Work identity: `collatz-f4-windowfree-count-20261231`. Date: 2026-12-31
(America/Whitehorse). Lab: WST Collatz lab. Frontier item F-4, staged
INCONCLUSIVE with typed reason FiniteWindowSaturation in
`docs/DENSITY-ROUTE-BRANCH-20261231.md` §22 (and the WCAS crosslab note
`wcas-crosslab-20261231-collatz-frontier-scan.md`): distinct first-crossing
words seen among starts in a finite window (X = 200,000) peak at length 10
(1,199 words) and saturate thereafter, so a start window cannot measure the
growth of first-crossing word counts, and the proposed transfer of the
reviewed reverse-tree growth bound (13/5)(1.34)^t to forward first-crossing
counts could not be tested. The named missing witness was a window-free
count of first-crossing words by residue classes. This record builds that
count. Exact integer arithmetic only; all computation on prod3 and vm1,
nothing on prod4 beyond light reads and bookkeeping. Finite evidence only:
nothing here is a claim about all lengths beyond what is computed, except
the infinitude argument of §2, which is a proof about the uncapped
definition and is labelled as such.

## 1. The lab's definition, recovered from its own instruments

Word convention (joint gate, `results/joint-word-gate-20261231/joint_gate.py`;
W4 sweep, `tools/w4_sweep_20261231.py`): a word is w = (a_1..a_k), a_i ≥ 1,
where a_i = v2(3x_{i−1} + 1) at step i of the positive shortcut system.
With A_j = a_1 + … + a_j and S built by S ← 3S + 2^{A_{i−1}} (A_0 = 0), the
affine form is x_j = (3^j x_0 + S_j) / 2^{A_j}. A word is realizable iff a
positive integer start realizes it step by step with exact v2 at every
step; the realizers of a word form a single residue class (the joint
gate's F1 CRT class; the W4 least genuine realizer Rg is the least
realizer > 1 in the class mod 2^{A_k+1}, computed by the residue form
((D − S)·P^{−1}) mod 2D and verified by orbit simulation in the sweep).

First-crossing, at word level (the census definition, verbatim in
`joint_gate_census.c`: "non-crossing prefixes 2^{A_j} <= 3^j, final step
crossing"): for j < k, 2^{A_j} ≤ 3^j, and 2^{A_k} > 3^k. This is the right
word-level form of "first drop at step k": for any realizer x_0 and any
j < k, x_j − x_0 = ((3^j − 2^{A_j})x_0 + S_j) / 2^{A_j} > 0, so no start
can drop before a denominator crossing; and at a denominator crossing the
drop condition x_k < x_0 is x_0·(2^{A_k} − 3^k) > S_k, which holds for all
sufficiently large realizers. The count below is therefore a count of
words by their residue-class data (prefix sums A_j against the caps
cap_j = ⌊log2 3^j⌋), with no start window anywhere in it.

## 2. The uncapped count is infinite — the cap is part of the definition

Without any bound on the final step, there are infinitely many
first-crossing words of every length k ≥ 1: the prefixes (1, 1, …, 1)
(k − 1 ones) are non-crossing at every prefix (2^j ≤ 3^j), and for every
t ≥ 2 the word (1, …, 1, t) satisfies 2^{A_k} = 2^{k−1+t} > 3^k, is
realized by its least genuine realizer (the residue-form construction is
uniform in t), and drops at step k. Verified instance-wise by exact orbit
simulation for k = 1..6 and t ∈ {7, 20, 41, 80} (24 of 24 realized, every
one with positive drop Rg − m; driver part C). So a finite window-free
count exists only under a stated final-step bound. The lab's own bound —
the one the G2 census, the joint gate, and the W4 sweep all use — is the
overshoot cap: the final exponent exceeds the minimal crossing exponent
amin_k = ⌊log2 3^k⌋ + 1 by at most 4, i.e. a_k ∈ [lo, lo + 4] with
lo = max(1, amin_k − A_{k−1}) (W4 record: "the overshoot cap covers the
convergent band and moderate overshoot; deeper overshoot only increases
E/P"). Every count below is under this cap, stated once here and in force
throughout. The F-4 question is answered for the lab's population as the
lab defines it; §5 also records what the uncapped fact does to the
transfer question.

## 3. Method — three independent counts, one formula

For a non-crossing prefix of length k − 1 with sum A_{k−1}, the admissible
final steps are exactly the five values a_k ∈ [lo, lo + 4] — five for
every prefix, whatever A_{k−1} is. Hence, with P_j the number of
non-crossing prefixes of length j,

    count(k) = 5 · P_{k−1}.

Three computations were run:

- **DP count (Python, exact big integers).** Dynamic programming over
  (j, A): dp_j[A] = number of non-crossing prefixes of length j with sum
  A, transition a ∈ [1, cap_j − A]. Gives P_j and count(k) directly, and
  extends past the census range at negligible cost (run to k = 200).
- **Streaming enumeration (C, exact __int128 counters).** A DFS enumerator
  written from the definition in §1 visits every first-crossing word of
  lengths 1–22 individually and counts it. Independent implementation of
  the same definition, no DP aggregation.
- **Brute force (Python, k ≤ 12).** Verbatim-logic copy of the W4 sweep's
  `gen_words_from` generator, plus orbit verification of the least genuine
  realizers of a deterministic 500-word sample (500 of 500 realize their
  word exactly, with matching A and S).

Cross-checks already in the tree: the per-length counts below also match,
at every length 1–22, the G2-core census merged counts (total
312,346,960) and the sum of the joint gate's eight shard counts
(re-aggregated this run from `results/joint-word-gate-20261231/shard*.json`;
shard totals sum to 312,346,960 and the per-length sums match the table
at every length).

Execution: drivers staged on the recurrence share under
`f4-windowfree-20261231/` (f4_driver.py sha256 `ed2b13d7…`, f4_count.c
sha256 `a20531ed…`), run on prod3 and vm1. Both nodes returned rc 0 and
byte-identical outputs: C counts sha256 `585271b8…` on both nodes; Python
driver JSON sha256 `5253a02b…` on both nodes. Receipts in
`results/f4-windowfree-20261231/`.

## 4. Per-length counts and growth ratios (overshoot cap 4)

| k | count(k) | ratio count(k)/count(k−1) |
|---|---|---|
| 1 | 5 | — |
| 2 | 5 | 1 |
| 3 | 10 | 2 |
| 4 | 15 | 3/2 |
| 5 | 35 | 7/3 ≈ 2.3333 |
| 6 | 60 | 12/7 ≈ 1.7143 |
| 7 | 150 | 5/2 |
| 8 | 425 | 17/6 ≈ 2.8333 |
| 9 | 865 | 173/85 ≈ 2.0353 |
| 10 | 2,380 | 476/173 ≈ 2.7514 |
| 11 | 4,805 | 961/476 ≈ 2.0189 |
| 12 | 13,260 | 2652/961 ≈ 2.7596 |
| 13 | 40,225 | 8045/2652 ≈ 3.0336 |
| 14 | 88,185 | 17637/8045 ≈ 2.1923 |
| 15 | 255,165 | 17011/5879 ≈ 2.8935 |
| 16 | 544,750 | 108950/51033 ≈ 2.1349 |
| 17 | 1,562,275 | 62491/21790 ≈ 2.8679 |
| 18 | 3,317,675 | 132707/62491 ≈ 2.1236 |
| 19 | 9,502,350 | 380094/132707 ≈ 2.8642 |
| 20 | 29,683,365 | 1978891/633490 ≈ 3.1238 |
| 21 | 67,361,480 | 13472296/5936673 ≈ 2.2693 |
| 22 | 199,969,475 | 1738865/585752 ≈ 2.9686 |

Total, lengths 1–22: **312,346,960** — the census total, now obtained
window-free. The windowed scan's saturation is exactly what this table
shows it to be: at X = 200,000 the scan saw 1,199 distinct words at
length 10 where the window-free count is 2,380, and the window's counts
decline after length 10 while the true counts grow by a factor between
2.02 and 3.12 at every length from 11 to 22. FiniteWindowSaturation is
confirmed as the correct diagnosis of the window, and is now discharged
as a block: the missing witness exists.

DP extension (exact integers, same driver): count(23) = 439,934,585;
count(30) = 420,709,025,385; count(50) = 260,140,670,846,256,175,315;
count(100) = 3,761,383,240,170,179,518,004,834,085,982,355,898,827,605
(43 digits); count(200) has 88 digits. Per-length ratios over
k = 23..200 stay in [2.2000, 3.3238]. Growth-rate summaries over the
computed range (decimal approximations of exact counts): count(200)^{1/200}
≈ 2.7389; geometric mean ratio over k = 101..200 ≈ 2.8146; over
k = 23..200 ≈ 2.7863. The oscillation of the ratios is the Beatty-type
effect of the caps cap_j = ⌊j·log2 3⌋; it does not decay in the computed
range.

## 5. Verdict on the F-4 transfer question

**The transfer is REFUTED for the forward first-crossing counts, at the
lengths computed.** The reviewed reverse-tree bound is
P_t(y) ≤ (13/5)(1.34)^t for the number of length-t predecessor words of a
fixed y. The forward first-crossing counts grow at a per-length ratio
that is never below 2.20 at any length from 23 to 200 (and never below
1.5 at any length from 3 to 200), with geometric-mean ratio ≈ 2.79 over
lengths 23–200 — more than double 1.34, sustained over 178 lengths of
exact counts. Already at length 22 the count exceeds the bound's value by
a factor of ≈ 122,938 (count(22) = 199,969,475 against
(13/5)(1.34)^22 ≈ 1,626.6); at length 200 the excess factor is
≈ 4.79 × 10^61. No bound of the form C·(1.34)^t with the constant C
anywhere near the reverse-tree constant describes these counts in the
computed range, and the sustained ratio gap (> 2.2 per step against
1.34) is the mechanism: forward first-crossing words are counted over all
residue classes (all endpoints), while P_t(y) counts predecessors of one
fixed endpoint under the reverse tree's residue DP — the two growth
processes are different, consistent with §22's H-2 refutation of the
DP-identity form of the same hoped-for transfer. This is a finite-range
refutation of the transfer as a growth-rate statement about the computed
lengths (1–200 for the ratio behaviour, 1–22 for the fully enumerated
population); it is not a proof of an asymptotic growth rate, and no
asymptotic rate is claimed — the exact counts and their ratios in the
computed range are the evidence, and they are one-directional: the
forward counts grow strictly faster than the proposed bound at every
computed length beyond the small-length artefacts (ratio 1 at k = 2,
3/2 at k = 4).

For the uncapped definition the transfer question does not even pose:
the count is infinite at every length (§2), so no finite exponential
bound of any base describes it. The overshoot cap — or an equivalent
final-step restriction, e.g. a bound on E/P — is a necessary part of any
finite forward-count statement, and under the lab's cap the answer is
the refutation above.

Net F-4 disposition: the staged inconclusive is resolved. The missing
witness (window-free residue-class count) is built and cross-verified;
FiniteWindowSaturation is confirmed as a window artefact; the growth-rate
transfer from the reverse-tree (13/5)(1.34)^t bound to forward
first-crossing word counts is REFUTED in the computed range. No branch
theorem changes status; P1/P2 remain open and conditional.

## Receipts

`results/f4-windowfree-20261231/`: f4_driver.py (`ed2b13d7…`),
f4_count.c (`a20531ed…`), driver-prod3.json and driver-vm1.json
(`5253a02b…`, byte-identical), c-count-prod3.json and c-count-vm1.json
(`585271b8…`, byte-identical), run_node.py, summ.py. Share staging:
`f4-windowfree-20261231/` on the recurrence share carries the same files.
