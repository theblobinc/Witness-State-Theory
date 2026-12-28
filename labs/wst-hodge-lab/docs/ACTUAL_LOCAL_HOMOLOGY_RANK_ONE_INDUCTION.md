# Actual higher local rank-one homology: sphere induction

**Status (2026-12-28, 01:16 BC):** the actual higher-dimensional cubical local integral homology theorem is now kernel-qualified. The historical dependency plan below is retained as the proof architecture.
It uses the already qualified actual cube/sphere homeomorphism and
the actual two-open-cover chain comparison. The final proof uses the explicitly qualified actual two-cover connecting equivalence, not an assumed general Mayer–Vietoris sequence.

## 1. Use a shifted augmented complex, not an ad hoc H₀ convention

For any space \(Y\), define the nonnegative chain complex \(D(Y)\)
by \(D_0(Y)=\mathbb Z\) and \(D_{n+1}(Y)=C_n(Y;\mathbb Z)\),
with bottom differential the actual augmentation
\(\epsilon:C_0(Y)\to\mathbb Z\) sending every singular point to 1,
and the other differentials the actual singular boundary.
The relation \(\epsilon d_1=0\) holds by the actual endpoint
boundary formula. Then \(H_{n+1}(D(Y))=\widetilde H_n(Y;\mathbb Z)\)
for \(n\ge0\), using this augmented convention, and \(H_0(D(Y))=0\)
if \(Y\ne\emptyset\).

For a nonempty contractible \(Y\), the actual augmentation complex
is contractible: a continuous homotopy from identity to the
constant point gives the general singular prism homotopy; it is
compatible with augmentation and has zero shifted bottom term.
The constant-point chain map factors through the actual augmented
complex of a point. On a point, there is exactly one genuine
singular simplex per degree. The ordinary differential from
degree \(k\) to \(k-1\) has coefficient
\(\sum_{i=0}^k(-1)^i\), equal to 1 for even \(k\) and 0 for odd
\(k\), and the bottom augmentation is identity. Its augmented
complex has an explicit alternating identity/zero contraction
(in the shifted grading: \(h_n:D_n\to D_{n+1}\) is identity for
even \(n\) and zero for odd \(n\)). Combining this with the
prism gives a contraction of \(D(Y)\) without treating its H₀
as zero in the unaugmented complex.

The actual [all-degree prism homotopy](../lean/drafts/HodgeGeneralPrismHomotopy.lean) and [shifted augmented singular complex](../lean/HodgeAugmentedSingularComplex.lean) are now kernel-qualified. The point basis and alternating contraction, then the shifted augmentation-compatible prism wrapping, remain to be formally qualified.

## 2. Actual small-cover short exact sequence

For an actual two-open cover \(Y=U\cup V\), put \(I=U\cap V\)
and \(L=C_*(U)+C_*(V)\subset C_*(Y)\), actual inclusion images.
Then there is an exact sequence of actual chain complexes
\[
0\to C_*(I)\xrightarrow{(i_U,-i_V)}
 C_*(U)\oplus C_*(V)\xrightarrow{j_U+j_V}L\to0.
\]
This is a basis/image statement for genuine singular simplices:
each inclusion is injective on simplex labels, and an ambient
simplex which comes from both subspaces comes from their actual
intersection (its continuous representative lifts to \(I\)).
The kernel of the sum therefore consists exactly of opposite
copies of their common singular chains. Surjectivity onto \(L\)
is by its definition. A graded section picks for each included
simplex the first cover member that contains it.

Shift the positive degrees and add the actual degree-zero
augmentation row
\(0\to\mathbb Z\xrightarrow{(1,-1)}\mathbb Z^2
\xrightarrow{(1,1)}\mathbb Z\to0\).
The same maps commute with augmentations, so the actual
augmented sequence remains exact. Denote its middle by
\(M=D(U)\oplus D(V)\), intersection by \(D(I)\), and the
augmented small complex by \(D_L\). The previously qualified
actual [two-cover small-relative comparison](../lean/HodgeOpenCoverSmallRelative.lean)
at \(A=\emptyset\) gives small/full chain homotopy equivalence.
Its degree-zero chain maps preserve the actual augmentation:
inclusion does, and the retraction is homotopic to identity, so
their difference in degree zero is an ordinary boundary and has
augmentation zero. Thus the equivalence extends to the shifted
augmented complexes (bottom map identity).

