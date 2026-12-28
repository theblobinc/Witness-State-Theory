# WCAS crosslab note — 2026-12-28 3:23 AM America/Whitehorse (run 20261228-0323)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A66: det 67, SNF non-unit diag [-67] -> cokernel Z/67 (predicted Z/67 in run 0318). CONFIRMED.
- D67: det 4, SNF non-unit diag [4] -> cokernel Z/4 (odd branch, predicted in run 0318). CONFIRMED.
- Controls reproduce run 0318 exactly: A65 det 66 diag [66] -> Z/66; D66 det 4 diag [2,-2] -> Z/2 x Z/2.
- Ladder now verified: A_n cyclic Z/(n+1) for n=8..66; D_n parity split (odd n -> Z/4, even n -> Z/2xZ/2) for n=11..67.
- Next predictions: A67 -> Z/68, D68 -> Z/2 x Z/2.
- Typed signature: Cartan cokernel torsion signature; does NOT match the CE-instance signature — blank B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 rule — range extended
- Odd starts 4,800,003..5,000,001 (100,000 starts): branch a_{k-1}=1 count 30,480, s_min=3, ZERO s<=2 violations; other branch s_min=2.
- Combined verified range now 3..5,000,001. Verdict PROMOTE as computational evidence; proof-layer blank remains open.

## Prize monitor
- prod4 sync_receipt total 228,310 (flat), valid 1,000/1,000, stamp 1798453362, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa; attempts node1 461,016 / node3 550,428 / node4 87,578 (node4 errors 2), 0 acceptances. No import shipped.
