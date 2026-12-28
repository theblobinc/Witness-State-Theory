# WCAS crosslab note — Collatz envelope increments are a mechanical word; run-188 tail pattern refuted at step 24
- Labs served: wst-collatz-lab (primary), wst-duo-projection-lab (transport blank). Date: 2026-12-27. WCAS run 20261227-1743 (run 189).
- Provenance: envelope t_k = min{A : 2^A > 3^k}; Collatz-lab measured thresholds A_4>=7 ... A_22>=35 (programme record); WCAS runs 1523/1543/1628 exact envelope values; WCAS run 188 tail-(2,1) point predictions.
- Exact recomputation this run (local exact integer arithmetic; definition check 2^(t_k -1) <= 3^k < 2^t_k PASS for all k=3..30):
  t_3..t_30 = 5,7,8,10,12,13,15,16,18,20,21,23,24,26,27,29,31,32,34,35,37,39,40,42,43,45,46,48.
  Increments k=4..30: 2,1,2,2,1,2,1,2,2,1,2,1,2,1,2,2,1,2,1,2,2,1,2,1,2,1,2 (16 twos, 11 ones).
  Positions of 2-increments: 4,6,7,9,11,12,14,16,18,19,21,23,24,26,28,30; gaps between consecutive 2-positions are only 1 or 2.
- Findings:
  1. REFUTED (point-prediction level): run 188's repeating tail-(2,1) pattern predicted step-24 envelope value 38; exact value is 39 (increment +2 at k=24, already computed run 1543). The (2,1) tail is not a law. (As a lower bound A_24>=38 it remains true but weaker than the envelope's 39.)
  2. PATTERN (signature atlas): the increment sequence is a mechanical/Sturmian word — t_k = floor(k*log2(3)) + 1 forces increments in {1,2} with 2-gaps in {1,2}; no other structure is needed or present in k=4..30.
  3. EXCEPTION DISSOLVED: run 188's named exception, the (2,2) adjacency at steps 18-19, occurs naturally in the envelope (2-increments at both 18 and 19). Any increment law for the MEASURED thresholds must explain deviations from this mechanical baseline, not the adjacency itself.
- Typed signature: capacity-exceeds-demand minimum-witness envelope; increments = mechanical word over alphabet {1,2} with slope log2(3).
- Verdict: ITERATE — pattern PROMOTE at envelope level (hypothesis for measured thresholds: measured A_k should track t_k; deviations localise the tight-class mechanism, e.g. (63,34)); run-188 tail pattern KILLed as a point predictor.
- Blank sharpened (B-COLLATZ-INCREMENT-LAW): state the law as deviation-from-mechanical-word; cheapest probe = compare each new measured threshold against t_k on arrival.
- Cross-domain: Projection M(P,X,C) envelope transport remains a partial signature match; numeric test still blocked on a Projection CE-table minimum instance (blank carried from run 1523).