When \(U,V\) are nonempty contractible, \(M\) is contractible by
§1. For every \(k\ge1\), the exact connecting map is then an
isomorphism
\[
H_{k+1}(D_L)\ \simeq\ H_k(D(I)).
\]
Together with small/full comparison this says
\(\widetilde H_k(Y)\simeq\widetilde H_{k-1}(I)\), including \(k=1\).
There is no direct addition of ordinary H₀ ranks.

For completeness the connecting isomorphism needs only explicit
cycle lifting, not the whole categorical LES. For a cycle \(z\)
in \(D_L\), choose a degreewise lift \(m\) in the middle; then
\(dm=i(a)\) for a unique \(a\) in the intersection complex, and
\(da=0\). If the lift changes, its difference is \(i(b)\), so
\(a\) changes by \(db\). If \(z\) changes by a boundary, lift its
preimage and apply the same argument. For surjectivity, a cycle
\(a\) in the intersection maps to a middle cycle, which bounds
since the middle is exact at that degree; its preimage \(m\)
projects to the required cycle. For injectivity, if \(a=db\),
subtract \(i(b)\) from \(m\), leaving a middle cycle, which
bounds by exactness at the other pertinent degree; project the
bounding chain. This is now kernel-qualified, both as an [explicit additive connecting isomorphism](../lean/drafts/HodgeAdditiveConnecting.lean) and as a [categorical integral ModuleCat connecting equivalence](../lean/drafts/HodgeModuleCatConnecting.lean) with the exact short-exact and acyclic-middle hypotheses. Concrete augmented small-cover exactness and contractibility still must be instantiated.

## 3. Sphere induction using the actual Euclidean sphere

The actual
[Euclidean sphere homeomorphism](../lean/HodgeCubeEuclideanSphere.lean)
identifies the boundary of the \(d\)-cube with \(S^{d-1}\)
defined by the finite real sum-of-squares equation.

For \(m\ge1\), the sphere \(S^m\) is covered by the complements
of its two opposite poles. Each stereographic chart identifies
its open set with \(\mathbb R^m\), which has the literal linear
contraction to zero. Their intersection, in either chart, is
\(\mathbb R^m\setminus\{0\}\), and actual continuous radial
normalization yields deformation retraction onto \(S^{m-1}\).
These explicit geometric maps, their actual continuity, inverse identities, nonzero denominators and homotopy endpoints are now [kernel-qualified](../lean/HodgeSphereCoverDeformation.lean). The discrete signed zero sphere and ordered boundary homeomorphism are also [qualified](../lean/HodgeSphereZeroModel.lean); its actual augmented H₁ computation remains in progress.

Apply §2 and actual homotopy invariance to obtain
\[
\widetilde H_m(S^m;\mathbb Z)
\simeq \widetilde H_{m-1}(S^{m-1};\mathbb Z).
\]
The base \(S^0\) is two points. The actual boundary two-vertex
calculation in [HodgeIntervalBoundary](../lean/HodgeIntervalBoundary.lean)
gives its reduced H₀ generator as the difference of the two
vertices, identified with \(\mathbb Z\). Thus induction gives
\(\widetilde H_m(S^m;\mathbb Z)\cong\mathbb Z\) for all \(m\ge0\).

This induction supplies the **group rank**, not the sign of an
arbitrarily selected generator. The actual cubical class and its
ordered dual evaluation +1 (once both actually descend) independently
supply the sign and primitivity.

## 4. Actual local integral relative generator

The centered closed \(d\)-cube \(B^d\) is contractible and its
boundary has the genuine sphere model above. The actual relative
connecting map for \((B^d,\partial B^d)\) gives
\[
H_d(B^d,\partial B^d;\mathbb Z)
\simeq\widetilde H_{d-1}(\partial B^d;\mathbb Z)
\simeq\mathbb Z.
\]
This follows from the same lifted-cycle construction applied to
the augmented actual short exact sequence of the pair; the
ambient augmented complex is contractible. The actual interval
relative generator has already been kernel-qualified, so \(d=1\)
also has the direct proof.

