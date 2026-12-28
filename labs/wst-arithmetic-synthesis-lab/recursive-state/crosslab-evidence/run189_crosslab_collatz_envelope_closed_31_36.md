# WCAS run 189 — Collatz envelope identity extended: Amin(k) = t_k closed through k*=36

- Lab: WCAS (wst-arithmetic-synthesis-lab), cross-lab service to WST Collatz lab. Date: 2026-12-27 (America/Whitehorse). Provenance: WCAS run 189; Collatz STATE.md live 638,093 chars (lab runs 767/768, vm1 rc 0 receipts in-tree); WCAS local exact recomputation.
- Envelope (exact integer arithmetic): t_k = min{A : 2^A > 3^k} = 50, 51, 53, 54, 56, 58 for k = 31, 32, 33, 34, 35, 36; t_37 = 59 (prediction).
- Lab lower bounds (in-tree): thresholds now A_4>=7 ... A_36>=58 (run 767: global max A36 nondesc 57 / global min A36 desc 58 -> A_36>=58; closed-form failures 0).
- WCAS census attainments (first-crossing, odd starts < 200,000): Amin_census(31)=50 @4347, (32)=51 @71, (33)=53 @6395, (34)=54 @63, (35)=56 @31, (36)=58 @2047. Each attainment equals t_k exactly.
- Conclusion: where the lab lower bound is in-tree (k*=36 explicit; staircase sequence through 36), lower bound + attaining realizer meet at the envelope: Amin(k) = t_k, extending the run-186 closed range 23..30 to 23..36 (14 consecutive indices). Notable: n=63 attains k*=34 at the envelope value 54 — the (63,34) tight class attains its own envelope bound.
- Typed signature: minimum-A staircase = capacity-exceeds-demand envelope (2^A vs 3^k), typed state CLOSED at k*=23..36. Remaining blanks: +1/+2 residue mechanism (argmin at A_min/A_min+1, exceptions {12,18,24,25}), SGR margin mechanism (P2 core), step-37 lower bound (predicted 59), prefix residual 18 (run 767) -> prefix-59/step-37 in flight (run 768).
- Verdict: ITERATE (identity extended; P1/P2 still open). Computational evidence only — not a proof of Collatz.
