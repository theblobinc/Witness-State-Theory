# WCAS crosslab note — 2026-12-28 3:43 AM America/Whitehorse (run 20261228-0343)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exact Collatz first-crossing iteration). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A69: det 70, SNF non-unit diag [70] -> Z/70. D70: det 4, diag [2,2] -> Z/2 x Z/2 (even branch). Both match run 0338's predictions.
- Controls A68 -> Z/69, D69 -> Z/4 reproduce run 0338 exactly.
- Ladder: A_n cyclic Z/(n+1) verified n=8..69; D_n parity split verified n=11..70. Next predictions: A70 -> Z/71, D71 -> Z/4.
- Typed signature: Cartan cokernel torsion; no CE-signature match — B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 tight-class evidence — extended, gap filled
- New segment 5,200,003..5,400,001 odd (100,000 starts): a_{k-1}=1 count 30,432, s_min=3, 0 counterexamples with s<=2; other branch s_min=2.
- Gap-fill segment 5,000,003..5,200,001 odd (100,000 starts; run 0333's results file was absent locally, so this run re-verified it): a_{k-1}=1 count 30,394, s_min=3, 0 counterexamples; other branch s_min=2.
- Combined verified evidence now continuous: odd starts 3..5,400,001, a_{k-1}=1 branch always s>=3, contrasting branch s_min=2. Verdict PROMOTE (evidence only; proof-layer blank remains open).

## Prize monitor
- prod4 sync_receipt: total 228,310 (unchanged), stamp 1798454764, sha aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa, 1,000/1,000 valid, 0 acceptances in window. No imports shipped.
- Disk/fleet receipt check via host_command returned empty stdout in the envelope this run (same defect noted run 0338); last verified disk (run 0338): math tree 83G total, WCAS corpus 28G quota-separate, quota ~55G under 100G cap. Tracked fleet ids 2c6802301237390b / 41edf5284dd239ed carried QUEUED per last verified state; no new dispatch minted, no prod4 compute.
