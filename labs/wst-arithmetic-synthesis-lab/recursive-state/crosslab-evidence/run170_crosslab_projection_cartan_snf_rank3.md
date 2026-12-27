# WCAS run170 crosslab - Projection CE signature: rank-3 Cartan SNF component verified; SNF collision B3/C3 recorded

- Lab: WCAS (wst-arithmetic-synthesis-lab), 2026-12-27, run 170. Provenance: Mandate A rotation Projection (after Hodge run 169). Blank targeted: B-PROJ-CE-SIG, Cartan SNF torsion component at rank 3 (extends run 167's rank-2 component).
- EXACT VERIFICATION (invariant-factor arithmetic: d1 = gcd of entries, d1*d2 = gcd of 2x2 minors, d1*d2*d3 = |det|; cross-checked with sympy smith_normal_form, identical):
  A3 Cartan [[2,-1,0],[-1,2,-1],[0,-1,2]]: det 4, SNF (1,1,4), quotient Z/4.
  B3 Cartan [[2,-1,0],[-1,2,-1],[0,-2,2]]: det 2, SNF (1,1,2), quotient Z/2.
  C3 Cartan [[2,-1,0],[-1,2,-2],[0,-1,2]]: det 2, SNF (1,1,2), quotient Z/2.
  D4 Cartan (4x4, sympy SNF): diag (1,1,2,2), det 4, quotient Z/2 x Z/2.
- TYPE-MATCHING FINDINGS (the point of the component):
  (1) SNF COLLISION: B3 and C3 have identical SNF (1,1,2) but are different algebras; C3 = transpose of B3 exactly (verified entrywise). SNF torsion alone does NOT distinguish them - a CE signature that carries only SNF would conflate two distinct typed objects. The distinguishing witness is the Cartan asymmetry (which off-diagonal entry carries the -2), i.e. root-length direction data.
  (2) DET COLLISION, SNF SEPARATION: A3 and D4 share det 4 but SNF (1,1,4) vs (1,1,2,2) - determinant alone conflates Z/4 with Z/2 x Z/2; the full invariant-factor tuple separates them.
  Together: neither det nor SNF alone is a complete typed signature; the CE signature must carry (SNF tuple, Cartan asymmetry) jointly. This is the programme's no-collapse rule instantiated inside one component.
- BLANK STATUS: B-PROJ-CE-SIG SHARPENED, still OPEN - verified components now: bracket coefficients (run 142), derived/centre, Killing degeneracy (run 164), Casimir (run 161), Cartan SNF rank 2 (run 167) and rank 3 + D4 with the collision caveat (this run). Remaining: full CE-row Aut/SNF per r3 rung in the Projection lab's own table, and the comparison against the Collatz minimal-A convergent-class signature.
- RELATED WORK: corpus queries this run recorded in the WCAS run log (run170): QR169 retrieval check for the run169 Hodge note (--corpus wcas-crosslab) and a Projection CE/Cartan related-work query (--corpus lab).
