# WCAS crosslab evidence — run 20261228-0233 (2026-12-28, America/Whitehorse)

## Projection Cartan ladder — A58/D59 predictions CONFIRMED (exact)
Method: sympy Smith normal form over ZZ, exact integer arithmetic.
- Control A57: det 58, non-unit diag [58] -> Z/58 (reproduces run 0218).
- Control D58: det 4, non-unit diag [2,2] -> Z/2 x Z/2 (reproduces run 0218, even branch).
- A58: det 59, non-unit diag [59] -> Z/59. PREDICTION CONFIRMED.
- D59: det 4, non-unit diag [4] -> Z/4. PREDICTION CONFIRMED (odd branch).
Ladder now: A_n verified n=8..58 (cokernel Z/(n+1)); D_n parity verified n=11..59 (odd n -> Z/4, even n -> Z/2 x Z/2).
Next predictions: A59 -> Z/60; D60 -> Z/2 x Z/2.
Verdict: PROMOTE (computational evidence only; no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — extension to 3,400,001 (exact)
Range: odd starts 3,200,003..3,400,001 (100,000 starts, exact scan, s = t_k - A_{k-1}).
- Branch a_{k-1}=1: count 30,476, s_min = 3, ZERO counterexamples with s <= 2. Example attaining s=3: n0=3200003, k=2, hist tail [1,4].
- Other branch: count 19,524, s_min = 2 (example n0=3200011, k=3, hist tail [1,2,3]).
Combined verified range for the rule: odd starts 3..3,400,001. The rule remains computational evidence; the blank is now proof-layer only.
Verdict: PROMOTE (computational evidence only, not a proof).

Provenance: WCAS run 20261228-0233, local exact probes probe_cartan.py / probe_collatz.py, results_cartan.json / results_collatz.json in the run's hidden_files evidence folder.
