# Clean complex intersections via localized Thom pullback

**Status (2026-12-28 UTC):** classical topological derivation of
the clean-intersection excess formula, with explicit relative
homotopy and integral sign. It strengthens the geometric route
behind [the linear-plane vertical slice](LINEAR_PLANE_VERTICAL_SLICE.md)
by making the Thom dependency explicit. No new Lean qualification,
actual exotic cycle geometry or general Chow theorem is asserted.

## 1. Actual excess normal bundle

Let \(A,B\) be smooth closed complex submanifolds of a compact
smooth complex manifold \(M\). Assume \(Z=A\cap B\) is smooth
and the intersection is **clean**:
\[
T_zZ=T_zA\cap T_zB,\qquad z\in Z .
\]
The ranks may be treated componentwise. The derivative of the
inclusion \(i_A:A\hookrightarrow M\), followed by the quotient
into the normal bundle of \(B\), induces an injective map
\[
j:N_{Z/A}\longrightarrow N_{B/M}|_Z.
\]
Its kernel is zero precisely by the clean tangent intersection
condition. Constant ranks on components give the complex
bundle exact sequence
\[
0\longrightarrow N_{Z/A}\xrightarrow{j}N_{B/M}|_Z
\longrightarrow E\longrightarrow0,
\qquad E=TM|_Z/(TA|_Z+TB|_Z).
\]
With a Hermitian metric on the middle bundle, the orthogonal
complement of the image identifies it smoothly and
complex-linearly with \(N_{Z/A}\oplus E\); its real orientation
is the product complex orientation. The rank of \(E\) is the
excess complex dimension. For a transverse intersection it
is zero, and its Euler class is the multiplicative unit.

## 2. The actual map of relative tubular pairs deforms to the normal injection

Choose smooth tubular neighborhoods of \(Z\subset A\) and
\(B\subset M\), identifying their neighborhoods with open disk
bundles in \(F=N_{Z/A}\) and \(G=N_{B/M}\) respectively, with
the derivative at the zero section inducing the identity on
normal quotients. Restrict the first tube to a sufficiently
small star-shaped neighborhood of its zero section such that
it maps under \(A\hookrightarrow M\) inside the second tube.
This is possible by compactness of \(Z\), or a continuously
chosen positive radius componentwise.

In these tubes the actual inclusion becomes a smooth map
\[
\Phi(z,v)=(\beta(z,v),w(z,v))\in G,\qquad w(z,0)=0,
\]
where \(w(z,v)\) lies over the base point \(\beta(z,v)\in B\)
and \(\beta(z,0)=z\). Moreover \(w(z,v)\ne0\) for nonzero
\(v\) in the chosen tube: the zero locus is exactly the
intersection \(Z\), not a guessed transverse approximation.
Consider the deformation
\[
\Phi_t(z,v)=
\begin{cases}
(\beta(z,tv),t^{-1}w(z,tv)),&0<t\le1,\\
(z,j_z(v)),&t=0 .
\end{cases}
\]
The target is the **full** normal bundle \(G\), not a fixed
closed disk: rescaling its vector part might leave the original
chosen tube. This is harmless because the Thom class is defined
on the full relative pair \((G,G\setminus0_B)\).
In local smooth trivializations, the divided fibre coordinate
extends continuously to the derivative at \(t=0\) by
differentiability along the radial segment. For instance,
the difference quotient is the integral of the fibre derivative
evaluated along the segment, applied to \(v\). The limit
agrees in overlap trivializations, since the fibre coordinate
at \(v=0\) is zero and the vertical normal derivative is
intrinsic. At \(t=0\) it is exactly \(j_z\). All nonzero
\(v\) stay outside the zero section: for \(t>0\) this follows
from the actual zero locus and for \(t=0\) from injectivity of
\(j_z\). Thus this is a genuine continuous homotopy **of
pairs**, from the restriction of the geometric inclusion in
tubular coordinates to its normal injection.

This step is stronger than just asserting that the derivative
is injective: it explicitly supplies the support-preserving
homotopy needed for pulling back a relative cohomology class.
It remains to formalize the actual tubular charts, differentiability
and relative homotopy invariance in Lean.

## 3. Pull back the Thom class, including the excess Euler factor

Let \(u_G,u_F,u_E\) denote the integral normal Thom classes.
By excision and the preceding pair homotopy, restriction of
the supported Thom class of \(B\) to the pair \((A,A\setminus Z)\)
is the pullback by the actual normal injection \(j\).
After the complex-oriented splitting of \(G|_Z\), the map \(j\)
is inclusion of the first summand with zero coordinate in \(E\).

