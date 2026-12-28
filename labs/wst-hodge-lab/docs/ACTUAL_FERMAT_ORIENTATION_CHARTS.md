# Actual Fermat quotient: compactness, smooth local charts and orientation

**Status (2026-12-28 UTC):** classical topological geometry of the
actual space constructed in
[HodgeFermatSingularBetti](../lean/HodgeFermatSingularBetti.lean).
It gives explicit geometric inputs for the ordinary integral
fundamental class. No new Lean-qualified compactness, manifold,
orientation, or fundamental-class theorem is claimed. This is
independent of the global projective **scheme** gluing and its
purity/Chow comparison.

## 1. The actual quotient is compact and Hausdorff

Let \(F(x)=\sum_{i=0}^5 x_i^6\) on \(\mathbb C^6\), and define
\[
Y=\{x\in\mathbb C^6:x\ne0,\ F(x)=0\},
\qquad X=Y/\mathbb C^\times .
\]
The setoid and quotient topology are precisely the ones in the
qualified singular Betti construction. Write \(\pi:Y\to X\)
for its projection. Because multiplication by any nonzero
complex number is a homeomorphism of \(Y\), the saturation of
an open subset \(O\subset Y\) is the union of its scalar
translates, hence open. The quotient map \(\pi\) is open.
This proves the quotient-chart restriction property used below.

Put \(N(x)=\sum |x_i|^2>0\). Every equivalence class has a
representative \(x/\sqrt{N(x)}\) on the unit sphere. This
normalization preserves the Fermat equation by homogeneity.
The intersection of that sphere with the zero set of the
continuous polynomial \(F\) is closed in a compact sphere
in the finite-dimensional real vector space underlying
\(\mathbb C^6\). Its projection onto \(X\) is a continuous
surjection, proving compactness of the actual quotient.

Hausdorffness can be established independently of a general
projective-space theorem. Define the Hermitian rank-one matrix
\[
P(x)_{ij}=\frac{x_i\overline{x_j}}{N(x)}.
\]
The denominator is positive on \(Y\). Each entry is continuous,
and multiplication by \(c\ne0\) multiplies numerator and
denominator by the same positive factor \(|c|^2\), so this map
descends continuously to \(X\) by the universal property of the
quotient topology. It separates scalar orbits: if \(P(x)=P(y)\),
choose \(j\) with \(x_j\ne0\). Then \(P(x)_{jj}>0\) forces
\(y_j\ne0\), and for every \(i\)
\[
\frac{x_i}{x_j}
=\frac{P(x)_{ij}}{P(x)_{jj}}
=\frac{P(y)_{ij}}{P(y)_{jj}}
=\frac{y_i}{y_j}.
\]
Thus \(y=(y_j/x_j)x\). Conversely scalar equivalence already
gives equality of matrices. The continuous descended map is
injective into a finite-dimensional Hausdorff matrix space,
so \(X\) is Hausdorff. Since it is compact, the map is a homeomorphism
onto its image. No abstract identification with analytic Proj is
needed for these topological assertions; that scheme comparison
remains separate.

## 2. Actual affine charts by orbit normalization

For each \(j\), let \(X_j\subset X\) consist of projective points
whose \(j\)-th coordinate is nonzero. This is well-defined, and
its inverse image \(Y_j\) is open and saturated, so \(X_j\) is
open. By the quotient property and the preceding openness,
the ratio map
\[
[x]\longmapsto(x_i/x_j)_{i\ne j}
\]
is continuous with target the affine space
\[
Z_j=\left\{u\in\mathbb C^5:1+\sum_{i\ne j}u_i^6=0\right\}.
\]
The inverse inserts the coordinate \(1\) at \(j\) and takes
the projective orbit; this map is continuous because it
factors through \(Y_j\). Both composites are identities:
normalization uses the scalar \(1/x_j\), and two normalized
representatives with coordinate \(1\) can differ by a scalar
only if it equals \(1\).

Thus these are actual homeomorphisms of the normalized
affine hypersurfaces with genuine opens of the defined quotient.
The transition on \(X_j\cap X_k\) divides all coordinates by
the nonzero \(k\)-th normalized coordinate and reinserts a
\(1\). The formulas are mutually inverse and holomorphic.

## 3. An explicit local complex four-dimensional parameter chart

