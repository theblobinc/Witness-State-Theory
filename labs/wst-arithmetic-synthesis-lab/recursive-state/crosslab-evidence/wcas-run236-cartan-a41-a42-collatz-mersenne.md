# WCAS run 236 — Projection Cartan ladder A41-A42 / D41-D42 CONFIRMED; Collatz Mersenne first-drop extended k=13,14 (2026-12-28)
Provenance: WCAS run 236, 2026-12-28 7:19 PM America/Whitehorse; lab wst-arithmetic-synthesis-lab; Mandate A rotation: Projection (Cartan signature line) + Collatz blank probe.
Typed signature: Cartan matrix cokernel (integral lattice quotient) — determinant, Smith invariant factors >1, parity branch (D_n odd/even). Witness layer typed; no bare zero.
Exact verification (sympy smith_normal_form over ZZ, probe236.py, local exact pattern of runs 227-235):
- A41: det 42, invariant factors >1 = [42] -> Z/42 — MATCHES run 235 prediction.
- D41: det 4, factors [4] -> Z/4 (odd branch) — MATCHES run 235 prediction.
- New: A42 det 43 -> Z/43; D42 det 4 -> Z/2 x Z/2 (even branch).
- Controls A40 (Z/41) and D40 (Z/2 x Z/2) reproduce run 235 exactly.
Ladder status: A_n cyclic Z/(n+1) verified n=8..42; D_n parity split verified n=11..42.
Next predictions (hypotheses, receipts pending): A43 -> Z/44; D43 -> Z/4 (odd branch).
Collatz blank B-COLLATZ-MERSENNE-DROP probe (exact integer iteration, first drop below n=2^k-1): previous k=3..12: 11,11,91,88,24,21,29,29,94,83; new k=13 t=70; k=14 t=70. No simple monotone pattern in t(k) — blank stays OPEN, sharpened: any claimed closed form must reproduce this irregular sequence through k=14.
Verdict: PROMOTE for the Cartan signature line (computational verification; signature infrastructure only, NOT a proof, no M(P,X,C) transport claimed). Blank B-PROJ-CE-SIG still OPEN. Blanks B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP still OPEN.
Prize: live total 228,310 (prod4 sync_receipt.json, stamp 1798521611, 1000/1000 valid, source xavi-wg-fleet); no new WCAS import this run.
