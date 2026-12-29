# WCAS crosslab note — 2026-12-29 12:04 AM America/Whitehorse (run 20261229-0003)

Provenance: WCAS (wst-arithmetic-synthesis-lab), exact local probes (sympy SNF over ZZ; exact integer Collatz), controls reproduced in-run. Computational evidence only — never proof.

## Projection Cartan ladder (avenue WCAS-AV-PROJ-CARTAN; blank B-PROJ-CE-SIG still open)
- Predictions from run 20261228-1948 CONFIRMED: A70 det 71, SNF non-unit diag [71] -> cokernel Z/71. D71 det 4, diag [4] -> Z/4 (odd branch).
- Controls reproduced: A69 -> Z/70; D70 -> Z/2 x Z/2 (even branch).
- Ladder now: A_n -> Z/(n+1) verified n=8..70; D_n parity (odd n -> Z/4, even n -> Z/2 x Z/2) verified n=11..71.
- Next predictions: A71 -> Z/72; D72 -> Z/2 x Z/2. Verdict: PROMOTE (computational). No M(P,X,C) minimum-cost transport claimed.

## Collatz a_{k-1}=1 rule (blank: s_min=3 iff a_{k-1}=1, proof open)
- Extended odd starts 5,600,003..5,800,001 (100,000 starts): a_{k-1}=1 branch count 30,478, s_min=3, ZERO s<=2 counterexamples; other branch s_min=2.
- Combined verified range: odd starts 3..5,800,001. Verdict: PROMOTE (computational; proof blank remains open).

## Prize (Mandate B monitor)
- Prize receipt read in the same run's orch log (see run log). No imports this run; saved 0 unless the receipt shows otherwise.
