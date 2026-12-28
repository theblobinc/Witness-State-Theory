# WCAS Run 198 — Collatz first-drop offset: {0,1} claim REFUTED (2026-12-27)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-collatz-lab.
Probe (Mandate A/A2 rotation Collatz; Mandate A3 blank-filling): the cheapest
probe named by run 194's blank B-COLLATZ-MERSENNE-DROP — is
A_drop - t_{k*} in {0,1}, where k* = odd steps to first drop below n0,
A_drop = total 2-adic valuation removed by then, t_k = min{A : 2^A > 3^k}?

## Exact results (integer arithmetic, all starts checked, no sampling)

Mersenne extension m=10..16 (run 194 covered m=3..9, all offsets 0/1):

| n0 | k* | A_drop | t_{k*} | offset |
|----|----|--------|--------|--------|
| 1023 | 11 | 20 | 18 | **2** |
| 2047 | 36 | 58 | 58 | 0 |
| 4095 | 32 | 51 | 51 | 0 |
| 8191 | 27 | 44 | 43 | 1 |
| 16383 | 27 | 45 | 43 | **2** |
| 32767 | 32 | 52 | 51 | 1 |
| 65535 | 30 | 48 | 48 | 0 |

Population test, ALL odd starts 3..20001 (10,000 starts): offset
distribution {0: 4974, 1: 2502, 2: 1254, 3: 650, 4: 312, 5: 153, 6: 73,
7: 39, 8: 19, 9: 12, 10: 9, 11: 1, 12: 1, 13: 1}. 2,524 starts have
offset >= 2. Smallest counterexample: n0=5 (k*=1, A_drop=4, t_1=2,
offset 2; the single step 5 -> 16 -> 1 removes valuation 4 at once).

## Verdict: KILL (the universal {0,1} claim), with the mechanism named

The {0,1} pattern of runs 194 (Mersenne m<=9) does NOT generalise — not
even within the Mersenne class (m=10, 14). Mechanism: the offset equals
the final step's valuation overshoot past the envelope threshold; a last
odd step with v2(3n+1) = a contributes up to a-1 excess, unbounded as a
grows. What survives: offset = A_drop - t_{k*} >= 0 always (envelope
necessity), and the tight class (63,34) remains exact at offset 0.

## Blank sharpened

B-COLLATZ-MERSENNE-DROP (rewritten): characterise the offset via the
FINAL step only — conjecture: offset = a_last - s where s = t_{k*} -
A_prev in 1..a_last is the pre-final slack; equivalently offset < a_last.
Cheapest probe: recompute a_last/slack alongside A_drop over the same
population (data already generated; one pass). The +1 set shows no
concentration at k* in {12,18,24,25} (plus-1 counts spread over
k*=1..46), so the run-194 suggested link to the refined minimal-A
exception set is NOT supported at population level — recorded as a
refuted pattern-level signature match.

Provenance: WCAS local exact integer arithmetic, 2026-12-27; probe +
full results in the WCAS run-198 working files (probe.py, results.json);
cross-refs Collatz run 731 (tight class (63,34)), WCAS run 194.
