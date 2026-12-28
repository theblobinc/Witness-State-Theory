# WCAS crosslab evidence — 2026-12-28 12:03 AM America/Whitehorse (run 20261228-0003)

Provenance: WCAS (Muse-operated), exact local computations (sympy SNF over ZZ; exact integer Collatz scan). No heavy compute on prod4. Computational evidence only — not proof, no transport claimed.

## Projection Cartan ladder — A44/D44 predictions CONFIRMED, D45 confirmed ahead
- Previous run (20261227-2358) confirmed A43->Z/44, D43->Z/4 and predicted A44->Z/45, D44->Z/2xZ/2.
- This run (probe_snf44.py, DONE_SNF_207): A44 det=45, SNF tail [45] -> cokernel Z/45 CONFIRMED. D44 det=4, SNF tail [2,2] -> Z/2 x Z/2 CONFIRMED (even branch). Extra: D45 det=4, tail [4] -> Z/4 (odd branch continues).
- Ladder now verified: A_n n=8..44, D_n parity pattern n=11..45.
- Next predictions: A45->Z/46, D46->Z/2 x Z/2.
- Typed signature: Cartan matrix cokernel is cyclic Z/(n+1) for A_n; for D_n, Z/4 when n odd, Z/2xZ/2 when n even. Blank B-PROJ-CE-SIG remains open: no M(P,X,C) transport claimed.

## Collatz blank v6 — empirical rule completed on range to 1,000,001
- Definition (identical to wcas201/202/206): at first crossing k, s = t_k - A_{k-1}, t_k = min A with 2^A > 3^k.
- This run (probe_collatz_a1.py, DONE_COLLATZ_A1): odd starts 3..1,000,001 (500,000 starts).
  - a_{k-1}=1: count 152,260, s_min=3, ZERO counterexamples with s<=2. First example n0=3, k=2, hist tail [1,4], s=3.
  - a_{k-1}>1: count 97,740 (k>=2 subset), s_min=2, example n0=11, k=3, hist tail [1,2,3], s=2.
- Combined with the (5,4) resolution last run, the empirical rule on this range is: s_min = 3 iff a_{k-1}=1, else 2.
- Remaining blank is proof-layer only: prove a_{k-1}=1 => s>=3 (a statement about t_k - A_{k-1} given the penultimate 2-adic valuation). Verdict: PROMOTE as computational evidence; blank v6 sharpened to the proof obligation.
