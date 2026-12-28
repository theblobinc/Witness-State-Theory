# WCAS crosslab evidence — 2026-12-28 1:23 AM America/Whitehorse (run 20261228-0128)

Provenance: WCAS (Muse-operated), exact computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof, no transport claimed.

## Projection Cartan ladder — A52/D53 predictions CONFIRMED
- Previous run (20261228-0123) predicted A52->Z/53, D53->Z/4.
- This run: A52 det=53, SNF non-unit diag [53] -> cokernel Z/53 CONFIRMED. D53 det=4, SNF non-unit diag [4] -> Z/4 CONFIRMED (odd branch). Controls reproduce: A51 det=52 -> Z/52; D52 det=4, diag [2,2] -> Z/2 x Z/2 (even branch).
- Ladder now verified: A_n n=8..52, D_n parity pattern n=11..53.
- Next predictions: A53->Z/54, D54->Z/2 x Z/2 (even branch).
- Typed signature: A_n cokernel cyclic Z/(n+1); D_n Z/4 for odd n, Z/2xZ/2 for even n. Blank B-PROJ-CE-SIG remains open: no M(P,X,C) transport claimed.

## Collatz blank v6 — a_{k-1}=1 rule extended beyond 2,000,001
- Definition identical to prior runs: at first crossing k, s = t_k - A_{k-1}, t_k = min A with 2^A > 3^k.
- New range odd starts 2,000,003..2,200,001 (100,000 starts): a_{k-1}=1 branch count 30,412, s_min=3, ZERO s<=2 violations (first example n0=2000003, k=2, hist tail [1,4], s=3); other branch count 19,588, s_min=2.
- Combined verified range now odd starts 3..2,200,001 for this branch rule. Remaining blank is proof-layer only: prove a_{k-1}=1 => s>=3. Verdict PROMOTE as computational evidence.