Consider a point of \(Z_j\). At least one other normalized
coordinate \(u_k\) is nonzero: otherwise the defining polynomial
would have value \(1\), not zero. Fix such a \(k\) and write
\(v\in\mathbb C^4\) for the other four coordinates
\(i\notin\{j,k\}\). The equation becomes
\[
u_k^6=g(v),\qquad g(v)=-1-\sum_{i\notin\{j,k\}}v_i^6.
\]
At the chosen point \((v_0,u_{k,0})\), \(g(v_0)=u_{k,0}^6\ne0\).
Choose an open neighborhood of \(v_0\) with
\(|g(v)/g(v_0)-1|<1\) and sufficiently small to stay in a
disk on which the principal analytic logarithm of the ratio
is defined. The function
\[
\rho(v)=u_{k,0}\exp\!\left(\frac16
 \log(g(v)/g(v_0))\right)
\]
is continuous and holomorphic, equals \(u_{k,0}\) at \(v_0\),
and satisfies \(\rho(v)^6=g(v)\).
The other five solutions at any such \(v\) are
\(\zeta^a\rho(v)\) with \(a=1,\ldots,5\) and
\(\zeta=\exp(2\pi i/6)\). Shrinking the neighborhood makes the
six images stay in pairwise disjoint small disks around their
distinct values at \(v_0\). Therefore the graph of \(\rho\) is
an **open** subset of \(Z_j\) in a sufficiently small product
neighborhood, and projection to \(v\) is a homeomorphism with
inverse \(v\mapsto (v,\rho(v))\).

This explicitly provides a local complex four-dimensional
chart at every point of the actual quotient. The same result
is the complex implicit-function theorem applied to
\(\partial F/\partial u_k=6u_k^5\ne0\); the root formula
also specifies a chart without assuming a globally chosen
sixth root on all of \(Z_j\). The overlap maps combine
ratios with local holomorphic graph functions. They are
biholomorphic by the inverse-chart construction; differentiation
therefore gives mutually inverse complex-linear Jacobians.

The real Jacobian of an invertible complex-linear map \(A\)
has determinant \(|\det_{\mathbb C} A|^2>0\). In the ordered
real coordinates
\((\Re z_1,\Im z_1,\ldots,\Re z_4,\Im z_4)\)
this follows after complexification by the conjugate block
decomposition. Consequently all the local changes of chart
preserve the real orientation. This constructs the actual
classical complex orientation of the compact smooth real
eight-manifold \(X\), without relying on a numerical residue
normalization.

## 4. Ordinary integral fundamental classes are fixed by local orientation

By the standard fundamental-class theorem for compact oriented
manifolds without boundary (see [Hatcher, Algebraic Topology §3.3](https://pi.math.cornell.edu/~hatcher/AT/ATch3.pdf)),
there is a unique integral top homology class with local
orientation coefficient \(+1\) in every component. Since the
space here is the actual quotient, this is genuinely a class
\([X]\in H_8(X;\mathbb Z)\) of the actual singular group used
by the qualified Betti module. Componentwise normalization
avoids assuming connectedness for this construction. To use it
in Lean, the fundamental-class theorem/local homology and
these actual quotient charts must be formalized; alternatively
the [finite oriented triangulation construction](FINITE_TRIANGULATED_ORIENTATION.md)
can supply a singular cycle and compare its local coefficient
with this orientation.

For each linear plane pairing in the sextic, let
\(J:\mathbb C^3\hookrightarrow\mathbb C^6\) embed the three
free coordinates by the explicit paired linear equations.
It induces a continuous map of projective quotients
\(\mathbb P^2(\mathbb C)\to X\), independent of the representative.
The same compactness and normalizing-ratio argument applies
to the projective source. Its usual holomorphic charts
give the complex orientation and rank-four integral
fundamental class \([\mathbb P^2]\).
The image is the actual plane cut out by the independent linear
equations; the underlying map is a homeomorphism onto its
image (continuous, injective, compact domain, Hausdorff range)
and holomorphic embedding in the above charts.
Push the source's actual integral top class along this actual
map to the middle homology of \(X\).
There is no arbitrary choice of a basis vector of \(H_4(X)\)
or multiplication by a residue-derived sign.

A smooth projective graph resolution of an algebraic cycle is
handled by the same local complex orientation procedure,
with its own actual map into \(X\); existence of the resolution
and its actual analytic manifold/quotient comparison are
separate geometric inputs. This gives the geometric target
for the [resolution route to Chow–Betti](CHOW_BETTI_RESOLUTION_ROUTE.md).
It does not convert the existing conditional arithmetic
spanning endpoint into an unconditional theorem.

## 5. Formalization boundary and direct next proof slices

1. Actual quotient map openness on saturated coordinate opens,
   compactness via sphere normalization and the injective
   Hermitian-entry map.
2. Actual continuous normalized coordinate homeomorphisms;
   local root/implicit-function chart and inverse.
3. Positive real Jacobian for a complex transition and actual
   orientation generator; integral fundamental class theorem
   (or finite triangulation with local degree comparison).
4. Actual oriented inclusion/pushforward, localized Thom/cap
   and geometric Chern/intersection comparison.

These are genuine geometric obligations. No statement here
qualifies the Pham generator comparison, residue evaluation,
concrete projected rank, or unconditional Chow spanning;
the general Hodge conjecture remains open.
