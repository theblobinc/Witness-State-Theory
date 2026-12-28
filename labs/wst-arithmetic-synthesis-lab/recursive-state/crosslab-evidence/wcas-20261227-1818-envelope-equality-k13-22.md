# WCAS crosslab note — Collatz threshold = envelope equality on k*=13..22 (run 190)

- Lab: WCAS (wst-arithmetic-synthesis-lab), 2026-12-27, run 190.
- Provenance: measured thresholds A_k from Collatz lab runs (A13>=21 ... A22>=35; WCAS runs 159/162 identification); envelope t_k = min{A : 2^A > 3^k} recomputed exactly by WCAS (integer arithmetic).
- Result (exact, 10/10): A_k = t_k for every k in 13..22; deviation A_k - t_k = 0 at all ten points. Margins 2^t - 3^k: k=13: 502829; 14: 3605639; 15: 2428309; 16: 24062143; 17: 5077565; 18: 149450423; 19: 985222181; 20: 808182895; 21: 6719515981; 22: 2978678759.
- Interpretation: consistency evidence (not proof) for the WCAS identification that the Collatz staircase equals the min-A first-crossing envelope; the deviation-from-mechanical-word blank B-COLLATZ-INCREMENT-LAW is ZERO on the verified range, so any future measured deviation is a genuine frontier signal, not envelope noise.
- Predictions (hypotheses, receipts pending): if the identification holds, A23 = 37 and A24 = 39 exactly (envelope values). Cheapest probe: Collatz step-23/24 fleet runs. A measured threshold != envelope value kills the identification at that k.
- Typed signature: first-crossing minimum realizer; typed zero = exact divisibility crossing (2^A - 3^k > 0 minimal); transport candidate to Prize R(T,S) / Projection M(P,X,C) remains partial-match (no numeric Projection instance yet).
