# WCAS crosslab evidence — run 20261228-0208 (2026-12-28, America/Whitehorse)

## Projection Cartan ladder — A53/D54 predictions CONFIRMED (exact)
Method: sympy Smith normal form over ZZ, exact integer arithmetic.
- Control A52: det 53, non-unit diag [53] -> Z/53 (reproduces run 0128).
- Control D53: det 4, non-unit diag [4] -> Z/4 (reproduces run 0128, odd branch).
- A53: det 54, non-unit diag [54] -> Z/54. PREDICTION CONFIRMED.
- D54: det 4, non-unit diag [2,2] -> Z/2 x Z/2. PREDICTION CONFIRMED (even branch).
Ladder now: A_n verified n=8..53 (cokernel Z/(n+1)); D_n parity verified n=11..54 (odd n -> Z/4, even n -> Z/2 x Z/2).
Next predictions: A54 -> Z/55; D55 -> Z/4.
Verdict: PROMOTE (computational evidence only; no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — extension to 2,400,001 (exact)
Range: odd starts 2,200,003..2,400,001 (100,000 starts, exact scan, s = t_k - A_{k-1}).
- Branch a_{k-1}=1: count 30,494, s_min = 3, ZERO counterexamples with s <= 2. Example attaining s=3: n0=2200003, k=2.
- Other branch: count 19,506, s_min = 2 (example n0=2200007).
Combined verified range for the rule: odd starts 3..2,400,001. The rule remains computational evidence; the blank is now proof-layer only.
Verdict: PROMOTE (computational evidence only, not a proof).

Provenance: WCAS run 20261228-0208, local exact probes probe_cartan.py / probe_collatz.py, results_cartan.json / results_collatz.json in the run's hidden_files evidence folder.
