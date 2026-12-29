# Exact parameter-cell and compatible simplicial frontend

Scope: a genuine full complex one-parameter algebraic support family in
a smooth projective surface, not an arbitrary CAD/triangulation algorithm
or an unsolved Hodge case. This is the first explicit frontend for the
supported-homology contract. Classical polyhedral and projective
homeomorphisms are stated and proved below; their topology is not yet
formalized in Lean. Finite combinatorics and rank are independently replayed
with exact rational arithmetic.

## 1. Ambient geometry and support equations

Let X = CP^1 x CP^1 in CP^3 under Segre coordinates z_ij = u_i v_j.
The ambient equation is z00 z11 - z01 z10 = 0. For parameter [s:t]
in CP^1, define the reduced support

    Y_[s:t] = ({[1:0], [s:t]} x CP^1) union (CP^1 x {[1:0]}).

These are actual projective algebraic sets: put f = u1(s u1 - t u0)
and set f v1 = 0 on the product. Equivalently impose on the Segre
quadric the two quadratic equations

    s z11 z10 - t z11 z00 = 0,
    s z11^2 - t z11 z01 = 0.

Indeed they are f v1 v0 = f v1^2 = 0, and (v0,v1) is not the zero pair.
The symbolic frontend verifies the substitutions exactly. At t=0 the
two vertical components coincide; multiplicity is not needed for the
topological support image.

## 2. Complete parameter stratification and pair transport

On s != 0 write b=t/s=u+iv. Partition CP^1 as follows:

| Cell | Condition | Representative | Real dimension |
|---|---|---|---:|
| Zero | b=0 | 0 | 0 |
| Infinity | s=0 | infinity | 0 |
| Positive real | v=0,u>0 | 1 | 1 |
| Negative real | v=0,u<0 | -1 | 1 |
| Upper half-plane | v>0 | i | 2 |
| Lower half-plane | v<0 | -i | 2 |

Coverage and disjointness follow exactly from the trichotomy of real
signs. The finite positive-dimensional cells are convex semialgebraic
rays or half planes (open cells; e.g. y>0 is semialgebraically
homeomorphic to R via y-1/y). On any non-singleton cell with
representative a, the holomorphic projective automorphism

    [u0:u1] -> [u0:(b/a)u1]

on the first factor, identity on the second, maps Y_a to Y_b.
It preserves the fixed zero fiber, maps a to b and fixes the horizontal
component. Its inverse is scaling by a/b. The maps are semialgebraic
in real and imaginary parts because b and a are nonzero. The polynomial
identity f_b((b/a)z)=(b/a)^2 f_a(z) in the affine coordinate is checked.
For the singleton cells take identity. Along the straight-line path
from a to b the map is a homotopy beginning at identity, since the path
stays within the cell and never crosses zero. Thus it induces identity
on ambient homology; the image subspace at each representative is
literally the same on the whole corresponding cell, not merely isomorphic.

This certifies the whole parameter plane plus infinity, not a search
with a hidden real-rational or bounded-height restriction. It does not
address an arbitrary parameter family.

## 3. Compatible finite triangulation

Triangulate first CP^1 by the boundary of the octahedron with vertices
(0,0,±1), (±1,0,0), (0,±1,0). For the second use the tetrahedron vertices

    (0,0,2), (1,0,-1), (-1,1,-1), (-1,-1,-1).

The exact frontend enumerates supporting facet planes, checks every
facet triangular, verifies origin is in the interior by a strictly
positive barycentric expression and full-dimensional affine span, and
checks oriented facet boundaries cancel. The radial map v -> v/||v||
is a homeomorphism from each convex polyhedron boundary onto S^2:
each ray from the interior origin intersects the boundary exactly once;
the map is a continuous bijection from compact to Hausdorff. The
standard stereographic projective coordinate on the unit sphere is

    w=(X+iY)/(1+Z), infinity at south pole.

