# JOINT WORD-LEVEL GATE — CRT filter + H2 integrality + valley filter as one checker (Dec 31, 2026)

Work identity: collatz-joint-word-gate-20261231. This record discharges the
integration task named in Section 16(E) of the density branch record and in
the affine/cycle/entrance review (docs/REVIEW-CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md):
the two-sided CRT filter, the W7 H2 integrality condition, and the cycle
valley filter all consume the same affine data (C_P, C_Q, A_t) of a parity
word, and no lane had combined them into one gate. The WCAS frontier scan
(work_id wcas-collatz-frontier-scan-20261231, its frontier F-2) had already
run a bounded version of this gate over 699,048 words (length at most 9,
exponents at most 4, both signs); this lane cross-checked its implementation
against that ledger and ran the gate at census scale. Computational evidence
throughout; nothing here is labelled proof.

## The gate

For a word w = (a_1..a_k) with A = sum a_i and S built by
S <- 3S + 2^{A_{i-1}} (A_0 = 0), the affine form is
x_k = (3^k x_0 + s S) / 2^A, and a fixed point obeys x (2^A - 3^k) = s S.

- F1 (CRT filter, self-context P = Q = w): the congruences
  2^A x = s S (mod 3^k) and 3^k x = -s S (mod 2^A) combine into one class
  modulo M = 3^k 2^A; the opposite sign's class is the exact negative
  (verified on every control). Sign separation: a positive fixed point
  requires s (2^A - 3^k) > 0. Realization (the interval/exactness side):
  an integral candidate must realize the word step by step, with
  v2(3 x_{i-1} + s) = a_i exactly at every step and return to itself.
- F2 (H2 integrality): x = S / (2^A - 3^k) (sign +) resp.
  S / (3^k - 2^A) (sign -) must be a positive integer. Quotient 1 is the
  trivial class, classified, not a candidate.
- F3 (valley filter): on a realized cycle, the minimum v is odd and not
  divisible by 3; sign +: v = 1 (trivial) or v mod 12 in {7, 11} with
  incoming exponent b even >= 2 (7-class) resp. b odd >= 3 (11-class);
  sign -: v = 1 (trivial) or v mod 12 = 5; ascending-run congruence
  v2(v + s) = u + 1 with u the strictly ascending a=1 run from v
  (the reflected form v2(v-1) for sign -, v = 1 exempt as trivial).
  The product-cap form of F3 (coarse/refined caps) is exercised on the
  exhibited-word control below, exactly as reviewed; at census scale F3
  operates on F2 survivors, of which there was one.

Drivers: joint_gate.py (reference gate, controls, survivor analysis),
sha256 ae339287b16f9b6da796d7d74e47f57eb3207b2d863ae25b956f2b57c9f98c81;
joint_gate_census.c (census-scale streaming unit, unsigned __int128 exact
arithmetic), sha256 5e39d934ef2193771c1c120bcd0ad695fbfad57258c6c43c15c18482612a0a54.
Copies in results/joint-word-gate-20261231/ and on the recurrence share in
joint-gate-20261231/.

## Controls (prod3, all pass, 12 of 12)

- Trivial cycle words [2] and [2,2] (sign +): joint pass at x = 1,
  classified trivial. The same words under sign - are killed by F1 sign
  separation. Negative trivial words [1] (sign -): joint pass at x = 1,
  classified trivial; killed under sign +.
- Negative cycle with minimum 5: words [1,2] (x = 5) and [2,1] (x = 7)
  pass the full gate under sign - (valley 5 = 5 mod 12, incoming b and
  ascending-run congruence satisfied) and are killed under sign + by
  F1 sign separation.
- Negative cycle with minimum 17: word [1,1,1,2,1,1,4] passes the full
  gate under sign - at x = 17 and is killed under sign +.
- Single-filter failure: the min-5 word under positive valley rules
  passes F1 and F2 and fails F3 alone (valley 5 is not in {7, 11} mod 12),
  and is rejected jointly.
- The peer's exhibited word 1^17 2^24 (m = 41, K = 65) is rejected
  jointly: F2 fails (S / (2^65 - 3^41) is not an integer), and the F3
  product-cap path independently rejects it exactly as reviewed — by
  integer cross-multiplication, 2^65/3^41 lies below the coarse cap
  (1001/1000)^24 (which permits it) and above the refined cap
  262144/262142 (which rejects it).
- CRT negative-class identity held on every control.

## Cross-check against the WCAS scan baseline (length at most 9)

The reference gate re-ran the scan's box (all words of length at most 9
with exponents in {1,2,3,4}, both signs: 699,048 words) on prod3 and
reproduced the scan ledger's hit set exactly: 33 integral returns —
positive sign: only [2]^k giving x = 1 (k = 1..9); negative sign: [1]^k
giving x = 1, [1,2] and [2,1] and their repetitions giving x = 5 and 7,
and the seven rotations of the 17-cycle word giving
x in {17, 25, 37, 41, 55, 61, 91}. No discrepancy.

## Census-scale run (G2-core first-crossing words, lengths 1-22)

