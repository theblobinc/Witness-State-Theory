# WCAS run 234 — Projection Cartan ladder A36-A38 / D36-D38 CONFIRMED (2026-12-28)
Provenance: WCAS run 234, 2026-12-28 2:43 AM America/Whitehorse; lab wst-arithmetic-synthesis-lab; Mandate A rotation: Projection (Cartan signature line), following run 233.
Typed signature: Cartan matrix cokernel (integral lattice quotient) — determinant, Smith invariant factors >1, parity branch (D_n odd/even). Witness layer typed; no bare zero.
Exact verification (sympy smith_normal_form over ZZ, run234_snf2.py, DONE234):
- A36: det 37, diag (1 x35, -37) -> Z/37 — MATCHES run 233 prediction.
- D36: det 4, diag (1 x34, 2, -2) -> Z/2 x Z/2 — MATCHES run 233 prediction (even branch).
- New: A37 det 38 -> Z/38; A38 det 39 -> Z/39; D37 det 4 -> Z/4 (odd); D38 det 4 -> Z/2 x Z/2 (even).
- Controls A34/A35/D34/D35 reproduce runs 231-233 exactly.
Ladder status: A_n cyclic Z/(n+1) verified n=8..38; D_n parity split verified n=11..38.
Defect recorded: run 234's first SNF script wired the D_n fork incorrectly (det 68/70/72/74); caught against the det=4 invariant, corrected wiring re-verified — first script's D rows are discarded, A rows unaffected.
Next predictions (hypotheses, receipts pending): A39 -> Z/40; D39 -> Z/4 (odd branch).
Verdict: PROMOTE (computational verification; signature infrastructure only, NOT a proof, no M(P,X,C) transport claimed). Blank B-PROJ-CE-SIG still OPEN. Blanks B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP still OPEN.
Prize: live total 228,310 (prod4 sync_receipt.json, stamp 1798451159, 1000/1000 valid, source xavi-wg-fleet); no new WCAS import this run. Math tree 70,007,074,284 bytes total (corpus folder counted separately per Hugh's Dec 28 rule; total itself under the 100 GB cap).
