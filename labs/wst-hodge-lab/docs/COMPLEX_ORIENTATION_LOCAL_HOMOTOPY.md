# Complex orientation change by explicit local homotopies

**Status (2026-12-28 UTC):** classical local orientation comparison
at an explicit derivative estimate, without presupposing a degree
formula for all real determinants. This complements the kernel-qualified
[Fermat open ℂ⁴ charts](../lean/drafts/HodgeFermatFourCharts.lean),
[relative simplex class](../lean/HodgeRelativeSimplexCycle.lean)
and [actual relative pair-map transport](../lean/HodgeRelativePairMap.lean).
Actual smoothness, local orientation generator and geometric
fundamental class remain formal obligations.

## 1. Orientation comparison reduces to an actual pair homotopy

Let \(f\) be a transition between complex-coordinate charts
near an actual point, written after translation as a continuous map
of neighborhoods of zero with \(f(0)=0\). Suppose the derivative
at zero exists as an invertible complex-linear map
\(A:\mathbb C^d\to\mathbb C^d\) in the following concrete sense:
\[
f(v)=Av+r(v),\qquad
\lim_{v\to0,\ v\ne0}\frac{\|r(v)\|}{\|v\|}=0.
\]
This is the actual Fréchet differentiability estimate, not merely
the existence of directional derivatives of each coordinate.
Invertibility gives a lower bound
\(\|Av\|\ge\alpha\|v\|\) with
\(\alpha=1/\|A^{-1}\|_{\rm op}>0\).
Choose a sufficiently small positive-radius closed disk in the
chart domain so that \(\|r(v)\|\le\alpha\|v\|/2\)
there. Define, on that disk,
\[
H(t,v)=Av+t\,r(v),\qquad 0\le t\le1 .
\]
The map is continuous jointly, takes zero to zero, and
for every nonzero \(v\) satisfies
\[
\|H(t,v)\|\ \ge\ \|Av\|-t\|r(v)\|
\ \ge\ (\alpha/2)\|v\|\ >0 .
\]
It therefore is a **map-of-pairs homotopy**
from the restriction of the chart transition to the restriction
of its linearization,
\[
(D_\epsilon,D_\epsilon\setminus0)
\longrightarrow(\mathbb C^d,\mathbb C^d\setminus0).
\]
The target is the full vector space; it is unnecessary and generally
wrong to require the homotopy preserve a fixed target sphere.
This proves their maps on actual local orientation homology agree
by homotopy invariance of the relative singular chain functor.

The global coordinate chart theorem does not yet assert this
differentiability estimate. The actual local sixth-root branch,
insertion, ratio and inverse chart formulas identify the specific
functions for which the estimate must be established.
For the inverse transition, the complex chain rule would identify
the derivative as the inverse of \(A\), so invertibility follows
for a biholomorphic transition. A continuous transition alone
cannot supply it.

## 2. An invertible complex-linear map preserves the local generator

There is a direct pair homotopy proof that an invertible
complex-linear map \(A\) preserves the **actual** local orientation
class, without requiring a general theorem about the
topological degree of a real-linear transformation.

Every invertible \(d\times d\) complex matrix is a product
of elementary row additions, nonzero diagonal multiplications
and row interchanges (Gaussian elimination). Each is connected
to the identity through invertible complex matrices:

* For an elementary addition \(I+cE_{ij}\), \(i\ne j\),
  use \(I+t c E_{ij}\). Its inverse is
  \(I-t c E_{ij}\) because \(E_{ij}^2=0\).
* For a diagonal multiplier \(c\ne0\), choose a polar expression
  \(c=\rho e^{i\theta}\), \(\rho>0\), and use
  \(c(t)=\rho^t e^{it\theta}\) in that diagonal slot.
  The path never vanishes.
* A two-coordinate interchange is the product of a diagonal
  sign and elementary additions; equivalently use the real
  rotation on that two-dimensional complex-coordinate block
  from the identity to
  \(\begin{pmatrix}0&-1\\1&0\end{pmatrix}\), followed by a
  path for a diagonal \(-1\). Both parts remain complex-linear
  and invertible.

Products of the respective paths give a continuous path
\(A_t\) in \(\operatorname{GL}_d(\mathbb C)\), from identity
to \(A\). The map \((t,v)\mapsto A_t v\) is an actual homotopy
of the puncture pair, since \(A_t v\ne0\) for \(v\ne0\).
Thus \(A\) induces the identity on the local relative integral
homology group. Under an ordered real-simplex orientation model
\((\Re z_1,\Im z_1,\ldots,\Re z_d,\Im z_d)\), it carries its
chosen positive orientation generator to itself.

The usual determinant verification is an independent algebraic
check: the complexification of the underlying real linear
operator has conjugate blocks \(A,\overline A\), so its real
determinant is \(\det_{\mathbb C}(A)\overline{\det_{\mathbb C}(A)}
=|\det_{\mathbb C}(A)|^2>0\). The homotopy proof above however
reduces the actual local generator compatibility directly to
continuous invertible matrix paths and ordinary paired homology
functoriality. It need not formalize a general degree-sign theorem
first.

## 3. Consequence for the actual compact Fermat quotient

Apply the estimate and pair homotopy in §1 followed by §2
to each actual complex coordinate overlap. Once the normalized
chart formulas have the required complex differentiability and
invertibility, all local integral orientation generators agree
under the actual transitions. The existing
[explicit standard-simplex primitive generator induction](SIMPLEX_ORIENTATION_GENERATOR_INDUCTION.md)
gives the classical normalization for those local generators
at the relative exactness and subdivision/excision premises.
The constructive local orientation route thus has three
separate layers, not one blanket manifold axiom:

1. actual open complex-four-coordinate atlas and precise
   local **Fréchet** derivative/inverse compatibility;
2. actual relative simplex orientation generator and pair transport,
   followed by the support-preserving linearization homotopies;
3. local-to-global compact oriented manifold fundamental-class
   existence/uniqueness, or an actual compatible finite triangulation
   and local degree comparison.

The qualified actual compactness and Hausdorffness of \(X\)
supply hypotheses for the last layer. The same construction for
a smooth complex projective plane supplies its actual integral
degree-four orientation class; the actual continuous plane
inclusion then pushes this class into \(X\). These statements
are not yet discharged by the qualified chart/relative class
modules themselves.

## 4. Separate formal slices

The lower bound and nonzero homotopy estimate use only linear
norm inequalities and the actual residual bound. They can
be qualified independently of derivative typeclass imports
if those are not available. Packaging the derivative premise
as an actual limit is legitimate, but it remains conditional
until proven for the actual chart formulas. The actual
invertible-matrix path follows from explicit elementary
operations and the positive radius/angle path in \(\mathbb C^\times\);
its proof does not require a singular orientation assumption.
Then the actual integral pair homotopy invariance and
generator-normalization proofs discharge the topological steps.
No new qualification, rank or unconditional geometric theorem
is claimed by this classical argument.