The inverse finite chart is (2 Re w, 2 Im w, 1-|w|²)/(1+|w|²);
it extends continuously at infinity. These formulas are semialgebraic.
Orientation agrees with complex orientation at w=0. All six parameter
representatives occur at vertices of the octahedron; the second
tetrahedron's first vertex gives w=0.

For ordered faces f,g the staircase subdivision triangulates f x g via
the monotone paths in the ordered vertex grid. To see compatibility,
represent a point of a simplex by barycentric weights and insert its
cumulative partial sums into [0,1]. Merge the two sets of cumulative
partial sums into a common subdivision: the lengths of the resulting
intervals are barycentric weights on the successive vertices of the
monotone path. Tied sums produce zero weights and common faces. This
gives the inverse to the vertexwise projection and agrees on faces,
proving the geometric product triangulation. For a triangle pair there
are binom(4,2)=6 monotone paths.

Each support is a union of vertex times sphere and sphere times vertex,
therefore a subcomplex of this fixed ordered product. No arbitrary
chain provenance or numerical topological identification is assumed.
The ambient f-vector is (24,156,424,480,192). The collision support has
f-vector (9,18,12,0,0), all other supports (12,24,16,0,0).

## 4. Exact rational homology and reduced engine contract

The program constructs every boundary matrix by alternating face
deletion, checks d2*d3=0, verifies cocycles annihilate all 3-boundaries
and verifies the support inclusion chain-map identity on every
2-simplex. Exact sparse rational elimination gives ambient boundary
ranks 133 and 289, hence H2 dimension 424-133-289=2.
Support d2 ranks are 10 (collision) or 13 (other cells), and no
support 3-simplices occur, so H2 dimensions are 2 or 3, respectively.

Choose oriented sphere fundamental chains using determinant signs.
Pull back a 2-cochain from one oriented triangle of each factor,
normalized to pair to 1 with that factor's fundamental chain.
The two resulting ambient cocycles a,b satisfy exact evaluations

    horizontal sphere: (a,b) = (1,0),
    vertical sphere:   (a,b) = (0,1).

The rank result proves that this evaluation is an isomorphism on
H2(X,Q) with inverse given by the two explicit coordinate spheres.
Similarly the disjoint triangle supports and exact rank prove that
the component fundamental cycles form a basis of H2(Y,Q). Thus
the reduced two-row inclusion used by the WST chain engine is a
verified coordinate representation, not merely a guessed matrix.

For the primitive class r=a-b with respect to h=a+b, hr=0
in Q[a,b]/(a^2,b^2), and the homology functional is (1,-1).
PD(r)=[vertical]-[horizontal]. The explicit simplicial chains
reconstruct it with no boundary correction and pair to -2. Every
cell has image rank 2. The support component multiplicity change
at the collision is nevertheless retained and verified.

The reduced input has schema wst-hodge-support-search/v1 with the six
leaves in a single group. The existing supported homology gate when
run on this reduced model independently confirms rank, detection,
and complete reconstruction for all six cells. This is one bounded
geometric family with an actual exhaustive cell partition. It
neither provides a complete search over all bounded-degree support
equations on X nor proves general Hodge existence.

## 5. Reproduce

    python3 src/hodge_parameter_cell_frontend.py --gate \
      --json-out /tmp/hodge-parameter-cell-frontend.json \
      --search-out /tmp/hodge-parameter-cell-search-input.json

To emit the unreduced simplicial chains for individual examination:

    python3 src/hodge_parameter_cell_frontend.py --cell zero \
      --chain-out /tmp/hodge-parameter-cell-zero-chains.json

The complete replay is under one second in the local check. The
stored JSON certificates contain sparse fundamental chains and
reconstruction coordinates, exact ranks and the reduced engine input;
full matrices can be regenerated from the explicit finite triangulation.

Next generalization: arbitrary products of moving point fibers,
families with nontrivial singular intersections, and higher-dimensional
ambient varieties, then a separately checked general semialgebraic
triangulation/QE frontend. In particular, this example is complex
dimension two, not the general fourfold existence obligation.
