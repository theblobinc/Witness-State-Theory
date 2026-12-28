# Actual Fermat chart derivatives and normal transition

**Status (2026-12-28 UTC):** classical explicit first-order calculation for the
actual qualified coordinate charts, not a Lean calculus qualification.
This supplies the derivative hypothesis in
[complex local orientation transport](COMPLEX_ORIENTATION_LOCAL_HOMOTOPY.md)
and identifies the normal transition at the actual
[common-zero surface](../lean/drafts/HodgeFermatCommonSurface.lean).
It does not yet construct a fundamental class, Thom class or Chern class.

## 1. Direct multivariable estimate for the graph branch

Fix one chart with normalization index \(j\), solved index \(k\),
and nonzero branch parameter \(a\). Its four free coordinates are
\(v_i\) for \(i\notin\{j,k\}\). The actual code uses
\[
g(v)=-1-\sum_{i\notin\{j,k\}}v_i^6,\qquad
r(v)=a\,\mathrm{root}_6(g(v)/a^6).
\]
The qualified graph branch has \(r(v)^6=g(v)\), \(r(v)\ne0\)
and is continuous on its open parameter domain. Write \(v_0\)
for any point, \(r_0=r(v_0)\), \(h=v-v_0\), \(t=\max_i|h_i|\).
The binomial formula gives
\[
g(v_0+h)-g(v_0)=L_g(h)+R_g(h),\qquad
L_g(h)=-6\sum_i v_{0i}^{5} h_i.
\]
For \(t\le1\),
\[
|R_g(h)|\le C_g t^2,\qquad
C_g=\sum_i\sum_{q=2}^6\binom6q |v_{0i}|^{6-q}.
\]
All four-coordinate sums are finite, and \(L_g\) is complex-linear.

We can avoid any appeal to logarithm differentiation. The exact
qualified factor identity in HodgeFermatLocalRootCore gives
\[
(r-r_0) F(r,r_0)=g(v)-g(v_0),\quad
F(z,s)=z^5+z^4s+z^3s^2+z^2s^3+zs^4+s^5.
\]
Continuity gives \(F(r(v),r_0)\to d=6r_0^5\ne0\). In a sufficiently
small neighborhood, \(|F|\ge |d|/2\). The identity now gives the
actual difference estimate (also when \(g(v)=g(v_0)\))
\[
r(v)-r_0-\frac{L_g(h)}{d}
=\frac{R_g(h)}{F} + L_g(h)\left(\frac1F-\frac1d\right).
\]
The first term divided by \(t\) is bounded by
\(2 C_g t/|d|\); the second divided by \(t\) tends to zero since
\(|L_g(h)|\le6\sum_i|v_{0i}|^5t\) and \(1/F\to1/d\).
Thus, with the finite-coordinate sup norm,
\[
\boxed{Dr_{v_0}(h)=-\sum_i v_{0i}^5h_i/r_0^5}
\]
is the actual complex Fréchet derivative. This uses only finite
polynomial algebra, continuous functions, nonzero denominator bounds
and a limit, not a chain rule for complex logarithm. The finite-coordinate
norm is equivalent to the ordinary Euclidean norm.

## 2. Actual chart transition and inverse derivative

Write \(x(v)=\operatorname{insertVector}(j,k,v,r(v))\), with
\(x_j=1\). Its derivative \(X(h)\) has zero \(j\)-coordinate,
\(Dr(h)\) at \(k\), and \(h_i\) at its free coordinates. Each coordinate
satisfies the same first-order remainder estimate established above.

Let \(j'\) be the normalization index of a second actual chart
overlapping this one. At the chosen point \(x_{j'}(v_0)\ne0\).
The second chart first normalizes by that coordinate, then retains its
four free coordinates (dropping \(j'\) and its own solved index \(k'\)).
Thus every transition output is literally \(x_i(v)/x_{j'}(v)\).
For two scalar functions \(u=u_0+\Delta u\), \(b=b_0+\Delta b\),
\(b_0\ne0\), the exact identity
\[
\frac u b-\frac{u_0}{b_0}
=\frac{\Delta u\,b_0-u_0\,\Delta b}{b_0 b}
\]
and \(b\to b_0\) show, after subtracting the linear part, the
derivative is \((b_0\,Du-u_0\,Db)/b_0^2\). Both remainder terms
are \(o(t)\) since \(1/b\) stays bounded and tends to \(1/b_0\).
The same first-order expression applies independently to the inverse
transition. The actual chart homeomorphisms supply the two identity
compositions. The elementary first-order composition estimate is
enough here: if \(f(h)=Ah+o(\|h\|)\), then \(f(h)=O(\|h\|)\);
if \(g(w)=Bw+o(\|w\|)\), substitution gives
\(g(f(h))=BAh+o(\|h\|)\). Uniqueness of a linear derivative follows
by taking \(h=t u\) along each fixed vector. Consequently the
two complex-linear transition derivatives multiply to identity
in either order. They are actual invertible complex-linear maps.
This supplies the hypotheses of the local orientation pair-homotopy
argument without a smooth-manifold typeclass. It remains a classical
derivation until the estimates and pair homotopy are kernel-qualified.

## 3. Exact normal transition for the common-zero surface

The two global coordinate sections of the dual line have local
scalars \(s_0=x_0\), \(s_1=x_1\), and the qualified surface charts
choose \(j,k\notin\{0,1\}\) so both are free coordinates.
At any surface point choose overlapping charts of this type;
for the same normalized frames the exact identities are
\[
(s'_0,s'_1)=x_{j'}^{-1}(s_0,s_1).
\]
This is an identity of coordinates on a neighborhood, not just an
equality of derivative matrices. At a point of the zero locus,
\((s_0,s_1)=0\), its derivative on the ordered normal-coordinate
quotient is therefore multiplication by the **same nonzero complex
scalar** \(x_{j'}^{-1}\) in both slots. The derivative's mixed
tangent-to-normal block vanishes. Its real orientation sign is
positive (real determinant \(|x_{j'}|^{-4}\)), and the order of
normal components is fixed by the ordered sections, independently
of the four-coordinate enumerations.

To check the bundle convention, let \(e_j=x\) denote a local
frame of the tautological line. Then \(e_{j'}=x_{j'}^{-1}e_j\);
a fixed covector's scalar evaluation in this frame transforms by
\(x_{j'}^{-1}\), exactly as the two section scalars above. Thus
the transverse section differential identifies the complex normal
bundle, in these specified local coordinates and transition
functions, with the direct sum of two copies of the actual dual
tautological line restricted to the surface. This is the normal
model required for the classical transverse zero-section formula
\(c_2(L^\vee\oplus L^\vee)=c_1(L^\vee)^2\), with the ordered
complex orientation convention.

The normal bundle comparison above is classical, and is not a
formal Thom or Chern identity. The next actual topological step is
the normal-coordinate product box map of pairs, followed by an
integral local Thom generator and supported duality, then
local-to-global compatibility. The local and global cohomology
groups must be constructed and the Thom/Chern formula proved before
assigning this zero surface its geometric integral Betti class.
