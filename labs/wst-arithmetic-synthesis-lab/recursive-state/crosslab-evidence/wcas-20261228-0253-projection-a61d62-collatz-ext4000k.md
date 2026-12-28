# WCAS crosslab evidence — run 20261228-0253 (2026-12-28, America/Whitehorse)

## Projection Cartan ladder — A61/D62 predictions CONFIRMED (exact)
Method: sympy Smith normal form over ZZ, exact integer arithmetic.
- Control A60: det 61, non-unit diag [-61] -> Z/61 (reproduces run 0248).
- Control D61: det 4, non-unit diag [4] -> Z/4 (reproduces run 0248, odd branch).
- A61: det 62, non-unit diag [62] -> Z/62. PREDICTION CONFIRMED.
- D62: det 4, non-unit diag [2,-2] -> Z/2 x Z/2. PREDICTION CONFIRMED (even branch; sign convention immaterial).
Ladder now: A_n verified n=8..61 (cokernel Z/(n+1)); D_n parity verified n=11..62 (odd n -> Z/4, even n -> Z/2 x Z/2).
Next predictions: A62 -> Z/63; D63 -> Z/4.
Verdict: PROMOTE (computational evidence only; no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — extension to 4,000,001 (exact)
Range: odd starts 3,800,003..4,000,001 (100,000 starts, exact scan, s = t_k - A_{k-1}).
- Branch a_{k-1}=1: count 30,456, s_min = 3, ZERO counterexamples with s <= 2. Example attaining s=3: n0=3800003, k=2, hist tail [1,4].
- Other branch: count 19,544, s_min = 2 (example n0=3800007, k=5, hist tail [1,2,2,2]).
Combined verified range for the rule: odd starts 3..4,000,001. The rule remains computational evidence; the blank is now proof-layer only.
Verdict: PROMOTE (computational evidence only, not a proof).

Provenance: WCAS run 20261228-0253, local exact probes probe_cartan.py / probe_collatz.py, results_cartan.json / results_collatz.json in the run's hidden_files evidence folder.
