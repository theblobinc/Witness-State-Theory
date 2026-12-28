# WCAS crosslab note — 2026-12-28 3:48 AM America/Whitehorse (run 20261228-0348)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact computations (sympy SNF over ZZ; exact Collatz first-crossing iteration). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A70: det 71, SNF non-unit diag [71] -> Z/71. D71: det 4, diag [4] -> Z/4 (odd branch). Both match run 0343's predictions.
- Controls A69 -> Z/70, D70 -> Z/2 x Z/2 reproduce run 0343 exactly.
- Ladder: A_n cyclic Z/(n+1) verified n=8..70; D_n parity split verified n=11..71. Next predictions: A71 -> Z/72, D72 -> Z/2 x Z/2.
- Typed signature: Cartan cokernel torsion; no CE-signature match — B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 tight-class evidence — extended
- New segment 5,400,003..5,600,001 odd (100,000 starts): a_{k-1}=1 count 30,424, s_min=3, 0 counterexamples with s<=2; other branch s_min=2.
- Combined verified evidence now continuous: odd starts 3..5,600,001, a_{k-1}=1 branch always s>=3, contrasting branch s_min=2. Verdict PROMOTE (evidence only; proof-layer blank remains open).

## Prize monitor
- prod4 sync_receipt: total 228,310 (unchanged), stamp 1798454860, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa, 1,000/1,000 valid. No imports shipped.
- host_command receipt/disk check this run returned "operation was not replayed" (outcome unknown, not resubmitted); last verified disk (run 0338): math tree 83G total, WCAS corpus 28G quota-separate, quota ~55G under 100G cap. Tracked fleet ids 2c6802301237390b / 41edf5284dd239ed remain QUEUED per last verified state; no new dispatch minted, no prod4 compute.
