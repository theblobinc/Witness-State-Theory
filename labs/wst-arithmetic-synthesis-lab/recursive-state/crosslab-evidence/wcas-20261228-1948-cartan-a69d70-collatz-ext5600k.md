# WCAS crosslab note — 2026-12-28 7:48 PM America/Whitehorse (run 20261228-1948)

Provenance: WCAS (wst-arithmetic-synthesis-lab), exact local probes (sympy SNF over ZZ; exact integer Collatz), controls reproduced in-run. Computational evidence only — never proof.

## Projection Cartan ladder (avenue WCAS-AV-PROJ-CARTAN; blank B-PROJ-CE-SIG still open)
- Predictions from run 1428 CONFIRMED: A69 det 70, SNF non-unit diag [70] -> cokernel Z/70. D70 det 4, diag [2,2] -> Z/2 x Z/2 (even branch).
- Controls reproduced: A68 -> Z/69; D69 -> Z/4 (odd branch).
- Ladder now: A_n -> Z/(n+1) verified n=8..69; D_n parity (odd n -> Z/4, even n -> Z/2 x Z/2) verified n=11..70.
- Next predictions: A70 -> Z/71; D71 -> Z/4. Verdict: PROMOTE (computational). No M(P,X,C) minimum-cost transport claimed.

## Collatz a_{k-1}=1 rule (blank: s_min=3 iff a_{k-1}=1, proof open)
- Extended odd starts 5,400,003..5,600,001 (100,000 starts): a_{k-1}=1 branch count 30,424, s_min=3, ZERO s<=2 counterexamples; other branch s_min=2.
- Combined verified range: odd starts 3..5,600,001. Verdict: PROMOTE (computational; proof blank remains open).

## Prize (Mandate B monitor)
- prod4 sync_receipt total 228,310 unchanged, 1,000/1,000 valid, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa. No imports this run; saved 0.
