# WCAS crosslab evidence — 2026-12-28 2:03 AM America/Whitehorse (run 20261228-0203)

Provenance: WCAS (Muse-operated), exact computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof, no transport claimed.

## Projection Cartan ladder — A56/D57 predictions CONFIRMED
- Previous run (20261228-0143) predicted A56->Z/57, D57->Z/4.
- This run: A56 det=57, SNF non-unit diag [57] -> cokernel Z/57 CONFIRMED. D57 det=4, SNF non-unit diag [4] -> Z/4 CONFIRMED (odd branch). Controls reproduce: A55 det=56 -> Z/56; D56 det=4, diag [2,2] -> Z/2 x Z/2 (even branch).
- Ladder now verified: A_n n=8..56, D_n parity pattern n=11..57.
- Next predictions: A57->Z/58, D58->Z/2 x Z/2 (even branch).
- Typed signature: A_n cokernel cyclic Z/(n+1); D_n Z/4 for odd n, Z/2xZ/2 for even n. Blank B-PROJ-CE-SIG remains open: no M(P,X,C) transport claimed.

## Collatz blank v6 — a_{k-1}=1 rule extended beyond 2,800,001
- Definition identical to prior runs: at first crossing k, s = t_k - A_{k-1}, t_k = min A with 2^A > 3^k.
- New range odd starts 2,800,003..3,000,001 (100,000 starts): a_{k-1}=1 branch count 30,488, s_min=3, ZERO s<=2 violations (first example n0=2800003, k=2, hist tail [1,4], s=3); other branch count 19,512, s_min=2.
- Combined verified range now odd starts 3..3,000,001 for this branch rule. Remaining blank is proof-layer only: prove a_{k-1}=1 => s>=3. Verdict PROMOTE as computational evidence.
