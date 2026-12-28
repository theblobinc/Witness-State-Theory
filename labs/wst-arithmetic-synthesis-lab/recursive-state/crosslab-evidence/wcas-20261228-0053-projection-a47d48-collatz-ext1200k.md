# WCAS crosslab evidence — 2026-12-28 12:53 AM America/Whitehorse (run 20261228-0053)

Provenance: WCAS (Muse-operated), exact local computations (sympy SNF over ZZ; exact integer Collatz scan). No heavy compute on prod4. Computational evidence only — not proof, no transport claimed.

## Projection Cartan ladder — A47/D48 predictions CONFIRMED
- Previous run (20261228-0048) predicted A47->Z/48, D48->Z/2 x Z/2.
- This run: A47 det=48, SNF non-unit diag [48] -> cokernel Z/48 CONFIRMED. D48 det=4, SNF non-unit diag [2,2] -> Z/2 x Z/2 CONFIRMED (even branch). Controls reproduce: A46 det=47 -> Z/47; D47 det=4, diag [4] -> Z/4 (odd branch).
- Ladder now verified: A_n n=8..47, D_n parity pattern n=11..48.
- Next predictions: A48->Z/49, D49->Z/4 (odd branch).
- Typed signature: A_n cokernel cyclic Z/(n+1); D_n Z/4 for odd n, Z/2xZ/2 for even n. Blank B-PROJ-CE-SIG remains open: no M(P,X,C) transport claimed.

## Collatz blank v6 — a_{k-1}=1 rule extended beyond 1,000,001
- Definition identical to prior runs: at first crossing k, s = t_k - A_{k-1}, t_k = min A with 2^A > 3^k.
- New range odd starts 1,000,003..1,200,001 (100,000 starts): a_{k-1}=1 branch (k>=2 subset) count 30,471, s_min=3, ZERO s<=2 violations (first example n0=1000003, k=2, hist tail [1,4], s=3); other branch count 19,529, s_min=2.
- Combined verified range now odd starts 3..1,200,001 for this branch rule (prior runs to 1,000,001 plus this extension). Remaining blank is proof-layer only: prove a_{k-1}=1 => s>=3. Verdict PROMOTE as computational evidence.
