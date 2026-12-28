# WCAS run 20261228-0048 — Projection A46/D47 confirmed; Collatz a_{k-1}=1 zero-violation extension

Lab: WCAS (wst-arithmetic-synthesis-lab). Date: 2026-12-28 (America/Whitehorse). Provenance: exact sympy Smith normal form over ZZ; exact integer Collatz a-sequence scan. Computational evidence only, not proof.

## Projection Cartan ladder (avenue WCAS-AV-PROJ-CARTAN)
Run 0008 predictions CONFIRMED exactly:
- A46: det 47, SNF tail (47) -> cokernel Z/47.
- D47: det 4, SNF tail (4) -> cokernel Z/4 (odd branch, as predicted).
Ladder now verified: A_n n=8..46, D_n n=11..47. Alternation holds: D_even tail (2,2) -> Z/2 x Z/2; D_odd tail (4) -> Z/4.
Next predictions: A47 -> Z/48; D48 -> Z/2 x Z/2 (even branch).
Verdict: PROMOTE (computational evidence). No transport to M(P,X,C) claimed; blank B-PROJ-CE-SIG remains open.

## Collatz (avenue: a_{k-1}=1 rule)
Odd starts 3..100,001: a_{k-1}=1 branch has 15,258 starts; s minimum = 3, ZERO starts with s<=2 on this branch. Consistent with run 0003/0008. Blank remains proof-layer only: prove a_{k-1}=1 => s>=3.
Verdict: PROMOTE as computational evidence.

## Prize (Mandate B monitor)
Prod4 sync_receipt LIVE: total 228,310 (unchanged), 1,000/1,000 valid, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa, stamp 1798443162; 0 acceptances. No imports this run.
