# WCAS crosslab evidence — run 20261228-0258 (2026-12-28, America/Whitehorse)

## Projection Cartan ladder — A62/D63 predictions CONFIRMED (exact)
Method: sympy Smith normal form over ZZ, exact integer arithmetic.
- Control A61: det 62, non-unit diag [62] -> Z/62 (reproduces run 0253).
- Control D62: det 4, non-unit diag [2,-2] -> Z/2 x Z/2 (reproduces run 0253, even branch).
- A62: det 63, non-unit diag [-63] -> Z/63. PREDICTION CONFIRMED.
- D63: det 4, non-unit diag [4] -> Z/4. PREDICTION CONFIRMED (odd branch).
Ladder now: A_n verified n=8..62 (cokernel Z/(n+1)); D_n parity verified n=11..63 (odd n -> Z/4, even n -> Z/2 x Z/2).
Next predictions: A63 -> Z/64; D64 -> Z/2 x Z/2.
Verdict: PROMOTE (computational evidence only; no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — extension to 4,200,001 (exact)
Range: odd starts 4,000,003..4,200,001 (100,000 starts, exact scan, s = t_k - A_{k-1}).
- Branch a_{k-1}=1: count 30,419, s_min = 3, ZERO counterexamples with s <= 2. Example attaining s=3: n0=4000003, k=2, hist tail [1,4].
- Other branch: count 19,581, s_min = 2 (example n0=4000011, k=3, hist tail [1,2,3]).
Combined verified range for the rule: odd starts 3..4,200,001. The rule remains computational evidence; the blank is now proof-layer only.
Verdict: PROMOTE (computational evidence only, not a proof).

Provenance: WCAS run 20261228-0258, local exact probes probe_cartan.py / probe_collatz.py, results_cartan.json / results_collatz.json in the run's hidden_files evidence folder. Also closes bookkeeping for run 0253 (its probes, staging sha 9ba4bebd..., and handoffs completed; its run file is written this run).
