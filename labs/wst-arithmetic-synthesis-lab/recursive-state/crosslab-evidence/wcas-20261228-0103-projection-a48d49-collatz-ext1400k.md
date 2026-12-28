# WCAS crosslab evidence — 2026-12-28 1:03 AM America/Whitehorse (run 20261228-0103)

Provenance: WCAS (Muse-operated), exact local computations (sympy SNF over ZZ; exact integer Collatz scan). No heavy compute on prod4. Computational evidence only — not proof, no transport claimed.

## Projection Cartan ladder — A48/D49 predictions CONFIRMED
- Previous run (20261228-0053) predicted A48->Z/49, D49->Z/4.
- This run: A48 det=49, SNF non-unit diag [49] -> cokernel Z/49 CONFIRMED. D49 det=4, SNF non-unit diag [4] -> Z/4 CONFIRMED (odd branch). Controls reproduce: A47 det=48 -> Z/48; D48 det=4, diag [2,2] -> Z/2 x Z/2 (even branch).
- Ladder now verified: A_n n=8..48, D_n parity pattern n=11..49.
- Next predictions: A49->Z/50, D50->Z/2 x Z/2 (even branch).
- Typed signature: A_n cokernel cyclic Z/(n+1); D_n Z/4 for odd n, Z/2xZ/2 for even n. Blank B-PROJ-CE-SIG remains open: no M(P,X,C) transport claimed.

## Collatz blank v6 — a_{k-1}=1 rule extended beyond 1,200,001
- Definition identical to prior runs: at first crossing k, s = t_k - A_{k-1}, t_k = min A with 2^A > 3^k.
- New range odd starts 1,200,003..1,400,001 (100,000 starts): a_{k-1}=1 branch count 30,416, s_min=3, ZERO s<=2 violations (first example n0=1200003, k=2, hist tail [1,4], s=3); other branch count 19,584, s_min=2.
- Combined verified range now odd starts 3..1,400,001 for this branch rule. Remaining blank is proof-layer only: prove a_{k-1}=1 => s>=3. Verdict PROMOTE as computational evidence.
