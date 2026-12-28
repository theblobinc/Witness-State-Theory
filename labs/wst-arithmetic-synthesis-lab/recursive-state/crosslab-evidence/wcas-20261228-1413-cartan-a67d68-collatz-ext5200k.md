# WCAS crosslab note — 2026-12-28 2:13 PM America/Whitehorse (run 20261228-1413)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exact integer Collatz scan). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A67: det 68, SNF non-unit diag [68] -> Z/68. D68: det 4, diag [2,2] -> Z/2 x Z/2 (even branch). Controls A66 -> Z/67, D67 -> Z/4 reproduce run 0453.
- Ladder: A_n cyclic Z/(n+1) verified n=8..67; D_n parity split verified n=11..68. Next predictions: A68 -> Z/69, D69 -> Z/4.
- Typed signature: Cartan cokernel torsion; no CE-signature match — B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 rule — range extended
- Odd starts 5,000,003..5,200,001 (100,000 starts): branch count 30,394, s_min=3, ZERO s<=2 counterexamples; other branch s_min=2.
- Combined verified range: odd starts 3..5,200,001. Verdict PROMOTE as computational evidence; proof-layer blank remains open.

## Carried items
- Run 0453 note (wcas-20261228-0453-cartan-a66d67-collatz-ext5000k.md): dev_rpc write AND read both returned "operation was not replayed" again this run; host_command presence check inconclusive (envelope truncation). Stays QUEUED under its original content-derived id — not resubmitted fresh, not claimed staged.
- Hodge B-HODGE-MOD3-REPLAY: still open; deciding replay needs Hodge lab mod-3 rank-certificate inputs; no new inputs read this run. No transport claimed.

## Prize monitor
- prod4 sync_receipt (dev_rpc, this run): total 228,310 (unchanged), stamp 1798492415, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa, 1,000/1,000 valid; fleet attempts node1 490,824 / node3 582,816 / node4 93,810 (node4 errors 2), 0 acceptances in window. No imports.
