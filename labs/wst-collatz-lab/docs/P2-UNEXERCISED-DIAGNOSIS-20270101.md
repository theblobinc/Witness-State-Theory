# P2 UNEXERCISED streak — diagnosis (2027-01-01, main-chat directed run; Hugh, Jan 1, 2027, 4:22 PM)

## Verdict

WIRING / PARAMETERISATION DEFECT in the p2struct driver pattern — case (b): the pairs are
fed outside the exercise's domain by construction. The exercise code is sound and is
genuinely invoked; the k-windows it is asked to hit cannot occur over the ranges it scans.
The 619-run UNEXERCISED streak (count at run 1604) carries no mathematical information.

## What a p2struct unit does (from the payload, e.g. p2struct1616, sha e7b7d7dc…)

- `fc(n)`: accelerated Collatz iteration from odd n, accumulating a_i = v2(3x+1), A = sum a_i,
  S via S <- 3S + 2^{A_prev}, stopping at the FIRST CROSSING: the first k with 2^A > 3^k.
  Returns (k, A, D=2^A, P=3^k, S, a_last).
- `joint(lo,hi,kmin,kmax)`: for odd n in [lo,hi), keep only n whose first-crossing k lies in
  [kmin,kmax]; for each kept n compute Rg = ((D-S) * P^{-1} mod 2D) mod 2D (lifted above 1),
  N = Rg*(D-P) - S, and record per (k, a_last) class the minimum v2(N) and its realizer n.
- A unit runs two windows: in-range joint(3, 1000000, ...) and OOS joint(1000003, 2000001, ...).
  "UNEXERCISED / empty both" means BOTH returned dicts are empty — i.e. NO scanned start had
  its first-crossing k inside either window. The exercise step is never reached for any start,
  because the k-filter upstream of it matches nothing.

## Evidence

1. The code exercises richly when the window overlaps the attainable k-support: receipts for
   p2struct900–905 (windows k19–42 over the same two ranges) are full joint tables
   (e.g. p2struct900 in-range k19–22: 50 classes, min v2(N) 32–45).
2. Recent receipts are empty by construction: p2struct1615 {"inrange_joint_k2863_2866": {},
   "oos_joint_k2859_2862": {}}; p2struct1616 {"inrange_joint_k2867_2870": {},
   "oos_joint_k2863_2866": {}} (vm1, rc 0 both).
3. SUPPORT CENSUS (decisive): a dedicated probe (p2diag, vm1, /home/tbi/collatz-p2diag/,
   probe sha 91715e89bdb3aca6d8f6d4cfa41d99cff6c155f7226cd26655b1a43ed6823018) recomputed
   fc() exactly as in the payload over EVERY odd start in both scanned ranges
   (fast v2 cross-verified identical to the payload's v2 on the first 2,000 starts):
   - in-range [3, 1000000), 499,999 starts: MAX first-crossing k = 111 (n=626331, A=176,
     a_last=3); ZERO starts with k >= 200; top ks: 111, 110, 109, 109, 105, ...
   - OOS [1000003, 2000001), 499,999 starts: MAX first-crossing k = 141 (n=1126015, A=227,
     a_last=10); ZERO starts with k >= 200; top ks: 141, 140, 135, 118, ...
   - starts with k in 2863..2870: 0 in both ranges.
   So any window with kmin > 141 is GUARANTEED empty over these ranges. The driver marched
   its windows +4 per unit (k19–22 at unit 900 to k2867–2870 at unit 1616) straight past the
   support top (~141) and never came back; every unit since has been decided before it ran.
   First-crossing k grows only slowly with n (cf. P1: k=254 first attained at n=174,456,050,331,
   run 1540) — windows near k=2870 would need starts astronomically larger than 2e6.

## Fix (landed this run)

- The +4 unbounded window march is RETIRED. Windows are anchored to the measured
  first-crossing-k support of the scanned ranges; the support is re-censused before any
  window is placed above the current measured maximum, and ranges are widened first when
  larger k is the target.
- Corrected successor launched under the line's existing identity discipline:
  p2struct1617 (vm1 pid 3675860, payload sha b0ddac80c8467b22fed6f8c9c7ab1aeb7a00d8477272e6c2af2a21b5605c3653),
  fc()/joint() code byte-identical to the line's payload, windows = top support bands:
  in-range k108–111, OOS k138–141.
- VERIFIED BY EFFECT: p2struct1617 terminal rc 0, BOTH dicts NON-EMPTY —
  in-range {"109,3": [174, 704623], "110,4": [181, 667375], "111,3": [177, 626331]};
  OOS {"140,10": [227, 1689023], "141,10": [228, 1126015]}.
  Cross-check: the joint realizers at the support tops (626331 @ k=111; 1126015 @ k=141;
  1689023 @ k=140) agree exactly with the independent census argmax values.
  Data point for the candidate-bound line: at the extremal classes the minimum v2(N) is
  174–228 — far above the v2(N) >= 6 tightness floor recorded at small k (run 804);
  the extremal tail over these ranges is not where the bound is tight.

## Going-forward rule (recorded for the watchdog)

- p2struct successors take their windows from the top of the CURRENT measured support
  (bands of 4 descending from the support max, or a support re-census when ranges change).
- A p2struct unit whose windows lie wholly above the measured support max for its ranges
  is a driver defect, not a result: do not launch it, and do not count it in any
  UNEXERCISED streak. The streak counter resets with p2struct1617 (EXERCISED).
- To survey first-crossing k in the hundreds or thousands, the n-ranges must widen by
  orders of magnitude first (that is the P1 attainment regime), with a support census
  at the new ranges before windows are set.
