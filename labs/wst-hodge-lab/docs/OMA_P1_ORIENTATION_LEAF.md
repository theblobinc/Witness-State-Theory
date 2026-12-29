# OMA P1 orientation leaf — precise residual and explicit candidate

Scope: only `OMA.R_wp_hodge_conjecture_R2_H3_R3_H1_R1.H1`.
Source: OMA PR #402689, head afa71475b28c6f9e0444b88ca639b256aff840fc;
source blob 9add7d7118db4a54389185cddf6649850ae06792.
The parent and H2 are not attempted here.

## Actual chain model

D = {projPt(z) : z : Fin 2 → C, z ≠ 0} is the set of rank-one
Hermitian orthogonal projectors in HSpace 1. The upstream Chain k is
the finitely supported rational functions on continuous maps from
BarySimplex k into HSpace 1. ChainIn D requires every active simplex
to take values in D. The boundary is exactly the alternating sum of
ordered faces, not a cellular chain replacement.

Let A3 be the submodule of 3-chains supported in D, and
B_D = range ((boundary 2).domRestrict A3). The exact missing assertion is

    ∃ z : Chain 2 (HSpace 1), ChainIn D z ∧ IsCycle z ∧ z ∉ B_D.

Rational linear separation provides a functional on the entire
ambient degree-two chain space annihilating B_D and nonzero on z.
Conversely, such a functional forbids z ∈ B_D. The ambient space
HSpace 1 itself is contractible; annihilating every ambient
boundary would be too strong. Only D-supported fillings are excluded.

The companion file OMAP1OrientationReduction.lean expresses the
equivalence and an equal-face cycle lemma with actual OMA imports.
It is an intermediate draft, not a standalone unconditional solution;
its kernel status must be assigned from actual checker output.

## Concrete candidate: one nonconstant simplex minus a constant one

For barycentric t=(t0,t1,t2) with t_i≥0 and sum t_i=1 put

    a(t) = min(t0,t1,t2)
    b(t) = (t1 - 1/3) + i (t2 - 1/3)
    s(t) = projPt([a(t), b(t)])
    p    = projPt([0,1])
    q(t) = p
    z    = single(s,1) - single(q,1).

The homogeneous pair is never zero. If b=0 then t1=t2=1/3,
so t0=1/3 and a=1/3. Thus s is continuous: its denominator
|a|²+|b|² is strictly positive. Each boundary face has a=0,
b≠0, so all three face maps are the constant map to p, exactly
the face maps of q. It follows directly from the upstream alternating
boundary definition that boundary 1 z=0. Both simplexes lie in D.

On the interior, a>0 and the affine projective coordinate b/a runs
over C exactly once. For w=x+iy set

    mu = min(x,y,-x-y)
    a  = 1/(3(1-mu))
    t0 = 1/3 - a(x+y)
    t1 = 1/3 + a*x
    t2 = 1/3 + a*y.

Since mu≤0, a>0. The minimum of these coordinates equals
1/3+a*mu=a, their sum is 1, and b/a=w. The inverse follows
from min(t_i)=a. Hence the continuous s factors through a
homeomorphism Delta² / boundary Delta² → D; use compactness and
the Hausdorff matrix space, or the inverse affine formula.
D is the ordinary projective line.

In classical singular homology the relative fundamental class
[Delta², boundary Delta²] maps to a generator of reduced H_2
of the quotient sphere. The explicit absolute cycle s-q represents
that generator (constant simplex correction cancels the alternating
constant face). Therefore z is not a boundary supported in D.
This is an ordinary mathematical orientation proof, not yet a Lean
kernel proof.

## Exact Lean blocker

The missing theorem is the non-boundary conclusion for this specific
cycle, or an equivalent lemma transporting the nonzero relative
fundamental class through the quotient Delta² / boundary Delta²
into the actual OMA supported singular chain model. A complete proof
needs:
1. Continuous map and nonzero homogeneous pair construction.
2. Exact ordinary face identities and the supported cycle lemma.
3. The relative-singular-homology quotient theorem for the simplex and
   its boundary, with nonzero generator and rational coefficients,
   or a direct singular-chain proof of the same non-boundary fact.
4. A compatibility map from whatever homology API is used to OMA
   Finsupp chains preserving the alternating face boundary.
5. Apply orientation_of_fundamental and print/check its axioms.

No new axiom, placeholder theorem, or period-only argument is a substitute.
Smooth-form integration alone is insufficient: OMA admits arbitrary
continuous 3-simplexes, not only smooth ones. A finite triangulation
or its Euler characteristic alone also does not rule out singular
3-chain fillings. The proof requires the actual singular-homology bridge.
