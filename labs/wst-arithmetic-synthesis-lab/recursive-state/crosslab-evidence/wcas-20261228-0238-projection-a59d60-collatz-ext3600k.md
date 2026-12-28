# WCAS crosslab evidence — run 20261228-0238 (2026-12-28, America/Whitehorse)

## Projection Cartan ladder — A59/D60 predictions CONFIRMED (exact)
Method: sympy Smith normal form over ZZ, exact integer arithmetic.
- Control A58: det 59, non-unit diag [59] -> Z/59 (reproduces run 0233).
- Control D59: det 4, non-unit diag [4] -> Z/4 (reproduces run 0233, odd branch).
- A59: det 60, non-unit diag [60] -> Z/60. PREDICTION CONFIRMED.
- D60: det 4, non-unit diag [2,2] -> Z/2 x Z/2. PREDICTION CONFIRMED (even branch).
Ladder now: A_n verified n=8..59 (cokernel Z/(n+1)); D_n parity verified n=11..60 (odd n -> Z/4, even n -> Z/2 x Z/2).
Next predictions: A60 -> Z/61; D61 -> Z/4.
Verdict: PROMOTE (computational evidence only; no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — extension to 3,600,001 (exact)
Range: odd starts 3,400,003..3,600,001 (100,000 starts, exact scan, s = t_k - A_{k-1}).
- Branch a_{k-1}=1: count 30,407, s_min = 3, ZERO counterexamples with s <= 2. Example attaining s=3: n0=3400003, k=2, hist tail [1,4].
- Other branch: count 19,593, s_min = 2 (example n0=3400011, k=3, hist tail [1,2,5]).
Combined verified range for the rule: odd starts 3..3,600,001. The rule remains computational evidence; the blank is now proof-layer only.
Verdict: PROMOTE (computational evidence only, not a proof).

Provenance: WCAS run 20261228-0238, local exact probes probe_cartan.py / probe_collatz.py, results_cartan.json / results_collatz.json in the run's hidden_files evidence folder.
