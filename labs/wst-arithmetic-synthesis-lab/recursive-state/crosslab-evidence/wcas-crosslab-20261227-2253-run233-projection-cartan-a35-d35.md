# WCAS run 233 — Projection Cartan ladder A35/D35 CONFIRMED (2026-12-27)
Provenance: WCAS run 233, 2026-12-27 10:53 PM America/Whitehorse; lab wst-arithmetic-synthesis-lab; Mandate A rotation: Projection (DUO Projection lab, CE-table / Cartan signature line).
Typed signature: Cartan matrix cokernel (integral lattice quotient) — typed components: determinant, Smith invariant factors >1, parity branch (D_n odd/even). Witness layer typed; no bare zero.
Exact verification (sympy smith_normal_form over ZZ, run233_snf.py, DONE_SNF_233):
- A35: det 36, diag (1 x34, 36) -> Z/36 — MATCHES run 232 prediction A35 -> Z/36.
- D35: det 4, diag (1 x34, 4) -> Z/4 — MATCHES run 232 prediction D35 -> Z/4 (odd branch).
- Controls: A34 det 35 diag (1 x33, -35) -> Z/35; D34 det 4 diag (1 x32, 2, -2) -> Z/2 x Z/2 — both reproduce run 231 exactly.
Ladder status: A_n cyclic Z/(n+1) verified n=8..35; D_n parity split (odd -> Z/4, even -> Z/2 x Z/2) verified n=11..35.
Next predictions (hypotheses, receipts pending): A36 -> Z/37; D36 -> Z/2 x Z/2 (even branch).
Fleet note: run 232's fleet dispatch for this probe (invocation 8845b8caa8ab04a347a5d5e8f3c6535f, Bareiss variant on vm1) returned RC=2 with no receipt found that run — outcome UNKNOWN/QUEUED, no fresh id minted; run 233 re-checked the 20-hex receipt glob (see run233 log). This verification is the independent local exact SNF probe in the runs 227-231 pattern — computational evidence only, NOT a proof, and no M(P,X,C) transport is claimed.
Verdict: PROMOTE (computational verification; signature infrastructure only). Blank B-PROJ-CE-SIG still OPEN (full CE-row signature vs Collatz minimal-A class still to compare). Blanks B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP still OPEN.
Prize: live total read this run via prod4 sync_receipt.json (see run233 log); no new WCAS import this run.
