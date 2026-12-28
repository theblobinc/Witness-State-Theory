# Zero-fiber semistable model and monodromy

The argument below is a paper-level geometric construction. Its local
polynomial chart identities, 36 edge separability checks, and dual
complex homology are independently replayed by kalmar_zero_semistable.py.
It does not purport to be Lean-verified or a computation of transported
integral vanishing cycles.

## Original family and small resolution

Work near z=0 on a disk avoiding the 32 certified other critical
parameters. Let S=X0 X1 Y0 Y1, a section of O(2,2) on B=P1 x P1:
the family is w²=S²-zF. The zero fiber consists of the two rational
graphs w=±S, meeting on D={S=0}, the four-edge boundary cycle.

Each F|edge is squarefree of degree four, nonzero at the two corners;
all four corner values are nonzero. Thus there are 16 smooth
transverse intersections F∩D away from the corners, four on each
edge. At such a point, S and F are regular local coordinates on B.
Use u=w-S, v=w+S, t=-F: the total space has uv=zt, a threefold
ordinary double point. Blowing up the ideal of the plus component
(u,z) gives two charts u=za, t=av (base z) and z=ub, v=bt
(base u*b). Both are smooth, with reduced normal crossing zero fiber.
The blowup is global via the ideal of that component; it is the identity
away from these 16 nodes where the component is Cartier. It is a
small crepant resolution. One rational graph becomes the 16-point
blowup of B, the other remains B. The double curves are still P1s.

At the four corners the total space was already smooth (F is a
unit there), but the double curve has two branches. With local x,y
and w, the central divisor is (w-xy)(w+xy)=0. Locally one can absorb
the nonzero analytic unit by choosing a square root of -F, so
z=u(u+2xy) with u=w-xy in these local unit-adjusted coordinates.

## Blowup, normalization and A1 resolution

Blow up the disjoint two opposite double curves over x=0 and x=infinity;
they are smooth even after the small resolution. At their generic
points this introduces an exceptional ruled component of multiplicity
two. At each corner the ideal is (u,x) and the two charts are

    u=x U: z=x² U(U+2y);
    x=u a: z=u²(1+2ay).

In the first chart V=U+2y is an independent local coordinate; the
three reduced divisors meet transversely. The second chart's
strict component is smooth. The two remaining double curves
(over y=0 and y=infinity) meet the two exceptional ruled components
at their endpoints.

Make base change z=s² and normalize. In the first chart s=xk,
k²=UV. The other chart uses s=uk, k²=1+2ay and is smooth.
On the unblown y-edges, the normalized base-change singularity
is A1 transversally along each rational curve (including endpoints),
and there are no further singular loci. Resolve by blowing up the
A1 singular locus, equivalently its minimal surface resolution
fiberwise. The corner charts are

    U=a, k=a b, V=a b², s=x a b
    V=a, k=a b, U=a b², s=x a b.

This is reduced simple normal crossings, with the two triple points
corresponding to the two strict graphs S±. Away from the endpoints,
omit the unit factor x; ordinary double loci have model s=a b.
The local analytic units do not change the gluing or component counts.

The small resolution is crepant. Blowing up the two smooth curves
is log crepant for the reduced central boundary (multiplicity two,
codimension two). Normalized base change is log crepant with the
reduced boundary, by the ramification formula. A1 resolution is
crepant; its central component has multiplicity one in the displayed
charts. The original relative canonical is trivial by the double
cover formula K_B + O(2,2)=0, so the reduced model has trivial
relative canonical. This gives a Kulikov model over the quadratic
base change.

## Components and topology

The six rational components are S+, S-, Ex0, Exinf, Ey0, Eyinf.
The two Ex components are normalized double covers of ruled
exceptionals with generic fiber a P1 double cover branched at two
sections; they are rational conic bundles. At each of their two
endpoints those sections meet; the conic splits into two branches,
and A1 resolution gives a chain of three rational curves. The
two Ey components are ruled exceptionals over the remaining edge
curves, with smooth P1 fibers, including the endpoints. The small
resolution's 16 exceptional curves are curves on one of the strict
graphs, not additional central surfaces. The strict graphs acquire
no further point blowups in the displayed charts.

