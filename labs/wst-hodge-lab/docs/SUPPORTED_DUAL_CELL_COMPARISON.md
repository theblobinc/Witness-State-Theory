# Supported integral duality by signed barycentric dual cells

**Status (2026-12-28 UTC):** classical finite-chain derivation at explicit
combinatorial triangulation and ordinary cellular/singular comparison
premises. No new Lean qualification, actual Fermat triangulation, Thom
class or unconditional geometric theorem is asserted. This supplies a
finite alternative to the regular-neighborhood step in
[the integral Cartier cap comparison](INTEGRAL_CARTIER_CAP_AND_HYPERPLANE.md).
It is separate from the actual singular-chain and relative-quotient drafts.

## 1. Precise finite input

Let \(T\) be a finite oriented **combinatorial** triangulation of a closed
real \(m\)-manifold \(M\), with an identified realization
\(|T|\cong M\). Let \(K\subset T\) be a subcomplex representing a closed
support. An arbitrary finite triangulation of a topological manifold
does not by itself supply the required combinatorial link spheres;
the triangulation and its PL compatibility are explicit premises.
For the sextic, its reference planes and the closed algebraic bad
loci, the compatible triangulation and comparison to their analytic
topology must still be instantiated.

Give the vertices a common total order and each simplex its induced
ordered orientation. Give each top simplex \(\Delta\) the coefficient
\(o_\Delta=\pm1\) comparing that orientation with the manifold
orientation. On every shared codimension-one face, the coefficients
of the two incident top simplices cancel. This uses the orientation
on \(M\), not any residue or numerical Hodge input.

