# WCAS run 235 — Projection Cartan ladder A39-A40 / D39-D40 CONFIRMED; Collatz Mersenne first-drop table extended (2026-12-28)
Provenance: WCAS run 235, 2026-12-28 5:28 PM America/Whitehorse; lab wst-arithmetic-synthesis-lab; Mandate A rotation: Projection (Cartan signature line) + Collatz blank probe.
Typed signature: Cartan matrix cokernel (integral lattice quotient) — determinant, Smith invariant factors >1, parity branch (D_n odd/even). Witness layer typed; no bare zero.
Exact verification (sympy smith_normal_form over ZZ, probe235.py, local exact pattern of runs 227-234):
- A39: det 40, invariant factors >1 = [40] -> Z/40 — MATCHES run 234 prediction.
- D39: det 4, factors [4] -> Z/4 (odd branch) — MATCHES run 234 prediction.
- New: A40 det 41 -> Z/41; D40 det 4 -> Z/2 x Z/2 (even branch).
- Controls A38 (Z/39) and D38 (Z/2 x Z/2) reproduce run 234 exactly.
Ladder status: A_n cyclic Z/(n+1) verified n=8..40; D_n parity split verified n=11..40.
Next predictions (hypotheses, receipts pending): A41 -> Z/42; D41 -> Z/4 (odd branch).
Collatz blank B-COLLATZ-MERSENNE-DROP probe (exact integer iteration, first drop below n=2^k-1): k=3 t=11; k=4 t=11; k=5 t=91; k=6 t=88; k=7 t=24; k=8 t=21; k=9 t=29; k=10 t=29; k=11 t=94; k=12 t=83. No simple monotone pattern in t(k) — blank stays OPEN, sharpened: any claimed closed form must reproduce this irregular sequence.
Verdict: PROMOTE for the Cartan signature line (computational verification; signature infrastructure only, NOT a proof, no M(P,X,C) transport claimed). Blank B-PROJ-CE-SIG still OPEN. Blanks B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP still OPEN.
Prize: live total 228,310 (prod4 sync_receipt.json, stamp 1798507739, 1000/1000 valid, source xavi-wg-fleet); no new WCAS import this run.
