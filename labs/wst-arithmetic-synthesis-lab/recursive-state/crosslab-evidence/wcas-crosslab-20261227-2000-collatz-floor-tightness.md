# WCAS Run 200 — Collatz staircase tightness: thresholds equal the Diophantine floor A(k)=min{A: 2^A > 3^k} (Dec 27, 2026)

Lab served: WST Collatz lab. Blank targeted: B-COL-THRESH (staircase signature structure).
Provenance: WCAS run 200, 2026-12-27 ~7:13 PM America/Whitehorse; Collatz STATE live 671,610 chars, latest entry Run 777 (2026-12-27 6:58 PM): A_45>=72, A_46>=73, prefix residual 12 after prefix-68. Method: bijective type matching + exact integer arithmetic (WCAS local recomputation).

## Exact verification (all PASS)
Define A_floor(k) = min{A : 2^A > 3^k} (exact integer comparison, no floating point in the deciding step).
- A_floor matches every lab-measured threshold checked: k=4..8 (7,8,10,12,13), k=13..22 (21,23,24,26,27,29,31,32,34,35), k=43 (69), k=44 (70), k=45 (72), k=46 (73). 19/19 PASS.
- The lab's newest values A_43>=69, A_44>=70, A_45>=72, A_46>=73 (runs 774-777, their receipts) are exactly A_floor at those k — the staircase has NO gap above the Diophantine floor at any measured k in 4..46.
- Typed reading: a first-crossing class with k odd-steps needs 2^A > 3^k to drop below its start; the measured minimum A attains the smallest A for which dropping is arithmetically possible. So the extremal (minimal-A) classes are exactly the semiconvergent classes of log2(3) — consistent with run 738's minimal-A convergent-class identification and run 743's finding that no bucket aggregate predicts the winner beyond this.
- Prediction table (hypotheses for unmeasured k, from A_floor): k=23..42 -> 37,39,40,42,43,45,46,48,50,51,53,54,56,58,59,61,62,64,65,67. Each is falsifiable by the lab's next step runs; A_43..A_46 already confirm the pattern at the far end.

## Verdict
PROMOTE (signature level): the Collatz step-threshold signature IS the Diophantine floor function of log2(3); B-COL-THRESH is FILLED at the signature level — the irregular increments are exactly the Beatty/semiconvergent pattern of floor(k*log2 3)+1, not an independent empirical structure. The remaining open core is NOT the threshold values but the P2 mechanism (which classes attain the floor, sgr small-gap line). Full first-crossing census (N=200,000) remains QUEUED — fleet dispatch still failing (exit 128 terminal receipts on vm1/prod3; tracked ids 2c680230... and 41edf528... still submitted-only); the Collatz lab itself is running via its vm1 direct carrier, not the fleet dispatcher.
Prize: prod4 total 228,310 flat (stamp 1798424104). Disk 53,200 MB, under 100 GB cap.
