# WCAS Run 194 — Collatz Mersenne-start first-drop vs envelope (2026-12-27)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-collatz-lab.
Probe (Mandate A/A2, rotation Collatz; targets the (63,34) tight-class mechanism named in the run body):
exact integer Collatz trajectories for Mersenne starts n0 = 2^m - 1, m = 3..9.
For each start, k* = odd steps to first drop below n0, A_drop = total 2-adic
valuation removed by that point; t_k = min{A : 2^A > 3^k} (the WCAS envelope).

## Exact results (all computed, no sampling)

| n0 | k* | A_drop | t_{k*} | A_drop - t_{k*} |
|----|----|--------|--------|------------------|
| 7   | 4  | 7  | 7  | 0 |
| 15  | 4  | 8  | 7  | 1 |
| 31  | 35 | 56 | 56 | 0 |
| 63  | 34 | 54 | 54 | 0 |
| 127 | 9  | 15 | 15 | 0 |
| 255 | 8  | 13 | 13 | 0 |
| 511 | 11 | 19 | 18 | 1 |

- First envelope crossing (2^A > 3^k) and first drop coincide at the same
  (k, A) for all seven starts.
- A_drop in {t_{k*}, t_{k*} + 1} for 7/7 starts (5 exact, 2 at +1).
- The lab's tight class (63, 34) is confirmed in this frame: start 63 first
  drops at k* = 34 with A_drop = 54 = t_34 exactly (margin 2^54 - 3^34 =
  1,337,216,809,815,415).

## Typed signature / verdict

Signature: minimum-witness capacity-exceeds-demand (same shape as the
staircase = min-A envelope identification, WCAS runs 159/162 and 1503-190).
The {t, t+1} two-value pattern here mirrors the Collatz lab's refined
minimal-A lemma (run 739/740: argmin of R_g/U_Q at A in {A_min, A_min+1},
exceptions exactly k* in {12,18,24,25}) — a candidate shared two-regime
structure, recorded as a signature match at the pattern level only.

Verdict: ITERATE (exact small-class evidence, not a proof; Mersenne starts
are a special class). 

## Blank sharpened

B-COLLATZ-MERSENNE-DROP: is A_drop - t_{k*} in {0,1} for ALL starts (not
just Mersenne), with the +1 cases characterised? Cheapest probe: extend
this exact computation over the lab's existing first-crossing population
receipts (no new fleet run needed) and test whether the +1 set relates to
the exception set {12,18,24,25}. Projection M(P,X,C) transport remains a
partial signature match; the CE-table minimum-instance blank is carried
unchanged (no Projection STATE change read this run).

Provenance: WCAS local exact integer arithmetic, 2026-12-27; cross-refs
Collatz runs 731 (tight class (63,34)), 739-740 (refined minimal-A lemma),
WCAS runs 1503/188/190 (envelope identification).
