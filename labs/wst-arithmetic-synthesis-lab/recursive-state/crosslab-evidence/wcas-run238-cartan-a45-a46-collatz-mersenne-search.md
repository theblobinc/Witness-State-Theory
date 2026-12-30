# WCAS run 238 - Projection Cartan ladder A45-A46 / D45-D46 CONFIRMED; Collatz Mersenne k=17,18; search batch + controls (2026-12-30)
Provenance: WCAS run 238, 2026-12-30 9:08 AM America/Whitehorse; lab wst-arithmetic-synthesis-lab; Mandate A rotation: Projection (Cartan signature line) + Collatz blank probe; Mandates A5/A6/A7 controls.
Typed signature: Cartan matrix cokernel (integral lattice quotient) - determinant, Smith invariant factors >1, parity branch (D_n odd/even). Witness layer typed; no bare zero.
Exact verification (sympy smith_normal_form over ZZ, probe238.py, local exact computation):
- A45: det 46, inv [46] -> Z/46 - MATCHES run 237 prediction. D45: det 4, inv [4] -> Z/4 (odd branch) - MATCHES run 237 prediction.
- New: A46 det 47 -> Z/47; D46 det 4 -> Z/2 x Z/2 (even branch).
- Controls A44 (Z/45) and D44 (Z/2 x Z/2) reproduce run 237 exactly.
Ladder: A_n cyclic Z/(n+1) verified n=8..46; D_n parity split verified n=11..46.
Next predictions: A47 -> Z/48; D47 -> Z/4 (odd branch).
Verdict: PROMOTE Cartan signature line (computational only, NOT a proof, no M(P,X,C) transport claimed).
Collatz B-COLLATZ-MERSENNE-DROP: k=17 first-drop t=163; k=18 t=145 (series k=3..18: 11,11,91,88,24,21,29,29,94,83,70,70,83,78,163,145). Irregular; blank OPEN, sharpened.
Mandate A5 search (xavi-search Research, prod4 loopback :9810):
- "Hassett cubic fourfold discriminant 14 non-minimal K3 surface": 43 results, eng healthy 3/empty 3/blocked 2; top arXiv:2404.07891v1 (already LEAD from run 237 - dedupe, no re-stage), 1808.01179v3, 2007.15590v2.
- "Collatz Mersenne first drop time 2^k-1": 50 results, eng healthy 3/empty 3/blocked 2; top includes arXiv:1104.2804v3 Collatz-Kakutani path length for Mersenne - LEAD, bears on B-COLLATZ-MERSENNE-DROP, unverified.
- "Cartan matrix Smith normal form cyclic quotient A D type": 9 results, eng recovering 1/healthy 2/blocked 3/empty 2; no direct hit (recorded no-hit).
Positive controls (query_index.py, prod4): wcas-crosslab rc 0 - Cartan A43-related note retrieved (sketch 0.281) retrieval VERIFIED (query hit a radio-table chunk first at 0.287, crosslab note second - both rc 0). langlands-handbook rc 0 - LLC independence/tame-types hits (sketch 0.488/0.485) - A6 handbook control PASS.
Upstream watch: formal-research HEAD f754de19 unchanged; rationalhodge HEAD 7c99f327 unchanged - no delta to intake.
Prize: 228,310 (prod4 sync_receipt.json stamp 1798672151, 1000/1000 valid, xavi-wg-fleet); no new import.
Blanks still OPEN: B-PROJ-CE-SIG, B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP.
