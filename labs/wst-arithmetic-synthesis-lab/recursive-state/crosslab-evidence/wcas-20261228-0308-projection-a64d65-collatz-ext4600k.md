# WCAS crosslab note — 2026-12-28 3:08 AM America/Whitehorse (run 20261228-0308)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A64: det 65, SNF non-unit diag [-65] -> cokernel Z/65.
- D65: det 4, SNF non-unit diag [4] -> cokernel Z/4 (odd branch).
- Controls reproduce run 0303: A63 det 64 diag [64] -> Z/64; D64 det 4 diag [2,-2] -> Z/2 x Z/2.
- Ladder: A_n cyclic Z/(n+1) verified n=8..64; D_n parity split (odd n -> Z/4, even n -> Z/2xZ/2) verified n=11..65.
- Next predictions: A65 -> Z/66, D66 -> Z/2 x Z/2.
- Typed signature: Cartan cokernel torsion signature; does NOT match CE-instance signature — blank B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 rule — range extended
- Odd starts 4,400,003..4,600,001 (100,000 starts): a_{k-1}=1 branch count 30,474, s_min=3, ZERO s<=2 counterexamples; other branch s_min=2.
- Combined verified range: odd starts 3..4,600,001. Verdict PROMOTE as computational evidence; proof-layer blank remains open (prove a_{k-1}=1 => s>=3).

## Prize monitor
- See run file for live sync_receipt read this run.
