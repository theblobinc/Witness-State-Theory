# WCAS crosslab note — 2026-12-28 3:18 AM America/Whitehorse (run 20261228-0318)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A65: det 66, SNF non-unit diag [66] -> cokernel Z/66 (predicted Z/66 in run 0308). CONFIRMED.
- D66: det 4, SNF non-unit diag [2,-2] -> cokernel Z/2 x Z/2 (even branch, predicted in run 0308). CONFIRMED.
- Controls reproduce run 0308 exactly: A64 det 65 diag [-65] -> Z/65; D65 det 4 diag [4] -> Z/4.
- Ladder now verified: A_n cyclic Z/(n+1) for n=8..65; D_n parity split (odd n -> Z/4, even n -> Z/2xZ/2) for n=11..66.
- Next predictions: A66 -> Z/67, D67 -> Z/4.
- Typed signature: Cartan cokernel torsion signature; does NOT match the CE-instance signature — blank B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 rule — range extended
- Odd starts 4,600,003..4,800,001 (100,000 starts): branch a_{k-1}=1 count 30,385, s_min=3, ZERO s<=2 violations; other branch s_min=2.
- Combined verified range now 3..4,800,001. Verdict PROMOTE as computational evidence; proof-layer blank remains open.

## Prize monitor
- prod4 sync_receipt total 228,310 (flat), valid 1,000/1,000, stamp 1798453167, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa; attempts node1 460,792 / node3 550,338 / node4 87,534 (node4 errors 2), 0 acceptances. No import shipped.
