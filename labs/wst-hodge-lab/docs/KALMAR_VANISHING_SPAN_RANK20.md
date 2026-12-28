# Full rational vanishing-cycle span of the nine Kalmár pencils

Research checkpoint, 2026-12-28. This strengthens the rank-16..20
bound in KALMAR_ZERO_SEMISTABLE_MODEL.md. The following is a written
geometric proof using classical global invariant cycles and
cohomological localization. The executable receipt checks its
exact arithmetic prerequisites; it is not a formal proof kernel.

## 1. Remove the quadratic twist at infinity

Let B=P1 x P1, L=O(2,2), and S=X0 X1 Y0 Y1, a section of L.
The original pencil has branch section S^2-zF of L^2.
For z != 0, set t=1/z and w'=w/sqrt(z); locally on the
punctured parameter plane the double cover is isomorphic to

    Y_t: (w')^2=t S^2-F.

This is a new untwisted family Y -> A1_t, with smooth member
t=0 (branch -F) and exactly 32 finite Morse singular values,
all nonzero, by the previously verified critical-fiber certificates.
The two pencils are related over the punctured base by a rank-one
quadratic twist on the anti-invariant part. On meridians about
individual nonzero finite singularities the twist character is
trivial; changing paths to the common basepoint can change a
vanishing vector by sign, but not its span. Thus the original
32 finite vanishing vectors and those of Y span corresponding
rational subspaces.

The total threefold Y is finite over B x A1, hence proper over A1.
It is smooth everywhere: off S=0 the derivative in t is nonzero.
At S=0, a potential total-space singular point would require
w'=0 and F=0 (by the equation), and vanishing gradient of F
(because the S^2 term vanishes to order at least two).
The branch F is smooth by the four-chart certificates, ruling
this out. The deck involution iota sends w' to -w'.

## 2. Cohomology of the total space

On U=Y minus the inverse image of S=0, S trivializes L.
The equation solves uniquely for t:

    t=(w'/S)^2+F/S^2.

Consequently U is isomorphic to (C*)^2 x A1, and the involution
acts by sign on the A1 coordinate. The involution acts trivially
on H^2(U,Q), so H^2(U,Q)^-=0.

The boundary S=0 consists of four coordinate lines of B. Its
inverse image in Y is the union of four divisors D_i: each is
the double cover of its line branched at the four distinct edge
roots, times A1_t, because S^2=0 on that line. In particular each
D_i is smooth, geometrically irreducible and invariant under
iota. At a corner the branch F is nonzero, so the two neighboring
divisors intersect in two disjoint copies of A1_t (one for each
sheet). The union Z of all pairwise intersections has eight
smooth disjoint components of complex codimension two in Y.

Remove Z, giving Y'=Y minus Z. Smooth-purity localization in
codimension two gives H^2(Y,Q) ≅ H^2(Y',Q) (the supported groups
in degrees 2 and 3 vanish). The boundary D_i'=D_i minus Z
is a disjoint union of smooth connected divisors. The Gysin
localization sequence contains the equivariant segment

    direct sum_i H^0(D_i',Q)(-1) -> H^2(Y',Q) -> H^2(U,Q).

Both outside terms have trivial involution, since each D_i'
is connected and invariant, and the open torus product has
trivial action on cohomology. Taking the -1 eigenspace is exact
over Q (use the projector (1-iota)/2). Hence

    H^2(Y,Q)^- = 0.

No compactness or purity of the full mixed Hodge structure is
assumed in this localization argument. Only smoothness and the
stated codimensions are used.

## 3. Global invariant cycles and Picard-Lefschetz

Write V=H^2(Y_b,Q)^- at a smooth basepoint b, of dimension 20,
with nondegenerate intersection form of signature (2,18).
The invariant-cycle theorem (Deligne) states that monodromy
invariants of a smooth projective family over a smooth open
base are the restriction image of a smooth projective
compactification of its total space. Apply it to the smooth
locus over A1 minus the 32 critical values, using a smooth
compactification of Y, which exists in characteristic zero.
The restriction to the fiber factors through H^2(Y,Q).
The involution acts on Y and the smooth fiber; equivariance
of restriction and H^2(Y,Q)^-=0 imply that this image is
invariant under iota, regardless of whether the chosen
compactification carries the involution. Therefore

    V^{pi_1(A1 minus critical values)}=0.

Meridians about the 32 finite Morse values generate this
fundamental group. Their monodromy on V is the Picard-Lefschetz
reflection in the corresponding vanishing vector delta_j,
whose square is -2. The fixed subspace of the reflection is
delta_j^perp. All these vectors are anti-invariant under the
deck involution: locally the vanishing sphere of the A1
double-cover singularity has its orientation reversed by
w' -> -w'. Hence for W=span_Q(delta_1,...,delta_32),

    W^perp = V^{pi_1} = 0,
    W = V.

This proves full span, not merely a lower bound of rank 16.
For each Kalmár pencil, the 32x32 rational Gram matrix of
based finite vanishing vectors has rank 20, positive index 2,
negative index 18 and nullity 12. The kernel comprises all
rational linear relations among those vectors. This says
nothing yet about the integral index of their lattice or
individual matrix entries; these require further computation.

The result does not imply an algebraic correspondence to
a residual Fermat Hodge class. It completes a rational
topological span calculation for the Kalmár deformation lane.

Classical theorem reference: Charles and Schnell, Notes on
absolute Hodge classes, Theorem 33 (Global invariant cycle
theorem), https://www.math.ens.psl.eu/~charles/AH.pdf#page=21 .
The other standard inputs are smooth-purity localization,
equivariant cohomology under finite involutions over Q, and
the local Picard-Lefschetz formula.

## Replay

The checked exact edge/corner prerequisites and prior critical
and smoothness receipt hashes are recorded by:

    python src/kalmar_vanishing_span_rank.py --critical witnesses/kalmar-critical-fibers-compact.json --smoothness witnesses/kalmar-conductor-surfaces.json --json-out /tmp/kalmar-vanishing-span-rank.json

The earlier critical/smoothness scripts independently regenerate
those upstream receipts; this checker does not replace them.
