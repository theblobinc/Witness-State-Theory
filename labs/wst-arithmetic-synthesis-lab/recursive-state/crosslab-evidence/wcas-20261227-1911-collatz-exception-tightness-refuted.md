# WCAS Run 191 — Collatz exception set {12,18,24,25}: envelope-tightness separator REFUTED (exact)

Date: 2026-12-27 (America/Whitehorse). Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-collatz-lab.
Provenance: Collatz lab runs 744–748 (MEMORY/STATE record): argmin of R_g/U_Q sits at
A in {A_min, A_min+1}; the A_min+1 exceptions are exactly k* in {12,18,24,25} over the
verified population. Run 743/744: per-class residue tests negative; no bucket aggregate separates.

## Probe (exact integer arithmetic, WCAS local)
Hypothesis: exceptions are explained by envelope tightness — the margin
m_k = 2^{t_k} - 3^k with t_k = min{A : 2^A > 3^k} (the WCAS min-A envelope,
run 190: measured thresholds A_k = t_k at all k*=13..22).
Candidate separators tested on k=4..30: margin ratio m_k/3^k, m_k/2^{t_k},
and frac(k*log2 3).

## Result — REFUTED (all three separators)
- m_k/3^k: exceptions span [0.2977 (k=25), 0.9731 (k=12)]; non-exceptions span
  [0.0253 (k=29), 0.8729 (k=7)] — full overlap, no threshold separates.
  (k=12: m=517,135, ratio 0.9731; k=18: m=149,450,423, ratio 0.3858;
   k=24: m=267,326,277,407, ratio 0.9465; k=25: m=252,223,018,333, ratio 0.2977.)
- m_k/2^{t_k}: exceptions [0.2294, 0.4932] vs non-exceptions [0.0247, 0.4661] — overlap.
- frac(k*log2 3): exceptions [0.0196, 0.6241] vs non-exceptions [0.0947, 0.9639] — overlap.

## Verdict / blank sharpening
KILL: envelope-tightness as the exception mechanism (descriptive statistics on the
envelope alone cannot separate {12,18,24,25}). BLANK B-COLLATZ-EXCEPTION-SET sharpened:
the mechanism must live in per-class residue structure (consistent with runs 742–744:
the winning class's gap statistic separates descriptively but no aggregate predicts),
NOT in the scalar envelope margin. Cheapest next probe: per-class residue data at
k* in {12,18,24,25} vs matched non-exception neighbours (k*=13,19,23,26), seeking a
residue invariant present in all four exceptions and absent in the neighbours.

## Projection rotation note
wst-duo-projection-lab STATE read this run: head v167, step 606 (2026-12-24) — B.8
successors steps 454–605, M(P,X,C) open, no CE-table minimum instance available;
the Collatz→Projection minimum-problem transport remains partial-match and the
CE-instance blank is carried unchanged. No Projection verdict this run.
