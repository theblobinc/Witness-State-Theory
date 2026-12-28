# Recursive affine subdivision: direct mesh estimate

**Status (2026-12-28 UTC):** classical exact estimate for the
actual recursive pieces already kernel-qualified in
[HodgeAffineSubdivision](../lean/drafts/HodgeAffineSubdivision.lean)
and [global singular subdivision](../lean/drafts/HodgeSingularSubdivisionMap.lean).
No new Lean qualification or small-to-full comparison is claimed.
This gives a more direct route to the mesh step of
[small-chain excision](SMALL_CHAIN_SUBDIVISION_EXCISION.md):
the proof works on literal ordered affine tuples, even degenerate
ones, without first identifying all pieces with nested-face flags.

## 1. Coordinate diameter in the actual standard simplex

The standard real simplex \(\Delta^m\) has nonnegative
barycentric weights \(w_k\) summing to one. Its topology comes
from the finite real-coordinate product via the weights embedding.
Use the coordinate supremum norm, avoiding a separate
Euclidean inner-product-space model.

For an ordered tuple \(v=(v_0,\ldots,v_n)\), let \(D\ge0\)
satisfy \(|w_k(v_i)-w_k(v_j)|\le D\) for all \(i,j,k\).
This is a finite condition; it bounds distances between any
two affine convex combinations of the tuple. Indeed, if
\(u=\sum_i\alpha_i v_i\) and \(u'=\sum_j\beta_jv_j\),
their coordinate difference is
\[
w_k(u)-w_k(u')=\sum_{i,j}\alpha_i\beta_j
(w_k(v_i)-w_k(v_j)).
\]
The triangle inequality bounds its absolute value by \(D\):
all weights are nonnegative and both sums equal one.
A corresponding one-combination argument bounds the distance
from a point whenever each original vertex differs from it
in every coordinate by at most the chosen bound.
Actual affine coordinate evaluation is qualified in
[HodgeAffineSimplex](../lean/drafts/HodgeAffineSimplex.lean).

## 2. Uniform center estimate

The recursive subdivision uses the qualified uniform center
\(b(v)\) with coordinate equal to the average of the \(n+1\)
tuple coordinates. For an arbitrary vertex \(v_i\),
\[
w_k(b)-w_k(v_i)=\frac{1}{n+1}
  \sum_{j\ne i}(w_k(v_j)-w_k(v_i)).
\]
The summation has precisely \(n\) terms, so
\[
\boxed{|w_k(b)-w_k(v_i)|\le\frac{n}{n+1}D.}
\]
By the convex-combination bound, the same estimate holds
between \(b(v)\) and every point in the convex hull of any
face subtuple. For dimension zero both points coincide.
The proof needs only finite sums, nonnegative weights, absolute
value and cardinality of a deleted-index set.

## 3. Induct directly on the qualified recursive constructor

A recursive piece in dimension \(n+1\) is the cone with
apex the actual uniform center \(b(v)\) and base a recursive
dimension-\(n\) piece of one of the deleted face tuples.
Prove simultaneously:

1. Every vertex of a recursive piece belongs to the convex
   hull of its input tuple.
2. Every pair of vertices in a piece has coordinate difference
   bounded by \(nD/(n+1)\) when its input has dimension \(n>0\)
   and coordinate diameter at most \(D\); for \(n=0\) the
   diameter is zero.

Dimension zero is immediate. At dimension \(n+1\), the new
apex is a convex combination of the whole tuple, while the
base vertices lie in the convex hull of the chosen face
by induction. This proves statement 1. Two base vertices
satisfy the inductive bound \(nD/(n+1)\), which is at most
\((n+1)D/(n+2)\). For an apex/base pair, apply §2 at the
higher dimension and the already-proved base convex-hull
membership. The apex-apex difference vanishes. This proves
statement 2 in the recursive successor case.

The whole affine image of the piece, not only its vertices,
then has that diameter bound by §1. Piece signs and repeated
vertices do not affect the estimate. There is no assertion of
a triangulation of the ambient manifold.

## 4. Iteration and actual smallness

The qualified global subdivision map and affine substitution
show that subdividing a piece again is composition of the
actual affine tuple maps. Hence for a canonical singular
\(n\)-simplex, every piece in the literal expansion of its
\(N\)-fold subdivision has domain image diameter at most
\[
D\left(\frac{n}{n+1}\right)^N.
\]
Take \(D=1\) on the canonical standard tuple: its barycentric
coordinates are 0 or 1. Positive dimension gives a factor
strictly less than one; dimension zero is a point and the
actual subdivision map is the identity there.

For a genuine continuous singular simplex and an open
cover of the ambient space, pull the cover back to its
compact standard simplex. Compactness of the standard
simplex for the finite-weight sup metric follows because
the weights image is the closed sum-one subset of
\([0,1]^{n+1}\). The pullback open cover has a positive
Lebesgue number. Choose \(N\) so the estimate is strictly
below that number. Every affine domain piece then lies in one
member of the pullback cover, and each resulting actual
singular simplex lies in one member of the original cover.
A finite integral chain admits one such \(N\), obtained by
taking the maximum over its finitely many singular generators.
No single uniform \(N\) for all singular simplices is needed.

Formal implementation needs the actual finite-coordinate
metric topology, uniform-center absolute-value estimate,
recursive piece vertex induction, affine substitution in
iteration, compactness/Lebesgue number and finite support of
the actual coproduct chain. Together with the actual
support-preserving subdivision homotopy and free relative
quotient, these yield the missing comparison argument.
There is no new qualified declaration or rank claim.
