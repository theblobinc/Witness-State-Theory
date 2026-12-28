# Integral Cartier cap comparison and the actual hyperplane correction

**Status (2026-12-28 UTC):** classical geometric deduction, not a Lean
qualification. This addresses the integral Chern-class/cap-product gap in
[the resolution route to Chow–Betti](CHOW_BETTI_RESOLUTION_ROUTE.md), §3,
and the actual ambient correction in [the geometric finish line](GEOMETRIC_FINISH_LINE.md).
It does not change the peer-owned cohomology, simplex or projective-scheme
drafts. It is stronger than a numerical computation of plane self-intersection.

All homology and cohomology groups below use ordinary singular groups
with **integer coefficients**. The temporary use of relative cohomology
with supports is explicit. No rational division, de Rham-only identity,
or assertion that a singular fibre is transverse is used.

## 1. Supported duality for a closed triangulable subset

Let \(M\) be a smooth compact complex \(n\)-fold, with its complex orientation,
and let \(K\) be a closed algebraic subset. The analytic pair admits a
compatible finite triangulation. In particular, if \(\dim_\mathbb C K\le d\),
then \(H_j(K;\mathbb Z)=0\) for \(j>2d\).

The supported version of Poincaré–Lefschetz duality gives an integral
isomorphism

\[
\mathcal D_K:H^k(M,M\setminus K;\mathbb Z)
 \;\simeq\;H_{2n-k}(K;\mathbb Z).
\]

For a closed subpolyhedron this version can be obtained directly by
choosing an oriented regular neighborhood \(N\) of \(K\): excision
and the regular-neighborhood cylinder identify the relative group on
the left with \(H^k(N,\partial N)\). Cap with \([N,\partial N]\)
and the retraction \(N\to K\) give the isomorphism. Under it, forgetting
supports and capping with \([M]\) equals inclusion-pushforward from
\(K\). This follows by the naturality of the relative cap construction
and excision. The same construction in a product chart gives the
local compatibility with an oriented transverse normal disk.

