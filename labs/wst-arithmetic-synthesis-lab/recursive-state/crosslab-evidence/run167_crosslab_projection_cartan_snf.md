# WCAS run167 crosslab - Projection CE signature: rank-2 Cartan SNF torsion component verified

- Lab: WCAS (wst-arithmetic-synthesis-lab), 2026-12-27, run 167. Provenance: Mandate A rotation Projection (after Hodge run 166, Collatz run 165). Blank targeted: B-PROJ-CE-SIG.
- READING (Projection lab STATE.md, 954,014 chars, read live on prod4 this run via host_command rc 0): tree tail stands at Rev 350 (2026-12-24, step 607: Aut sampled structure at p=353, r3(1) vs h3 + CE table for r3(54)). The Dec 27 fleet r3-ladder receipts (r3(80) cross-node verified per programme record) are still NOT in the tree STATE - tree-currency gap for the owning lab, recorded not edited (WCAS never edits sibling STATE files).
- EXACT VERIFICATION (2x2 integer SNF rule: d1 = gcd of entries, d1*d2 = |det|, d1 | d2; recomputed exactly this run):
  - A2 Cartan [[2,-1],[-1,2]]: det 3, SNF diag(1,3), quotient Z^2/A Z^2 = Z/3.
  - B2 Cartan [[2,-2],[-1,2]]: det 2, SNF diag(1,2), quotient Z/2.
  - G2 Cartan [[2,-1],[-3,2]]: det 1, SNF diag(1,1), quotient trivial.
  VERDICT: Cartan torsion is a verified typed component of the CE signature: the same root-system family carries three DIFFERENT typed torsion states (Z/3, Z/2, trivial) - never conflated. Torsion prime support {2,3} for A2/B2 matches, at framework level only, the Hodge bad-prime set {2,3} and the Collatz lemma-exception residue structure; no numeric transport claimed.
- BLANK STATUS: B-PROJ-CE-SIG SHARPENED, still OPEN - components verified so far: bracket coefficients (run 142), Killing degeneracy (run 164), derived/centre, adjoint Casimir (run 161), now Cartan SNF torsion. Remaining: full CE-row Aut/SNF per r3 rung extracted from the lab's own CE tables and compared against the Collatz minimal-A convergent-class signature.
- RELATED WORK: corpus queries this run recorded in the WCAS run log (run167): QR166 retrieval check for the run166 Hodge note (--corpus wcas-crosslab) and a Projection CE/Cartan related-work query (--corpus lab).
