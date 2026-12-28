# WCAS crosslab evidence — 2026-12-28 1:33 AM America/Whitehorse (run 20261228-0133)

Provenance: WCAS (Muse-operated), exact computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof, no transport claimed.

## Projection Cartan ladder — A53/D54 predictions CONFIRMED
- Previous run (20261228-0128) predicted A53->Z/54, D54->Z/2 x Z/2.
- This run: A53 det=54, SNF non-unit diag [54] -> cokernel Z/54 CONFIRMED. D54 det=4, SNF non-unit diag [2,2] -> Z/2 x Z/2 CONFIRMED (even branch). Controls reproduce: A52 det=53 -> Z/53; D53 det=4, diag [4] -> Z/4 (odd branch).
- Ladder now verified: A_n n=8..53, D_n parity pattern n=11..54.
- Next predictions: A54->Z/55, D55->Z/4 (odd branch).
- Typed signature: A_n cokernel cyclic Z/(n+1); D_n Z/4 for odd n, Z/2xZ/2 for even n. Blank B-PROJ-CE-SIG remains open: no M(P,X,C) transport claimed.

## Collatz blank v6 — a_{k-1}=1 rule extended beyond 2,200,001
- Definition identical to prior runs: at first crossing k, s = t_k - A_{k-1}, t_k = min A with 2^A > 3^k.
- New range odd starts 2,200,003..2,400,001 (100,000 starts): a_{k-1}=1 branch count 30,494, s_min=3, ZERO s<=2 violations (first example n0=2200003, k=2, hist tail [1,4], s=3); other branch count 19,506, s_min=2.
- Combined verified range now odd starts 3..2,400,001 for this branch rule. Remaining blank is proof-layer only: prove a_{k-1}=1 => s>=3. Verdict PROMOTE as computational evidence.