Every S± meets each E_i, and Ex_i meets Ey_j at each of the
four original corners. There are no other double curves. At each
corner there are two triple points (one on each S±).
The dual complex is therefore the join of three two-point sets
(opposite pairs S±, the two Ex, and the two Ey), the octahedral S²:
6 vertices, 12 edges, 8 faces. Exact boundary matrices have ranks
5 and 7, giving Betti numbers (1,0,1). Every link is a square.
All components and double curves are rational. Classical Type III
Kulikov/Clemens-Schmid then gives N³=0, N²≠0, one size-three
unipotent block on H², rank N=2 and rank N²=1. Its weight-graded
dimensions on H² are (1,20,1) in weights 0,2,4; the two invariant
ruling classes subtract from the middle dimension, giving
(1,18,1) on the compact anti-invariant rank-20 module.

## Descent: original zero monodromy, not just its square

The quadratic base-change involution s↦-s is identity on the
original coordinates and acts as k↦-k, hence b↦-b, in the
resolution charts. It preserves all six components, all 12 double
curves and all 8 triple points individually, so acts trivially on
the dual complex. It acts trivially on H² of the strict graphs and
the two ruled Ey. On each Ex conic bundle, it exchanges the outer
two curves of each three-component degenerate fiber and preserves
the middle exceptional. The fiber sum is invariant. A generic
fiber and a ramification section give two invariant dimensions;
each of two special fibers adds two dimensions, one invariant and
one anti-invariant. The Ex component has b2=6, deck eigenspaces
4 and 2, respectively. Component H² dimensions in total are
18+2+6+6+2+2=36, with exactly four deck anti-invariant dimensions.

In the equivariant weight spectral sequence, the cohomology of
double curves and triple points carries trivial deck action, as do
the weight 0 and weight 4 terms of the dual sphere. Thus the
four component (-1) classes survive in Gr2, with no negative deck
eigenspaces at weights 0,4. The semisimple part of the original
monodromy T0 is the action of this finite base-change deck group
on the weight-graded limit (inverse convention has same signs).
The nilpotent block belongs to the positive eigenspace.
The two globally fixed ruling classes have original eigenvalue +1.
On the anti-invariant compact rank-20 cohomology we obtain

    T0 ~ J3(1) + I13 + (-I4),
    T0² unipotent with one J3(1) and 17 size-one blocks.

This is the geometry-derived rational Jordan type, not an explicit
integral conjugating matrix. The exponent classes modulo integers
are 0 (16 times) and 1/2 (4 times). This supplies a marked test
for the order-20 scalar annihilator; its integer indicial roots
are not thereby determined.

## Constraints on global vanishing pairing

In each degenerate Ex fiber, the three reduced rational components
form a chain. The fiber pairs trivially with each component, so their
self-intersections are (-1,-2,-1); the difference of its two outer
curves has square -2. Differences from distinct fibers are
orthogonal. The four deck-anti component classes have rational
intersection form diag(-2,-2,-2,-2), which survives in the
anti-invariant part of the weight-2 spectral sequence (all other
terms deck-positive). The weight-polarized pairing on Gr2 is
induced by the sum of component pairings. Thus the original T0
negative eigenspace is negative definite over Q. No primitive
integral saturation is asserted.

Choose compatible based loops around the 32 finite nonzero A1 nodes,
zero and infinity. T_infinity=-I on the rank-20 module, so the
ordered finite reflection product M is conjugate to -T0^(-1)
(up to orientation conventions). Its Jordan type is
J3(-1)+(-I13)+I4, trace -12, determinant 1.
Let W be the span of the 32 transported vanishing vectors.
The image of M-I is contained in W by telescoping the reflection
product. Thus W contains the 16-dimensional generalized +1
eigenspace of T0. The orthogonal complement of this nondegenerate
space is the negative definite four-dimensional T0=-1 space.
Consequently W itself is nondegenerate, and the global 32-vector
Gram matrix has rank between 16 and 20. Its exact entries,
integral structure and actual rank are not yet computed.
These constraints apply to each of the nine pencils.

Classical inputs: D. Morrison, *The Clemens-Schmid exact sequence and
applications*, section 4(d), https://web.math.ucsb.edu/~drm/papers/clemens-schmid.pdf;
semistable weight spectral sequence and its equivariance under base
change; adjunction and the Picard-Lefschetz formula as in the prior
compact certificate. The equivariant descent and chart gluing here
are a written proof to review, not a numerical or kernel-verified
monodromy calculation.

Replay:
```sh
python src/kalmar_zero_semistable.py --json-out /tmp/zero.json
```
