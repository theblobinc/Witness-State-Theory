# WCAS run 237 — Projection Cartan ladder A43-A44 / D43-D44 CONFIRMED; Collatz Mersenne k=15,16; search batch + controls (2026-12-30)
Exact verification (sympy smith_normal_form over ZZ, probe237.py, local exact computation):
- A43: det 44, inv [44] -> Z/44 — MATCHES run 236 prediction. A44: det 45 -> Z/45.
- D43: det 4, inv [4] -> Z/4 (odd branch) — MATCHES run 236 prediction. D44: det 4 -> Z/2 x Z/2 (even branch).
- Controls A42 (Z/43) and D42 (Z/2 x Z/2) reproduce run 236 exactly.
Ladder: A_n cyclic Z/(n+1) verified n=8..44; D_n parity split verified n=11..44.
Next predictions: A45 -> Z/46; D45 -> Z/4 (odd branch).
Verdict: PROMOTE Cartan signature line (computational only, NOT a proof, no M(P,X,C) transport claimed).
Collatz B-COLLATZ-MERSENNE-DROP: k=15 first-drop t=83; k=16 t=78 (series k=3..16: 11,11,91,88,24,21,29,29,94,83,70,70,83,78). Irregular; blank OPEN, sharpened.
Mandate A5 search batch (xavi-search Research mode, prod4 loopback :9810; engine_status healthy 3 / empty 3 / blocked 2 on all three queries — partial availability normal):
- "Hassett cubic fourfold associated K3 surface discriminant half": 43 results; top hit arXiv:1808.01179 (Brakkee) — already staged Dec 30 (dedupe, no re-stage). New LEAD: arXiv:2404.07891 "special cubic fourfolds of discriminant 14 and non-minimal K3 surfaces of degree 10" — bears on the Hodge discriminant-anchor probe; LEAD until verified.
- "Collatz minimal A convergent class step threshold signature": 44 results, no direct hit (recorded no-hit).
- "projective liaison Hilbert Burch cubic fourfold signed cancellation": 35 results, no direct liaison hit (recorded no-hit).
Positive controls (query_index.py, prod4): wcas-crosslab rc 0 — run-236 note retrieved (sketch 0.321), retrieval VERIFIED. langlands-handbook rc 0 — LLC tame-types hits (A6 handbook control PASS).
Upstream watch: formal-research HEAD f754de19 (unchanged), rationalhodge HEAD 7c99f327 (unchanged) — no delta to intake.
Prize: 228,310 (prod4 sync_receipt.json stamp 1798667182, 1000/1000 valid, xavi-wg-fleet); no new import.
Blanks still OPEN: B-PROJ-CE-SIG, B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP.