The barycentric subdivision has a vertex \(b_\sigma\) for every
nonempty simplex \(\sigma\) of \(T\); its simplices are strict flags.
For a \(p\)-simplex \(\sigma\), the closed dual block \(D_\sigma\)
consists of flags whose first simplex contains \(\sigma\).
It is a cone on the subdivided link, hence a closed PL
\((m-p)\)-ball by the combinatorial manifold hypothesis. Its interior
is the corresponding open cell: flags starting at \(\sigma\), away
from the proper coface blocks. The dual blocks form a finite regular
CW decomposition \(T^*\), and
\(\partial D_\sigma=\bigcup_{\tau\supsetneq\sigma}D_\tau\).
These statements include the top-simplex case, where the block is one
point. See Hatcher, [Algebraic Topology, §3.3, dual cell discussion](https://pi.math.cornell.edu/~hatcher/AT/ATch3.pdf#page=48)
for the primal/dual cell approach; we fix its integral signs explicitly below.

## 2. Exact oriented flag formula, not a determinant assumption

For each incident oriented top simplex \(\Delta\supset\sigma\), a full
flag beginning at \(\sigma\) is specified by an ordering
\((v_1,\ldots,v_{m-p})\) of the complementary vertices:
\[
b_\sigma,\quad b_{\sigma\cup\{v_1\}},\quad\ldots,\quad b_\Delta.
\]
The ordered vertices of \(\sigma\) followed by this list form a
permutation of the ordered vertices of \(\Delta\). Denote its sign
by \(s\). Give this oriented barycentric simplex coefficient
\(o_\Delta s\) in the chain representing \(D_\sigma\).

The convention orients the dual normal with the primal tangent
orientation first. Indeed the columns given by differences of
successive barycenters add a positive multiple of the newly added
vertex direction modulo the earlier span, so the determinant is
triangular with positive diagonal after ordering the vertices as
above. Thus the sign of the ambient basis is exactly \(o_\Delta s\).
The same signs define the integral dual cell without a numerical
geometric normal determinant.

Compute the signed boundary of this chain:

* Deleting a strictly intermediate flag vertex has a mate obtained
  by exchanging the two consecutive newly added vertices. The
  remaining flag is identical and the coefficients are opposite.
* Deleting the last vertex leaves a flag terminating at a
  codimension-one simplex. The same remaining flag arises from
  its other incident top simplex, with the opposite coefficient
  by the chosen manifold orientation. This uses the closed
  manifold hypothesis.
* Only deleting the first flag vertex remains. Put
  \(\tau=\sigma\cup\{v_1\}\) and let \(i\) be the position of \(v_1\)
  in the ordered vertices of \(\tau\), numbered from zero.
  Inserting the appended vertex into that position changes the
  permutation by \((-1)^{p+1-i}\). Since the primal incidence is
  \([\tau:\sigma]=(-1)^i\), the surviving coefficient relative to the
  oriented flag of \(D_\tau\) is exactly
  \((-1)^{p+1}[\tau:\sigma]\).

Consequently, for \(p<m\),
\[
\boxed{\displaystyle
\partial D_\sigma=
(-1)^{p+1}
\sum_{\tau\supset\sigma,\ \dim\tau=p+1}
[\tau:\sigma]D_\tau .}
\]
This is an equality of actual signed chains in the common
barycentric subdivision before passing to cellular chains. For
\(p=m\) both sides are zero (ordinary, unaugmented chains). A
proof assistant can split it into a flag pairing and a finite
reindexing theorem. No Thom comparison is used.

## 3. The complement has a specific finite deformation retract

In the barycentric subdivision, \(\operatorname{sd}K\) is a full
subcomplex. Its complementary full subcomplex \(L_K\) has vertices
\(b_\tau\) with \(\tau\notin K\). Since a simplex outside \(K\)
has every coface outside \(K\), \(L_K\) is exactly the dual-cell
subcomplex consisting of the cells \(D_\tau\) for \(\tau\notin K\).

For \(x\in |T|\setminus |K|\), write its barycentric-subdivision
coordinates as \(\lambda_\tau(x)\). Put
\[
q(x)=\sum_{\tau\notin K}\lambda_\tau(x)>0.
\]
The positivity follows from fullness of \(\operatorname{sd}K\).
Define \(r(x)\) by the coordinates
\[
r(x)_\tau=
\begin{cases}
\lambda_\tau(x)/q(x),&\tau\notin K,\\
0,&\tau\in K .
\end{cases}
\]
Its support is contained in the original flag, so it belongs to
\(L_K\). The straight barycentric interpolation
\(H(x,t)=(1-t)x+t\,r(x)\) stays in that same simplex and outside
\(|K|\), because the complementary mass is
\((1-t)q(x)+t>0\). The formulas agree on faces and are continuous on
the complement; they fix \(L_K\) pointwise. Thus they supply a
strong deformation retraction of the actual complement onto
\(|L_K|\), not a numerical approximation to a neighborhood.

The map of pairs
\((|T|,|L_K|)\to(|T|,|T|\setminus |K|)\) is the identity on the
ambient space. Relative singular cohomology and its long exact
sequence identify the induced map as an isomorphism. With the
cellular-to-singular comparison for the finite CW pair, this yields
\[
H^k(M,M\setminus|K|;\mathbb Z)
\cong H^k_{\rm cell}(T^*,L_K;\mathbb Z).
\]
These standard comparison theorems are genuine dependencies; the
explicit relative singular quotient draft does not yet establish
them.

## 4. Supported duality is an incidence correspondence

The relative dual cellular cochain group in degree \(k=m-p\)
has the integral basis \(D_\sigma^*\) indexed by \(p\)-simplices
\(\sigma\) of \(K\), because it vanishes on \(L_K\). Define
\(J_p(D_\sigma^*)=\sigma\). By the oriented flag boundary formula,
for \(p>0\),
\[
J_{p-1}\,\delta=(-1)^p\partial\,J_p.
\]
The degree-dependent sign does not affect kernels or images.
If a strict degree-reversed chain isomorphism is desired, replace
\(J_p\) by \((-1)^{p(p+1)/2}J_p\). Thus the unsigned-on-basis
version gives the integral supported duality
\[
H^k(M,M\setminus |K|;\mathbb Z)
\cong H_{m-k}(|K|;\mathbb Z)
\]
with the specified primal/normal orientation convention.

This identification is natural under inclusions of subcomplexes
\(K_1\subset K_2\). On the dual CW side, \(L_{K_2}\subset
L_{K_1}\), so a cochain supported on \(K_1\) is included by zero
extension into the group supported on \(K_2\). Under \(J\)
this is precisely the simplicial chain inclusion \(K_1\to K_2\).
The complement comparison uses the actual maps of pairs, so the
cohomological inclusion is the usual forget-part-of-supports map.
Taking \(K_2=T\) gives the ambient dual-cell identification.
The remaining comparison of this oriented identification with
the singular Alexander–Whitney cap product and \([M]\) is a
separate chain-homotopy/local-orientation theorem; the finite
incidence identity alone does not certify that comparison. In
particular, do not discharge Chern or Chow by declaring \(J\)
to be the actual cap map.

For the codimension-at-least-two bad locus \(W\) in a complex
\(n\)-fold, a compatible dimension-preserving triangulation has
\(\dim_{\mathbb R}|W|\le 2n-4\). Hence the finite relative dual
cell cochain groups themselves vanish in degrees 2 and 3:
there are no \(2n-2\) or \(2n-3\) dimensional simplices of \(W\).
This gives the precise support-vanishing step in the Cartier
triple restriction without constructing a smooth regular
neighborhood. The relative triple long exact sequence and
the local Thom generator/winding identification are still
needed for the integral Cartier comparison.

## 5. Reproducible exact orientation controls

The accompanying [audit_supported_dual_cells.mjs](../src/audit_supported_dual_cells.mjs)
runs the independent signed-flag expansion of the boxed boundary
formula for combinatorial manifolds given by the oriented boundary
of one \((m+1)\)-simplex. The top-simplex signs are the alternating
boundary coefficients, and all dual flag signs are computed by
actual permutation inversion counts. The left side independently
deletes each flag vertex and accumulates signed simplex keys; the
right enumerates actual primal cofaces with their incidence signs.
Cancellation and equality are compared as sparse integer maps.

| Real ambient dimension \(m\) | Primal degrees \(p\) |
|---:|---|
| 4 | 0, 1, 2 |
| 6 | 3, 4 |
| 8 | 4, 5, 6 |

All **749 dual blocks**, **39,216 signed maximal flags** and
**186,648 boundary-deletion terms** passed the exact comparison.
The tests exercise the degree range used for supported Cartier
and middle-class cohomology, including both parity signs.
Reproduce from the lab root:

~~~sh
node src/audit_supported_dual_cells.mjs
~~~

These spheres are controls, not triangulations of the actual
Fermat sextic, plane, graph resolution or bad support. No
additional audited Lean declarations or rank certificates are
claimed. A finite triangulation data model can reuse the flag
incidence proof; next gates are actual compatible triangulation,
orientation fundamental class, cellular/singular comparison,
relative pair/triple exactness and singular cap/local Thom
identification.
