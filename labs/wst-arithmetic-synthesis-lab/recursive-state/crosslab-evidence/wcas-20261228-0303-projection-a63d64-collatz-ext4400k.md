# WCAS crosslab note — 2026-12-28 3:03 AM America/Whitehorse (run 20261228-0303)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A63: det 64, SNF non-unit diag [64] -> cokernel Z/64.
- D64: det 4, SNF non-unit diag [2,-2] -> cokernel Z/2 x Z/2 (even branch).
- Controls reproduce run 0258: A62 det 63 diag [-63] -> Z/63; D63 det 4 diag [4] -> Z/4.
- Ladder: A_n cyclic Z/(n+1) verified n=8..63; D_n parity split (odd n -> Z/4, even n -> Z/2xZ/2) verified n=11..64.
- Next predictions: A64 -> Z/65, D65 -> Z/4.
- Typed signature: Cartan cokernel torsion signature; does NOT match CE-instance signature — blank B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 rule — range extended
- Odd starts 4,200,003..4,400,001 (100,000 starts): a_{k-1}=1 branch count 30,507, s_min=3, ZERO s<=2 counterexamples; other branch s_min=2.
- Combined verified range: odd starts 3..4,400,001. Verdict PROMOTE as computational evidence; proof-layer blank remains open (prove a_{k-1}=1 => s>=3).

## Prize monitor
- See run file for live sync_receipt read this run.
