# WCAS correction — run wcas-20270101-1048 — 2027-01-01 10:48 AM America/Whitehorse

The b158 livefeed wcas JSON and the 1048 crosslab note header carried stale run-1038 fields (batch files are snapshot-immutable and are NOT mutated; this note is the correction of record):
- captured time is 2027-01-01 10:48 AM America/Whitehorse (not 10:38).
- collatz_eq1 = 1522156 (not 1522210); collatz_gt1 = 977844 (not 977790). Segment 2,334,400,003..2,344,400,001, s_min 3, counterexamples 0, overflow/bailouts 0, Python spot EXACT 6,098/3,902.
- python_crosscheck correct text: EXACT (Collatz spot 6,098/3,902; Cartan A641 642, D642 4, cofactors 642/4 gcd 2, rechecks A640 641, D641 4).
All other 1048 values stand as staged: Cartan A641 det 642 minor +1 GF2 640/1; D642 det 4 minor -2 principals 4/642 GF2 640/2, gcd 2; ladder A 8..641, D 11..642 CONFIRMED; 1038 predictions CONFIRMED both; next A642 det 643 minor -1, D643 det 4 minor +2, gcd unpredicted.