The relative supported product of the two summand Thom classes
is the Thom class on their direct sum: fibre evaluation gives
the ordered positive product of generators, and uniqueness
of the Thom class in the correct relative degree identifies
it globally. This uses the exact support product comparison
from [supported cup/cap](SUPPORTED_CUP_CAP_INTERSECTION.md),
and the normal-disk product orientation theorem, not an
ordinary product with forgotten supports.

Pullback along \(j\) then gives
\[
\boxed{\displaystyle j^*u_{G|_Z}
    =u_F\smile\pi_F^*e(E)}
\quad\text{in }H^{2\operatorname{rank}_{\mathbb C} G}
(F,F\setminus0_Z;\mathbb Z).
\]
Here \(e(E)\) is the top Euler class of the complex-oriented
underlying real bundle, defined by pulling its Thom class
back along its zero section after forgetting support.
The extra factor is an ordinary class on \(Z\); the product
remains localized on the zero section of \(F\).
The standard characteristic-class comparison identifies
\(e(E)=c_{\mathrm{top}}(E)\) integrally. This equation is not
the same as a transverse pullback; the Euler factor is essential
when \(E\) has positive rank.

Now forget supports in \(A\), cap with its actual orientation
class, use the localized Thom-cap identity for \(Z\subset A\)
and cap naturality to obtain the actual homology pushforward
of \(c_{\mathrm{top}}(E)\frown[Z]\). Pushing from \(A\) to
\(M\), using cap associativity and naturality with the
orientation fundamental class of \(M\), gives
\[
(\mathrm{PD}_M[A]\smile\mathrm{PD}_M[B])\frown[M]
=(i_Z)_*\big(c_{\mathrm{top}}(E)\frown[Z]\big).
\]
All complex codimensions correspond to even real cohomology
degrees; the order used here does not produce an additional
Koszul sign. If the intersection is empty the supported
product is zero. The algebraic excess intersection formula
for regular embeddings is the corresponding cycle-group
identity (Fulton, *Intersection Theory*, §6.3). Its algebraic
Gysin construction, and compatibility of the algebraic top
Chern class with the analytic Euler class, are separate
geometric dependencies.

## 4. Actual standard plane checks in the sextic

For two of the actual paired-coordinate linear planes of the
same matching, let \(k\) be the number of common phases.
For \(k=0\) the intersection is empty. Otherwise their
intersection \(Z\) is the actual reduced linear
\(\mathbb P^m\), \(m=k-1\), and it is clean: the
intersection of the two linear tangent directions is exactly
the tangent of this common subspace, also as tangent
subspaces of the smooth sextic. The exact sequence above
gives the K-class
\[
[E]=[TX|_Z]-[TA|_Z]-[TB|_Z]+[TZ].
\]
The projective Euler sequence and sextic hypersurface normal
sequence give
\[
c(TX|_Z)=\frac{(1+h)^6}{1+6h},\quad
c(TA|_Z)=c(TB|_Z)=(1+h)^3,\quad
c(TZ)=(1+h)^{m+1}.
\]
Hence \(c(E)=(1+h)^{m+1}/(1+6h)\), integrally
truncated in the cohomology of \(Z\). Its complex rank is
\(m\), so its top class coefficient is the coefficient of
\(h^m\). Evaluating on the local complex-oriented projective
fundamental class with \(\int_Z h^m=1\) (the transverse
hyperplane section normalization) yields:

| Common phases | Intersection | Top class coefficient |
|---:|---|---:|
| 0 | empty | 0 |
| 1 | point | 1 |
| 2 | projective line | \(2-6=-4\) |
| 3 | projective plane | \(3-18+36=21\) |

This reproduces the earlier clean linear-plane comparison
using the actual localized homotopy, Thom and Chern route;
it does not qualify the actual smooth quotient orientation
class, algebraic Gysin theorem, all nonlinear intersections
or signed Pham periods. For singular or nonreduced families the
Cartier/resolution winding and multiplicity arguments still
apply separately; the clean smooth theorem cannot be silently
extended to arbitrary singular schemes.

## 5. Formal gates

The supporting chain/relative and smooth-geometry machinery
is precisely what remains: actual singular chain and relative
homotopy invariance, actual compact oriented manifold class,
tubular normal bundle and map-of-pairs deformation,
integral relative cup/Thom product and cap identities,
Euler/top-Chern and Whitney formulas, and algebraic regular
embedding/excess formalization. The verified arithmetic
Gram entries are not a substitute for those geometric
comparisons. No new qualified declaration or rank block is
claimed by this classical argument.
