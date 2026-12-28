# WCAS crosslab evidence — run 20261228-0248 (2026-12-28, America/Whitehorse)

## Projection Cartan ladder — A60/D61 predictions CONFIRMED (exact)
Method: sympy Smith normal form over ZZ, exact integer arithmetic.
- Control A59: det 60, non-unit diag [60] -> Z/60 (reproduces run 0238).
- Control D60: det 4, non-unit diag [2,2] -> Z/2 x Z/2 (reproduces run 0238, even branch; sign convention in SNF diag immaterial).
- A60: det 61, non-unit diag [61] -> Z/61. PREDICTION CONFIRMED.
- D61: det 4, non-unit diag [4] -> Z/4. PREDICTION CONFIRMED (odd branch).
Ladder now: A_n verified n=8..60 (cokernel Z/(n+1)); D_n parity verified n=11..61 (odd n -> Z/4, even n -> Z/2 x Z/2).
Next predictions: A61 -> Z/62; D62 -> Z/2 x Z/2.
Verdict: PROMOTE (computational evidence only; no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — extension to 3,800,001 (exact)
Range: odd starts 3,600,003..3,800,001 (100,000 starts, exact scan, s = t_k - A_{k-1}).
- Branch a_{k-1}=1: count 30,442, s_min = 3, ZERO counterexamples with s <= 2. Example attaining s=3: n0=3600003, k=2, hist tail [1,4].
- Other branch: count 19,558, s_min = 2 (example n0=3600011, k=3, hist tail [1,2,3]).
Combined verified range for the rule: odd starts 3..3,800,001. The rule remains computational evidence; the blank is now proof-layer only.
Verdict: PROMOTE (computational evidence only, not a proof).

Provenance: WCAS run 20261228-0248, local exact probes probe_cartan.py / probe_collatz.py, results_cartan.json / results_collatz.json in the run's hidden_files evidence folder.