The streaming unit enumerates the census word set with exactly the
definitions of w4g2core-20261231/driver.py (non-crossing prefixes
2^{A_j} <= 3^j; final step crossing with overshoot at most 4), sharded
by length-8 root prefixes: shards 0-3 on prod3 (pid 1576798), shards 4-7
on vm1 (pid 824438), receipts in results/joint-word-gate-20261231/.
Instrument validation: the streamed per-length counts reproduce the
census merged counts (censusA-prod3-merged.json) at EVERY length, total
312,346,960 words. The word set was streamed in shards, not re-derived
from any other definition, and no census data file was modified.

Per-filter pruning (positive system; counts of words at each stage):

| length k | words | F1 sign (sign +) | F2 integral | F1 exact + F3 | joint survivors |
|---|---|---|---|---|---|
| 1 | 5 | 5 | 1 | 1 (trivial [2], x=1) | 0 nontrivial |
| 2 | 5 | 5 | 0 | 0 | 0 |
| 3 | 10 | 10 | 0 | 0 | 0 |
| 4 | 15 | 15 | 0 | 0 | 0 |
| 5 | 35 | 35 | 0 | 0 | 0 |
| 6 | 60 | 60 | 0 | 0 | 0 |
| 7 | 150 | 150 | 0 | 0 | 0 |
| 8 | 425 | 425 | 0 | 0 | 0 |
| 9 | 865 | 865 | 0 | 0 | 0 |
| 10 | 2,380 | 2,380 | 0 | 0 | 0 |
| 11 | 4,805 | 4,805 | 0 | 0 | 0 |
| 12 | 13,260 | 13,260 | 0 | 0 | 0 |
| 13 | 40,225 | 40,225 | 0 | 0 | 0 |
| 14 | 88,185 | 88,185 | 0 | 0 | 0 |
| 15 | 255,165 | 255,165 | 0 | 0 | 0 |
| 16 | 544,750 | 544,750 | 0 | 0 | 0 |
| 17 | 1,562,275 | 1,562,275 | 0 | 0 | 0 |
| 18 | 3,317,675 | 3,317,675 | 0 | 0 | 0 |
| 19 | 9,502,350 | 9,502,350 | 0 | 0 | 0 |
| 20 | 29,683,365 | 29,683,365 | 0 | 0 | 0 |
| 21 | 67,361,480 | 67,361,480 | 0 | 0 | 0 |
| 22 | 199,969,475 | 199,969,475 | 0 | 0 | 0 |
| total | 312,346,960 | 312,346,960 | 1 | 1 (trivial) | 0 nontrivial |

Negative system at census scale: every first-crossing word has
2^A > 3^k by construction, so F1 sign separation kills all
312,346,960 words for sign - before any other filter is reached. This
is the expected structural fact, not a gap: negative-system cycle words
are not first-crossing words (the min-5 word [1,2] has 2^3 < 3^2), and
the negative side of the gate is exercised by the controls and the
scan-box cross-check above.

## Verdict

Zero nontrivial joint survivors at every length 1-22 over the full
G2-core census set: the only word passing all three filters is [2] at
length 1, the trivial cycle's word, quotient exactly 1, classified
trivial. No headline candidate exists in this run.

Division of labour, answering the scan's caveat at census scale: it
persists, and sharpens. At bounded length the scan found that the
integrality test does the deciding and the CRT filter contributes
pruning and sign separation. At census scale the same holds in a
stronger form: F1's entire pruning contribution over this word set is
sign separation (it removes the negative system wholesale and fixes
the sign of the positive one; the CRT class itself excludes no
individual word, since a class exists for every word), and F2
integrality then decides everything — it alone reduces 312,346,960
words to the single trivial word. F3 was reached at scale only by that
one word, which it passes as classified; F3's independent killing power
is demonstrated on the controls (the min-5 word under positive valley
rules, and the exhibited word's refined-cap rejection), not on census
survivors, because F2 leaves it nothing else to kill.

Follow-on, recorded not dropped: the affine-filter attack lane's H2 box
sets (word lengths to 30) had not landed when this run checked
(results/affine-filter-attack-20261231/ absent from the tree), so the
gate has not yet run over those sets; when that lane's receipts land,
the same drivers take them as input unchanged (the reference gate for
the box words, the streaming unit's definitions extended past length
22). The gate is a filter over finite word sets: zero survivors over
the census set is computational evidence about those words, not a
proof of cycle exclusion in general, and the branch position is
unchanged except that the Section 16(E) joint-gate task is now
discharged at census scale.

## Addendum (same run, on landing of the affine-filter attack)

The follow-on above resolved while this lane was landing its records:
the affine-filter attack lane has now landed
(docs/AFFINE-FILTER-ATTACK-20261231.md, receipts in
results/affine-filter-attack-20261231/, and its branch addendum follows
this lane's Section 23 in the branch record). Its headline result is
consistent with this gate's verdict: the H2 box is verified to k <= 30
(767,506,930 probes), with exactly 30 integral fixed-point quotients,
all [2]^k at x = 1 — the trivial class again, and nothing else. The
joint gate over the box sets is therefore covered by that lane's
enumeration together with this lane's controls and scan-box
cross-check; no separate box run remains owed.