The actual [closed cube contraction](../lean/HodgeCubeAmbientContraction.lean) to its center is now qualified. The [general relative signed prism](../lean/drafts/HodgeGeneralPrismRelative.lean), together with actual punctured-cube deformation and the nested relative exact sequence, now independently qualifies actual [boundary and collar to point-support relative chain and cochain equivalences](../lean/HodgeCubePunctureRelative.lean), with induced homology and cohomology isomorphisms. This does not assert a continuous retraction of the closed cube to its boundary.

In a group isomorphic to \(\mathbb Z\), an element with an
integral evaluation +1 is the full primitive generator, not merely
a split primitive element. Thus the actual cubical cup route and
this rank-one induction are complementary and essential: neither
is a substitute for the other.

The [actual full-relative cubical orientation](../lean/HodgeCubePairPrimitive.lean) is now qualified, including evaluation +1, nonzero class and split integral summand. The remaining Lean slices are actual augmented point contraction and prism wrapper; actual two-open-cover exact image sequence and augmentation extension; actual shifted augmented relative sequence; actual reduced H₀ of the zero sphere and sphere induction; then actual entire-group rank-one and signed generator identification. All other dependencies listed above have exact public receipts. This plan concerns local orientation and does not
yet prove a global fundamental class, Thom class, Poincaré duality,
Chern comparison or Hodge theorem.

## Verified dependency checkpoint, Dec 28 00:03 BC

- [Actual zero sphere rank one](../lean/HodgeSphereZeroReduced.lean): H₁(D(S⁰))≃ℤ, ordered vertex difference evaluates +1.
- [Actual augmented point](../lean/HodgeAugmentedPointContraction.lean): D(point) is contractible and its homology vanishes in all degrees. [Actual ordinary prism lift](../lean/HodgeAugmentedSingularHomotopy.lean) to augmented complexes is qualified, with bottom homotopy zero.
- [Actual augmented small cover](../lean/HodgeAugmentedSmallCover.lean): signed left inclusion, sum right map and exactness in every degree, including the bottom augmentation row. [Actual image intersection](../lean/HodgeSmallCoverIntersection.lean) independently supplies the genuine singular simplex overlap identity. The augmented small-to-full comparison and middle acyclicity remain to qualify.
- [Actual relative augmented sequence](../lean/drafts/HodgeAugmentedRelativePair.lean) has degreewise exactness and the shifted relative connecting isomorphism under two adjacent ambient acyclicity premises. [Actual cube-boundary augmented sphere equivalence](../lean/HodgeCubeBoundaryAugmented.lean) qualifies induced all-degree homology transport.
- [Actual puncture homology reduction](../lean/HodgeCubeLocalSphereReduction.lean) now composes the actual relative connecting map, cube boundary/sphere homeomorphism and actual boundary-to-puncture homology equivalence, giving H_{n+1}(B^{n+1},B^{n+1}−{0})≃H_{n+1}(D(S^n)) assuming ambient augmented acyclicity. [Actual puncture orientation](../lean/HodgeCubePuncturePrimitive.lean) proves that the ordered original cube chain's homology class splits an integral summand through the closed functional with value +1.
- Thus the outstanding rank-one endpoint has been reduced to the actual augmented acyclicity of contractible spaces, small-cover comparison and sphere induction. The point-support orientation is not yet asserted as an isomorphism of the *entire* local group until rank one is qualified.

## Final qualification, Dec 28 01:16 BC

The actual [sphere rank-one theorem](../lean/HodgeSphereRankOne.lean) and [actual cubical local theorem](../lean/HodgeCubeLocalRankOne.lean) are fully kernel-qualified. The latter returns actual H_{n+1}(B^{n+1},B^{n+1}−{0}) ≃+ ℤ for all n≥0, and the canonical integral orientation isomorphism with forward actual cocycle evaluation and inverse actual ordered cube class map. The class evaluates +1. [Sphere receipt](../witnesses/lean-sphere-rank-one-qualification.json) and [local cube receipt](../witnesses/lean-cube-local-rank-one-qualification.json) verify exact pinning and 6+3 standard-only declarations, rc0, no sorryAx. The prior explicit unqualified drafts and timeout reports are retained solely as historical status. No geometric global orientation or Hodge theorem claimed. The next work is actual normal-ball and open-neighborhood transport, chart transitions, support gluing, fundamental class and Thom/Chern.
