# Operational-calculus LEAD test — realizable non-descending prefix counts, n=703 / k=94 window

2026-12-31 (America/Whitehorse). work_id: collatz-opcalc-lead-test-20261231.
Classification: LEAD TEST outcome (exact computation). This is not a proof of
anything; it is the pass/fail result of the deciding test the lead itself
specified.

## The lead and its deciding test (verbatim from the lab's records)

Source: docs/FRONTIER-SCAN-20261230-HUGH-CONTEXT.md, Item 3 (operational
calculus), verdict LEAD (one, bounded). Its deciding test, verbatim:

"for the n=703, k=94 window (t≤1339, the largest P2 window), compute c_L =
the exact number of realizable non-descending witness prefixes of length L,
for L = 1…60, using the lab's existing prefix machinery; run Berlekamp–Massey
/ rational-reconstruction on (c_L) and test any candidate recurrence by
predicting c_61…c_70 against direct computation. PASS (recurrence predicts
10/10) → promote to a named frontier with the generating function as its
object. FAIL → record no-hit and close the item."

## Definition pinned from the records

The lab's existing prefix-counting machinery is run 489's exact DP
(goal-workspace staging489/code_irr489.py; recorded in run 489's STATE
entry, 2026-12-24): count words over the alphabet {1,2,3,4} whose EVERY
prefix is sub-threshold, i.e. with A_j = a_1+...+a_j, the exact integer
comparison 2^{A_j} <= 3^j holds at every prefix j. The frontier scan's own
mechanism paragraph identifies this sequence as the counting sequence of
realizable non-descending prefixes (it cites "the run-489 empirical growth
root ≈ 2.5694 at k=80"). The identification is sound in one direction and
is the one the records make: every sub-threshold word is realizable
(exactly one residue class modulo 2^{A_L+1}; src/realizability.py) and is
non-descending for every one of its realizers, since D_j <= P_j at every
prefix gives x_j = (P_j n + S_j)/D_j >= n. The window parameters
(n=703, k=94, t<=1339) are the lead's stated frame — the largest P2
terminal-minimum window (docs/P2_TERMINAL_MINIMUM_CUTOFF_EVAL.md); no
window-restricted prefix count is defined anywhere in the lab's records,
and none was invented here: the count tested is the run-489 sequence the
lead itself cites.

## Method

Exact DP over (k, A_k) states (run-489 code shape, alphabet {1,2,3,4},
exact integer comparison), computing c_L for L = 0..70 (c_0 = 1, the empty
word, run 489's hist[0]). Berlekamp–Massey over the rationals (exact
Fraction arithmetic): primary fit on the lead's named terms c_1..c_60;
robustness variant on c_0..c_60. Each fitted recurrence was then used to
predict c_61..c_70 term by term and compared against the directly computed
values, which the fits never see.

## Execution receipts

One driver script, run on both backend nodes in parallel via the
host_command lane (direct /usr/bin/python3 argv), never on prod4:
- prod3 (host tbi-production-3): observed exit code 0; result file
  opcalc-prod3-20261231.json on the recurrence share.
- vm1 (host vm1): observed exit code 0; result file
  opcalc-vm1-20261231.json on the recurrence share.
The two result files are byte-identical: sha256
27be56ba9b7d3391f17d49993969dd58be69c9055737e60926a24ca4da71fb3c.
Canonical counts string (c_0..c_70, comma-joined) sha256:
e91ecae6420f65c1781f791bfd91816485f9b97df5f13ee123aed631042dd9b1.
Full result JSON (counts, both connection polynomials, all predictions)
landed in the tree at data/opcalc-lead-test-20261231.json (copy of the
byte-identical node output, sha256 as above).
Machinery check: the DP reproduces all seven run-489 recorded decade
values exactly (k = 10, 20, 30, 40, 50, 60, 70 — see the table).

## Counts c_L (exact)

c_0..c_10: 1, 1, 2, 3, 7, 12, 30, 84, 171, 463, 935
c_11..c_20: 2533, 7441, 16321, 45964, 98308, 274640, 584438, 1630786,
  4889339, 11109759
c_21..c_30: 31914768, 70443468, 200287677, 608046817, 1411282477,
  4102006729, 9223754548, 26496869117, 58902112999, 168410801052
c_31..c_40: 513683922666, 1203537455287, 3518346573972, 7991065348882,
  23091630820761, 70928919668583, 168166408804949, 494822939133169,
  1135599449245964, 3300485203985602
c_41..c_50: 7478075155957574, 21614649631679737, 66453048473319807,
  157977195251775537, 465739854123358578, 1072955806051350025,
  3125961079613108571, 9659994132426806066, 23161351541581746811,
  68599618506828739795
c_51..c_60: 159195547525914480271, 465669655755780685734,
  1443187453086491952658, 3478309646377784019593, 10332769187566546049832,
  24097549062306041773820, 70687212592424414627773, 162633648092913658291377,
  474232198257260200489573, 1467511154300764318672510
c_61..c_70 (direct computation, the prediction targets):
  3531107632918494565819953, 10484153645432601053964226,
  24445974520508725826729388, 71720248189321777098603609,
  222792858430815686766903912, 539436975968501243545953567,
  1606943502211274427309221665, 3766207741899609253657846091,
  11080222659595031549955460462, 25622240809089553586032521556

## Recurrence fits and prediction test

Primary fit (Berlekamp–Massey over Q on c_1..c_60): minimal recurrence
order 30 — the largest order 60 terms can determine, i.e. no shorter
linear recurrence fits the fitting window at all. Its predictions for
c_61..c_70 are non-integer rationals (the c_61 prediction is a rational
with a ~360-digit numerator; full values in the landed JSON). Matched:
0 of 10. First failing index: c_61, the very first predicted term.
Variant fit (c_0..c_60): order 31, predictions likewise non-integer
rationals, matched 0 of 10, first failure at c_61.
Equivalently: no linear recurrence of order <= 30 over Q fits the first
61 terms of the sequence.

## Verdict

FAILS. The fitted recurrence does not predict c_61..c_70 — it does not
predict even c_61. Per the lead's own protocol this is a no-hit: the
operational-calculus lead is CLOSED. The counting sequence of realizable
non-descending (sub-threshold) prefixes shows no short linear recurrence
at this depth; the run-489 growth root (~2.5694 at k=80, still rising)
remains an empirical value, not a computed algebraic number, and no
rational generating function is evidenced. Scope note, stated plainly:
this test does not prove the generating function is irrational — a
recurrence of order > 30 is not logically excluded by 61 terms — it
establishes that the lead's specific hope (a SHORT recurrence, found by
Berlekamp–Massey on 60 terms, that extrapolates) fails at the first
predicted term. Lead test outcome only; P1/P2 are untouched by it, as
the lead itself caveated (a counting identity would not have proved
descent for any individual n either).
