# Fermat-114: rational character-projector reduction (2026-12-30 Vancouver)
Status: exact finite verification + classical conditional bridge; NOT a proof of leaf 92 or algebraicity.

Source witness: witnesses/fermat114-rank38-37.json, SHA256 000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e. On prod4, exact integer verification checked all 108 multisets against all 36 units mod 114 (3888 tests, zero failures). Ordered representatives:
- (1,7,78,79,86,91)
- (1,13,43,72,103,110)
- (1,13,43,80,102,103)
Each representative has recorded lambda=2, ordered orbit size 36, multiset orbit size 36, gcd with 114=1; each sorted orbit equals its recorded member set; the three ordered orbits are pairwise disjoint.

Let X be the complex Fermat degree-114 fourfold, G=(mu_114)^6/diagonal, |G|=114^5=19254145824. By Shioda's character theorem (see Theorem 2.1 in On fake linear cycles inside Fermat varieties, Algebra & Number Theory 17 (2023), 1847ff, https://georgyduque.github.io/pdf/Paperfake.pdf), primitive H^4 character eigenspaces with all six residues nonzero are one-dimensional; Hodge type (2,2) holds when their least positive residues sum to 342. Rational Hodge character orbits require this for every unit multiple, verified above.

For each ordered orbit O, the rational projector is P_O=|G|^{-1} sum_{g in G} c_114(a dot g) Gamma_g, with Gamma_g the graph correspondence (pullback or inverse convention gives the same sum because -1 is a unit). Here c_114(r)=sum_{u in (Z/114)^*} zeta_114^{ur}=product_{p=2,3,19} (p-1 if p divides r else -1). Possible integer coefficients are -36,-18,-2,-1,1,2,18,36. Character orthogonality gives P_O^2=P_O, P_O P_O'=0 for distinct orbits, and image rank 36 in primitive rational H^4; their direct sum rank 108. No enumeration of the 19 billion group elements is required. These are three selected ordered orbits, not a claim about the dimension of all permutation orbits or all Hodge classes.

A nonzero rational primitive Hodge class exists in each image. On this fourfold, every smooth effective divisor is ample by Picard rank one; weak Lefschetz H^2(D,Q)=Q h_D and Poincare duality imply that restriction of any primitive H^4 class to D is zero (pairing with h_D equals pairing with a scalar h^2). Thus the smooth-divisor vanishing test does not require looking for an excluded cycle.

Boundaries: existence of the rational summand does not identify the signed-profile lambda with evaluation of a particular rational Betti functional, nor establish an algebraic cycle in that summand. Algebraic graph projectors preserve algebraicity but do not turn arbitrary Hodge classes into algebraic cycles. A single successfully realized Fermat instance would also not imply the universal leaf 92 statement. The next obligation is a canonical comparison map from the exact profile to the rational character summand (normalization and signs included), then a supported cycle with nonzero projection, or an explicit obstruction; do not infer either from the projector alone. No external submission.
