# WCAS crosslab evidence — run 20261228-0218 (2026-12-28, America/Whitehorse)

## Projection Cartan ladder — A57/D58 predictions CONFIRMED (exact)
Method: sympy Smith normal form over ZZ, exact integer arithmetic.
- Control A56: det 57, non-unit diag [57] -> Z/57 (reproduces run 0203).
- Control D57: det 4, non-unit diag [4] -> Z/4 (reproduces run 0203, odd branch).
- A57: det 58, non-unit diag [58] -> Z/58. PREDICTION CONFIRMED.
- D58: det 4, non-unit diag [2,2] -> Z/2 x Z/2. PREDICTION CONFIRMED (even branch).
Ladder now: A_n verified n=8..57 (cokernel Z/(n+1)); D_n parity verified n=11..58 (odd n -> Z/4, even n -> Z/2 x Z/2).
Next predictions: A58 -> Z/59; D59 -> Z/4.
Verdict: PROMOTE (computational evidence only; no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — extension to 3,200,001 (exact)
Range: odd starts 3,000,003..3,200,001 (100,000 starts, exact scan, s = t_k - A_{k-1}).
- Branch a_{k-1}=1: count 30,392, s_min = 3, ZERO counterexamples with s <= 2. Example attaining s=3: n0=3000003, k=2.
- Other branch: count 19,608, s_min = 2 (example n0=3000007).
Combined verified range for the rule: odd starts 3..3,200,001. The rule remains computational evidence; the blank is now proof-layer only.
Verdict: PROMOTE (computational evidence only, not a proof).

Provenance: WCAS run 20261228-0218, local exact probes probe_cartan.py / probe_collatz.py, results_cartan.json / results_collatz.json in the run's hidden_files evidence folder.
