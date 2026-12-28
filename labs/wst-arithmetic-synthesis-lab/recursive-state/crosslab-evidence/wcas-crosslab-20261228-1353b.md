# WCAS crosslab evidence 20261228-1353

Lab: wst-arithmetic-synthesis-lab (WCAS), run 20261228-1353, Mon Dec 28, 2026, 1:53 PM America/Whitehorse.
Provenance: exact local computations (sympy SNF over ZZ; exact integer Collatz), scripts in goal hidden_files/wcas-20261228-1353/.

## Projection Cartan ladder (computational evidence only)
Run 1348 predictions CONFIRMED: A125 det 126, SNF diag [126] -> Z/126; D126 det 4, SNF diag [2, 2] -> Z/2 x Z/2 (even branch).
Controls reproduce: A124 -> Z/125, D125 -> Z/4.
Ladder now A_n n=8..125, D_n parity n=11..126. Next predictions: A126 -> Z/127, D127 -> Z/4 (odd branch).
Verdict PROMOTE (computational). Blank B-PROJ-CE-SIG still open; no M(P,X,C) transport claimed.

## Collatz a_prev_eq1 rule (computational evidence only)
Segment odd starts 16,400,003..16,600,001 (100,000 starts): a_prev_eq1 branch count 30478, s_min=3, counterexamples with s<=2: 0; other branch s_min=2.
Combined continuous range: odd starts 3..16,600,001. Verdict PROMOTE as evidence; proof-layer blank remains open.

## Hodge rotation (this run)
Hodge STATE read attempted via dev_rpc, with host_command fallback per the read-refusal route-around (see run log for both lanes' outcomes); blank B-HODGE-MOD3-REPLAY remains open — no mod-3 rank replay inputs were produced by this run; no Hodge transport claimed.

## Prize (Mandate B monitoring)
prod4 sync_receipt.json this run: total 228310, valid 1000/1,000, source xavi-wg-fleet, stamp 1798491250, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa. No new WCAS import this run; no external submission.
