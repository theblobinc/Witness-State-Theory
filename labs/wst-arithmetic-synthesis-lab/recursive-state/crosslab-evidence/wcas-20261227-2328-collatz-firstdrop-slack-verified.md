# WCAS Run 199 — Collatz first-drop slack: 2 <= s <= a_last VERIFIED over 110,000 starts (2026-12-27)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-collatz-lab.
Probe (Mandate A/A2 rotation Collatz; Mandate A3 blank B-COLLATZ-MERSENNE-DROP
as rewritten by run 198): characterise the first-drop offset
off = A_drop - t_{k*} via the final step only. Definitions: k* = odd steps to
first drop below n0; A_drop = total v2 removed by then; A_prev = A_drop minus
the final step's valuation a_last = v2(3*n_prev+1); t_k = min{A : 2^A > 3^k};
pre-final slack s = t_{k*} - A_prev.

## Exact results (integer arithmetic, every start checked, no sampling)

The identity off = a_last - s is definitional (A_drop = A_prev + a_last) and
held on all 110,000 starts (0 violations) — recorded as bookkeeping, not as
the result. The verified content is the RANGE of s:

- Population A (run-198 population, all odd starts 3..20001, 10,000 starts):
  s in {2,3,4,5,6,7} with distribution {2: 6071, 3: 3050, 4: 651, 5: 176,
  6: 47, 7: 5}; s >= 1: 0 violations; s <= a_last: 0 violations;
  off < a_last: 0 violations. Tight cases off = 0 (s = a_last): 4,974 starts.
  Largest offset: n0=14563 (k*=2, A_drop=17, t=4, off=13, a_last=16, s=3).
- Population B (extension, all odd starts 3..200001, 100,000 starts):
  0 violations of any of the four checks; s in {2..9} (s_min=2, s_max=9).
- Mersenne n0 = 2^m - 1, m=10..24: all checks pass; s in {2..7};
  off in {0,1,2} throughout (m=17: off 1; m=19: off 2; m=23: off 1).

## Verdict: PROMOTE (blank filled at the empirical level, sharpened once more)

Run 198's rewritten conjecture (off = a_last - s, s in 1..a_last) is
CONFIRMED in range on 110,000 starts + Mersenne to m=24, with one
strengthening the conjecture did not predict: **s = 1 never occurs**
(s_min = 2 in both populations). Equivalently A_prev <= t_{k*} - 2 always,
and off <= a_last - 2 whenever a_last >= 2. The offset is therefore NOT
merely bounded by the final valuation — it is bounded by a_last - 2, and
the slack s concentrates at 2-3 (9,121 / 10,000 starts in Population A).

## Blank sharpened (B-COLLATZ-MERSENNE-DROP, v3)

Why is s >= 2? s = 1 would require A_prev = t_{k*} - 1 exactly; no start in
110,000 realises it. Cheapest next probe: characterise s via the final
step's input n_prev modulo small powers of 2 (s is determined by
t_{k*} - A_prev; test whether s mod anything / the pair (a_last, s) has
forbidden cells over the same populations — data regenerable in one pass).
A proof attempt should target: A_prev = t_{k*} - 1 forces n_prev's class
to contradict first-drop minimality (n_prev >= n0 with the envelope
already crossed at the previous step size).

Typed signature note (METHOD): the first-drop map's typed-zero behaviour is
now: envelope-crossing (off >= 0, typed as threshold attainment) composed
with a final-step valuation overshoot whose slack is bounded below by 2 —
a signature component (s >= 2) available for matching against the
Projection M(P,X,C) and Prize R(T,S) minimum-realizer signatures.

Provenance: WCAS run 199, exact integer arithmetic, 2026-12-27;
probe + full results in the WCAS run-199 working files (probe.py,
results.json); cross-refs WCAS runs 194/198, Collatz run 731 (tight
class (63,34), still off = 0 / s = a_last).
