# R3 H1 index, rank and central-margin audit — 2026-12-30
Scope: exact reading of the imported Lean hypothesis, classical arithmetic and conditional mathematical reductions; no new frontier closure, no Lean proof claimed. Supersedes the numerical verdict in R3-HALF-DEFECT-FINITE-CERTIFICATE-20261230.md pending repaired rank certificate. Preserve that note unchanged for provenance.

## Exact target
Read upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.lean, lines 122–148. Here z(m) uses d=m*(2*t) and k=m*t; W consists of smooth rational cycles in degree 2*m*t annihilating off-diagonal periods. Let h_m=dim W/B_Y (image), f_m=dim image of W intersect B_A in the quotient by B_Y+S. Both finite-dimensional under the classical chain/homology comparison. h_0=1. H1 requires some m>0 such that 2 f_m+c_m<h_m for every nonnegative integer sequence u satisfying h_j=sum_{l=0}^j binom(j,l)2^l u_{j-l}. If such u does not exist the universal condition is vacuous; do not treat failure to find u at bounded scales as proof of its nonexistence globally.

## Hard rank gate and geometry correction
The note uses s_m >= n^(2m) while h_m is taken from degree 2 on Y^m. Actual degree is 2mt. At t=m=1 any lower bound on algebraic span in H_2(Y) must be <= b_2(Y). In particular n^2=429,940,225 for n=20,735. The unlifted host with D=3 sum(theta_i), three cuts in E^5 gives chi=174,960, b2=174,978, total Betti=175,000. The [2]-pullback host with 20,736 grid translates has D'=12 sum(theta_i); degree [2]=4^5=1024. Thus chi'=179,159,040, b2'=179,159,058 and total Betti'=179,159,080 (if smooth connected complete intersection of ample divisors). Even b2' < n^2. For an elliptic curve C in Y' normal bundle degree is C^2=-K_Y'.C=-36 by adjunction, not +36. Magnitude and negative sign must be distinguished. Matrix-unit classes made from two middle classes on Y live on Y x Y in middle degree 4t; tensoring a of them gives n^(2a) on Y^(2a), not n^(2a) on Y^a. Simple external products of n independent middle algebraic classes give n^m on Y^m under Kunneth, not n^(2m). This alone does not prove the universal estimate; the rank lower bound must be in the exact quotient and disjoint from ambient contributions. No positive m=1..3 verdict from the old rank comparison survives.

## Exact central margin identity
Subtract recurrence expressions to obtain 
 h_m-c_m = sum_{l=1}^m binom(m,l)(2^l-binom(l,floor(l/2))) u_{m-l}.
This is nonnegative for every admissible u and strictly positive for m>0 since u0=h0=1 and coefficient for l=m is positive.
Explicitly:
 m=1: h1-c1=1; inequality equivalent to f1=0.
 m=2: h2-c2=2(h1-1); inequality equivalent to f2<h1-1.
 m=3: h3-c3=3h2-6h1+5; inequality equivalent to 2f3<3h2-6h1+5.
These are exact integer gates, not a proof of the universal assertion. The t=1 classical case already satisfies f1=0 by Lefschetz (1,1) and the cycle-support comparison; no engineered grid needed. Formal shell comparison remains open.

## Transfer-specific direction
For the transferred host the chain maps I,P and ambient-annihilation must be checked on the actual source V. A calculation on an unrelated engineered Y cannot substitute for this. The H1 margin above supplies an exact target in the transferred fiber: bound defect f_m by less than half the central margin. Certify lower bounds only for independent algebraic classes in the correct relative quotient, with proof that ambient and relative ranks are disjoint. Prove a transport lemma preserving the missing class and its obstruction; do not add arbitrary algebraic padding without proving preservation of the H1 hypotheses and identifying which host the reduction quantifies over.

## Leaf 92
The live note R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md gives the precise distinction: vanishing is on cycles of smooth hypersurfaces, not every singular proper support. A valid detector must live in supported homology outside the span of the images from smooth hypersurfaces, not just be any algebraic subvariety. The equivalence via compactness, singular cycle approximation and regular neighborhoods is conditional on classical shell comparisons; it does not construct the detector. Neither leaf 92 nor universal H1 nor the root is discharged.

Regression requirements for WCAS: check scope fingerprint (host, degree, tensor power), s<=h, correct lift divisor class, sign, and exact recurrence margin before a positive promotion. Retain failed routes as negative evidence with these precise breaks.