Classical prerequisites for this argument are the compatible
semialgebraic triangulation theorem (Bochnak–Coste–Roy, *Real Algebraic
Geometry*, Thm. 9.2.1), [Rourke–Sanderson, *Introduction to Piecewise-Linear
Topology*, chapter 3, Regular Neighbourhoods](https://doi.org/10.1007/978-3-642-81735-9),
and [Hatcher, *Algebraic Topology*, §3.3](https://pi.math.cornell.edu/~hatcher/AT/ATpage.html)
(Poincaré–Lefschetz duality, cap naturality and excision).
The displayed cohomology-with-supports form should not be confused
with the opposite relative-*homology* form of Alexander duality.
The regular-neighborhood construction supplies the direction and
the compatibility required here.

In particular, if \(W\) is a closed algebraic subset of complex codimension
at least two in \(M\), then

\[
H^2(M,M\setminus W;\mathbb Z)=
H^3(M,M\setminus W;\mathbb Z)=0.
\]

Indeed the corresponding ordinary homology degrees \(2n-2\) and \(2n-3\)
are both greater than \(2n-4\). This is the exact degree range needed below.

## 2. Integral Cartier divisor class, including all multiplicities

Let \(D=\sum_i m_iD_i\) be an effective Cartier divisor on \(M\),
where \(D_i\) are its distinct integral prime divisors and \(m_i>0\).
Write \(|D|\) for the reduced support. Let \(L=\mathcal O_M(D)\)
and \(s\) be its canonical section, whose zero scheme is \(D\).
The divisor homology class \(b_M(D)\) is defined as in the resolution
route: choose a proper birational smooth resolution
\(r_i:T_i\to D_i\), push its integral orientation class into \(M\),
and take the sum with coefficients \(m_i\).

Choose a closed algebraic \(W\subset |D|\) containing:

- all singular loci of the reduced \(D_i\);
- all pairwise intersections \(D_i\cap D_j\) for \(i\ne j\);
- the proper closed subsets of the \(D_i\) outside the isomorphism opens
  of the chosen resolutions.

Every listed subset is of complex dimension at most \(n-2\).
Thus \(U=M\setminus W\) contains a disjoint union of smooth closed
(in \(U\)) complex hypersurfaces \(D_i^\circ=D_i\setminus W\),
and each chosen resolution is an actual isomorphism over its own
\(D_i^\circ\).

Apply the long exact cohomology sequence of the triple
\(M\supset U\supset M\setminus|D|\). By the vanishing just proved,
restriction is an integral isomorphism

\[
H^2(M,M\setminus|D|)\xrightarrow{\sim}
H^2(U,U\setminus \textstyle\bigcup_i D_i^\circ).
\]

On each component of the right hand support the normal line has its
complex orientation. Excision to disjoint tubular neighborhoods and
the integral Thom isomorphism identify the right hand group with
\(\bigoplus_i H^0(D_i^\circ;\mathbb Z)\).
One can therefore compare supported degree-two classes by their
values on local complex normal disks. If a \(D_i^\circ\) has more
than one connected component, the comparison is on every component;
no connectedness assumption is needed.

### 2.1 Relative first Chern class of the section

Let \(u_L\in H^2(L,L\setminus 0_M;\mathbb Z)\) be the integral Thom
class of the underlying oriented real plane bundle of \(L\).
The section is a map of pairs

\[
s:(M,M\setminus |D|)\longrightarrow(L,L\setminus 0_M).
\]

Thus it gives a supported class \(\alpha=s^*u_L\).
Its image in ordinary \(H^2(M)\) is the first Chern class \(c_1(L)\):
the Euler class is the pullback of the forgotten-support Thom class
by the zero section, and \(s\) is homotopic to the zero section as an
absolute map. The complex line orientation identifies this Euler class
with \(c_1(L)\). See [Milnor–Stasheff, *Characteristic Classes*,
§9 and §14](https://press.princeton.edu/books/paperback/9780691081229/characteristic-classes)
for the integral Thom/Euler and top Chern construction.

At \(x\in D_i^\circ\), choose a complex coordinate \(z\) transverse
to the smooth reduced divisor and a holomorphic trivialization of \(L\).
The local section is \(z^{m_i}v\), with \(v\) a nonvanishing holomorphic
unit. On a sufficiently small transverse disk the boundary map
\(z\mapsto z^{m_i}v/|z^{m_i}v|\) has degree **positive \(m_i\)**.
The unit has zero winding because it is nonzero on the disk;
the power \(z^{m_i}\) has winding \(m_i\). Hence \(\alpha\) has
coefficient \(m_i\) in the oriented normal-disk Thom generator.
This calculation does not replace \(D\) by its reduced support:
the support specifies the relative group, while the winding
specifies the scheme multiplicity.

### 2.2 The resolution-push cycle class on the same support

First push each \([T_i]\) into \(H_{2n-2}(|D|)\), and set
\(\beta_D=\sum_i m_i(r_i)_*[T_i]\) in that ordinary group
(inclusions into the support are understood). Then its push into
\(M\) is exactly \(b_M(D)\).

Let \(\beta=\mathcal D_{|D|}^{-1}(\beta_D)\).
At any \(x\in D_i^\circ\), the resolution is an orientation-preserving
holomorphic local isomorphism. Thus the local homology coefficient
of \((r_i)_*[T_i]\) on the oriented real \(2n-2\) dimensional disk
in \(D_i^\circ\) is \(+1\), and all other components contribute zero.
By local compatibility of supported duality, the coefficient of
\(\beta\) on the complex normal disk is exactly \(m_i\).
In a smooth product chart this is the usual Thom-cap relation:
the normal two-dimensional generator caps the local ambient
orientation to the oriented tangent disk.

It follows that \(\alpha\) and \(\beta\) have the same restrictions
under the Thom isomorphism on \(U\). The triple restriction is an
isomorphism, so \(\alpha=\beta\) already in
\(H^2(M,M\setminus |D|;\mathbb Z)\).
Forget supports and use the naturality of \(\mathcal D_{|D|}\)
of §1. This gives the desired integral equality

\[
\boxed{b_M(D)=c_1(\mathcal O_M(D))\ \cap\ [M]\quad
       \text{in } H_{2n-2}(M;\mathbb Z).}
\]

This works for singular or nonreduced effective Cartier divisors.
By additivity it also gives the formula for differences of effective
Cartier divisors using the tensor-product rule for \(c_1\).
For the principal-divisor argument only the effective fibres are needed.

In the graph-resolution construction of the earlier note, \(M=S\)
is smooth projective of complex dimension three. For the two possibly
singular and nonreduced fibres \(D_0,D_\infty\) of the actual map
\(g:S\to\mathbb P^1\), both line bundles are \(g^*\mathcal O(1)\).
The boxed formula gives equality of their pushed integral degree-four
homology classes. Together with the proper-pushforward multiplicity/norm
lemma in the earlier note this kills the actual principal-divisor
relation, with no regular-fibre assumption and no singular
Borel–Moore chain-group construction.

## 3. Actual hyperplane-square correction on the Fermat sextic

Let \(X\) be the smooth sextic fourfold in \(\mathbb P^5_\mathbb C\), and
define the actual tautological complex line on the homogeneous quotient by
\[
\mathcal O_X(-1)_{[x]}=\mathbb C x\subset\mathbb C^6,\qquad
\mathcal O_X(1)=\mathcal O_X(-1)^\vee.
\]
Set \(h=c_1(\mathcal O_X(1))\) in **integral** degree-two cohomology.

### Affine Pham chart

On \(U_j=\{[x]:x_j\ne0\}\), the actual vector \(x/x_j\) defines
a nowhere-zero continuous and holomorphic section of
\(\mathcal O_X(-1)\), independent of homogeneous representative.
It is a trivialization, and its dual trivializes \(\mathcal O_X(1)\).
On overlaps the frames satisfy
\(x/x_j=(x_i/x_j)(x/x_i)\), with inverse factor for the dual.
In particular \(h|_{U_5}=0\), integrally.

The actual Pham simplex and every diagonal translate have
last coordinate 1, hence their alternating chains factor through
\(U_5\). Their classes are images of singular homology of \(U_5\).
Naturality of cohomology cup products and the Kronecker pairing gives
\[
\langle h^2,S_g\rangle=0
\]
for every affine Pham label \(g\), irrespective of generator orientation.

### Actual reference plane

For the degree-one linear plane \(i:P\simeq\mathbb P^2\hookrightarrow X\),
an injective linear map of homogeneous coordinate vector spaces
identifies the tautological pullback with \(\mathcal O_P(-1)\).
Consequently \(i^*\mathcal O_X(1)=\mathcal O_P(1)\).
Two independent homogeneous linear sections of \(\mathcal O_P(1)\)
give a transverse common zero at one point of \(P\). In the local
complex coordinates of that point the two sections are the
coordinate functions; the oriented real local degree is \(+1\).
The integral top Chern class of their direct sum is
\(c_2(\mathcal O_P(1)^{\oplus2})=c_1(\mathcal O_P(1))^2\)
by the Whitney sum formula. The Thom formula for the transverse
section therefore gives
\[
\langle h^2,i_*[P]\rangle
=\langle c_1(\mathcal O_P(1))^2,[P]\rangle=1.
\]
No presentation of the entire projective-space cohomology ring,
plane self-square, or rational normalization is required.

### The class comes from an explicit algebraic surface

Take
\[
Y=X\cap\{x_0=x_1=0\}.
\]
This is the smooth Fermat sextic surface in \(\mathbb P^3\);
it has actual complex codimension two in \(X\).
At any point of \(Y\), choose a nonzero remaining coordinate \(x_j\),
\(j\ge2\), as the affine denominator. At least one other remaining
coordinate \(x_k\), \(k\ge2\), \(k\ne j\), is nonzero, since a
one-coordinate point cannot satisfy the Fermat equation.
The derivative of the affine Fermat equation in that \(x_k/x_j\)
coordinate is nonzero. Thus the two affine linear functions
\(x_0/x_j,x_1/x_j\) are independent on the tangent space of \(X\)
at the common zero. They form a transverse section of the actual
bundle \(\mathcal O_X(1)^{\oplus 2}\) on \(X\).

The complex-normal Thom/cap formula gives
\(\mathrm{PD}_X(i_{Y*}[Y])=h^2\) with positive orientation.
This is an actual integral algebraic class, not a supplied vector
of integers. Its primitive/plane evaluation is precisely the
ambient correction
\[
(0,\ldots,0,1).
\]
The degree-zero primitive correction in the finite spanning endpoint
can therefore use this actual surface class once the stated integral
topological interface is established. It does not require a
rational primitive projection onto \(h^2/6\).

## 4. Minimum formal interface and currently verified API boundary

The new deductions are classical. In the project's current formal
layer, the actual singular chain/homology functor is provided by
[HodgeFermatSingularBetti](../lean/HodgeFermatSingularBetti.lean);
the integral cohomology evaluation draft and actual plane-map draft
are separate peer-owned modules. The current Mathlib documentation
exposes [topological vector bundles and linear trivializations](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/VectorBundle/Basic.html)
and [pullbacks](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/VectorBundle/Constructions.html),
and the [singular homology functor](https://leanprover-community.github.io/mathlib4_docs/Mathlib/AlgebraicTopology/SingularHomology/Basic.html).
No qualified cached declarations were verified for integral Thom
classes, \(c_1\), complex orientation fundamental classes, supported
duality or the required cup/cap comparison. The public docs are not
an audit of every declaration in the project's pinned Mathlib cache.

The useful minimal next formal targets are concrete:

1. Define the actual homogeneous tautological complex line and its
   frame on \(U_5\), its pullback along the linear plane, and the two
   actual transverse coordinate sections on \(X\).
2. Construct ordinary relative singular cochains/cohomology of pairs
   and the triple sequence, naturality of integral cup/cap/Kronecker
   evaluation, and complex orientation classes for smooth manifolds.
3. Construct the integral complex line Thom class and identify the
   absolute section pullback with \(c_1\). Prove the local disk degree
   \(z^m\) (and nonvanishing unit) lemma integrally.
4. For the actual algebraic support pairs establish the finite
   compatible triangulation/regular-neighborhood duality comparison,
   including the two vanishings in §1 and the local supported-dual
   coefficient formula. This is the missing localization for
   singular/nonreduced divisors.
5. Use the genuine transverse-section top Chern formula for the
   rank-two bundle and the actual linear plane. If the full top
   Chern API is unavailable, iterating the line Thom construction
   along the two transverse smooth divisors is sufficient.

The ambient correction needs items 1–3 and the transverse case of 5;
the full rational-equivalence descent also needs item 4. They can
progress independently of residue periods, projected rank batches,
or the general projective-bundle resolution infrastructure.
No abstract record of supplied class values is counted as an
implementation of these actual topological facts. No new compiler
receipt or inventory addition is claimed.
